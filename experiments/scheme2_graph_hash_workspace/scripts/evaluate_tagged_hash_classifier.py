#!/usr/bin/env python3
"""Evaluate a hardware-friendly set-associative hash-to-class table."""
from __future__ import annotations

import argparse
import json
import math
import sys
from collections import Counter, defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import train_graph_hash_classifier as rf
import sweep_graph_hash_rf as sweep


def features_to_hash(features):
    return sum(int(features[bit + 1]) << bit for bit in range(rf.HASH_BITS))


def build_table(samples, entries, ways):
    sets = entries // ways
    index_bits = int(math.log2(sets))
    index_mask = sets - 1
    per_hash = defaultdict(Counter)
    for features, label in samples:
        per_hash[features_to_hash(features)][label] += 1
    candidates = defaultdict(list)
    for hash_value, counts in per_hash.items():
        label, label_count = max(counts.items(), key=lambda item: (item[1], -item[0]))
        candidates[hash_value & index_mask].append((sum(counts.values()), label_count, hash_value, label))
    table = {}
    for set_index, rows in candidates.items():
        # Keep the most frequent and purest hashes when a set overflows.
        for _, _, hash_value, label in sorted(rows, reverse=True)[:ways]:
            table[hash_value] = label
    fallback = rf.majority([label for _, label in samples])
    tag_bits = rf.HASH_BITS - index_bits
    storage_bits = entries * (tag_bits + 3 + 1)  # tag + class + valid
    return table, fallback, storage_bits, tag_bits


def evaluate(rows, labels, table, fallback):
    correct = total = hits = 0
    pc_counts = defaultdict(Counter)
    for trace, pc, features, label, count in rows:
        hash_value = features_to_hash(features)
        hit = hash_value in table
        pred = table.get(hash_value, fallback)
        hits += count * int(hit)
        correct += count * int(pred == label)
        total += count
        pc_counts[(trace, pc)][pred] += count
    pc_matches = 0
    for key, manual in labels.items():
        dominant = pc_counts[key].most_common(1)[0][0] if pc_counts[key] else rf.CLASS_IDS["UNKNOWN"]
        pc_matches += int(dominant == rf.CLASS_IDS[manual])
    return correct / total, hits / total, pc_matches, total


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, required=True)
    ap.add_argument("--manual-md", type=Path, required=True)
    ap.add_argument("--json-out", type=Path, required=True)
    ap.add_argument("--md-out", type=Path, required=True)
    ap.add_argument("--per-pc-samples", type=int, default=5000)
    ap.add_argument("--seed", type=int, default=42)
    args = ap.parse_args()

    labels = rf.parse_manual_labels(args.manual_md)
    samples, _ = rf.reservoir_by_pc(args.data_dir, labels, args.per_pc_samples, args.seed)
    rows = sweep.compact_labeled_rows(args.data_dir, labels)
    results = []
    for entries in (128, 256, 512, 1024, 2048, 4096, 8192):
        for ways in (1, 2, 4):
            table, fallback, storage_bits, tag_bits = build_table(samples, entries, ways)
            accuracy, hit_rate, pc_matches, total = evaluate(rows, labels, table, fallback)
            results.append({
                "entries": entries,
                "ways": ways,
                "stored_hashes": len(table),
                "tag_bits": tag_bits,
                "storage_bits": storage_bits,
                "storage_bytes": (storage_bits + 7) // 8,
                "dynamic_accuracy": accuracy,
                "dynamic_hit_rate": hit_rate,
                "pc_matches": pc_matches,
                "pc_total": len(labels),
                "dynamic_rows": total,
                "fallback": rf.CLASS_NAMES[fallback],
            })
    args.json_out.parent.mkdir(parents=True, exist_ok=True)
    args.md_out.parent.mkdir(parents=True, exist_ok=True)
    args.json_out.write_text(json.dumps({"results": results}, indent=2, sort_keys=True), encoding="utf-8")
    with args.md_out.open("w", encoding="utf-8") as f:
        f.write("# Tagged Set-Associative Hash Classifier Sweep\n\n")
        f.write("Static profile-trained table; exact tag match returns a 3-bit class, miss uses the training-majority fallback.\n\n")
        f.write("| Entries | Ways | Storage KiB | Hit rate | Accuracy | PC |\n")
        f.write("|---:|---:|---:|---:|---:|---:|\n")
        for row in results:
            f.write(
                f"| {row['entries']} | {row['ways']} | {row['storage_bytes']/1024:.2f} | "
                f"{row['dynamic_hit_rate']:.6f} | {row['dynamic_accuracy']:.6f} | "
                f"{row['pc_matches']}/{row['pc_total']} |\n"
            )


if __name__ == "__main__":
    main()

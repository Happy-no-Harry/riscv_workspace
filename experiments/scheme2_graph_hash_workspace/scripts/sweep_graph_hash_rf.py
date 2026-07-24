#!/usr/bin/env python3
"""Hardware-aware RF size sweep for the 32-bit graph-hash classifier."""
from __future__ import annotations

import argparse
import csv
import json
import random
import sys
from collections import Counter, defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import train_graph_hash_classifier as rf


def compact_labeled_rows(data_dir: Path, labels):
    """Aggregate repeated dynamic rows; prediction depends only on the hash."""
    counts = Counter()
    for trace, row, label in rf.iter_labeled_rows(data_dir, labels):
        counts[(trace, row["pc_hex"].lower(), int(row["graph_hash"], 16), label)] += 1
    return [
        (trace, pc, (True, *(((hash_value >> bit) & 1) != 0 for bit in range(rf.HASH_BITS))), label, count)
        for (trace, pc, hash_value, label), count in counts.items()
    ]


def evaluate_compact(rows, labels, trees):
    model = {"trees": trees}
    correct = total = 0
    pc_counts = defaultdict(Counter)
    for trace, pc, features, label, count in rows:
        pred = rf.predict_forest(model, features)
        correct += count * int(pred == label)
        total += count
        pc_counts[(trace, pc)][pred] += count
    pc_matches = 0
    for key, manual in labels.items():
        dominant = pc_counts[key].most_common(1)[0][0] if pc_counts[key] else rf.CLASS_IDS["UNKNOWN"]
        pc_matches += int(dominant == rf.CLASS_IDS[manual])
    return correct / total, pc_matches, total


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, required=True)
    ap.add_argument("--manual-md", type=Path, required=True)
    ap.add_argument("--json-out", type=Path, required=True)
    ap.add_argument("--md-out", type=Path, required=True)
    ap.add_argument("--per-pc-samples", type=int, default=3000)
    ap.add_argument("--max-trees", type=int, default=11)
    ap.add_argument("--seed", type=int, default=42)
    args = ap.parse_args()

    labels = rf.parse_manual_labels(args.manual_md)
    features = rf.feature_defs()
    samples, _ = rf.reservoir_by_pc(args.data_dir, labels, args.per_pc_samples, args.seed)
    compact = compact_labeled_rows(args.data_dir, labels)
    feature_ids = list(range(len(features)))
    families = [(8, 8), (10, 16), (12, 32), (14, 64)]
    prefixes = [n for n in (1, 3, 5, 7, 9, 11) if n <= args.max_trees]
    results = []

    for max_depth, min_leaf in families:
        rng = random.Random(args.seed)
        trees = [
            rf.prune_tree(rf.train_tree(rf.balanced_bootstrap(samples, rng), feature_ids, rng, 0, max_depth, min_leaf))
            for _ in range(args.max_trees)
        ]
        for tree_count in prefixes:
            selected = trees[:tree_count]
            stats = rf.tree_stats(selected, features)
            accuracy, pc_matches, dynamic_rows = evaluate_compact(compact, labels, selected)
            results.append({
                "trees": tree_count,
                "max_depth": max_depth,
                "min_leaf": min_leaf,
                "nodes": stats["nodes"],
                "observed_depth": stats["max_observed_depth"],
                "dynamic_accuracy": accuracy,
                "pc_matches": pc_matches,
                "pc_total": len(labels),
                "dynamic_rows": dynamic_rows,
            })

    # A point is Pareto-optimal if no other point is both smaller and at least
    # as accurate, with one strict improvement.
    for row in results:
        row["pareto"] = not any(
            other["nodes"] <= row["nodes"]
            and other["dynamic_accuracy"] >= row["dynamic_accuracy"]
            and (other["nodes"] < row["nodes"] or other["dynamic_accuracy"] > row["dynamic_accuracy"])
            for other in results
        )
    results.sort(key=lambda row: (row["nodes"], -row["dynamic_accuracy"]))
    payload = {"hash_bits": rf.HASH_BITS, "per_pc_samples": args.per_pc_samples, "results": results}
    args.json_out.parent.mkdir(parents=True, exist_ok=True)
    args.md_out.parent.mkdir(parents=True, exist_ok=True)
    args.json_out.write_text(json.dumps(payload, indent=2, sort_keys=True), encoding="utf-8")
    with args.md_out.open("w", encoding="utf-8") as f:
        f.write("# 32-bit Graph Hash RF Size Sweep\n\n")
        f.write(f"- training cap per PC: {args.per_pc_samples}\n")
        f.write(f"- evaluated dynamic rows: {results[0]['dynamic_rows']}\n")
        f.write("- Pareto means nodes versus dynamic accuracy within this sweep.\n\n")
        f.write("| Trees | Max depth | Min leaf | Nodes | Accuracy | PC | Pareto |\n")
        f.write("|---:|---:|---:|---:|---:|---:|---:|\n")
        for row in results:
            f.write(
                f"| {row['trees']} | {row['max_depth']} | {row['min_leaf']} | {row['nodes']} | "
                f"{row['dynamic_accuracy']:.6f} | {row['pc_matches']}/{row['pc_total']} | {int(row['pareto'])} |\n"
            )


if __name__ == "__main__":
    main()

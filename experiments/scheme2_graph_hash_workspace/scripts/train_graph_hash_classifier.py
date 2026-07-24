#!/usr/bin/env python3
"""Train scheme2 RF directly from 32-bit ROTL+XOR+Seed Zobrist hashes."""
from __future__ import annotations

import argparse
import csv
import json
import math
import random
import re
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path

CLASS_IDS = {"UNKNOWN": 0, "SIMPLE": 1, "AFFINE": 2, "DEP_1": 3, "DEP_DEEP": 4, "COMPLEX": 5}
CLASS_NAMES = {v: k for k, v in CLASS_IDS.items()}
HASH_BITS = 32
ZOBRIST_SEEDS = [
    0x9995B926, 0x36A7A9C7, 0x69CEF7EF, 0x2C128789,
    0x5F2DF305, 0x680D8D7C, 0x7DF5D28F, 0xAB1581F1,
]

@dataclass(frozen=True)
class FeatureDef:
    name: str
    cpp_expr: str


def feature_defs() -> list[FeatureDef]:
    return [FeatureDef("valid", "gh.valid")] + [
        FeatureDef(f"hash_bit_{bit}", f"((gh.hash >> {bit}) & 1U) != 0") for bit in range(HASH_BITS)
    ]


def make_feature_vector(row: dict[str, str]) -> tuple[bool, ...]:
    h = int(row["graph_hash"], 16)
    return (int(row["graph_hash_valid"]) != 0, *(((h >> bit) & 1) != 0 for bit in range(HASH_BITS)))


def parse_manual_labels(markdown: Path) -> dict[tuple[str, str], str]:
    rows: dict[tuple[str, str], str] = {}
    in_hot = False
    for line in markdown.read_text(encoding="utf-8").splitlines():
        if line.startswith("## Hot PC Semantics"):
            in_hot = True
            continue
        if in_hot and line.startswith("## Summary"):
            break
        if not in_hot or not line.startswith("|"):
            continue
        if "---" in line or "Program" in line:
            continue
        parts = [p.strip() for p in line.strip().strip("|").split("|")]
        if len(parts) < 6:
            continue
        pc_match = re.search(r"`(0x[0-9a-fA-F]+)`", parts[2])
        label = parts[5].strip("* ").upper()
        if pc_match and label in CLASS_IDS:
            rows[(parts[1].strip("`"), pc_match.group(1).lower())] = label
    return rows


def iter_labeled_rows(data_dir: Path, labels: dict[tuple[str, str], str]):
    for trace in sorted({trace for trace, _ in labels}):
        path = data_dir / f"{trace}.csv"
        with path.open(newline="") as f:
            for row in csv.DictReader(f):
                if row["warmup"] != "0":
                    continue
                label = labels.get((trace, row["pc_hex"].lower()))
                if label is not None:
                    yield trace, row, CLASS_IDS[label]


def reservoir_by_pc(data_dir: Path, labels: dict[tuple[str, str], str], per_pc: int, seed: int):
    rng = random.Random(seed)
    samples: dict[tuple[str, str], list[tuple[tuple[bool, ...], int]]] = defaultdict(list)
    seen: Counter = Counter()
    for trace, row, label in iter_labeled_rows(data_dir, labels):
        key = (trace, row["pc_hex"].lower())
        seen[key] += 1
        sample = (make_feature_vector(row), label)
        bucket = samples[key]
        if len(bucket) < per_pc:
            bucket.append(sample)
        else:
            j = rng.randrange(seen[key])
            if j < per_pc:
                bucket[j] = sample
    flat = [sample for bucket in samples.values() for sample in bucket]
    rng.shuffle(flat)
    return flat, seen


def gini(labels: list[int]) -> float:
    if not labels:
        return 0.0
    total = len(labels)
    return 1.0 - sum((count / total) ** 2 for count in Counter(labels).values())


def majority(labels: list[int]) -> int:
    return max(Counter(labels).items(), key=lambda kv: (kv[1], -kv[0]))[0]


def train_tree(rows, feature_ids, rng, depth, max_depth, min_leaf):
    labels = [label for _, label in rows]
    leaf = majority(labels)
    if depth >= max_depth or len(set(labels)) == 1 or len(rows) <= 2 * min_leaf:
        return {"leaf": leaf, "samples": len(rows), "counts": dict(Counter(labels))}
    cur = gini(labels)
    subset = max(1, int(math.sqrt(len(feature_ids))))
    best = None
    for fid in rng.sample(feature_ids, min(subset, len(feature_ids))):
        left = [row for row in rows if not row[0][fid]]
        right = [row for row in rows if row[0][fid]]
        if len(left) < min_leaf or len(right) < min_leaf:
            continue
        weighted = (len(left) * gini([label for _, label in left]) + len(right) * gini([label for _, label in right])) / len(rows)
        gain = cur - weighted
        if best is None or gain > best[0]:
            best = (gain, fid, left, right)
    if best is None or best[0] <= 1e-12:
        return {"leaf": leaf, "samples": len(rows), "counts": dict(Counter(labels))}
    _, fid, left, right = best
    return {
        "feature": fid,
        "default": leaf,
        "samples": len(rows),
        "counts": dict(Counter(labels)),
        "false": train_tree(left, feature_ids, rng, depth + 1, max_depth, min_leaf),
        "true": train_tree(right, feature_ids, rng, depth + 1, max_depth, min_leaf),
    }


def prune_tree(tree):
    if "leaf" in tree:
        return tree
    tree["false"] = prune_tree(tree["false"])
    tree["true"] = prune_tree(tree["true"])
    false_branch, true_branch = tree["false"], tree["true"]
    if "leaf" in false_branch and "leaf" in true_branch and false_branch["leaf"] == true_branch["leaf"]:
        return {"leaf": false_branch["leaf"], "samples": tree["samples"], "counts": tree["counts"]}
    if false_branch == true_branch:
        return false_branch
    return tree


def balanced_bootstrap(samples, rng):
    by_class = defaultdict(list)
    for sample in samples:
        by_class[sample[1]].append(sample)
    target = max(len(bucket) for bucket in by_class.values())
    boot = [rng.choice(bucket) for bucket in by_class.values() for _ in range(target)]
    rng.shuffle(boot)
    return boot


def predict_tree(tree, features: tuple[bool, ...]) -> int:
    while "leaf" not in tree:
        tree = tree["true"] if features[int(tree["feature"])] else tree["false"]
    return int(tree["leaf"])


def predict_forest(model, features: tuple[bool, ...]) -> int:
    votes = Counter(predict_tree(tree, features) for tree in model["trees"])
    return max(votes.items(), key=lambda kv: (kv[1], -kv[0]))[0]


def tree_stats(trees, features: list[FeatureDef]):
    nodes = 0
    max_depth = 0
    used = Counter()

    def walk(tree, depth):
        nonlocal nodes, max_depth
        nodes += 1
        max_depth = max(max_depth, depth)
        if "leaf" not in tree:
            fid = int(tree["feature"])
            used[fid] += 1
            walk(tree["false"], depth + 1)
            walk(tree["true"], depth + 1)

    for tree in trees:
        walk(tree, 0)
    return {
        "nodes": nodes,
        "max_observed_depth": max_depth,
        "used_feature_count": len(used),
        "used_features": {features[fid].name: count for fid, count in used.most_common()},
    }


def evaluate(data_dir: Path, labels: dict[tuple[str, str], str], model):
    pc_counts = defaultdict(Counter)
    overall = Counter()
    correct = total = 0
    feature_conflicts: dict[tuple[bool, ...], Counter[int]] = defaultdict(Counter)
    hash_conflicts: dict[int, Counter[int]] = defaultdict(Counter)
    for trace, row, label in iter_labeled_rows(data_dir, labels):
        fv = make_feature_vector(row)
        h = int(row["graph_hash"], 16)
        pred = predict_forest(model, fv)
        pc_counts[(trace, row["pc_hex"].lower())][pred] += 1
        overall[pred] += 1
        correct += int(pred == label)
        total += 1
        feature_conflicts[fv][label] += 1
        hash_conflicts[h][label] += 1
    pc_matches = 0
    pc_rows = []
    for key, manual in sorted(labels.items()):
        counts = pc_counts[key]
        dominant = counts.most_common(1)[0][0] if counts else CLASS_IDS["UNKNOWN"]
        match = dominant == CLASS_IDS[manual]
        pc_matches += int(match)
        pc_rows.append(
            {
                "trace": key[0],
                "pc": key[1],
                "manual": manual,
                "dominant": CLASS_NAMES[dominant],
                "match": match,
                "total": sum(counts.values()),
                "distribution": {CLASS_NAMES[k]: v for k, v in counts.most_common()},
            }
        )
    return {
        "dynamic_accuracy": correct / total if total else 0.0,
        "dynamic_total": total,
        "pc_matches": pc_matches,
        "pc_total": len(labels),
        "overall_distribution": {CLASS_NAMES[k]: v for k, v in overall.most_common()},
        "conflicting_hashes": sum(1 for counts in hash_conflicts.values() if len(counts) > 1),
        "conflicting_feature_vectors": sum(1 for counts in feature_conflicts.values() if len(counts) > 1),
        "unique_hashes": len(hash_conflicts),
        "unique_feature_vectors": len(feature_conflicts),
        "pc_rows": pc_rows,
    }


def render_tree_cpp(tree, indent="  ") -> str:
    if "leaf" in tree:
        return f"{indent}return {CLASS_NAMES[int(tree['leaf'])]};\n"
    fid = int(tree["feature"])
    out = f"{indent}if (features[{fid}]) {{\n"
    out += render_tree_cpp(tree["true"], indent + "  ")
    out += f"{indent}}} else {{\n"
    out += render_tree_cpp(tree["false"], indent + "  ")
    out += f"{indent}}}\n"
    return out


def generate_cpp(model, features: list[FeatureDef], path: Path):
    lines = [
        "// Generated by train_graph_hash_classifier.py. Do not edit by hand.\n",
        "// Scheme 2: RF over the raw 32-bit ROTL+XOR+Seed Zobrist hash bits.\n",
        "namespace trackmaker_riscv_graph_hash_classifier {\n",
        "enum forest_label : uint8_t { UNKNOWN = 0, SIMPLE = 1, AFFINE = 2, DEP_1 = 3, DEP_DEEP = 4, COMPLEX = 5 };\n",
        f"constexpr std::size_t FEATURE_COUNT = {len(features)};\n",
        "std::array<bool, FEATURE_COUNT> make_features(const register_graph_hash& gh)\n{\n",
        "  std::array<bool, FEATURE_COUNT> features{};\n",
    ]
    for idx, feat in enumerate(features):
        lines.append(f"  features[{idx}] = ({feat.cpp_expr}); // {feat.name}\n")
    lines.append("  return features;\n}\n\n")
    for idx, tree in enumerate(model["trees"]):
        lines.append(f"forest_label tree_{idx}(const std::array<bool, FEATURE_COUNT>& features)\n{{\n")
        lines.append(render_tree_cpp(tree))
        lines.append("}\n\n")
    lines.append("trackmaker_load_class classify(const register_graph_hash& gh)\n{\n")
    lines.append("  const auto features = make_features(gh);\n  std::array<uint8_t, 6> votes{};\n")
    for idx in range(len(model["trees"])):
        lines.append(f"  ++votes[tree_{idx}(features)];\n")
    lines.append("  uint8_t best = SIMPLE;\n")
    lines.append("  for (uint8_t label = SIMPLE; label <= COMPLEX; ++label) if (votes[label] > votes[best]) best = label;\n")
    lines.append("  return static_cast<trackmaker_load_class>(best);\n}\n")
    lines.append("} // namespace trackmaker_riscv_graph_hash_classifier\n")
    path.write_text("".join(lines), encoding="utf-8")


def write_report(path: Path, args, features, samples, seen, stats, evaluation):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as f:
        f.write("# Scheme2 Graph Hash RF Training Report\n\n")
        f.write(f"- classifier: random forest over valid + {HASH_BITS} raw Zobrist hash bits\n")
        f.write("- exact hash table: disabled/removed\n")
        f.write("- hash update: `ROTL(H1,17) ^ ROTL(H2,11) ^ Seed[opcode]`\n")
        f.write(f"- rotation domain: {HASH_BITS} bit (`43 mod {HASH_BITS} = {43 % HASH_BITS}`)\n")
        f.write("- structured count/depth fields: none\n")
        f.write(f"- trees: {args.trees}\n")
        f.write(f"- max_depth: {args.max_depth}\n")
        f.write(f"- min_leaf: {args.min_leaf}\n")
        f.write(f"- per_pc_samples: {args.per_pc_samples}\n")
        f.write(f"- boolean features: {len(features)}\n")
        f.write(f"- pruned tree nodes: {stats['nodes']}\n")
        f.write(f"- observed max depth after pruning: {stats['max_observed_depth']}\n")
        f.write(f"- used features after pruning: {stats['used_feature_count']} ({', '.join(stats['used_features'])})\n")
        f.write(f"- training samples: {len(samples)} capped from {len(seen)} PCs\n")
        f.write(f"- unique hashes on labeled rows: {evaluation['unique_hashes']}\n")
        f.write(f"- conflicting hashes on labeled rows: {evaluation['conflicting_hashes']}\n")
        f.write(f"- unique feature vectors on labeled rows: {evaluation['unique_feature_vectors']}\n")
        f.write(f"- conflicting feature vectors on labeled rows: {evaluation['conflicting_feature_vectors']}\n")
        f.write(f"- dynamic accuracy: {evaluation['dynamic_accuracy']:.6f}\n")
        f.write(f"- dynamic rows: {evaluation['dynamic_total']}\n")
        f.write(f"- PC dominant matches: {evaluation['pc_matches']}/{evaluation['pc_total']}\n")
        f.write(f"- overall distribution: {evaluation['overall_distribution']}\n\n")
        f.write("## Per-PC Results\n\n")
        f.write("| Trace | PC | Manual | Forest dominant | Match | Samples | Distribution |\n")
        f.write("|---|---:|---|---|---:|---:|---|\n")
        for row in evaluation["pc_rows"]:
            dist = " / ".join(f"{k}:{v}" for k, v in row["distribution"].items())
            f.write(f"| {row['trace']} | `{row['pc']}` | {row['manual']} | {row['dominant']} | {int(row['match'])} | {row['total']} | {dist} |\n")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, required=True)
    ap.add_argument("--manual-md", type=Path, required=True)
    ap.add_argument("--model-json", type=Path, required=True)
    ap.add_argument("--cpp-out", type=Path, required=True)
    ap.add_argument("--report-out", type=Path, required=True)
    ap.add_argument("--trees", type=int, default=15)
    ap.add_argument("--max-depth", type=int, default=8)
    ap.add_argument("--min-leaf", type=int, default=16)
    ap.add_argument("--per-pc-samples", type=int, default=10000)
    ap.add_argument("--seed", type=int, default=42)
    args = ap.parse_args()

    labels = parse_manual_labels(args.manual_md)
    features = feature_defs()
    samples, seen = reservoir_by_pc(args.data_dir, labels, args.per_pc_samples, args.seed)
    rng = random.Random(args.seed)
    feature_ids = list(range(len(features)))
    trees = [
        prune_tree(train_tree(balanced_bootstrap(samples, rng), feature_ids, rng, 0, args.max_depth, args.min_leaf))
        for _ in range(args.trees)
    ]
    stats = tree_stats(trees, features)
    model = {
        "format": "trackmaker_riscv_zobrist_hash_rf_v3",
        "class_ids": CLASS_IDS,
        "hash": {
            "width": HASH_BITS,
            "lhs_rotate": 17,
            "rhs_rotate": 11,
            "combine": "ROTL(H1,17)^ROTL(H2,11)^Seed[opcode]",
            "opcode_seeds": ZOBRIST_SEEDS,
        },
        "features": [{"name": f.name, "cpp_expr": f.cpp_expr} for f in features],
        "trees": trees,
        "params": {
            "trees": args.trees,
            "max_depth": args.max_depth,
            "min_leaf": args.min_leaf,
            "per_pc_samples": args.per_pc_samples,
            "seed": args.seed,
        },
        "tree_stats": stats,
    }
    evaluation = evaluate(args.data_dir, labels, model)
    model["evaluation"] = evaluation

    for path in (args.model_json, args.cpp_out, args.report_out):
        path.parent.mkdir(parents=True, exist_ok=True)
    args.model_json.write_text(json.dumps(model, indent=2, sort_keys=True), encoding="utf-8")
    generate_cpp(model, features, args.cpp_out)
    write_report(args.report_out, args, features, samples, seen, stats, evaluation)


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Train a TrackMaker RF from per-register feature fingerprints.

方案一：不把完整 token history 当作模型输入。离线阶段只把已有 CSV 中的
normalized history 投影成统计指纹；生成的 C++ 分类器也只依赖
`register_fingerprint`，方便后续把在线端寄存器状态替换成同样的指纹。
"""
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

TK_NONE, TK_LOAD, TK_MOV, TK_ADD, TK_SHIFT, TK_MUL, TK_LEA, TK_OTHER = range(8)
TOKEN_NAMES = {
    TK_NONE: "NONE",
    TK_LOAD: "LOAD",
    TK_MOV: "MOV",
    TK_ADD: "ADD",
    TK_SHIFT: "SHIFT",
    TK_MUL: "MUL",
    TK_LEA: "LEA",
    TK_OTHER: "OTHER",
}


@dataclass(frozen=True)
class FeatureDef:
    name: str
    cpp_expr: str


def feature_defs() -> list[FeatureDef]:
    return [
        FeatureDef("valid", "fp.valid"),
        FeatureDef("load_derived", "fp.load_derived"),
        FeatureDef("load_count_eq0", "fp.load_count == 0"),
        FeatureDef("load_count_eq1", "fp.load_count == 1"),
        FeatureDef("load_count_ge2", "fp.load_count >= 2"),
        FeatureDef("add_count_eq0", "fp.add_count == 0"),
        FeatureDef("add_count_eq1", "fp.add_count == 1"),
        FeatureDef("add_count_ge2", "fp.add_count >= 2"),
        FeatureDef("shift_count_eq0", "fp.shift_count == 0"),
        FeatureDef("shift_count_ge1", "fp.shift_count >= 1"),
        FeatureDef("mul_count_ge1", "fp.mul_count >= 1"),
        FeatureDef("other_count_ge1", "fp.other_count >= 1"),
        FeatureDef("mov_count_ge1", "fp.mov_count >= 1"),
        FeatureDef("non_none_eq0", "fp.non_none_count == 0"),
        FeatureDef("non_none_le1", "fp.non_none_count <= 1"),
        FeatureDef("non_none_le2", "fp.non_none_count <= 2"),
        FeatureDef("non_none_ge3", "fp.non_none_count >= 3"),
        FeatureDef("non_none_ge4", "fp.non_none_count >= 4"),
        FeatureDef("load_chain_eq0", "fp.load_chain_depth == 0"),
        FeatureDef("load_chain_eq1", "fp.load_chain_depth == 1"),
        FeatureDef("load_chain_ge2", "fp.load_chain_depth >= 2"),
        FeatureDef("last_is_NONE", "fp.last_token == TK_OP_NONE"),
        FeatureDef("last_is_LOAD", "fp.last_token == TK_OP_LOAD"),
        FeatureDef("last_is_ADD", "fp.last_token == TK_OP_ADD || fp.last_token == TK_OP_LEA"),
        FeatureDef("last_is_SHIFT", "fp.last_token == TK_OP_SHIFT"),
        FeatureDef("depth_eq0", "fp.depth == 0"),
        FeatureDef("depth_le2", "fp.depth <= 2"),
        FeatureDef("depth_ge4", "fp.depth >= 4"),
        FeatureDef("complexity_ge3", "fp.complexity >= 3"),
        FeatureDef("complexity_ge5", "fp.complexity >= 5"),
    ]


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
        trace = parts[1].strip("`")
        pc_match = re.search(r"`(0x[0-9a-fA-F]+)`", parts[2])
        if not pc_match:
            continue
        label = parts[5].strip("* ").upper()
        if label in CLASS_IDS:
            rows[(trace, pc_match.group(1).lower())] = label
    return rows


def token_complexity(token: int) -> int:
    if token == TK_NONE:
        return 0
    if token == TK_MOV:
        return 1
    if token in (TK_ADD, TK_LEA, TK_OTHER):
        return 2
    if token == TK_SHIFT:
        return 3
    if token == TK_MUL:
        return 4
    if token == TK_LOAD:
        return 5
    return 2


def row_to_fingerprint(row: dict[str, str]) -> dict[str, int | bool]:
    if "fingerprint_valid" in row:
        load_count = int(row["load_count"])
        has_affine_op = int(row.get("has_affine_op", "0"))
        return {
            "valid": int(row["fingerprint_valid"]) != 0,
            "load_derived": int(row.get("load_derived", str(int(load_count > 0)))) != 0,
            "load_count": load_count,
            "add_count": int(row.get("add_count", str(has_affine_op))),
            "shift_count": int(row.get("shift_count", "0")),
            "mul_count": int(row.get("mul_count", "0")),
            "other_count": int(row.get("other_count", "0")),
            "mov_count": int(row.get("mov_count", "0")),
            "non_none_count": int(row["non_none_count"]),
            "last_token": int(row.get("last_token", "0")),
            "load_chain_depth": int(row.get("load_chain_depth", str(min(2, load_count)))),
            "source_count": int(row.get("source_count", "0")),
            "depth": int(row.get("depth", "0")),
            "complexity": int(row.get("complexity", "0")),
        }

    tokens = [int(row[f"normalized_history_token_{i}"]) for i in range(6)]
    add_count = tokens.count(TK_ADD) + tokens.count(TK_LEA)
    non_none = sum(t != TK_NONE for t in tokens)
    return {
        "valid": int(row["history_valid"]) != 0,
        "load_derived": int(row["load_derived"]) != 0,
        "load_count": tokens.count(TK_LOAD),
        "add_count": add_count,
        "shift_count": tokens.count(TK_SHIFT),
        "mul_count": tokens.count(TK_MUL),
        "other_count": tokens.count(TK_OTHER),
        "mov_count": tokens.count(TK_MOV),
        "non_none_count": non_none,
        "last_token": int(row["last_token"]),
        "load_chain_depth": int(row["load_chain_depth"]),
        "source_count": int(row["source_count"]),
        "depth": int(row["depth"]),
        "complexity": int(row["complexity"]),
    }


def make_feature_vector(row: dict[str, str]) -> tuple[bool, ...]:
    fp = row_to_fingerprint(row)
    return (
        bool(fp["valid"]),
        bool(fp["load_derived"]),
        fp["load_count"] == 0,
        fp["load_count"] == 1,
        fp["load_count"] >= 2,
        fp["add_count"] == 0,
        fp["add_count"] == 1,
        fp["add_count"] >= 2,
        fp["shift_count"] == 0,
        fp["shift_count"] >= 1,
        fp["mul_count"] >= 1,
        fp["other_count"] >= 1,
        fp["mov_count"] >= 1,
        fp["non_none_count"] == 0,
        fp["non_none_count"] <= 1,
        fp["non_none_count"] <= 2,
        fp["non_none_count"] >= 3,
        fp["non_none_count"] >= 4,
        fp["load_chain_depth"] == 0,
        fp["load_chain_depth"] == 1,
        fp["load_chain_depth"] >= 2,
        fp["last_token"] == TK_NONE,
        fp["last_token"] == TK_LOAD,
        fp["last_token"] in (TK_ADD, TK_LEA),
        fp["last_token"] == TK_SHIFT,
        fp["depth"] == 0,
        fp["depth"] <= 2,
        fp["depth"] >= 4,
        fp["complexity"] >= 3,
        fp["complexity"] >= 5,
    )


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
    for trace, row, label in iter_labeled_rows(data_dir, labels):
        pred = predict_forest(model, make_feature_vector(row))
        pc_counts[(trace, row["pc_hex"].lower())][pred] += 1
        overall[pred] += 1
        correct += int(pred == label)
        total += 1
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
        "// Generated by train_feature_fingerprint_forest.py. Do not edit by hand.\n",
        "// Scheme 1: classify from per-register feature fingerprints, not full token history.\n",
        "namespace trackmaker_riscv_feature_fingerprint_forest {\n",
        "enum forest_label : uint8_t { UNKNOWN = 0, SIMPLE = 1, AFFINE = 2, DEP_1 = 3, DEP_DEEP = 4, COMPLEX = 5 };\n",
        f"constexpr std::size_t FEATURE_COUNT = {len(features)};\n\n",
        "struct register_fingerprint {\n",
        "  bool valid = false;\n",
        "  bool load_derived = false;\n",
        "  uint8_t load_count = 0;\n",
        "  uint8_t add_count = 0;\n",
        "  uint8_t shift_count = 0;\n",
        "  uint8_t mul_count = 0;\n",
        "  uint8_t other_count = 0;\n",
        "  uint8_t mov_count = 0;\n",
        "  uint8_t non_none_count = 0;\n",
        "  uint8_t last_token = TK_OP_NONE;\n",
        "  uint8_t load_chain_depth = 0;\n",
        "  uint8_t source_count = 0;\n",
        "  uint8_t depth = 0;\n",
        "  uint8_t complexity = 0;\n",
        "};\n\n",
        "uint8_t saturating_add6(uint8_t lhs, uint8_t rhs)\n{\n",
        "  return static_cast<uint8_t>(std::min<unsigned>(6U, static_cast<unsigned>(lhs) + static_cast<unsigned>(rhs)));\n",
        "}\n\n",
        "bool fingerprint_is_local_affine(const register_fingerprint& fp)\n{\n",
        "  return fp.valid && fp.load_count == 0 && fp.mul_count == 0 && fp.other_count == 0 && (fp.add_count > 0 || fp.shift_count > 0);\n",
        "}\n\n",
        "bool fingerprint_is_invariant_base_load(const register_fingerprint& fp)\n{\n",
        "  return fp.valid && fp.load_count == 1 && fp.non_none_count == 1;\n",
        "}\n\n",
        "register_fingerprint merge_fingerprint(register_fingerprint lhs, register_fingerprint rhs)\n{\n",
        "  if (!lhs.valid) return rhs;\n",
        "  if (!rhs.valid) return lhs;\n",
        "  if (fingerprint_is_local_affine(lhs) && fingerprint_is_invariant_base_load(rhs)) return lhs;\n",
        "  if (fingerprint_is_local_affine(rhs) && fingerprint_is_invariant_base_load(lhs)) return rhs;\n",
        "  register_fingerprint out{};\n",
        "  out.valid = true;\n",
        "  out.load_count = saturating_add6(lhs.load_count, rhs.load_count);\n",
        "  out.add_count = saturating_add6(lhs.add_count, rhs.add_count);\n",
        "  out.shift_count = saturating_add6(lhs.shift_count, rhs.shift_count);\n",
        "  out.mul_count = saturating_add6(lhs.mul_count, rhs.mul_count);\n",
        "  out.other_count = saturating_add6(lhs.other_count, rhs.other_count);\n",
        "  out.mov_count = saturating_add6(lhs.mov_count, rhs.mov_count);\n",
        "  out.non_none_count = saturating_add6(lhs.non_none_count, rhs.non_none_count);\n",
        "  out.load_derived = lhs.load_derived || rhs.load_derived || out.load_count > 0;\n",
        "  out.load_chain_depth = std::max(lhs.load_chain_depth, rhs.load_chain_depth);\n",
        "  out.source_count = saturating_add6(lhs.source_count, rhs.source_count);\n",
        "  out.depth = std::max(lhs.depth, rhs.depth);\n",
        "  out.complexity = std::max(lhs.complexity, rhs.complexity);\n",
        "  out.last_token = lhs.complexity >= rhs.complexity ? lhs.last_token : rhs.last_token;\n",
        "  return out;\n",
        "}\n\n",
        "std::array<bool, FEATURE_COUNT> make_features(const register_fingerprint& fp)\n{\n",
        "  std::array<bool, FEATURE_COUNT> features{};\n",
    ]
    for idx, feat in enumerate(features):
        lines.append(f"  features[{idx}] = ({feat.cpp_expr}); // {feat.name}\n")
    lines.append("  return features;\n}\n\n")
    for idx, tree in enumerate(model["trees"]):
        lines.append(f"forest_label tree_{idx}(const std::array<bool, FEATURE_COUNT>& features)\n{{\n")
        lines.append(render_tree_cpp(tree))
        lines.append("}\n\n")
    lines.append("trackmaker_load_class classify(const register_fingerprint& fp)\n{\n")
    lines.append("  const auto features = make_features(fp);\n  std::array<uint8_t, 6> votes{};\n")
    for idx in range(len(model["trees"])):
        lines.append(f"  ++votes[tree_{idx}(features)];\n")
    lines.append("  uint8_t best = SIMPLE;\n")
    lines.append("  for (uint8_t label = SIMPLE; label <= COMPLEX; ++label) if (votes[label] > votes[best]) best = label;\n")
    lines.append("  return static_cast<trackmaker_load_class>(best);\n}\n")
    lines.append("} // namespace trackmaker_riscv_feature_fingerprint_forest\n")
    path.write_text("".join(lines), encoding="utf-8")


def write_report(path: Path, args, features, samples, seen, stats, evaluation):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as f:
        f.write("# Scheme 1 Feature Fingerprint RF Report\n\n")
        f.write("## Setup\n\n")
        f.write("- model input: per-register statistical fingerprint\n")
        f.write("- excluded state: `history_bits`, `normalized_history_bits`, ordered token positions, positional one-hot columns\n")
        f.write("- merge sketch: affine-vs-invariant exception, otherwise saturating feature union/max metadata\n")
        f.write(f"- trees: {args.trees}\n")
        f.write(f"- max_depth: {args.max_depth}\n")
        f.write(f"- min_leaf: {args.min_leaf}\n")
        f.write(f"- boolean features: {len(features)}\n")
        f.write(f"- pruned tree nodes: {stats['nodes']}\n")
        f.write(f"- observed max depth after pruning: {stats['max_observed_depth']}\n")
        f.write(f"- used features after pruning: {stats['used_feature_count']} ({', '.join(stats['used_features'])})\n")
        f.write(f"- training samples: {len(samples)} capped from {len(seen)} PCs\n")
        f.write(f"- dynamic accuracy on all labeled hotspot rows: {evaluation['dynamic_accuracy']:.6f}\n")
        f.write(f"- dynamic rows: {evaluation['dynamic_total']}\n")
        f.write(f"- PC dominant matches: {evaluation['pc_matches']}/{evaluation['pc_total']}\n")
        f.write(f"- overall distribution: {evaluation['overall_distribution']}\n\n")
        f.write("## Fingerprint Fields\n\n")
        fields = [
            "valid/load_derived",
            "load/add/shift/mul/other/mov/non_none saturated counts",
            "last_token",
            "load_chain_depth",
            "source_count",
            "depth",
            "complexity",
        ]
        for field in fields:
            f.write(f"- {field}\n")
        f.write("\n## Per-PC Results\n\n")
        f.write("| Trace | PC | Manual | Forest dominant | Match | Samples | Distribution |\n")
        f.write("|---|---:|---|---|---:|---:|---|\n")
        for row in evaluation["pc_rows"]:
            dist = " / ".join(f"{name}:{count}" for name, count in row["distribution"].items())
            f.write(
                f"| {row['trace']} | `{row['pc']}` | {row['manual']} | {row['dominant']} | "
                f"{int(row['match'])} | {row['total']} | {dist} |\n"
            )


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, required=True)
    ap.add_argument("--manual-md", type=Path, required=True)
    ap.add_argument("--model-json", type=Path, required=True)
    ap.add_argument("--cpp-out", type=Path, required=True)
    ap.add_argument("--report-out", type=Path, required=True)
    ap.add_argument("--trees", type=int, default=7)
    ap.add_argument("--max-depth", type=int, default=4)
    ap.add_argument("--min-leaf", type=int, default=64)
    ap.add_argument("--per-pc-samples", type=int, default=5000)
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
        "format": "trackmaker_riscv_feature_fingerprint_forest_v1",
        "class_ids": CLASS_IDS,
        "fingerprint_fields": [
            "valid",
            "load_derived",
            "load_count",
            "add_count",
            "shift_count",
            "mul_count",
            "other_count",
            "mov_count",
            "non_none_count",
            "last_token",
            "load_chain_depth",
            "source_count",
            "depth",
            "complexity",
        ],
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

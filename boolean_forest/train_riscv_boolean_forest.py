#!/usr/bin/env python3
"""Train a small static Boolean Forest for RISC-V TrackMaker load classification.

This mirrors the x86 prototype in
`workplace/boolean_forest_workspace/training/train_boolean_forest.py`, but adapts
the feature space to the RISC-V *single-register* load framework:

  * An x86 load can carry base+index (up to 4 address source registers), so the
    x86 trainer derives 25 boolean features *per source* (src0..src3) = 120
    features and must reason about cross-source merges.
  * A RISC-V load `ld rd, imm(rs1)` has exactly one address source register, so
    the merged ("post-merge") TrackMaker history already equals that single
    source's history.  We therefore build features from the single normalized
    history that the live classifier itself consumes -- ~27 boolean features.

Labels come from the RISC-V-native semantic table
`riscv_workspace/experiments/riscv_manual_semantics_47.md` (one class per PC),
broadcast to every dynamic instance of that PC.  Per-instance features predict
the PC's semantic class; we report dynamic (per-instance) accuracy and per-PC
dominant-match, exactly like the x86 prototype.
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
from typing import Any

CLASS_IDS = {"UNKNOWN": 0, "SIMPLE": 1, "AFFINE": 2, "DEP_1": 3, "DEP_DEEP": 4, "COMPLEX": 5}
CLASS_NAMES = {v: k for k, v in CLASS_IDS.items()}

# token ids in normalized_history_token_i (must match ooo_cpu.cc / rv plugin)
TK_NONE, TK_LOAD, TK_MOV, TK_ADD, TK_SHIFT, TK_MUL, TK_LEA, TK_OTHER = range(8)


@dataclass(frozen=True)
class FeatureDef:
    name: str
    cpp_expr: str


def feature_defs() -> list[FeatureDef]:
    return [
        FeatureDef("load_count_eq0", "load_count == 0"),
        FeatureDef("load_count_eq1", "load_count == 1"),
        FeatureDef("load_count_ge2", "load_count >= 2"),
        FeatureDef("add_count_eq0", "add_count == 0"),
        FeatureDef("add_count_eq1", "add_count == 1"),
        FeatureDef("add_count_ge2", "add_count >= 2"),
        FeatureDef("shift_count_eq0", "shift_count == 0"),
        FeatureDef("shift_count_ge1", "shift_count >= 1"),
        FeatureDef("mul_count_ge1", "mul_count >= 1"),
        FeatureDef("other_count_ge1", "other_count >= 1"),
        FeatureDef("mov_count_ge1", "mov_count >= 1"),
        FeatureDef("non_none_eq0", "non_none_count == 0"),
        FeatureDef("non_none_le1", "non_none_count <= 1"),
        FeatureDef("non_none_le2", "non_none_count <= 2"),
        FeatureDef("non_none_ge3", "non_none_count >= 3"),
        FeatureDef("non_none_ge4", "non_none_count >= 4"),
        FeatureDef("load_derived", "load_derived != 0"),
        FeatureDef("load_chain_eq0", "load_chain_depth == 0"),
        FeatureDef("load_chain_eq1", "load_chain_depth == 1"),
        FeatureDef("load_chain_ge2", "load_chain_depth >= 2"),
        FeatureDef("last_is_NONE", "last_token == TK_OP_NONE"),
        FeatureDef("last_is_LOAD", "last_token == TK_OP_LOAD"),
        FeatureDef("last_is_ADD", "last_token == TK_OP_ADD"),
        FeatureDef("last_is_SHIFT", "last_token == TK_OP_SHIFT"),
        FeatureDef("source_count_ge1", "source_count >= 1"),
        FeatureDef("source_count_ge2", "source_count >= 2"),
        FeatureDef("history_valid", "history_valid != 0"),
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
        if label not in CLASS_IDS:
            continue
        rows[(trace, pc_match.group(1).lower())] = label
    return rows


def history_stats(row: dict[str, str]) -> dict[str, int]:
    tokens = [int(row[f"normalized_history_token_{i}"]) for i in range(6)]
    return {
        "load_count": tokens.count(TK_LOAD),
        "mov_count": tokens.count(TK_MOV),
        "add_count": tokens.count(TK_ADD) + tokens.count(TK_LEA),
        "shift_count": tokens.count(TK_SHIFT),
        "mul_count": tokens.count(TK_MUL),
        "other_count": tokens.count(TK_OTHER),
        "non_none_count": sum(t != TK_NONE for t in tokens),
        "load_derived": int(row["load_derived"]),
        "load_chain_depth": int(row["load_chain_depth"]),
        "last_token": int(row["last_token"]),
        "source_count": int(row["source_count"]),
        "history_valid": int(row["history_valid"]),
    }


def make_feature_vector(row: dict[str, str]) -> tuple[bool, ...]:
    s = history_stats(row)
    return (
        s["load_count"] == 0, s["load_count"] == 1, s["load_count"] >= 2,
        s["add_count"] == 0, s["add_count"] == 1, s["add_count"] >= 2,
        s["shift_count"] == 0, s["shift_count"] >= 1,
        s["mul_count"] >= 1, s["other_count"] >= 1, s["mov_count"] >= 1,
        s["non_none_count"] == 0, s["non_none_count"] <= 1, s["non_none_count"] <= 2,
        s["non_none_count"] >= 3, s["non_none_count"] >= 4,
        s["load_derived"] != 0,
        s["load_chain_depth"] == 0, s["load_chain_depth"] == 1, s["load_chain_depth"] >= 2,
        s["last_token"] == TK_NONE, s["last_token"] == TK_LOAD,
        s["last_token"] == TK_ADD, s["last_token"] == TK_SHIFT,
        s["source_count"] >= 1, s["source_count"] >= 2,
        s["history_valid"] != 0,
    )


def iter_labeled_rows(data_dir: Path, labels: dict[tuple[str, str], str]):
    for trace in sorted({t for t, _ in labels}):
        path = data_dir / f"{trace}.csv"
        with path.open(newline="") as f:
            for row in csv.DictReader(f):
                if row["warmup"] != "0":
                    continue
                label = labels.get((trace, row["pc_hex"].lower()))
                if label is None:
                    continue
                yield trace, row, CLASS_IDS[label]


def reservoir_by_pc(data_dir, labels, per_pc, seed):
    rng = random.Random(seed)
    samples: dict[tuple[str, str], list] = defaultdict(list)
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
    flat = [s for bucket in samples.values() for s in bucket]
    rng.shuffle(flat)
    return flat, seen


def gini(labels):
    if not labels:
        return 0.0
    total = len(labels)
    return 1.0 - sum((c / total) ** 2 for c in Counter(labels).values())


def majority(labels):
    return max(Counter(labels).items(), key=lambda kv: (kv[1], -kv[0]))[0]


def train_tree(rows, feature_ids, rng, depth, max_depth, min_leaf):
    labels = [l for _, l in rows]
    leaf = majority(labels)
    if depth >= max_depth or len(set(labels)) == 1 or len(rows) <= 2 * min_leaf:
        return {"leaf": leaf, "samples": len(rows), "counts": dict(Counter(labels))}
    cur = gini(labels)
    subset = max(1, int(math.sqrt(len(feature_ids))))
    best = None
    for fid in rng.sample(feature_ids, min(subset, len(feature_ids))):
        left = [r for r in rows if not r[0][fid]]
        right = [r for r in rows if r[0][fid]]
        if len(left) < min_leaf or len(right) < min_leaf:
            continue
        w = (len(left) * gini([l for _, l in left]) + len(right) * gini([l for _, l in right])) / len(rows)
        gain = cur - w
        if best is None or gain > best[0]:
            best = (gain, fid, left, right)
    if best is None or best[0] <= 1e-12:
        return {"leaf": leaf, "samples": len(rows), "counts": dict(Counter(labels))}
    _, fid, left, right = best
    return {
        "feature": fid, "default": leaf, "samples": len(rows), "counts": dict(Counter(labels)),
        "false": train_tree(left, feature_ids, rng, depth + 1, max_depth, min_leaf),
        "true": train_tree(right, feature_ids, rng, depth + 1, max_depth, min_leaf),
    }


def prune_tree(tree):
    if "leaf" in tree:
        return tree
    tree["false"] = prune_tree(tree["false"])
    tree["true"] = prune_tree(tree["true"])
    f, t = tree["false"], tree["true"]
    if "leaf" in f and "leaf" in t and f["leaf"] == t["leaf"]:
        return {"leaf": f["leaf"], "samples": tree["samples"], "counts": tree["counts"]}
    if f == t:
        return f
    return tree


def balanced_bootstrap(samples, rng):
    by_class = defaultdict(list)
    for s in samples:
        by_class[s[1]].append(s)
    target = max(len(v) for v in by_class.values())
    boot = [rng.choice(b) for b in by_class.values() for _ in range(target)]
    rng.shuffle(boot)
    return boot


def predict_tree(tree, feats):
    while "leaf" not in tree:
        tree = tree["true"] if feats[tree["feature"]] else tree["false"]
    return int(tree["leaf"])


def predict_forest(model, feats):
    votes = Counter(predict_tree(t, feats) for t in model["trees"])
    return max(votes.items(), key=lambda kv: (kv[1], -kv[0]))[0]


def tree_stats(trees, features):
    nodes = 0
    max_depth = 0
    used = Counter()

    def walk(tree, d):
        nonlocal nodes, max_depth
        nodes += 1
        max_depth = max(max_depth, d)
        if "leaf" not in tree:
            used[int(tree["feature"])] += 1
            walk(tree["false"], d + 1)
            walk(tree["true"], d + 1)

    for t in trees:
        walk(t, 0)
    return {"nodes": nodes, "max_observed_depth": max_depth, "used_feature_count": len(used),
            "used_features": {features[fid].name: c for fid, c in used.most_common()}}


def evaluate(data_dir, labels, model):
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
        dom = counts.most_common(1)[0][0] if counts else CLASS_IDS["UNKNOWN"]
        match = dom == CLASS_IDS[manual]
        pc_matches += int(match)
        pc_rows.append({"trace": key[0], "pc": key[1], "manual": manual,
                        "dominant": CLASS_NAMES[dom], "match": match,
                        "total": sum(counts.values()),
                        "distribution": {CLASS_NAMES[k]: v for k, v in counts.most_common()}})
    return {"dynamic_accuracy": correct / total if total else 0.0, "dynamic_total": total,
            "pc_matches": pc_matches, "pc_total": len(labels),
            "overall_distribution": {CLASS_NAMES[k]: v for k, v in overall.most_common()},
            "pc_rows": pc_rows}


def render_tree_cpp(tree, indent="  "):
    if "leaf" in tree:
        return f"{indent}return {CLASS_NAMES[int(tree['leaf'])]};\n"
    fid = int(tree["feature"])
    out = f"{indent}if (features[{fid}]) {{\n"
    out += render_tree_cpp(tree["true"], indent + "  ")
    out += f"{indent}}} else {{\n"
    out += render_tree_cpp(tree["false"], indent + "  ")
    out += f"{indent}}}\n"
    return out


def generate_cpp(model, features, path):
    L = ["// Generated by train_riscv_boolean_forest.py. Do not edit by hand.\n",
         "// Single-register RISC-V load: features come from the one merged TrackMaker history.\n",
         "namespace trackmaker_riscv_boolean_forest {\n",
         "enum forest_label : uint8_t { UNKNOWN = 0, SIMPLE = 1, AFFINE = 2, DEP_1 = 3, DEP_DEEP = 4, COMPLEX = 5 };\n",
         f"constexpr std::size_t FEATURE_COUNT = {len(features)};\n\n",
         "std::array<bool, FEATURE_COUNT> make_features(const register_history& h)\n{\n",
         "  const uint32_t nh = compress_consecutive_add_like(h.history_bits);\n",
         "  const int load_count = history_count_token(nh, TK_OP_LOAD);\n",
         "  const int add_count = history_count_token(nh, TK_OP_ADD) + history_count_token(nh, TK_OP_LEA);\n",
         "  const int shift_count = history_count_token(nh, TK_OP_SHIFT);\n",
         "  const int mul_count = history_count_token(nh, TK_OP_MUL);\n",
         "  const int other_count = history_count_token(nh, TK_OP_OTHER);\n",
         "  const int mov_count = history_count_token(nh, TK_OP_MOV);\n",
         "  const int non_none_count = history_count_non_none(nh);\n",
         "  const int load_derived = h.load_derived ? 1 : 0;\n",
         "  const int load_chain_depth = h.load_chain_depth;\n",
         "  const int last_token = h.last_token;\n",
         "  const int source_count = h.source_count;\n",
         "  const int history_valid = h.valid ? 1 : 0;\n",
         "  std::array<bool, FEATURE_COUNT> features{};\n"]
    for idx, feat in enumerate(features):
        L.append(f"  features[{idx}] = ({feat.cpp_expr}); // {feat.name}\n")
    L.append("  return features;\n}\n\n")
    for idx, tree in enumerate(model["trees"]):
        L.append(f"forest_label tree_{idx}(const std::array<bool, FEATURE_COUNT>& features)\n{{\n")
        L.append(render_tree_cpp(tree))
        L.append("}\n\n")
    L.append("trackmaker_load_class classify(const register_history& h)\n{\n")
    L.append("  const auto features = make_features(h);\n  std::array<uint8_t, 6> votes{};\n")
    for idx in range(len(model["trees"])):
        L.append(f"  ++votes[tree_{idx}(features)];\n")
    L.append("  uint8_t best = SIMPLE;\n  for (uint8_t l = SIMPLE; l <= COMPLEX; ++l) if (votes[l] > votes[best]) best = l;\n")
    L.append("  return static_cast<trackmaker_load_class>(best);\n}\n")
    L.append("} // namespace trackmaker_riscv_boolean_forest\n")
    path.write_text("".join(L), encoding="utf-8")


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
    trees = [prune_tree(train_tree(balanced_bootstrap(samples, rng), feature_ids, rng, 0, args.max_depth, args.min_leaf))
             for _ in range(args.trees)]
    stats = tree_stats(trees, features)
    model = {"format": "trackmaker_riscv_boolean_forest_v1", "class_ids": CLASS_IDS, "trees": trees,
             "features": [{"name": f.name, "cpp_expr": f.cpp_expr} for f in features],
             "params": {"trees": args.trees, "max_depth": args.max_depth, "min_leaf": args.min_leaf,
                        "per_pc_samples": args.per_pc_samples, "seed": args.seed},
             "tree_stats": stats}
    evaluation = evaluate(args.data_dir, labels, model)
    model["evaluation"] = evaluation

    for p in (args.model_json, args.cpp_out, args.report_out):
        p.parent.mkdir(parents=True, exist_ok=True)
    args.model_json.write_text(json.dumps(model, indent=2, sort_keys=True), encoding="utf-8")
    generate_cpp(model, features, args.cpp_out)

    with args.report_out.open("w", encoding="utf-8") as f:
        f.write("# RISC-V Boolean Forest Training Report\n\n")
        f.write("- input mode: single merged TrackMaker history (RISC-V single-register load -> one address source)\n")
        f.write(f"- trees: {args.trees}\n- max_depth: {args.max_depth}\n- min_leaf: {args.min_leaf}\n")
        f.write(f"- boolean features: {len(features)}\n- pruned tree nodes: {stats['nodes']}\n")
        f.write(f"- observed max depth after pruning: {stats['max_observed_depth']}\n")
        f.write(f"- used features after pruning: {stats['used_feature_count']} ({', '.join(stats['used_features'])})\n")
        f.write(f"- training samples: {len(samples)} capped from {len(seen)} PCs\n")
        f.write(f"- dynamic accuracy on all labeled hotspot rows: {evaluation['dynamic_accuracy']:.6f}\n")
        f.write(f"- PC dominant matches: {evaluation['pc_matches']}/{evaluation['pc_total']}\n")
        f.write(f"- overall distribution: {evaluation['overall_distribution']}\n\n")
        f.write("## Per-PC Results\n\n")
        f.write("| Trace | PC | Manual | Forest dominant | Match | Samples | Distribution |\n")
        f.write("|---|---:|---|---|---:|---:|---|\n")
        for r in evaluation["pc_rows"]:
            dist = " / ".join(f"{k}:{v}" for k, v in r["distribution"].items())
            f.write(f"| {r['trace']} | `{r['pc']}` | {r['manual']} | {r['dominant']} | {int(r['match'])} | {r['total']} | {dist} |\n")


if __name__ == "__main__":
    main()

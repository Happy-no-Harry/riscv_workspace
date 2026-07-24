#!/usr/bin/env python3
"""Search compact feature subsets and Boolean forests for scheme 1."""
from __future__ import annotations

import argparse
import importlib.util
import json
import random
import sys
from collections import Counter, defaultdict
from pathlib import Path


HERE = Path(__file__).resolve().parent
TRAINER_PATH = HERE / "train_feature_fingerprint_forest.py"
SPEC = importlib.util.spec_from_file_location("feature_fp_trainer", TRAINER_PATH)
trainer = importlib.util.module_from_spec(SPEC)
assert SPEC.loader is not None
sys.modules[SPEC.name] = trainer
SPEC.loader.exec_module(trainer)


def train_tree_exhaustive(rows, feature_ids, depth, max_depth, min_leaf):
    labels = [label for _, label in rows]
    leaf = trainer.majority(labels)
    if depth >= max_depth or len(set(labels)) == 1 or len(rows) <= 2 * min_leaf:
        return {"leaf": leaf, "samples": len(rows), "counts": dict(Counter(labels))}
    current_gini = trainer.gini(labels)
    best = None
    for feature_id in feature_ids:
        false_rows = [row for row in rows if not row[0][feature_id]]
        true_rows = [row for row in rows if row[0][feature_id]]
        if len(false_rows) < min_leaf or len(true_rows) < min_leaf:
            continue
        weighted = (
            len(false_rows) * trainer.gini([label for _, label in false_rows])
            + len(true_rows) * trainer.gini([label for _, label in true_rows])
        ) / len(rows)
        gain = current_gini - weighted
        candidate = (gain, -feature_id, feature_id, false_rows, true_rows)
        if best is None or candidate[:2] > best[:2]:
            best = candidate
    if best is None or best[0] <= 1e-12:
        return {"leaf": leaf, "samples": len(rows), "counts": dict(Counter(labels))}
    _, _, feature_id, false_rows, true_rows = best
    return {
        "feature": feature_id,
        "default": leaf,
        "samples": len(rows),
        "counts": dict(Counter(labels)),
        "false": train_tree_exhaustive(false_rows, feature_ids, depth + 1, max_depth, min_leaf),
        "true": train_tree_exhaustive(true_rows, feature_ids, depth + 1, max_depth, min_leaf),
    }


def aggregate_rows(data_dir, labels):
    pc_features = defaultdict(Counter)
    for trace, row, label in trainer.iter_labeled_rows(data_dir, labels):
        key = (trace, row["pc_hex"].lower())
        pc_features[key][(trainer.make_feature_vector(row), label)] += 1
    return pc_features


def evaluate_aggregated(model, labels, pc_features):
    correct = total = matches = 0
    pc_rows = []
    for key, manual in sorted(labels.items()):
        predictions = Counter()
        for (features, label), count in pc_features[key].items():
            prediction = trainer.predict_forest(model, features)
            predictions[prediction] += count
            correct += count * int(prediction == label)
            total += count
        dominant = predictions.most_common(1)[0][0]
        match = dominant == trainer.CLASS_IDS[manual]
        matches += int(match)
        pc_rows.append({
            "trace": key[0], "pc": key[1], "manual": manual,
            "dominant": trainer.CLASS_NAMES[dominant], "match": match,
            "distribution": {trainer.CLASS_NAMES[k]: v for k, v in predictions.most_common()},
        })
    return {"pc_matches": matches, "pc_total": len(labels),
            "dynamic_accuracy": correct / total, "dynamic_total": total, "pc_rows": pc_rows}


def train_model(samples, feature_ids, trees, max_depth, min_leaf, seed):
    rng = random.Random(seed)
    forest = []
    for _ in range(trees):
        rows = samples if trees == 1 else trainer.balanced_bootstrap(samples, rng)
        tree = train_tree_exhaustive(rows, feature_ids, 0, max_depth, min_leaf)
        forest.append(trainer.prune_tree(tree))
    return {"trees": forest}


def candidate_key(candidate):
    valid_penalty = 0 if candidate["evaluation"]["pc_matches"] == candidate["evaluation"]["pc_total"] else 1
    return (valid_penalty, candidate["stats"]["nodes"], len(candidate["feature_ids"]),
            -candidate["evaluation"]["dynamic_accuracy"])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--data-dir", type=Path, required=True)
    parser.add_argument("--manual-md", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--per-pc-samples", type=int, default=1000)
    parser.add_argument("--seed", type=int, default=42)
    args = parser.parse_args()

    labels = trainer.parse_manual_labels(args.manual_md)
    features = trainer.feature_defs()
    samples, _ = trainer.reservoir_by_pc(args.data_dir, labels, args.per_pc_samples, args.seed)
    pc_features = aggregate_rows(args.data_dir, labels)
    experiments = []

    for trees in (1, 3):
        for max_depth in (2, 3, 4, 5, 6):
            for min_leaf in (64,):
                feature_ids = list(range(len(features)))
                model = train_model(samples, feature_ids, trees, max_depth, min_leaf, args.seed)
                stats = trainer.tree_stats(model["trees"], features)
                evaluation = evaluate_aggregated(model, labels, pc_features)
                experiments.append({"trees": trees, "max_depth": max_depth, "min_leaf": min_leaf,
                                    "feature_ids": feature_ids, "model": model,
                                    "stats": stats, "evaluation": evaluation})

    valid = [candidate for candidate in experiments if candidate["evaluation"]["pc_matches"] == len(labels)]
    if not valid:
        raise SystemExit("No searched forest reached full PC accuracy")
    best = min(valid, key=candidate_key)

    used_names = set(best["stats"]["used_features"])
    used_ids = [index for index, feature in enumerate(features) if feature.name in used_names]
    compact_model = train_model(samples, used_ids, best["trees"], best["max_depth"], best["min_leaf"], args.seed)
    compact_stats = trainer.tree_stats(compact_model["trees"], features)
    compact_evaluation = evaluate_aggregated(compact_model, labels, pc_features)
    if compact_evaluation["pc_matches"] == len(labels):
        best = {**best, "feature_ids": used_ids, "model": compact_model,
                "stats": compact_stats, "evaluation": compact_evaluation}

    changed = True
    while changed:
        changed = False
        removals = []
        for feature_id in best["feature_ids"]:
            feature_ids = [fid for fid in best["feature_ids"] if fid != feature_id]
            model = train_model(samples, feature_ids, best["trees"], best["max_depth"], best["min_leaf"], args.seed)
            stats = trainer.tree_stats(model["trees"], features)
            evaluation = evaluate_aggregated(model, labels, pc_features)
            if evaluation["pc_matches"] == len(labels):
                removals.append({**best, "feature_ids": feature_ids, "model": model,
                                 "stats": stats, "evaluation": evaluation})
        if removals:
            reduced = min(removals, key=candidate_key)
            if candidate_key(reduced) <= candidate_key(best):
                best = reduced
                changed = True

    result = {
        "configuration": {key: best[key] for key in ("trees", "max_depth", "min_leaf")},
        "feature_ids": best["feature_ids"],
        "feature_names": [features[fid].name for fid in best["feature_ids"]],
        "stats": best["stats"],
        "evaluation": best["evaluation"],
        "model": best["model"],
        "searched_configurations": len(experiments),
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2, sort_keys=True), encoding="utf-8")
    print(json.dumps({key: result[key] for key in ("configuration", "feature_names", "stats")}, indent=2))
    print(f"PC accuracy: {best['evaluation']['pc_matches']}/{len(labels)}")
    print(f"Dynamic accuracy: {best['evaluation']['dynamic_accuracy']:.6f}")


if __name__ == "__main__":
    main()

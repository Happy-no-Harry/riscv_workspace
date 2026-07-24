#!/usr/bin/env python3
"""Estimate RF RTL resources using loadable_boolean_forest_method.html."""
from __future__ import annotations

import argparse
import json
import math
from pathlib import Path


def ceil_log2(value: int) -> int:
    return 0 if value <= 1 else math.ceil(math.log2(value))


def forest_stats(trees):
    nodes = leaves = 0
    depths = []
    per_tree = []

    def walk(tree, depth):
        nonlocal nodes, leaves
        nodes += 1
        if "leaf" in tree:
            leaves += 1
            depths.append(depth)
            return
        walk(tree["false"], depth + 1)
        walk(tree["true"], depth + 1)

    for tree in trees:
        before_nodes, before_leaves = nodes, leaves
        walk(tree, 0)
        per_tree.append({"nodes": nodes - before_nodes, "rules": leaves - before_leaves})
    return {
        "nodes": nodes,
        "rules": leaves,
        "max_path_predicates": max(depths),
        "average_path_predicates": sum(depths) / len(depths),
        "per_tree": per_tree,
    }


def resource_row(name, feature_count, tree_count, stats, register_state_bits, seed_bits=0):
    tree_id_bits = ceil_log2(tree_count)
    class_bits = 3  # Direct TrackMaker enum/class ID; HTML's 1-bit vote is extended.
    base_entry_bits = 1 + tree_id_bits + class_bits + feature_count + feature_count
    calibrated_entry_bits = base_entry_bits + 3
    rules = stats["rules"]
    base_table_bits = rules * base_entry_bits
    calibrated_table_bits = rules * calibrated_entry_bits
    shared_state_bits = register_state_bits + seed_bits
    return {
        "name": name,
        "feature_count": feature_count,
        "tree_count": tree_count,
        "tree_id_bits": tree_id_bits,
        "class_bits": class_bits,
        **stats,
        "entry_bits_without_counter": base_entry_bits,
        "entry_bits_with_3bit_counter": calibrated_entry_bits,
        "rule_table_bits_without_counter": base_table_bits,
        "rule_table_bits_with_3bit_counter": calibrated_table_bits,
        "rule_table_kib_without_counter": base_table_bits / 8192,
        "rule_table_kib_with_3bit_counter": calibrated_table_bits / 8192,
        "double_buffer_rule_kib_without_counter": 2 * base_table_bits / 8192,
        "double_buffer_rule_kib_with_3bit_counter": 2 * calibrated_table_bits / 8192,
        "register_state_bits": register_state_bits,
        "seed_bits": seed_bits,
        "total_counted_bits_without_counter": shared_state_bits + base_table_bits,
        "total_counted_kib_without_counter": (shared_state_bits + base_table_bits) / 8192,
        "total_counted_kib_with_3bit_counter": (shared_state_bits + calibrated_table_bits) / 8192,
        "total_counted_kib_double_buffer_without_counter": (shared_state_bits + 2 * base_table_bits) / 8192,
        "total_counted_kib_double_buffer_with_3bit_counter": (shared_state_bits + 2 * calibrated_table_bits) / 8192,
        "fully_parallel_matcher_xor_bits": rules * feature_count,
        "fully_parallel_matcher_and_bits": rules * feature_count,
        "fully_parallel_zero_compares": rules,
        "fully_parallel_reduction_or_2input_equiv": rules * max(0, feature_count - 1),
        "banked_cycles": {str(lanes): math.ceil(rules / lanes) for lanes in (32, 64, 128, 256)},
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--scheme2-model", type=Path, required=True)
    ap.add_argument("--json-out", type=Path, required=True)
    ap.add_argument("--md-out", type=Path, required=True)
    args = ap.parse_args()

    model = json.loads(args.scheme2_model.read_text(encoding="utf-8"))
    scheme2_stats = forest_stats(model["trees"])
    # Scheme 1's source tree has four paths with 1/2/3/3 predicates:
    # !valid; valid&load_eq0; valid&!load_eq0&load_eq1; remaining deep case.
    scheme1_stats = {
        "nodes": 7,
        "rules": 4,
        "max_path_predicates": 3,
        "average_path_predicates": 2.25,
        "per_tree": [{"nodes": 7, "rules": 4}],
    }
    rows = [
        resource_row("scheme1_minimal_fingerprint", 3, 1, scheme1_stats, register_state_bits=2560),
        resource_row("scheme2_3tree_hash_rf", len(model["features"]), len(model["trees"]), scheme2_stats,
                     register_state_bits=8448, seed_bits=256),
    ]
    payload = {
        "method": "loadable_boolean_forest mask/value leaf-rule table",
        "multiclass_extension": "3-bit class_id replaces the HTML method's 1-bit vote",
        "rows": rows,
    }
    args.json_out.parent.mkdir(parents=True, exist_ok=True)
    args.md_out.parent.mkdir(parents=True, exist_ok=True)
    args.json_out.write_text(json.dumps(payload, indent=2, sort_keys=True), encoding="utf-8")
    with args.md_out.open("w", encoding="utf-8") as f:
        f.write("# Loadable Boolean Forest RTL Resource Estimate\n\n")
        f.write("Method: each leaf path is one `{valid, tree_id, class_id, mask, value, counter}` rule.\n")
        f.write("The binary vote field is extended to the existing 3-bit TrackMaker class ID.\n\n")
        f.write("| Item | Scheme 1 | Scheme 2 RF |\n|---|---:|---:|\n")
        a, b = rows
        metrics = [
            ("Features", "feature_count"), ("Trees", "tree_count"), ("Nodes", "nodes"),
            ("Leaf rules", "rules"), ("Max care bits/rule", "max_path_predicates"),
            ("Average care bits/rule", "average_path_predicates"),
            ("Entry bits, no counter", "entry_bits_without_counter"),
            ("Rule table KiB, no counter", "rule_table_kib_without_counter"),
            ("Rule table KiB, +3b counter", "rule_table_kib_with_3bit_counter"),
            ("Total counted KiB, no counter", "total_counted_kib_without_counter"),
            ("Total counted KiB, double buffer +3b counter", "total_counted_kib_double_buffer_with_3bit_counter"),
            ("Full-parallel XOR bits", "fully_parallel_matcher_xor_bits"),
            ("Full-parallel AND bits", "fully_parallel_matcher_and_bits"),
            ("Zero compares", "fully_parallel_zero_compares"),
        ]
        for label, key in metrics:
            av, bv = a[key], b[key]
            if isinstance(av, float):
                f.write(f"| {label} | {av:.4f} | {bv:.4f} |\n")
            else:
                f.write(f"| {label} | {av:,} | {bv:,} |\n")
        f.write("\n## Scheme 2 banked matcher latency\n\n")
        f.write("| Parallel rule lanes | Minimum scan cycles |\n|---:|---:|\n")
        for lanes, cycles in b["banked_cycles"].items():
            f.write(f"| {lanes} | {cycles} |\n")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Run all anchored RISC-V traces through the scheme2 graph-hash ChampSim."""
from __future__ import annotations

import argparse
import csv
import json
import re
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
WORKSPACE = ROOT / "experiments" / "scheme2_graph_hash_workspace"
CHAMPSIM = WORKSPACE / "ChampSim_riscv_graph_hash" / "bin" / "champsim"
TRACE_DIR = ROOT / "experiments" / "traces"
MANUAL_MD = ROOT / "experiments" / "riscv_manual_semantics_47.md"
DATASET_DIR = WORKSPACE / "results" / "graph_hash_datasets"
OUT_DIR = WORKSPACE / "results" / "graph_hash_outs"
SUMMARY_JSON = WORKSPACE / "results" / "graph_hash_full_trace_summary.json"
SUMMARY_MD = WORKSPACE / "results" / "graph_hash_full_trace_summary.md"

sys.path.insert(0, str(ROOT / "tools"))
import run_riscv_classification as chain  # noqa: E402


def repository_path(path: Path) -> str:
    """Return a portable path for persisted reports."""
    return str(path.relative_to(ROOT))


def portable_command(cmd: list[str]) -> list[str]:
    prefix = f"{ROOT}/"
    return [arg.removeprefix(prefix) for arg in cmd]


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
        if pc_match:
            rows[(parts[1].strip("`"), pc_match.group(1).lower())] = parts[5].strip("* ").upper()
    return rows


def run_one(workload: chain.Workload) -> dict:
    trace = TRACE_DIR / f"{workload.trace}.champsim"
    optrace = TRACE_DIR / f"{workload.trace}.optrace"
    dataset = DATASET_DIR / f"{workload.trace}.csv"
    out = OUT_DIR / f"{workload.trace}.out"
    cmd = [
        str(CHAMPSIM),
        "--hide-heartbeat",
        "-w",
        str(workload.warmup),
        "-i",
        str(workload.simulate),
        "--trackmaker-dataset",
        str(dataset),
        "--op-traces",
        str(optrace),
        str(trace),
    ]
    with out.open("w", encoding="utf-8") as f:
        subprocess.run(cmd, cwd=ROOT, stdout=f, stderr=subprocess.STDOUT, check=True)
    return {"trace": workload.trace, "dataset": repository_path(dataset), "stdout": repository_path(out), "cmd": portable_command(cmd)}


def summarize(datasets: list[Path], labels: dict[tuple[str, str], str]) -> dict:
    pc_counts: dict[tuple[str, str], Counter[str]] = defaultdict(Counter)
    overall = Counter()
    correct = total = 0
    rows_by_trace = {}
    unique_hashes = set()
    for path in datasets:
        trace = path.stem
        row_count = 0
        with path.open(newline="") as f:
            for row in csv.DictReader(f):
                if row.get("warmup") != "0":
                    continue
                row_count += 1
                unique_hashes.add(row["graph_hash"])
                pc = row["pc_hex"].lower()
                pred = row["label_name"]
                overall[pred] += 1
                key = (trace, pc)
                pc_counts[key][pred] += 1
                manual = labels.get(key)
                if manual is not None:
                    correct += int(pred == manual)
                    total += 1
        rows_by_trace[trace] = row_count

    pc_rows = []
    matches = 0
    for key, manual in sorted(labels.items()):
        counts = pc_counts.get(key, Counter())
        dominant = counts.most_common(1)[0][0] if counts else "MISSING"
        match = dominant == manual
        matches += int(match)
        pc_rows.append(
            {
                "trace": key[0],
                "pc": key[1],
                "manual": manual,
                "dominant": dominant,
                "match": match,
                "total": sum(counts.values()),
                "distribution": dict(counts.most_common()),
            }
        )
    return {
        "dynamic_accuracy_on_labeled_rows": correct / total if total else 0.0,
        "dynamic_labeled_rows": total,
        "pc_matches": matches,
        "pc_total": len(labels),
        "unique_hashes": len(unique_hashes),
        "overall_distribution": dict(overall.most_common()),
        "rows_by_trace": rows_by_trace,
        "pc_rows": pc_rows,
    }


def write_markdown(summary: dict, runs: list[dict]) -> None:
    with SUMMARY_MD.open("w", encoding="utf-8") as f:
        f.write("# Scheme2 Graph Hash Full Trace Rerun\n\n")
        f.write(f"- ChampSim: `{repository_path(CHAMPSIM)}`\n")
        f.write(f"- datasets: `{repository_path(DATASET_DIR)}`\n")
        f.write(f"- dynamic accuracy on labeled rows: {summary['dynamic_accuracy_on_labeled_rows']:.6f}\n")
        f.write(f"- labeled dynamic rows: {summary['dynamic_labeled_rows']}\n")
        f.write(f"- PC dominant matches: {summary['pc_matches']}/{summary['pc_total']}\n")
        f.write(f"- unique graph hashes: {summary['unique_hashes']}\n")
        f.write(f"- overall distribution: {summary['overall_distribution']}\n\n")
        f.write("## Runs\n\n| Trace | Dataset | Stdout |\n|---|---|---|\n")
        for run in runs:
            f.write(f"| `{run['trace']}` | `{run['dataset']}` | `{run['stdout']}` |\n")
        f.write("\n## Per-PC Results\n\n")
        f.write("| Trace | PC | Manual | Dominant | Match | Samples | Distribution |\n")
        f.write("|---|---:|---|---|---:|---:|---|\n")
        for row in summary["pc_rows"]:
            dist = " / ".join(f"{label}:{count}" for label, count in row["distribution"].items())
            f.write(
                f"| {row['trace']} | `{row['pc']}` | {row['manual']} | {row['dominant']} | "
                f"{int(row['match'])} | {row['total']} | {dist} |\n"
            )


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", nargs="*")
    ap.add_argument("--skip-run", action="store_true")
    args = ap.parse_args()
    DATASET_DIR.mkdir(parents=True, exist_ok=True)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    selected = [w for w in chain.WORKLOADS if not args.only or w.trace in set(args.only)]
    runs = []
    if not args.skip_run:
        for workload in selected:
            print(f"==> {workload.trace}", flush=True)
            runs.append(run_one(workload))
    else:
        runs = [
            {
                "trace": w.trace,
                "dataset": repository_path(DATASET_DIR / f"{w.trace}.csv"),
                "stdout": repository_path(OUT_DIR / f"{w.trace}.out"),
                "cmd": [],
            }
            for w in selected
        ]
    summary = summarize([DATASET_DIR / f"{w.trace}.csv" for w in selected], parse_manual_labels(MANUAL_MD))
    SUMMARY_JSON.write_text(json.dumps({"runs": runs, "summary": summary}, indent=2, sort_keys=True), encoding="utf-8")
    write_markdown(summary, runs)
    print(f"summary: {SUMMARY_MD}")


if __name__ == "__main__":
    main()

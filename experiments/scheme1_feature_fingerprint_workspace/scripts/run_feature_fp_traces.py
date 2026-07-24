#!/usr/bin/env python3
"""Run all anchored RISC-V traces through the feature-fingerprint ChampSim."""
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
WORKSPACE = ROOT / "experiments" / "scheme1_feature_fingerprint_workspace"
CHAMPSIM = WORKSPACE / "ChampSim_riscv_feature_fp" / "bin" / "champsim"
TRACE_DIR = ROOT / "experiments" / "traces"
MANUAL_MD = ROOT / "experiments" / "riscv_manual_semantics_47.md"
DATASET_DIR = WORKSPACE / "results" / "full_trace_datasets"
OUT_DIR = WORKSPACE / "results" / "full_trace_outs"
SUMMARY_JSON = WORKSPACE / "results" / "full_trace_summary.json"
SUMMARY_MD = WORKSPACE / "results" / "full_trace_summary.md"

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
        trace = parts[1].strip("`")
        pc_match = re.search(r"`(0x[0-9a-fA-F]+)`", parts[2])
        label = parts[5].strip("* ").upper() if len(parts) > 5 else ""
        if pc_match and label:
            rows[(trace, pc_match.group(1).lower())] = label
    return rows


def run_one(workload: chain.Workload) -> dict:
    trace = TRACE_DIR / f"{workload.trace}.champsim"
    optrace = TRACE_DIR / f"{workload.trace}.optrace"
    dataset = DATASET_DIR / f"{workload.trace}.csv"
    out = OUT_DIR / f"{workload.trace}.out"
    if not trace.exists() or not optrace.exists():
        raise FileNotFoundError(f"missing trace/optrace for {workload.trace}")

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
    for path in datasets:
        trace = path.stem
        row_count = 0
        with path.open(newline="") as f:
            for row in csv.DictReader(f):
                if row.get("warmup") != "0":
                    continue
                row_count += 1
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
    missing = []
    for key, manual in sorted(labels.items()):
        counts = pc_counts.get(key, Counter())
        if not counts:
            missing.append({"trace": key[0], "pc": key[1], "manual": manual})
            dominant = "MISSING"
            match = False
        else:
            dominant = counts.most_common(1)[0][0]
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
        "missing": missing,
        "overall_distribution": dict(overall.most_common()),
        "rows_by_trace": rows_by_trace,
        "pc_rows": pc_rows,
    }


def write_markdown(summary: dict, runs: list[dict]) -> None:
    with SUMMARY_MD.open("w", encoding="utf-8") as f:
        f.write("# Feature Fingerprint Full Trace Rerun\n\n")
        f.write(f"- ChampSim: `{repository_path(CHAMPSIM)}`\n")
        f.write(f"- datasets: `{repository_path(DATASET_DIR)}`\n")
        f.write(f"- dynamic accuracy on labeled rows: {summary['dynamic_accuracy_on_labeled_rows']:.6f}\n")
        f.write(f"- labeled dynamic rows: {summary['dynamic_labeled_rows']}\n")
        f.write(f"- PC dominant matches: {summary['pc_matches']}/{summary['pc_total']}\n")
        f.write(f"- overall distribution: {summary['overall_distribution']}\n\n")
        f.write("## Runs\n\n")
        f.write("| Trace | Dataset | Stdout |\n")
        f.write("|---|---|---|\n")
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
    ap.add_argument("--only", nargs="*", help="Optional trace-name subset")
    ap.add_argument("--skip-run", action="store_true", help="Only summarize existing datasets")
    args = ap.parse_args()

    if not CHAMPSIM.exists():
        raise SystemExit(f"Missing feature-fingerprint ChampSim: {CHAMPSIM}")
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

    datasets = [DATASET_DIR / f"{w.trace}.csv" for w in selected]
    labels = parse_manual_labels(MANUAL_MD)
    summary = summarize(datasets, labels)
    SUMMARY_JSON.write_text(json.dumps({"runs": runs, "summary": summary}, indent=2, sort_keys=True), encoding="utf-8")
    write_markdown(summary, runs)
    print(f"summary: {SUMMARY_MD}")


if __name__ == "__main__":
    main()

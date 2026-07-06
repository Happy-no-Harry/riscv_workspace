#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
import os
import platform
import shutil
import subprocess
import sys
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
RV = ROOT
TM = RV / "ChampSim_riscv" / "Track☆Maker"
EXP = RV / "experiments"
PROGRAM_DIR = EXP / "programs"
TRACE_DIR = EXP / "traces"
DATASET_DIR = EXP / "datasets"
OUT_DIR = EXP / "outs"
REPORT = EXP / "report.md"
SETUP_LOG = EXP / "run_manifest.json"
EFFECTIVE_WINDOWS = EXP / "effective_windows.json"
ANCHORED_WINDOWS = EXP / "anchored_windows.json"

TOOLS = RV / "tools_local"
CROSS = TOOLS / "riscv64-linux-musl-cross" / "bin"
GCC = CROSS / "riscv64-linux-musl-gcc"
GXX = CROSS / "riscv64-linux-musl-g++"
QEMU = TOOLS / "qemu-build" / "qemu-riscv64"
PLUGIN = RV / "plugins" / "build" / "rv_champsim_trace.so"
CHAMPSIM = RV / "ChampSim_riscv" / "bin" / "champsim"
QEMU_RAND_SEED = "1"
SETARCH = shutil.which("setarch")

COMMON_CFLAGS = [
    "-O3",
    "-g",
    "-static",
    "-fno-pic",
    "-no-pie",
    "-march=rv64imafd",
    "-mabi=lp64d",
]
MIN_LOAD_SAMPLES_FOR_WINDOW = 128
STRONG_LOAD_SAMPLES_FOR_WINDOW = 25000

# Compatibility-only window search. The formal 50-PC experiment uses target-PC
# anchoring instead of these guesses.
RISCV_SKIP_HINTS = {
    "bfs_bustep_500k": [11000000],
    "pr_g10_precall_1m": [12000000],
    "cc_g12_afforest_500k": [50500000],
    "bc_g12_brandes_500k": [50500000],
    "pr_spmv_g12_pull_500k": [55000000],
    "tc_g12_triangle_500k": [52250000],
}


@dataclass(frozen=True)
class Workload:
    name: str
    trace: str
    binary: str
    argv: tuple[str, ...]
    skip: int
    limit: int
    warmup: int
    simulate: int
    source_note: str


WORKLOADS = [
    Workload("load_seq_sum", "load_seq_sum_500k", "trackmaker_load_seq_sum", (), 5410925, 500000, 1000, 450000, "x86 load_seq_sum hot-loop window"),
    Workload("load_stride_sum", "load_stride_sum_500k", "trackmaker_load_stride_sum", (), 25333831, 500000, 1000, 450000, "x86 load_stride_sum hot-loop window"),
    Workload("load_gather_sum", "load_gather_sum_500k", "trackmaker_load_gather_sum", (), 7508327, 500000, 1000, 450000, "x86 gather hot-loop window"),
    Workload("load_chase_sum", "load_chase_sum_500k", "trackmaker_load_chase_sum", (), 8294742, 500000, 1000, 450000, "x86 pointer-chase hot-loop window"),
    Workload("PolyBench/atax", "atax_func_500k", "trackmaker_atax", (), 60241123, 500000, 1000, 450000, "x86 atax core-function window"),
    Workload("PolyBench/bicg", "bicg_func_500k", "trackmaker_bicg", (), 60249158, 500000, 1000, 450000, "x86 bicg core-function window"),
    Workload("PolyBench/mvt", "mvt_func_500k", "trackmaker_mvt", (), 56287923, 500000, 1000, 450000, "x86 mvt core-function window"),
    Workload("GAPBS/bfs", "bfs_bustep_500k", "bfs", ("-g", "10", "-n", "1"), 14232772, 500000, 1000, 120000, "x86 BUStep window"),
    Workload("GAPBS/pr", "pr_g10_precall_1m", "pr", ("-g", "10", "-n", "1"), 14000000, 1000000, 200000, 750000, "x86 PageRank pre-call window"),
    Workload("GAPBS/cc", "cc_g12_afforest_500k", "cc", ("-g", "12", "-n", "1"), 49021493, 500000, 1000, 450000, "x86 Afforest window"),
    Workload("GAPBS/bc", "bc_g12_brandes_500k", "bc", ("-g", "12", "-n", "1"), 49024492, 500000, 1000, 450000, "x86 Brandes/PBFS window"),
    Workload("GAPBS/pr_spmv", "pr_spmv_g12_pull_500k", "pr_spmv", ("-g", "12", "-n", "1"), 49022725, 500000, 1000, 450000, "x86 PageRankPull window"),
    Workload("GAPBS/tc relabel/sort", "tc_g12_hybrid_500k", "tc", ("-g", "12", "-n", "1"), 48999091, 500000, 1000, 450000, "x86 Hybrid relabel/sort window"),
    Workload("GAPBS/tc triangle loop", "tc_g12_triangle_500k", "tc", ("-g", "12", "-n", "1"), 55650338, 500000, 1000, 450000, "x86 Hybrid triangle-loop window"),
]

NON_50PC_REFERENCE_TRACES = {"tc_g12_hybrid_500k"}

DEMO_SOURCES = {
    "trackmaker_load_seq_sum": TM / "demo" / "load_seq_sum.c",
    "trackmaker_load_stride_sum": TM / "demo" / "load_stride_sum.c",
    "trackmaker_load_gather_sum": TM / "demo" / "load_gather_sum.c",
    "trackmaker_load_chase_sum": TM / "demo" / "load_chase_sum.c",
}

POLY_SOURCES = {
    "trackmaker_atax": "atax",
    "trackmaker_bicg": "bicg",
    "trackmaker_mvt": "mvt",
}

GAPBS_SOURCES = {
    "bfs": "bfs.cc",
    "pr": "pr.cc",
    "cc": "cc.cc",
    "bc": "bc.cc",
    "pr_spmv": "pr_spmv.cc",
    "tc": "tc.cc",
}


def run(cmd: list[str], *, cwd: Path = ROOT, env: dict[str, str] | None = None, stdout=None) -> None:
    print("+", " ".join(cmd), flush=True)
    subprocess.run(cmd, cwd=cwd, env=env, stdout=stdout, stderr=subprocess.STDOUT if stdout else None, check=True)


def require_tools() -> None:
    missing = [p for p in (GCC, GXX, QEMU, CHAMPSIM) if not p.exists()]
    if missing:
        names = "\n".join(f"  - {p}" for p in missing)
        raise SystemExit(f"Missing required tools:\n{names}\nRun ./setup_full_chain.sh first.")


def ensure_dirs() -> None:
    for path in (PROGRAM_DIR, TRACE_DIR, DATASET_DIR, OUT_DIR, RV / "plugins" / "build", EXP):
        path.mkdir(parents=True, exist_ok=True)


def build_plugin() -> None:
    run(
        [
            "gcc",
            "-fPIC",
            "-shared",
            "-O2",
            "-Wall",
            "-Wextra",
            "-I",
            str(RV / "tools_local" / "qemu-10.2.3" / "include"),
            "-I",
            str(RV / "tools_local" / "qemu-build"),
            "-I",
            str(RV / "tools_local" / "sysroot" / "usr" / "include" / "glib-2.0"),
            "-I",
            str(RV / "tools_local" / "sysroot" / "usr" / "lib" / "x86_64-linux-gnu" / "glib-2.0" / "include"),
            "-o",
            str(PLUGIN),
            str(RV / "plugins" / "rv_champsim_trace.c"),
        ]
    )


def build_demo(binary: str, source: Path) -> None:
    run([str(GCC), *COMMON_CFLAGS, "-o", str(PROGRAM_DIR / binary), str(source)])


def build_poly(binary: str, kernel: str) -> None:
    base = TM / "benchmark" / "polybench-c-3.2"
    run(
        [
            str(GCC),
            *COMMON_CFLAGS,
            "-I",
            str(base / "utilities"),
            "-I",
            str(base / "linear-algebra" / "kernels" / kernel),
            str(base / "utilities" / "polybench.c"),
            str(base / "linear-algebra" / "kernels" / kernel / f"{kernel}.c"),
            "-o",
            str(PROGRAM_DIR / binary),
        ]
    )


def build_gapbs(binary: str, source: str) -> None:
    src = TM / "benchmark" / "gapbs" / "src" / source
    run([
        str(GXX),
        "-std=c++11",
        "-Wall",
        *COMMON_CFLAGS,
        "-DTRACKMAKER_QUIET_GAPBS_PRINTF=1",
        "-include",
        str(RV / "include" / "gapbs_quiet_printf.h"),
        "-o",
        str(PROGRAM_DIR / binary),
        str(src),
    ])


def build_programs() -> None:
    for binary, source in DEMO_SOURCES.items():
        build_demo(binary, source)
    for binary, kernel in POLY_SOURCES.items():
        build_poly(binary, kernel)
    for binary, source in GAPBS_SOURCES.items():
        build_gapbs(binary, source)


def qemu_env() -> dict[str, str]:
    env = os.environ.copy()
    lib = str(RV / "tools_local" / "sysroot" / "usr" / "lib" / "x86_64-linux-gnu")
    env["LD_LIBRARY_PATH"] = lib + (":" + env["LD_LIBRARY_PATH"] if env.get("LD_LIBRARY_PATH") else "")
    env["QEMU_RAND_SEED"] = QEMU_RAND_SEED
    return env


def qemu_command(plugin_arg: str, w: Workload) -> list[str]:
    cmd = [str(QEMU), "-seed", QEMU_RAND_SEED, "-plugin", plugin_arg, str(PROGRAM_DIR / w.binary), *w.argv]
    if SETARCH:
        return [SETARCH, platform.machine(), "-R", *cmd]
    return cmd


def candidate_skips(w: Workload) -> list[int]:
    candidates = [
        *RISCV_SKIP_HINTS.get(w.trace, []),
        w.skip,
        1000000,
        5000000,
        10000000,
        20000000,
        40000000,
        60000000,
        80000000,
        120000000,
        0,
    ]
    out: list[int] = []
    for value in candidates:
        if value not in out:
            out.append(value)
    return out


def generate_trace_once(w: Workload, skip: int, suffix: str = "") -> dict[str, object]:
    trace = TRACE_DIR / f"{w.trace}.champsim"
    optrace = TRACE_DIR / f"{w.trace}.optrace"
    summary = TRACE_DIR / f"{w.trace}.summary.json"
    plugin_arg = f"{PLUGIN},trace={trace},optrace={optrace},skip={skip},limit={w.limit},exit_at_limit=1"
    cmd = qemu_command(plugin_arg, w)
    log_path = OUT_DIR / f"{w.trace}{suffix}.qemu.log"
    with log_path.open("w", encoding="utf-8") as log:
        run(cmd, env=qemu_env(), stdout=log)
    run(
        [
            sys.executable,
            str(RV / "tools" / "inspect_trace.py"),
            str(trace),
            str(optrace),
            "--json",
            str(summary),
        ]
    )
    return json.loads(summary.read_text(encoding="utf-8"))


def save_anchored_windows(anchors: dict[str, dict[str, object]]) -> None:
    ANCHORED_WINDOWS.write_text(json.dumps(anchors, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def load_anchored_windows() -> dict[str, dict[str, object]]:
    if not ANCHORED_WINDOWS.exists():
        return {}
    return json.loads(ANCHORED_WINDOWS.read_text(encoding="utf-8"))


def generate_trace_from_targets(w: Workload, target_pcs: list[str]) -> tuple[int, dict[str, object], dict[str, object]]:
    trace = TRACE_DIR / f"{w.trace}.champsim"
    optrace = TRACE_DIR / f"{w.trace}.optrace"
    summary = TRACE_DIR / f"{w.trace}.summary.json"
    target_log = TRACE_DIR / f"{w.trace}.targets.json"
    plugin_arg = (
        f"{PLUGIN},trace={trace},optrace={optrace},skip=0,limit={w.limit},exit_at_limit=1,"
        f"targets={':'.join(target_pcs)},target_log={target_log},start_at_targets=1"
    )
    cmd = qemu_command(plugin_arg, w)
    log_path = OUT_DIR / f"{w.trace}.anchor.qemu.log"
    with log_path.open("w", encoding="utf-8") as log:
        run(cmd, env=qemu_env(), stdout=log)
    run(
        [
            sys.executable,
            str(RV / "tools" / "inspect_trace.py"),
            str(trace),
            str(optrace),
            "--json",
            str(summary),
        ]
    )
    summary_data = json.loads(summary.read_text(encoding="utf-8"))
    target_data = json.loads(target_log.read_text(encoding="utf-8"))
    first_seen = {entry["pc"].lower(): entry["first_seen"] for entry in target_data["targets"]}
    hits = [(pc, value) for pc, value in first_seen.items() if value is not None]
    if not hits:
        raise RuntimeError(f"No target PCs reached for {w.trace}: {target_pcs}")
    anchor_pc, anchor_first_seen = min(hits, key=lambda item: int(item[1]))
    first_ips = [str(ip).lower() for ip in summary_data.get("first_ips", [])]
    if not first_ips or first_ips[0] != anchor_pc:
        first_ip = first_ips[0] if first_ips else "<empty trace>"
        raise RuntimeError(
            f"Anchored trace check failed for {w.trace}: first trace IP {first_ip} "
            f"does not match anchor PC {anchor_pc}"
        )
    anchor = {
        "anchor_pc": anchor_pc,
        "anchor_first_seen": anchor_first_seen,
        "trace_first_ip": first_ips[0],
        "missing_pcs": [pc for pc, value in first_seen.items() if value is None],
        "target_first_seen": first_seen,
        "target_pcs": target_pcs,
        "trace_start_instruction": anchor_first_seen,
        "trace_start_skip": int(anchor_first_seen) - 1,
        "trace_length": w.limit,
        "trace_end_instruction": int(anchor_first_seen) + w.limit - 1,
    }
    return int(anchor_first_seen) - 1, summary_data, anchor


def generate_trace(w: Workload, *, allow_fallback_windows: bool = False) -> tuple[int, dict[str, object], dict[str, object]]:
    anchors = load_anchored_windows()
    target_pcs = anchors.get(w.trace, {}).get("target_pcs") or []
    if target_pcs:
        return generate_trace_from_targets(w, [str(pc).lower() for pc in target_pcs])

    if w.trace in NON_50PC_REFERENCE_TRACES:
        summary = generate_trace_once(w, w.skip, suffix=".reference")
        return w.skip, summary, {
            "anchor_pc": None,
            "anchor_first_seen": None,
            "target_pcs": [],
            "missing_pcs": [],
            "fallback_reason": "no mapped 50-PC target; reference trace only",
        }

    if not allow_fallback_windows:
        raise RuntimeError(
            f"No anchored target PCs for {w.trace}. Run "
            f"tools/anchor_riscv_windows.py or pass "
            f"--allow-fallback-windows for compatibility-only candidate-skip search."
        )

    best: tuple[int, dict[str, object]] | None = None
    for idx, skip in enumerate(candidate_skips(w)):
        summary = generate_trace_once(w, skip, suffix=f".try{idx}")
        records = int(summary.get("records", 0))
        loads = int(summary.get("loads", 0))
        if best is None or loads > int(best[1].get("loads", 0)):
            best = (skip, summary)
        if idx == 0 and records > w.warmup and loads >= MIN_LOAD_SAMPLES_FOR_WINDOW:
            return skip, summary, {}
        if idx > 0 and records > w.warmup and loads >= STRONG_LOAD_SAMPLES_FOR_WINDOW:
            return skip, summary, {}
        if records > w.warmup and loads >= MIN_LOAD_SAMPLES_FOR_WINDOW:
            print(f"Keeping candidate for {w.trace}: skip={skip} records={records} loads={loads}", flush=True)
        else:
            print(f"Window retry needed for {w.trace}: skip={skip} records={records} loads={loads}", flush=True)

    assert best is not None
    best_skip, best_summary = best
    if best_skip != candidate_skips(w)[-1]:
        best_summary = generate_trace_once(w, best_skip, suffix=".best")
    return best_skip, best_summary, {}


def run_champsim(w: Workload) -> None:
    trace = TRACE_DIR / f"{w.trace}.champsim"
    optrace = TRACE_DIR / f"{w.trace}.optrace"
    dataset = DATASET_DIR / f"{w.trace}.csv"
    out = OUT_DIR / f"{w.trace}.out"
    cmd = [
        str(CHAMPSIM),
        "--hide-heartbeat",
        "-w",
        str(w.warmup),
        "-i",
        str(w.simulate),
        "--trackmaker-dataset",
        str(dataset),
        "--op-traces",
        str(optrace),
        str(trace),
    ]
    with out.open("w", encoding="utf-8") as f:
        run(cmd, stdout=f)


def summarize_csv(path: Path) -> tuple[int, Counter[str], dict[str, Counter[str]]]:
    total = 0
    overall: Counter[str] = Counter()
    per_pc: dict[str, Counter[str]] = defaultdict(Counter)
    with path.open(newline="") as f:
        for row in csv.DictReader(f):
            if row.get("warmup") != "0":
                continue
            label = row["label_name"]
            pc = row["pc_hex"].lower()
            total += 1
            overall[label] += 1
            per_pc[pc][label] += 1
    return total, overall, per_pc


def format_dist(counts: Counter[str]) -> str:
    return " / ".join(f"{label}:{count}" for label, count in counts.most_common()) or "-"


def write_report(top_n: int, effective: dict[str, dict[str, object]]) -> None:
    rows = []
    hot_rows = []
    for w in WORKLOADS:
        dataset = DATASET_DIR / f"{w.trace}.csv"
        if not dataset.exists():
            rows.append((w, 0, Counter(), {}))
            continue
        total, overall, per_pc = summarize_csv(dataset)
        rows.append((w, total, overall, per_pc))
        for pc, counts in sorted(per_pc.items(), key=lambda item: (-sum(item[1].values()), int(item[0], 16)))[:top_n]:
            total_pc = sum(counts.values())
            dominant, dominant_count = counts.most_common(1)[0]
            hot_rows.append((w.trace, pc, total_pc, dominant, dominant_count / total_pc, counts))

    REPORT.parent.mkdir(parents=True, exist_ok=True)
    with REPORT.open("w", encoding="utf-8") as out:
        out.write("# RISC-V TrackMaker Classification Report\n\n")
        out.write("This report uses RISC-V binaries generated from the same source families as `ChampSim_riscv/Track☆Maker`, the RISC-V-specific ChampSim copy in `ChampSim_riscv/bin/champsim`, and RISC-V trace windows anchored by dynamic first-hit counts for the mapped hotspot PCs when `experiments/anchored_windows.json` is present.\n\n")
        out.write("## Window Plan\n\n")
        out.write("| Program | Trace | Binary | Args | X86 reference skip | RISC-V used skip | Anchor PC | Anchor first seen | Trace first IP | Trace length | ChampSim window | Source reference |\n")
        out.write("|---|---|---|---|---:|---:|---:|---:|---:|---:|---|---|\n")
        for w in WORKLOADS:
            args = " ".join(w.argv) if w.argv else "-"
            info = effective.get(w.trace, {})
            used_skip = info.get("used_skip", w.skip)
            anchor_pc = info.get("anchor_pc") or "-"
            anchor_first_seen = info.get("anchor_first_seen") or "-"
            trace_first_ip = info.get("trace_first_ip") or "-"
            out.write(f"| {w.name} | `{w.trace}` | `{w.binary}` | `{args}` | {w.skip} | {used_skip} | `{anchor_pc}` | {anchor_first_seen} | `{trace_first_ip}` | {w.limit} | `-w {w.warmup} -i {w.simulate}` | {w.source_note} |\n")

        out.write("\n## Per-Trace Summary\n\n")
        out.write("| Trace | Load-classified | Distribution |\n")
        out.write("|---|---:|---|\n")
        for w, total, overall, _ in rows:
            out.write(f"| `{w.trace}` | {total} | {format_dist(overall)} |\n")

        out.write("\n## Hot PC Summary\n\n")
        out.write(f"Top {top_n} RISC-V load PCs per trace, ranked by simulated-window load samples.\n\n")
        out.write("| Trace | PC | Samples | Dominant class | Dominance | Distribution |\n")
        out.write("|---|---:|---:|---|---:|---|\n")
        for trace, pc, total_pc, dominant, dominance, counts in hot_rows:
            out.write(f"| `{trace}` | `{pc}` | {total_pc} | {dominant} | {dominance:.2%} | {format_dist(counts)} |\n")

        out.write("\n## Notes\n\n")
        out.write("- RISC-V PC values are not comparable to the x86 PC values in the original manual table; this report therefore re-discovers hot PCs from the RISC-V CSVs.\n")
        out.write("- Classification is produced by the RISC-V Boolean Forest by default (`ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc`). Rebuild `ChampSim_riscv` with `CPPFLAGS=-DTRACKMAKER_USE_MANUAL_CLASSIFIER` to switch back to the handwritten TrackMaker logic in `ChampSim_riscv/src/ooo_cpu.cc`.\n")
        out.write("- The QEMU plugin writes neutral RISC-V records: primary trace PC/memory fields plus optrace raw instruction words. RISC-V register, branch, RVC, and TrackMaker-token semantics are reconstructed inside `ChampSim_riscv`.\n")
        out.write("- Formal 50-PC traces use `start_at_targets=1`: the QEMU plugin waits until the first mapped RISC-V hotspot PC is executed, starts writing in the same run, and the runner checks that `Trace first IP == Anchor PC`.\n")
        out.write(f"- Trace generation is launched with `setarch {platform.machine()} -R` when available and QEMU `-seed {QEMU_RAND_SEED}` to stabilize addresses and QEMU randomness. The formal window does not replay an earlier dynamic skip; it starts in the same run that reaches the target PC.\n")
        out.write("- Candidate-skip search is disabled by default and is available only with `--allow-fallback-windows`; `tc_g12_hybrid_500k` is a reference-only trace with no mapped 50-PC target and is not used by the 50-PC accuracy table.\n")
        out.write("- Benchmark code is compiled with `-march=rv64imafd -mabi=lp64d` and without `c` in the requested ISA string. Some statically linked runtime code may still contain compressed instructions; `ChampSim_riscv` decodes the RVC subset used by these workloads.\n")
        out.write("- Trace files, CSV datasets, compiled RISC-V binaries, and simulator stdout are rebuildable and ignored by git; this markdown is the compact tracked result.\n")

    manifest = {
        "workloads": [w.__dict__ for w in WORKLOADS],
        "effective_windows": effective,
        "report": str(REPORT.relative_to(ROOT)),
    }
    SETUP_LOG.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    EFFECTIVE_WINDOWS.write_text(json.dumps(effective, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def selected_workloads(names: list[str]) -> list[Workload]:
    if not names:
        return WORKLOADS
    allowed = set(names)
    chosen = [w for w in WORKLOADS if w.trace in allowed or w.binary in allowed or w.name in allowed]
    matched = {w.trace for w in chosen} | {w.binary for w in chosen} | {w.name for w in chosen}
    missing = allowed - matched
    if missing:
        raise SystemExit(f"Unknown workload selector(s): {', '.join(sorted(missing))}")
    return chosen


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", action="append", default=[], help="Run only a trace name, binary name, or program label. May be repeated.")
    parser.add_argument("--skip-build", action="store_true")
    parser.add_argument("--skip-trace", action="store_true")
    parser.add_argument("--skip-sim", action="store_true")
    parser.add_argument("--allow-fallback-windows", action="store_true", help="Allow old candidate-skip search when a workload has no anchored target PC.")
    parser.add_argument("--top-pcs", type=int, default=12)
    args = parser.parse_args()

    require_tools()
    ensure_dirs()
    workloads = selected_workloads(args.only)

    if not args.skip_build:
        build_plugin()
        build_programs()

    effective: dict[str, dict[str, object]] = {}
    if EFFECTIVE_WINDOWS.exists():
        effective = json.loads(EFFECTIVE_WINDOWS.read_text(encoding="utf-8"))
    anchors = load_anchored_windows()

    for w in workloads:
        print(f"\n== {w.trace} ==", flush=True)
        if not args.skip_trace:
            used_skip, summary, anchor_info = generate_trace(w, allow_fallback_windows=args.allow_fallback_windows)
            anchor = {**anchors.get(w.trace, {}), **anchor_info}
            if anchor_info:
                anchors[w.trace] = {**anchors.get(w.trace, {}), **anchor_info}
                save_anchored_windows(anchors)
            effective[w.trace] = {
                "x86_reference_skip": w.skip,
                "used_skip": used_skip,
                "anchor_pc": anchor.get("anchor_pc"),
                "anchor_first_seen": anchor.get("anchor_first_seen"),
                "trace_first_ip": anchor.get("trace_first_ip") or (summary.get("first_ips") or [None])[0],
                "anchor_source_pcs": anchor.get("target_pcs"),
                "anchor_missing_pcs": anchor.get("missing_pcs"),
                "fallback_reason": anchor.get("fallback_reason"),
                "records": summary.get("records", 0),
                "loads": summary.get("loads", 0),
                "stores": summary.get("stores", 0),
            }
        if not args.skip_sim:
            summary_path = TRACE_DIR / f"{w.trace}.summary.json"
            records = json.loads(summary_path.read_text(encoding="utf-8")).get("records", 0) if summary_path.exists() else 0
            if records:
                run_champsim(w)
            else:
                print(f"Skipping ChampSim for {w.trace}: empty trace", flush=True)

    write_report(args.top_pcs, effective)
    print(f"Wrote {REPORT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()

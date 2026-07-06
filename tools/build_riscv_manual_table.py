#!/usr/bin/env python3
from __future__ import annotations

import csv
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
DATASET_DIR = ROOT / "experiments" / "datasets"
OUT = ROOT / "experiments" / "riscv_classification_vs_manual.md"

DEPENDENT = {"DEP_1", "DEP_DEEP"}


@dataclass(frozen=True)
class ManualMap:
    program: str
    trace: str
    x86_pc: str
    rv_pc: str | None
    expected: str
    source_role: str
    note: str = ""


ROWS = [
    ManualMap("load_seq_sum", "load_seq_sum_500k", "0x400550", "0x1018c", "AFFINE", "sequential array load"),
    ManualMap("load_stride_sum", "load_stride_sum_500k", "0x400550", "0x10194", "AFFINE", "fixed-stride array load"),
    ManualMap("load_gather_sum", "load_gather_sum_500k", "0x4005a0", "0x101d8", "AFFINE", "index array stream"),
    ManualMap("load_gather_sum", "load_gather_sum_500k", "0x4005a6", "0x101e8", "DEP_1", "gathered data load", "Handwritten classifier keeps this as one load-derived chain despite explicit shift/add"),
    ManualMap("load_chase_sum", "load_chase_sum_500k", "0x400618", "0x10270", "DEP_DEEP", "pointer-chase link load"),
    ManualMap("load_chase_sum", "load_chase_sum_500k", "0x40061c", "0x10278", "DEP_DEEP", "pointer-chase payload/load-use load"),
    ManualMap("PolyBench/atax", "atax_func_500k", "0x4008f8", "0x10280", "AFFINE", "A row stream in dot product"),
    ManualMap("PolyBench/atax", "atax_func_500k", "0x4008fe", "0x10284", "AFFINE", "x vector stream in dot product"),
    ManualMap("PolyBench/bicg", "bicg_func_500k", "0x400908", "0x102a0", "AFFINE", "A/x/s/q fused loop load"),
    ManualMap("PolyBench/bicg", "bicg_func_500k", "0x40090e", "0x102a4", "AFFINE", "A/x/s/q fused loop load"),
    ManualMap("PolyBench/bicg", "bicg_func_500k", "0x400913", "0x102a8", "AFFINE", "A/x/s/q fused loop load"),
    ManualMap("PolyBench/bicg", "bicg_func_500k", "0x40091f", "0x102c0", "AFFINE", "A/x/s/q fused loop load"),
    ManualMap("PolyBench/bicg", "bicg_func_500k", "0x400924", "0x102c4", "AFFINE", "A/x/s/q fused loop load"),
    ManualMap("PolyBench/bicg", "bicg_func_500k", "0x40092f", "0x102c8", "AFFINE", "A/x/s/q fused loop load"),
    ManualMap("PolyBench/mvt", "mvt_func_500k", "0x4008a0", "0x102a8", "AFFINE", "A row stream in first MVT loop"),
    ManualMap("PolyBench/mvt", "mvt_func_500k", "0x4008a5", "0x102ac", "AFFINE", "x1 vector stream in first MVT loop"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x403800", "0x1279c", "AFFINE", "BUStep parent/frontier scan"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x40380f", "0x127a8", "SIMPLE", "BUStep row-index base load"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x403813", "0x127b8", "AFFINE", "BUStep in_neigh row end"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x403817", "0x127bc", "AFFINE", "BUStep in_neigh row start"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x403821", "0x127c4", "SIMPLE", "BUStep bitmap base load"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x403839", "0x127d0", "DEP_1", "BUStep neighbor id load"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x403843", "0x127e4", "DEP_DEEP", "BUStep bitmap word load"),
    ManualMap("GAPBS/bfs", "bfs_bustep_500k", "0x403860", "0x12800", "AFFINE", "BUStep next bitmap read-modify-write load"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d00", "0x121c0", "AFFINE", "PageRankPull in_neigh row end"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d05", "0x121c4", "AFFINE", "PageRankPull in_neigh row start"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d18", "0x121d0", "AFFINE", "PageRankPull neighbor id row scan"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d1f", "0x121e0", "DEP_1", "PageRankPull contribution load"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d2e", None, "SIMPLE", "PageRankPull damping constant load", "RISC-V keeps this value in FP register/immediate path"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d3f", "0x121f4", "AFFINE", "PageRankPull out-degree row access"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d57", None, "SIMPLE", "PageRankPull abs mask memory operand", "RISC-V emits fabs, not a load"),
    ManualMap("GAPBS/pr", "pr_g10_precall_1m", "0x403d62", None, "SIMPLE", "PageRankPull error accumulation stack operand", "RISC-V keeps the accumulator in FP register"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x4041c0", "0x10998", "AFFINE", "Afforest parent compression load"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x4041c6", "0x109a4", "DEP_1", "Afforest parent-of-parent load"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x404150", "0x10900", "AFFINE", "Afforest row end load"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x404155", "0x10904", "AFFINE", "Afforest row start load"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x404173", "0x10924", "DEP_1", "Afforest neighbor id load"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x404176", "0x10928", "AFFINE", "Afforest parent[u] load"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x404179", "0x10934", "DEP_DEEP", "Afforest parent[v] load"),
    ManualMap("GAPBS/cc", "cc_g12_afforest_500k", "0x4041aa", "0x10978", "DEP_DEEP", "Afforest union-find chase load"),
    ManualMap("GAPBS/bc", "bc_g12_brandes_500k", "0x404c01", "0x1252c", "AFFINE", "PBFS neighbor id load"),
    ManualMap("GAPBS/bc", "bc_g12_brandes_500k", "0x404c0b", "0x12538", "DEP_1", "PBFS depth/frontier state load"),
    ManualMap("GAPBS/bc", "bc_g12_brandes_500k", "0x404be4", "0x1257c", "DEP_1", "PBFS bitmap/score update load"),
    ManualMap("GAPBS/pr_spmv", "pr_spmv_g12_pull_500k", "0x4057a0", "0x121e0", "AFFINE", "PageRankPull neighbor id row scan"),
    ManualMap("GAPBS/pr_spmv", "pr_spmv_g12_pull_500k", "0x4057a7", "0x121f0", "DEP_1", "PageRankPull contribution load"),
    ManualMap("GAPBS/pr_spmv", "pr_spmv_g12_pull_500k", "0x4057b9", "0x12204", "AFFINE", "PageRankPull old score load"),
    ManualMap("GAPBS/tc", "tc_g12_triangle_500k", "0x404a00", "0x1c940", "AFFINE", "RISC-V relabel/triangle-order row scan"),
    ManualMap("GAPBS/tc", "tc_g12_triangle_500k", "0x404a0e", "0x1c954", "DEP_1", "RISC-V relabel indirection load"),
    ManualMap("GAPBS/tc", "tc_g12_triangle_500k", "0x404a20", "0x1ca04", "AFFINE", "RISC-V relabel local sort load"),
    ManualMap("GAPBS/tc", "tc_g12_triangle_500k", "0x404a34", "0x1ca18", "AFFINE", "RISC-V relabel local insertion-sort load"),
]


def load_counts(trace: str) -> dict[str, Counter[str]]:
    path = DATASET_DIR / f"{trace}.csv"
    per_pc: dict[str, Counter[str]] = defaultdict(Counter)
    with path.open(newline="") as f:
        for row in csv.DictReader(f):
            if row.get("warmup") != "0":
                continue
            per_pc[row["pc_hex"].lower()][row["label_name"]] += 1
    return per_pc


def dominant(counts: Counter[str]) -> tuple[str, int, int, float]:
    if not counts:
        return "MISSING", 0, 0, 0.0
    label, count = counts.most_common(1)[0]
    total = sum(counts.values())
    return label, count, total, count / total


def same_coarse(expected: str, observed: str) -> bool:
    if expected == observed:
        return True
    return expected in DEPENDENT and observed in DEPENDENT


def dist(counts: Counter[str]) -> str:
    return " / ".join(f"{k}:{v}" for k, v in counts.most_common()) if counts else "-"


def main() -> None:
    cache: dict[str, dict[str, Counter[str]]] = {}
    evaluated = strict_ok = coarse_ok = missing = 0
    strict_ok_ex_missing = coarse_ok_ex_missing = ex_missing = 0

    lines = [
        "# RISC-V 人工热点 PC 对照表",
        "",
        "本表以 `workplace/classification_vs_manual_new.md` 的 50 个 x86 人工热点为基准，按源码/反汇编角色映射到 RISC-V 编译结果中的相应 load PC；`RISC-V current` 来自 `ChampSim_riscv/bin/champsim` 的手写 TrackMaker 分类逻辑。",
        "",
        "说明：`Expected` 使用 x86 人工表中的 `Prefetchability class`；`Strict match` 要求类别完全一致；`Coarse match` 把 `DEP_1` 和 `DEP_DEEP` 视为同一类 dependent。",
        "",
        "| Program | Trace | x86 PC | RISC-V PC | Source role | Expected | RISC-V current | Strict | Coarse | Samples | Distribution | Note |",
        "|---|---|---:|---:|---|---|---|---:|---:|---:|---|---|",
    ]

    for row in ROWS:
        if row.trace not in cache:
            cache[row.trace] = load_counts(row.trace)
        counts = Counter() if row.rv_pc is None else cache[row.trace].get(row.rv_pc.lower(), Counter())
        obs, _, total, dom = dominant(counts)
        is_missing = row.rv_pc is None or not counts
        strict = (row.expected == obs) and not is_missing
        coarse = same_coarse(row.expected, obs) and not is_missing

        evaluated += 1
        strict_ok += strict
        coarse_ok += coarse
        missing += is_missing
        if not is_missing:
            ex_missing += 1
            strict_ok_ex_missing += strict
            coarse_ok_ex_missing += coarse

        rv_pc = row.rv_pc or "NO_LOAD"
        current = obs if is_missing else f"{obs} ({dom:.2%})"
        note = row.note
        lines.append(
            f"| {row.program} | `{row.trace}` | `{row.x86_pc}` | `{rv_pc}` | {row.source_role} | "
            f"{row.expected} | {current} | {'Y' if strict else 'N'} | {'Y' if coarse else 'N'} | "
            f"{total} | {dist(counts)} | {note} |"
        )

    lines.extend(
        [
            "",
            "## Accuracy Summary",
            "",
            f"- Total x86 manual hotspot roles: {evaluated}",
            f"- RISC-V roles with no load-PC counterpart: {missing}",
            f"- Strict accuracy, counting no-load counterparts as incorrect: {strict_ok}/{evaluated} = {strict_ok / evaluated:.2%}",
            f"- Coarse dependent accuracy, counting no-load counterparts as incorrect: {coarse_ok}/{evaluated} = {coarse_ok / evaluated:.2%}",
            f"- Strict accuracy over RISC-V load counterparts only: {strict_ok_ex_missing}/{ex_missing} = {strict_ok_ex_missing / ex_missing:.2%}",
            f"- Coarse dependent accuracy over RISC-V load counterparts only: {coarse_ok_ex_missing}/{ex_missing} = {coarse_ok_ex_missing / ex_missing:.2%}",
            "",
            "## Notes",
            "",
            "- `NO_LOAD` 表示 x86 的热点 memory operand 在 RISC-V 编译结果中没有对应 load 指令，例如常量/栈值被保存在浮点寄存器中。",
            "- BFS、PR、CC、BC、PR-SPMV、TC 已使用 RISC-V 专用 skip 重新生成 trace，避免旧窗口中的启动/构图代码污染。",
            "- TC 的 RISC-V 热点主要落在 `RelabelByDegree`/排序路径；这是当前 RISC-V 编译和执行阶段中与 x86 triangle-loop 窗口最接近且有足够样本的 load 片段。",
        ]
    )

    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {OUT.relative_to(ROOT)}")
    print(f"strict {strict_ok}/{evaluated}, coarse {coarse_ok}/{evaluated}, missing {missing}")


if __name__ == "__main__":
    main()

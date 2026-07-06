#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path

import build_riscv_manual_table as manual
import run_riscv_classification as chain


OUT_JSON = chain.EXP / "anchored_windows.json"
OUT_MD = chain.EXP / "anchored_windows.md"
ANCHOR_DIR = chain.EXP / "anchor_probes"
DISASM_DIR = chain.EXP / "disassembly"


def run(cmd: list[str], *, stdout=None, env=None) -> None:
    print("+", " ".join(cmd), flush=True)
    subprocess.run(cmd, cwd=chain.ROOT, env=env, stdout=stdout, stderr=subprocess.STDOUT if stdout else None, check=True)


def mapped_targets() -> dict[str, list[str]]:
    targets: dict[str, set[str]] = {}
    for row in manual.ROWS:
        if row.rv_pc is None:
            continue
        targets.setdefault(row.trace, set()).add(row.rv_pc.lower())
    return {trace: sorted(pcs, key=lambda pc: int(pc, 16)) for trace, pcs in targets.items()}


def pc_in_disassembly(binary: str, pc: str) -> bool:
    asm = DISASM_DIR / f"{binary}.asm"
    if not asm.exists():
        return False
    needle = f"{pc[2:].lower()}:"
    with asm.open("r", encoding="utf-8", errors="ignore") as f:
        for line in f:
            if line.lstrip().lower().startswith(needle):
                return True
    return False


def probe_targets(w: chain.Workload, pcs: list[str]) -> dict[str, int | None]:
    ANCHOR_DIR.mkdir(parents=True, exist_ok=True)
    trace = ANCHOR_DIR / f"{w.trace}.probe.champsim"
    optrace = ANCHOR_DIR / f"{w.trace}.probe.optrace"
    log_json = ANCHOR_DIR / f"{w.trace}.targets.json"
    log_txt = ANCHOR_DIR / f"{w.trace}.qemu.log"
    target_arg = ":".join(pcs)
    plugin_arg = (
        f"{chain.PLUGIN},trace={trace},optrace={optrace},skip=0,limit=0,exit_at_limit=0,"
        f"targets={target_arg},target_log={log_json},exit_at_targets=1"
    )
    cmd = chain.qemu_command(plugin_arg, w)
    with log_txt.open("w", encoding="utf-8") as log:
        run(cmd, env=chain.qemu_env(), stdout=log)
    data = json.loads(log_json.read_text(encoding="utf-8"))
    return {entry["pc"].lower(): entry["first_seen"] for entry in data["targets"]}


def write_markdown(results: dict[str, dict[str, object]]) -> None:
    lines = [
        "# RISC-V Anchored Trace Windows",
        "",
        "本文件记录每个 RISC-V trace 的热点 PC 锚定方式。`anchor_first_seen` 是 QEMU TCG plugin 从程序入口开始计数时第一次执行 `anchor_pc` 的动态指令序号；正式 trace 生成使用同一次运行内的 `start_at_targets=1`，命中第一个目标 PC 后立即开始写 trace，因此 trace 第一条指令就是该锚点 PC。",
        "",
        "说明：RISC-V 不能使用 Intel Pin；这里使用 `plugins/rv_champsim_trace.c` 的 QEMU plugin target-count/start-at-target 模式完成等价计数。",
        "",
        "| Trace | Binary | Target PCs | Static missing | Dynamic missing | Anchor PC | Anchor first seen | Trace start skip | Trace length |",
        "|---|---|---:|---|---|---:|---:|---:|---:|",
    ]
    for trace, info in results.items():
        targets = " ".join(f"`{pc}`" for pc in info.get("target_pcs", [])) or "-"
        static_missing = " ".join(f"`{pc}`" for pc in info.get("static_missing_pcs", [])) or "-"
        dynamic_missing = " ".join(f"`{pc}`" for pc in info.get("missing_pcs", [])) or "-"
        anchor_pc = info.get("anchor_pc") or "-"
        anchor_first_seen = info.get("anchor_first_seen") or "-"
        trace_start_skip = info.get("trace_start_skip")
        trace_start = "-" if trace_start_skip is None else str(trace_start_skip)
        lines.append(
            f"| `{trace}` | `{info.get('binary', '-')}` | {targets} | {static_missing} | {dynamic_missing} | "
            f"`{anchor_pc}` | {anchor_first_seen} | {trace_start} | {info.get('trace_length', '-')} |"
        )
    OUT_MD.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", action="append", default=[], help="Probe only selected trace names.")
    parser.add_argument("--skip-plugin-build", action="store_true")
    args = parser.parse_args()

    chain.require_tools()
    chain.ensure_dirs()
    if not args.skip_plugin_build:
        chain.build_plugin()

    target_map = mapped_targets()
    selected = set(args.only)
    results: dict[str, dict[str, object]] = {}
    for w in chain.WORKLOADS:
        if selected and w.trace not in selected:
            continue
        pcs = target_map.get(w.trace, [])
        static_missing = [pc for pc in pcs if not pc_in_disassembly(w.binary, pc)]
        first_seen: dict[str, int | None] = {}
        if pcs:
            first_seen = probe_targets(w, pcs)
        dynamic_missing = [pc for pc in pcs if not first_seen.get(pc)]
        hits = [(pc, first_seen[pc]) for pc in pcs if first_seen.get(pc)]
        anchor_pc = None
        anchor_first_seen = None
        if hits:
            anchor_pc, anchor_first_seen = min(hits, key=lambda item: int(item[1]))
        trace_start_skip = None if anchor_first_seen is None else int(anchor_first_seen) - 1
        results[w.trace] = {
            "name": w.name,
            "trace": w.trace,
            "binary": w.binary,
            "argv": list(w.argv),
            "x86_reference_skip": w.skip,
            "target_pcs": pcs,
            "static_missing_pcs": static_missing,
            "target_first_seen": first_seen,
            "missing_pcs": dynamic_missing,
            "anchor_pc": anchor_pc,
            "anchor_first_seen": anchor_first_seen,
            "trace_start_skip": trace_start_skip,
            "trace_start_instruction": anchor_first_seen,
            "trace_length": w.limit,
            "trace_end_instruction": None if trace_start_skip is None else trace_start_skip + w.limit,
        }

    existing = {}
    if OUT_JSON.exists():
        existing = json.loads(OUT_JSON.read_text(encoding="utf-8"))
    existing.update(results)
    OUT_JSON.write_text(json.dumps(existing, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    write_markdown(existing)
    print(f"Wrote {OUT_JSON.relative_to(chain.ROOT)}")
    print(f"Wrote {OUT_MD.relative_to(chain.ROOT)}")


if __name__ == "__main__":
    main()

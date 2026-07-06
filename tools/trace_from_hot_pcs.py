#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import platform
import shutil
import subprocess
import sys
from pathlib import Path

import run_riscv_classification as chain


RUNS = chain.RV / "runs"


def split_pcs(value: str) -> list[str]:
    out: list[str] = []
    for chunk in value.replace(",", ":").split(":"):
        pc = chunk.strip()
        if pc:
            out.append(pc)
    return out


def normalize_pc(value: object) -> str:
    if isinstance(value, int):
        return hex(value).lower()
    pc = str(value).strip().lower()
    int(pc, 0)
    return hex(int(pc, 0)).lower()


def load_target_file(path: Path) -> list[str]:
    data = json.loads(path.read_text(encoding="utf-8"))
    if isinstance(data, dict):
        data = data.get("target_pcs") or data.get("targets") or data.get("pcs") or []
    if not isinstance(data, list):
        raise SystemExit(f"Target file must be a JSON list or an object with target_pcs/targets/pcs: {path}")
    return [normalize_pc(pc) for pc in data]


def collect_targets(args: argparse.Namespace) -> list[str]:
    raw: list[str] = []
    for item in args.target_pc:
        raw.extend(split_pcs(item))
    if args.targets:
        raw.extend(split_pcs(args.targets))
    if args.targets_file:
        raw.extend(load_target_file(args.targets_file))
    targets: list[str] = []
    for pc in raw:
        normalized = normalize_pc(pc)
        if normalized not in targets:
            targets.append(normalized)
    if not targets:
        raise SystemExit("Provide at least one hotspot PC with --target-pc, --targets, or --targets-file.")
    return targets


def require_path(path: Path, label: str) -> None:
    if not path.exists():
        raise SystemExit(f"Missing {label}: {path}")


def qemu_command(plugin_arg: str, binary: Path, program_args: list[str]) -> list[str]:
    cmd = [
        str(chain.QEMU),
        "-seed",
        chain.QEMU_RAND_SEED,
        "-plugin",
        plugin_arg,
        str(binary),
        *program_args,
    ]
    setarch = shutil.which("setarch")
    if setarch:
        return [setarch, platform.machine(), "-R", *cmd]
    return cmd


def run(cmd: list[str], *, cwd: Path = chain.ROOT, stdout=None) -> None:
    print("+", " ".join(cmd), flush=True)
    subprocess.run(cmd, cwd=cwd, env=chain.qemu_env(), stdout=stdout, stderr=subprocess.STDOUT if stdout else None, check=True)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Generate a RISC-V ChampSim trace from a binary and one or more hotspot PCs."
    )
    parser.add_argument("--binary", required=True, type=Path, help="RISC-V ELF executable to run under qemu-riscv64.")
    parser.add_argument("--name", help="Run name. Defaults to the binary stem.")
    parser.add_argument("--target-pc", action="append", default=[], help="Hotspot PC. May be repeated.")
    parser.add_argument("--targets", help="Comma- or colon-separated hotspot PC list.")
    parser.add_argument("--targets-file", type=Path, help="JSON list, or object with target_pcs/targets/pcs.")
    parser.add_argument("--limit", type=int, default=500000, help="Number of dynamic instructions to emit after the first target hit.")
    parser.add_argument("--warmup", type=int, default=1000, help="ChampSim warmup instructions.")
    parser.add_argument("--simulate", type=int, default=450000, help="ChampSim simulation instructions.")
    parser.add_argument("--program-cwd", type=Path, help="Working directory for the RISC-V program, useful for SPEC run directories.")
    parser.add_argument("--skip-plugin-build", action="store_true", help="Use the existing plugins/build/rv_champsim_trace.so.")
    parser.add_argument("--skip-sim", action="store_true", help="Generate trace/optrace only; do not run ChampSim.")
    parser.add_argument("program_args", nargs=argparse.REMAINDER, help="Arguments for the RISC-V program, usually after --.")
    args = parser.parse_args()

    binary = args.binary.resolve()
    program_cwd = args.program_cwd.resolve() if args.program_cwd else chain.ROOT
    require_path(binary, "RISC-V binary")
    require_path(program_cwd, "program working directory")
    require_path(chain.QEMU, "QEMU riscv64-linux-user")
    if not args.skip_sim:
        require_path(chain.CHAMPSIM, "RISC-V ChampSim binary")

    chain.ensure_dirs()
    if not args.skip_plugin_build:
        chain.build_plugin()
    require_path(chain.PLUGIN, "QEMU trace plugin")

    targets = collect_targets(args)
    name = args.name or binary.stem
    run_dir = RUNS / name
    run_dir.mkdir(parents=True, exist_ok=True)

    trace = run_dir / f"{name}.champsim"
    optrace = run_dir / f"{name}.optrace"
    summary = run_dir / f"{name}.summary.json"
    target_log = run_dir / f"{name}.targets.json"
    qemu_log = run_dir / f"{name}.qemu.log"
    dataset = run_dir / f"{name}.csv"
    sim_out = run_dir / f"{name}.champsim.out"

    plugin_arg = (
        f"{chain.PLUGIN},trace={trace},optrace={optrace},skip=0,limit={args.limit},exit_at_limit=1,"
        f"targets={':'.join(targets)},target_log={target_log},start_at_targets=1"
    )
    program_args = args.program_args[1:] if args.program_args[:1] == ["--"] else args.program_args
    with qemu_log.open("w", encoding="utf-8") as log:
        run(qemu_command(plugin_arg, binary, program_args), cwd=program_cwd, stdout=log)

    chain.run(
        [
            sys.executable,
            str(chain.RV / "tools" / "inspect_trace.py"),
            str(trace),
            str(optrace),
            "--json",
            str(summary),
        ],
        cwd=chain.ROOT,
    )

    summary_data = json.loads(summary.read_text(encoding="utf-8"))
    target_data = json.loads(target_log.read_text(encoding="utf-8"))
    first_seen = {entry["pc"].lower(): entry["first_seen"] for entry in target_data["targets"]}
    hits = [(pc, value) for pc, value in first_seen.items() if value is not None]
    if not hits:
        raise SystemExit(f"No hotspot PC reached. Targets: {', '.join(targets)}")
    anchor_pc, anchor_first_seen = min(hits, key=lambda item: int(item[1]))
    first_ips = [str(ip).lower() for ip in summary_data.get("first_ips", [])]
    if not first_ips or first_ips[0] != anchor_pc:
        raise SystemExit(
            f"Anchored trace check failed: first trace IP {first_ips[0] if first_ips else '<empty>'} "
            f"does not match anchor PC {anchor_pc}"
        )

    if not args.skip_sim:
        with sim_out.open("w", encoding="utf-8") as out:
            chain.run(
                [
                    str(chain.CHAMPSIM),
                    "--hide-heartbeat",
                    "-w",
                    str(args.warmup),
                    "-i",
                    str(args.simulate),
                    "--trackmaker-dataset",
                    str(dataset),
                    "--op-traces",
                    str(optrace),
                    str(trace),
                ],
                cwd=chain.ROOT,
                stdout=out,
            )

    manifest = {
        "name": name,
        "binary": str(binary),
        "program_cwd": str(program_cwd),
        "program_args": program_args,
        "target_pcs": targets,
        "target_first_seen": first_seen,
        "anchor_pc": anchor_pc,
        "anchor_first_seen": anchor_first_seen,
        "trace_start_skip": int(anchor_first_seen) - 1,
        "trace": str(trace.relative_to(chain.ROOT)),
        "optrace": str(optrace.relative_to(chain.ROOT)),
        "summary": str(summary.relative_to(chain.ROOT)),
        "dataset": None if args.skip_sim else str(dataset.relative_to(chain.ROOT)),
    }
    (run_dir / "manifest.json").write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(f"Wrote {run_dir.relative_to(chain.ROOT)}")
    print(f"Anchor PC {anchor_pc}, first seen {anchor_first_seen}")


if __name__ == "__main__":
    main()

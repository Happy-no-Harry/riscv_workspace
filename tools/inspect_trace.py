#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path


INPUT_INSTR_SIZE = 64
OPTRACE_SIZE = 32


def inspect(trace_path: Path, optrace_path: Path) -> dict[str, object]:
    trace = trace_path.read_bytes()
    optrace = optrace_path.read_bytes()
    if len(trace) % INPUT_INSTR_SIZE:
        raise SystemExit(f"{trace_path} size {len(trace)} is not a multiple of {INPUT_INSTR_SIZE}")
    if len(optrace) % OPTRACE_SIZE:
        raise SystemExit(f"{optrace_path} size {len(optrace)} is not a multiple of {OPTRACE_SIZE}")

    records = len(trace) // INPUT_INSTR_SIZE
    op_records = len(optrace) // OPTRACE_SIZE
    loads: list[int] = []
    stores: list[int] = []
    branches = 0
    taken = 0
    ips: list[int] = []

    for idx in range(records):
        rec = trace[idx * INPUT_INSTR_SIZE : (idx + 1) * INPUT_INSTR_SIZE]
        vals = struct.unpack("<QBBBBBBBBQQQQQQ", rec)
        ip = vals[0]
        ips.append(ip)
        branches += bool(vals[1])
        taken += bool(vals[2])
        dmem = vals[9:11]
        smem = vals[11:15]
        stores.extend(x for x in dmem if x)
        loads.extend(x for x in smem if x)

    return {
        "trace": str(trace_path),
        "optrace": str(optrace_path),
        "records": records,
        "optrace_records": op_records,
        "trace_bytes": len(trace),
        "optrace_bytes": len(optrace),
        "loads": len(loads),
        "stores": len(stores),
        "branches": branches,
        "branch_taken": taken,
        "first_ips": [hex(x) for x in ips[:12]],
        "load_addresses": [hex(x) for x in loads[:16]],
        "store_addresses": [hex(x) for x in stores[:16]],
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("trace")
    parser.add_argument("optrace")
    parser.add_argument("--json")
    args = parser.parse_args()

    summary = inspect(Path(args.trace), Path(args.optrace))
    text = json.dumps(summary, indent=2, sort_keys=True)
    print(text)
    if args.json:
        Path(args.json).write_text(text + "\n")


if __name__ == "__main__":
    main()

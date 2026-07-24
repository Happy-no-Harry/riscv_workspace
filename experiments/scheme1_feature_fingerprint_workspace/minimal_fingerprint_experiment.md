# Scheme 1 Minimal Fingerprint Experiment

## Acceptance criterion

The primary classification metric is PC-dominant agreement with the 47 manually
checked RISC-V load PCs. Every accepted implementation must reach 47/47 after a
closed-loop rerun of all 14 anchored traces. Dynamic-instance accuracy is reported
separately and is not hidden by the PC-level criterion.

## Iterations

| Variant | Propagated state | Merge rule | PC | Dynamic accuracy |
|---|---:|---|---:|---:|
| Post-ADD-fix fingerprint | 106 logical bits / 15 C++ bytes | full fingerprint dominant | 47/47 | 0.963853 |
| Exact-merge field projection | 31 logical bits / 4 C++ bytes | behavior-equivalent dominant | 47/47 | 0.951146 |
| Mask-only approximate merge | 7 logical bits | broad 0-vs-1 LOAD exception | 45/47 | 0.940625 |
| Mask + exact chain depth, broad exception | 15 logical bits | chain dominant | 45/47 | 0.940661 |
| Exact affine/invariant predicate + chain | 20 logical bits | chain dominant | 47/47 | 0.951146 |
| Three-state chain depth | 14 logical bits | 0/1/deep chain dominant | 47/47 | 0.951146 |
| Remove MUL/OTHER presence flags | 12 logical bits | exact exception + chain | 47/47 | 0.951146 |
| Remove `non_none_count` | 10 logical bits | weakened invariant predicate | 45/47 | 0.940661 |
| Remove chain comparison | 10 logical bits / 2 C++ bytes | exact exception + LOAD-count fallback | **47/47** | **0.951111** |
| Remove affine/invariant exception | 7 logical bits | LOAD-count dominant only | 43/47 | 0.938007 |

The failed `non_none_count` and affine-exception ablations identify the lower
boundary for this data set. A one-byte LOAD mask cannot preserve both CC's
dependent chain and the affine base-plus-index reconciliation.

## Final propagated state

The final `register_fingerprint` stores four semantic fields:

| Field | Bits | Purpose |
|---|---:|---|
| `valid` | 1 | distinguishes an empty/simple address from an affine no-LOAD chain |
| `has_affine_op` | 1 | recognizes the local-affine side of a two-source merge |
| `non_none_count` | 2 | saturated 0/1/2+, recognizes a single invariant-base LOAD |
| `recent_load_mask` | 6 | LOAD positions in the last six actual tokens |
| **Total** | **10** | packed into a 2-byte C++ object |

Every non-NONE token shifts `recent_load_mask`; LOAD sets bit zero; ADD/LEA/SHIFT
sets `has_affine_op`; and `non_none_count` saturates at 2. There is no full token
history, operation counter vector, depth, complexity, source count, last token,
or load-chain counter.

The final two-source merge is:

1. return the valid side if only one side is valid;
2. choose local affine over a single invariant-base LOAD, symmetrically;
3. otherwise choose the side with more LOADs in the recent six-token mask;
4. retain the left side on a tie.

## Minimal classifier

The deterministic search evaluated 1/3-tree forests, depths 2 through 6, then
performed backward feature elimination. The minimum accepted model is a single
depth-2 tree with three Boolean decisions and seven total nodes:

```text
invalid             -> SIMPLE
valid, LOAD count 0 -> AFFINE
valid, LOAD count 1 -> DEP_1
valid, LOAD count 2+-> DEP_DEEP
```

This is a one-tree degenerate Boolean Forest and requires no multi-tree vote.
The search result is recorded in `model/minimal_fingerprint_search.json`.

## Resource comparison

| Resource proxy | Original `ChampSim_riscv` | Final scheme 1 | Reduction |
|---|---:|---:|---:|
| semantic register state | 74 bits | 10 bits | 86.5% |
| C++ state object | 12 bytes (ABI layout) | 2 bytes (`static_assert`) | 83.3% |
| 256-entry shadow table | 3072 bytes | 512 bytes | 83.3% |
| classifier inputs | 27 Boolean features | 3 decisions | 88.9% |
| trees | 7 | 1 | 85.7% |
| pruned tree nodes | 75 | 7 | 90.7% |
| PC-dominant accuracy | 47/47 | 47/47 | unchanged |
| dynamic accuracy | 0.958602 | 0.951111 | -0.007491 |

These are structural storage/node proxies, not RTL synthesis results. Exact
area, timing, and power still require both designs to be expressed in the same
RTL style and synthesized with the same library and constraints.

## Reproduction

```bash
python3 experiments/scheme1_feature_fingerprint_workspace/scripts/search_minimal_fingerprint_forest.py \
  --data-dir experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets \
  --manual-md experiments/riscv_manual_semantics_47.md \
  --output experiments/scheme1_feature_fingerprint_workspace/model/minimal_fingerprint_search.json \
  --per-pc-samples 1000

cd experiments/scheme1_feature_fingerprint_workspace/ChampSim_riscv_feature_fp
python3 ./config.sh champsim_config.json
make -j4 bin/champsim
cd ../../..
python3 experiments/scheme1_feature_fingerprint_workspace/scripts/run_feature_fp_traces.py
```

Final closed-loop result: 1,182,589 labeled dynamic instances, 0.951111 dynamic
accuracy, and 47/47 PC-dominant agreement.

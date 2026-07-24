# Scheme 1 Result Index

## Current

- `full_trace_summary.md/json`: final 10-bit fingerprint and 7-node classifier;
  0.951111 dynamic accuracy and 47/47 PC dominant accuracy.
- `../minimal_fingerprint_experiment.md`: field/RF ablations and resource comparison.
- `../model/minimal_fingerprint_search.json`: deterministic minimum-model search output.

## Ablations

The consolidated ablation results are retained in
`../minimal_fingerprint_experiment.md`. Intermediate summary files, superseded
training reports, and their generated models were removed because they do not
describe the classifier currently compiled into `ChampSim_riscv_feature_fp`.

## Rebuildable outputs

`full_trace_datasets/`, `full_trace_outs/`, and `../generated/` are intentionally
ignored. Recreate them with the scripts documented in
`../scheme1_feature_fingerprint_experiment.md`.

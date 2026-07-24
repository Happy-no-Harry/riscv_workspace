# Feature Fingerprint Full Trace Rerun

- ChampSim: `experiments/scheme1_feature_fingerprint_workspace/ChampSim_riscv_feature_fp/bin/champsim`
- datasets: `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets`
- dynamic accuracy on labeled rows: 0.951111
- labeled dynamic rows: 1182589
- PC dominant matches: 47/47
- overall distribution: {'AFFINE': 935795, 'DEP_1': 322299, 'DEP_DEEP': 220721, 'SIMPLE': 75434}

## Runs

| Trace | Dataset | Stdout |
|---|---|---|
| `load_seq_sum_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/load_seq_sum_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/load_seq_sum_500k.out` |
| `load_stride_sum_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/load_stride_sum_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/load_stride_sum_500k.out` |
| `load_gather_sum_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/load_gather_sum_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/load_gather_sum_500k.out` |
| `load_chase_sum_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/load_chase_sum_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/load_chase_sum_500k.out` |
| `atax_func_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/atax_func_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/atax_func_500k.out` |
| `bicg_func_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/bicg_func_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/bicg_func_500k.out` |
| `mvt_func_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/mvt_func_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/mvt_func_500k.out` |
| `bfs_bustep_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/bfs_bustep_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/bfs_bustep_500k.out` |
| `pr_g10_precall_1m` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/pr_g10_precall_1m.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/pr_g10_precall_1m.out` |
| `cc_g12_afforest_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/cc_g12_afforest_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/cc_g12_afforest_500k.out` |
| `bc_g12_brandes_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/bc_g12_brandes_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/bc_g12_brandes_500k.out` |
| `pr_spmv_g12_pull_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/pr_spmv_g12_pull_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/pr_spmv_g12_pull_500k.out` |
| `tc_g12_hybrid_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/tc_g12_hybrid_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/tc_g12_hybrid_500k.out` |
| `tc_g12_triangle_500k` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets/tc_g12_triangle_500k.csv` | `experiments/scheme1_feature_fingerprint_workspace/results/full_trace_outs/tc_g12_triangle_500k.out` |

## Per-PC Results

| Trace | PC | Manual | Dominant | Match | Samples | Distribution |
|---|---:|---|---|---:|---:|---|
| atax_func_500k | `0x10280` | AFFINE | AFFINE | 1 | 31807 | AFFINE:31796 / SIMPLE:11 |
| atax_func_500k | `0x10284` | AFFINE | AFFINE | 1 | 31807 | AFFINE:31796 / SIMPLE:11 |
| bc_g12_brandes_500k | `0x1252c` | AFFINE | AFFINE | 1 | 25392 | AFFINE:24029 / DEP_DEEP:911 / DEP_1:450 / SIMPLE:2 |
| bc_g12_brandes_500k | `0x12538` | DEP_1 | DEP_1 | 1 | 25392 | DEP_1:24698 / DEP_DEEP:692 / SIMPLE:2 |
| bc_g12_brandes_500k | `0x1257c` | AFFINE | AFFINE | 1 | 10569 | AFFINE:10476 / DEP_1:90 / SIMPLE:3 |
| bfs_bustep_500k | `0x1279c` | AFFINE | AFFINE | 1 | 4045 | AFFINE:4021 / DEP_1:17 / SIMPLE:7 |
| bfs_bustep_500k | `0x127a8` | SIMPLE | SIMPLE | 1 | 1780 | SIMPLE:1780 |
| bfs_bustep_500k | `0x127b8` | AFFINE | AFFINE | 1 | 1780 | AFFINE:1774 / SIMPLE:6 |
| bfs_bustep_500k | `0x127bc` | AFFINE | AFFINE | 1 | 1780 | AFFINE:1774 / SIMPLE:6 |
| bfs_bustep_500k | `0x127c4` | SIMPLE | SIMPLE | 1 | 1282 | SIMPLE:1282 |
| bfs_bustep_500k | `0x127d0` | DEP_1 | DEP_1 | 1 | 1480 | DEP_1:1474 / SIMPLE:6 |
| bfs_bustep_500k | `0x127e4` | DEP_DEEP | DEP_DEEP | 1 | 1480 | DEP_DEEP:1442 / DEP_1:32 / SIMPLE:6 |
| bfs_bustep_500k | `0x12800` | AFFINE | AFFINE | 1 | 1240 | AFFINE:1235 / SIMPLE:5 |
| bicg_func_500k | `0x102a0` | AFFINE | AFFINE | 1 | 32123 | AFFINE:32113 / SIMPLE:10 |
| bicg_func_500k | `0x102a4` | AFFINE | AFFINE | 1 | 32123 | AFFINE:32113 / SIMPLE:10 |
| bicg_func_500k | `0x102a8` | AFFINE | AFFINE | 1 | 32123 | AFFINE:28220 / SIMPLE:3903 |
| bicg_func_500k | `0x102c0` | AFFINE | AFFINE | 1 | 32124 | AFFINE:32114 / SIMPLE:10 |
| bicg_func_500k | `0x102c4` | AFFINE | AFFINE | 1 | 32124 | AFFINE:32115 / SIMPLE:9 |
| bicg_func_500k | `0x102c8` | AFFINE | AFFINE | 1 | 32124 | AFFINE:28220 / SIMPLE:3904 |
| cc_g12_afforest_500k | `0x10900` | AFFINE | AFFINE | 1 | 8138 | AFFINE:8136 / SIMPLE:2 |
| cc_g12_afforest_500k | `0x10904` | AFFINE | AFFINE | 1 | 8138 | AFFINE:8136 / SIMPLE:2 |
| cc_g12_afforest_500k | `0x10924` | DEP_1 | DEP_1 | 1 | 6202 | DEP_1:6200 / SIMPLE:1 / AFFINE:1 |
| cc_g12_afforest_500k | `0x10928` | AFFINE | AFFINE | 1 | 6202 | AFFINE:6201 / SIMPLE:1 |
| cc_g12_afforest_500k | `0x10934` | DEP_DEEP | DEP_DEEP | 1 | 6202 | DEP_DEEP:6200 / SIMPLE:1 / DEP_1:1 |
| cc_g12_afforest_500k | `0x10978` | DEP_1 | DEP_1 | 1 | 6169 | DEP_1:4506 / DEP_DEEP:1663 |
| cc_g12_afforest_500k | `0x10998` | AFFINE | AFFINE | 1 | 8192 | AFFINE:8192 |
| cc_g12_afforest_500k | `0x109a4` | DEP_1 | DEP_1 | 1 | 8192 | DEP_1:8192 |
| load_chase_sum_500k | `0x10270` | DEP_DEEP | DEP_DEEP | 1 | 89961 | DEP_DEEP:89933 / SIMPLE:27 / DEP_1:1 |
| load_chase_sum_500k | `0x10278` | DEP_DEEP | DEP_DEEP | 1 | 89962 | DEP_DEEP:89933 / SIMPLE:28 / DEP_1:1 |
| load_gather_sum_500k | `0x101d8` | AFFINE | AFFINE | 1 | 64257 | AFFINE:64237 / SIMPLE:20 |
| load_gather_sum_500k | `0x101e8` | DEP_1 | DEP_1 | 1 | 64257 | DEP_1:64238 / SIMPLE:19 |
| load_seq_sum_500k | `0x1018c` | AFFINE | AFFINE | 1 | 1160 | AFFINE:1160 |
| load_stride_sum_500k | `0x10194` | AFFINE | AFFINE | 1 | 583 | AFFINE:583 |
| mvt_func_500k | `0x102a8` | AFFINE | AFFINE | 1 | 64247 | AFFINE:64230 / SIMPLE:17 |
| mvt_func_500k | `0x102ac` | AFFINE | AFFINE | 1 | 64246 | AFFINE:64229 / SIMPLE:17 |
| pr_g10_precall_1m | `0x121c0` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4431 / DEP_1:24 |
| pr_g10_precall_1m | `0x121c4` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4431 / DEP_1:24 |
| pr_g10_precall_1m | `0x121d0` | AFFINE | AFFINE | 1 | 91931 | AFFINE:73877 / DEP_1:18011 / DEP_DEEP:40 / SIMPLE:3 |
| pr_g10_precall_1m | `0x121e0` | DEP_1 | DEP_1 | 1 | 91931 | DEP_1:81572 / DEP_DEEP:10357 / SIMPLE:2 |
| pr_g10_precall_1m | `0x121f4` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4430 / DEP_1:24 / SIMPLE:1 |
| pr_spmv_g12_pull_500k | `0x121e0` | AFFINE | AFFINE | 1 | 59174 | AFFINE:50289 / DEP_1:8882 / SIMPLE:3 |
| pr_spmv_g12_pull_500k | `0x121f0` | DEP_1 | DEP_1 | 1 | 59174 | DEP_1:53995 / DEP_DEEP:5177 / SIMPLE:2 |
| pr_spmv_g12_pull_500k | `0x12204` | AFFINE | AFFINE | 1 | 2396 | AFFINE:2395 / SIMPLE:1 |
| tc_g12_triangle_500k | `0x1c940` | AFFINE | AFFINE | 1 | 8091 | AFFINE:6673 / DEP_1:1418 |
| tc_g12_triangle_500k | `0x1c954` | DEP_1 | DEP_1 | 1 | 8091 | DEP_1:7252 / DEP_DEEP:838 / SIMPLE:1 |
| tc_g12_triangle_500k | `0x1ca04` | AFFINE | AFFINE | 1 | 5241 | AFFINE:4800 / DEP_1:441 |
| tc_g12_triangle_500k | `0x1ca18` | AFFINE | AFFINE | 1 | 14512 | AFFINE:13850 / DEP_1:662 |

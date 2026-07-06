# RISC-V TrackMaker Classification Report

This report uses RISC-V binaries generated from the same source families as `ChampSim_riscv/Track☆Maker`, the RISC-V-specific ChampSim copy in `ChampSim_riscv/bin/champsim`, and RISC-V trace windows anchored by dynamic first-hit counts for the mapped hotspot PCs when `experiments/anchored_windows.json` is present.

## Window Plan

| Program | Trace | Binary | Args | X86 reference skip | RISC-V used skip | Anchor PC | Anchor first seen | Trace first IP | Trace length | ChampSim window | Source reference |
|---|---|---|---|---:|---:|---:|---:|---:|---:|---|---|
| load_seq_sum | `load_seq_sum_500k` | `trackmaker_load_seq_sum` | `-` | 5410925 | 4196113 | `0x1018c` | 4196114 | `0x1018c` | 500000 | `-w 1000 -i 450000` | x86 load_seq_sum hot-loop window |
| load_stride_sum | `load_stride_sum_500k` | `trackmaker_load_stride_sum` | `-` | 25333831 | 20973345 | `0x10194` | 20973346 | `0x10194` | 500000 | `-w 1000 -i 450000` | x86 load_stride_sum hot-loop window |
| load_gather_sum | `load_gather_sum_500k` | `trackmaker_load_gather_sum` | `-` | 7508327 | 5769227 | `0x101d8` | 5769228 | `0x101d8` | 500000 | `-w 1000 -i 450000` | x86 gather hot-loop window |
| load_chase_sum | `load_chase_sum_500k` | `trackmaker_load_chase_sum` | `-` | 8294742 | 6555647 | `0x10270` | 6555648 | `0x10270` | 500000 | `-w 1000 -i 450000` | x86 pointer-chase hot-loop window |
| PolyBench/atax | `atax_func_500k` | `trackmaker_atax` | `-` | 60241123 | 112057957 | `0x10280` | 112057958 | `0x10280` | 500000 | `-w 1000 -i 450000` | x86 atax core-function window |
| PolyBench/bicg | `bicg_func_500k` | `trackmaker_bicg` | `-` | 60249158 | 112070603 | `0x102a0` | 112070604 | `0x102a0` | 500000 | `-w 1000 -i 450000` | x86 bicg core-function window |
| PolyBench/mvt | `mvt_func_500k` | `trackmaker_mvt` | `-` | 56287923 | 112092539 | `0x102a8` | 112092540 | `0x102a8` | 500000 | `-w 1000 -i 450000` | x86 mvt core-function window |
| GAPBS/bfs | `bfs_bustep_500k` | `bfs` | `-g 10 -n 1` | 14232772 | 11097497 | `0x1279c` | 11097498 | `0x1279c` | 500000 | `-w 1000 -i 120000` | x86 BUStep window |
| GAPBS/pr | `pr_g10_precall_1m` | `pr` | `-g 10 -n 1` | 14000000 | 11097195 | `0x121c0` | 11097196 | `0x121c0` | 1000000 | `-w 200000 -i 750000` | x86 PageRank pre-call window |
| GAPBS/cc | `cc_g12_afforest_500k` | `cc` | `-g 12 -n 1` | 49021493 | 50278041 | `0x10900` | 50278042 | `0x10900` | 500000 | `-w 1000 -i 450000` | x86 Afforest window |
| GAPBS/bc | `bc_g12_brandes_500k` | `bc` | `-g 12 -n 1` | 49024492 | 50291864 | `0x1252c` | 50291865 | `0x1252c` | 500000 | `-w 1000 -i 450000` | x86 Brandes/PBFS window |
| GAPBS/pr_spmv | `pr_spmv_g12_pull_500k` | `pr_spmv` | `-g 12 -n 1` | 49022725 | 50330328 | `0x121e0` | 50330329 | `0x121e0` | 500000 | `-w 1000 -i 450000` | x86 PageRankPull window |
| GAPBS/tc relabel/sort | `tc_g12_hybrid_500k` | `tc` | `-g 12 -n 1` | 48999091 | 48999091 | `-` | - | `0x136b8` | 500000 | `-w 1000 -i 450000` | x86 Hybrid relabel/sort window |
| GAPBS/tc triangle loop | `tc_g12_triangle_500k` | `tc` | `-g 12 -n 1` | 55650338 | 51060706 | `0x1c940` | 51060707 | `0x1c940` | 500000 | `-w 1000 -i 450000` | x86 Hybrid triangle-loop window |

## Per-Trace Summary

| Trace | Load-classified | Distribution |
|---|---:|---|
| `load_seq_sum_500k` | 1160 | AFFINE:1160 |
| `load_stride_sum_500k` | 583 | AFFINE:583 |
| `load_gather_sum_500k` | 128514 | DEP_1:64238 / AFFINE:64237 / SIMPLE:39 |
| `load_chase_sum_500k` | 179923 | DEP_DEEP:179866 / SIMPLE:55 / AFFINE:2 |
| `atax_func_500k` | 148770 | AFFINE:144740 / SIMPLE:4030 |
| `bicg_func_500k` | 192741 | AFFINE:184895 / SIMPLE:7846 |
| `mvt_func_500k` | 128509 | AFFINE:128475 / SIMPLE:34 |
| `bfs_bustep_500k` | 25340 | AFFINE:12698 / SIMPLE:9063 / DEP_1:1842 / DEP_DEEP:1737 |
| `pr_g10_precall_1m` | 206153 | AFFINE:100491 / DEP_1:95261 / DEP_DEEP:10377 / SIMPLE:24 |
| `cc_g12_afforest_500k` | 94131 | AFFINE:35865 / DEP_1:23636 / DEP_DEEP:17697 / SIMPLE:16933 |
| `bc_g12_brandes_500k` | 108887 | DEP_1:50013 / AFFINE:35962 / SIMPLE:21784 / DEP_DEEP:1128 |
| `pr_spmv_g12_pull_500k` | 125536 | AFFINE:60586 / DEP_1:59767 / DEP_DEEP:5177 / SIMPLE:6 |
| `tc_g12_hybrid_500k` | 111965 | AFFINE:98196 / SIMPLE:7743 / DEP_1:6026 |
| `tc_g12_triangle_500k` | 102037 | AFFINE:78823 / DEP_1:11390 / SIMPLE:7877 / DEP_DEEP:3947 |

## Hot PC Summary

Top 12 RISC-V load PCs per trace, ranked by simulated-window load samples.

| Trace | PC | Samples | Dominant class | Dominance | Distribution |
|---|---:|---:|---|---:|---|
| `load_seq_sum_500k` | `0x1018c` | 1160 | AFFINE | 100.00% | AFFINE:1160 |
| `load_stride_sum_500k` | `0x10194` | 583 | AFFINE | 100.00% | AFFINE:583 |
| `load_gather_sum_500k` | `0x101d8` | 64257 | AFFINE | 99.97% | AFFINE:64237 / SIMPLE:20 |
| `load_gather_sum_500k` | `0x101e8` | 64257 | DEP_1 | 99.97% | DEP_1:64238 / SIMPLE:19 |
| `load_chase_sum_500k` | `0x10278` | 89962 | DEP_DEEP | 99.97% | DEP_DEEP:89933 / SIMPLE:28 / AFFINE:1 |
| `load_chase_sum_500k` | `0x10270` | 89961 | DEP_DEEP | 99.97% | DEP_DEEP:89933 / SIMPLE:27 / AFFINE:1 |
| `atax_func_500k` | `0x10280` | 31807 | AFFINE | 99.97% | AFFINE:31796 / SIMPLE:11 |
| `atax_func_500k` | `0x10284` | 31807 | AFFINE | 99.97% | AFFINE:31796 / SIMPLE:11 |
| `atax_func_500k` | `0x102b8` | 28380 | AFFINE | 100.00% | AFFINE:28380 |
| `atax_func_500k` | `0x102bc` | 28380 | AFFINE | 100.00% | AFFINE:28380 |
| `atax_func_500k` | `0x102c0` | 28380 | AFFINE | 85.91% | AFFINE:24381 / SIMPLE:3999 |
| `atax_func_500k` | `0x1029c` | 8 | AFFINE | 87.50% | AFFINE:7 / SIMPLE:1 |
| `atax_func_500k` | `0x102a0` | 8 | SIMPLE | 100.00% | SIMPLE:8 |
| `bicg_func_500k` | `0x102c0` | 32124 | AFFINE | 99.97% | AFFINE:32114 / SIMPLE:10 |
| `bicg_func_500k` | `0x102c4` | 32124 | AFFINE | 99.97% | AFFINE:32115 / SIMPLE:9 |
| `bicg_func_500k` | `0x102c8` | 32124 | AFFINE | 87.85% | AFFINE:28220 / SIMPLE:3904 |
| `bicg_func_500k` | `0x102a0` | 32123 | AFFINE | 99.97% | AFFINE:32113 / SIMPLE:10 |
| `bicg_func_500k` | `0x102a4` | 32123 | AFFINE | 99.97% | AFFINE:32113 / SIMPLE:10 |
| `bicg_func_500k` | `0x102a8` | 32123 | AFFINE | 87.85% | AFFINE:28220 / SIMPLE:3903 |
| `mvt_func_500k` | `0x102a8` | 64247 | AFFINE | 99.97% | AFFINE:64230 / SIMPLE:17 |
| `mvt_func_500k` | `0x102ac` | 64246 | AFFINE | 99.97% | AFFINE:64229 / SIMPLE:17 |
| `mvt_func_500k` | `0x1029c` | 16 | AFFINE | 100.00% | AFFINE:16 |
| `bfs_bustep_500k` | `0x1279c` | 4045 | AFFINE | 99.73% | AFFINE:4034 / SIMPLE:7 / DEP_1:4 |
| `bfs_bustep_500k` | `0x12aa0` | 2048 | SIMPLE | 100.00% | SIMPLE:2048 |
| `bfs_bustep_500k` | `0x12ab0` | 2048 | AFFINE | 100.00% | AFFINE:2048 |
| `bfs_bustep_500k` | `0x127a8` | 1780 | SIMPLE | 100.00% | SIMPLE:1780 |
| `bfs_bustep_500k` | `0x127b8` | 1780 | AFFINE | 99.66% | AFFINE:1774 / SIMPLE:6 |
| `bfs_bustep_500k` | `0x127bc` | 1780 | AFFINE | 99.66% | AFFINE:1774 / SIMPLE:6 |
| `bfs_bustep_500k` | `0x127d0` | 1480 | DEP_1 | 99.59% | DEP_1:1474 / SIMPLE:6 |
| `bfs_bustep_500k` | `0x127e4` | 1480 | DEP_DEEP | 97.43% | DEP_DEEP:1442 / DEP_1:32 / SIMPLE:6 |
| `bfs_bustep_500k` | `0x127c4` | 1282 | SIMPLE | 100.00% | SIMPLE:1282 |
| `bfs_bustep_500k` | `0x12800` | 1240 | AFFINE | 99.60% | AFFINE:1235 / SIMPLE:5 |
| `bfs_bustep_500k` | `0x12814` | 1240 | SIMPLE | 100.00% | SIMPLE:1240 |
| `bfs_bustep_500k` | `0x12fec` | 1024 | AFFINE | 99.41% | AFFINE:1018 / DEP_1:5 / DEP_DEEP:1 |
| `pr_g10_precall_1m` | `0x121d0` | 91931 | AFFINE | 85.08% | AFFINE:78219 / DEP_1:13689 / DEP_DEEP:20 / SIMPLE:3 |
| `pr_g10_precall_1m` | `0x121e0` | 91931 | DEP_1 | 88.73% | DEP_1:81572 / DEP_DEEP:10357 / SIMPLE:2 |
| `pr_g10_precall_1m` | `0x121c0` | 4455 | AFFINE | 100.00% | AFFINE:4455 |
| `pr_g10_precall_1m` | `0x121c4` | 4455 | AFFINE | 100.00% | AFFINE:4455 |
| `pr_g10_precall_1m` | `0x121f0` | 4455 | AFFINE | 99.98% | AFFINE:4454 / SIMPLE:1 |
| `pr_g10_precall_1m` | `0x121f4` | 4455 | AFFINE | 99.98% | AFFINE:4454 / SIMPLE:1 |
| `pr_g10_precall_1m` | `0x121fc` | 4455 | AFFINE | 99.98% | AFFINE:4454 / SIMPLE:1 |
| `pr_g10_precall_1m` | `0x121a4` | 4 | SIMPLE | 100.00% | SIMPLE:4 |
| `pr_g10_precall_1m` | `0x121a8` | 4 | SIMPLE | 100.00% | SIMPLE:4 |
| `pr_g10_precall_1m` | `0x121ac` | 4 | SIMPLE | 100.00% | SIMPLE:4 |
| `pr_g10_precall_1m` | `0x12250` | 4 | SIMPLE | 100.00% | SIMPLE:4 |
| `cc_g12_afforest_500k` | `0x10998` | 8192 | AFFINE | 100.00% | AFFINE:8192 |
| `cc_g12_afforest_500k` | `0x109a4` | 8192 | DEP_1 | 100.00% | DEP_1:8192 |
| `cc_g12_afforest_500k` | `0x10900` | 8138 | AFFINE | 99.98% | AFFINE:8136 / SIMPLE:2 |
| `cc_g12_afforest_500k` | `0x10904` | 8138 | AFFINE | 99.98% | AFFINE:8136 / SIMPLE:2 |
| `cc_g12_afforest_500k` | `0x10924` | 6202 | DEP_1 | 99.97% | DEP_1:6200 / SIMPLE:1 / AFFINE:1 |
| `cc_g12_afforest_500k` | `0x10928` | 6202 | AFFINE | 99.98% | AFFINE:6201 / SIMPLE:1 |
| `cc_g12_afforest_500k` | `0x10934` | 6202 | DEP_DEEP | 99.97% | DEP_DEEP:6200 / SIMPLE:1 / DEP_1:1 |
| `cc_g12_afforest_500k` | `0x10978` | 6169 | DEP_1 | 73.04% | DEP_1:4506 / DEP_DEEP:1663 |
| `cc_g12_afforest_500k` | `0x109c0` | 3436 | DEP_DEEP | 100.00% | DEP_DEEP:3436 |
| `cc_g12_afforest_500k` | `0x10954` | 1440 | DEP_DEEP | 100.00% | DEP_DEEP:1440 |
| `cc_g12_afforest_500k` | `0x10958` | 1440 | DEP_1 | 100.00% | DEP_1:1440 |
| `cc_g12_afforest_500k` | `0x12ff4` | 1024 | DEP_1 | 100.00% | DEP_1:1024 |
| `bc_g12_brandes_500k` | `0x1252c` | 25392 | AFFINE | 94.63% | AFFINE:24029 / DEP_1:1128 / DEP_DEEP:233 / SIMPLE:2 |
| `bc_g12_brandes_500k` | `0x12538` | 25392 | DEP_1 | 97.27% | DEP_1:24698 / DEP_DEEP:692 / SIMPLE:2 |
| `bc_g12_brandes_500k` | `0x1255c` | 10569 | DEP_1 | 99.97% | DEP_1:10566 / SIMPLE:3 |
| `bc_g12_brandes_500k` | `0x12560` | 10569 | DEP_1 | 98.67% | DEP_1:10428 / DEP_DEEP:138 / SIMPLE:3 |
| `bc_g12_brandes_500k` | `0x12564` | 10569 | SIMPLE | 100.00% | SIMPLE:10569 |
| `bc_g12_brandes_500k` | `0x1257c` | 10569 | AFFINE | 99.52% | AFFINE:10518 / DEP_1:48 / SIMPLE:3 |
| `bc_g12_brandes_500k` | `0x12548` | 10568 | SIMPLE | 100.00% | SIMPLE:10568 |
| `bc_g12_brandes_500k` | `0x126a4` | 2695 | DEP_1 | 98.18% | DEP_1:2646 / DEP_DEEP:47 / SIMPLE:2 |
| `bc_g12_brandes_500k` | `0x92b68` | 565 | AFFINE | 100.00% | AFFINE:565 |
| `bc_g12_brandes_500k` | `0x92b6c` | 565 | AFFINE | 100.00% | AFFINE:565 |
| `bc_g12_brandes_500k` | `0x12504` | 233 | AFFINE | 96.57% | AFFINE:225 / DEP_1:8 |
| `bc_g12_brandes_500k` | `0x12508` | 233 | SIMPLE | 100.00% | SIMPLE:233 |
| `pr_spmv_g12_pull_500k` | `0x121e0` | 59174 | AFFINE | 90.24% | AFFINE:53399 / DEP_1:5772 / SIMPLE:3 |
| `pr_spmv_g12_pull_500k` | `0x121f0` | 59174 | DEP_1 | 91.25% | DEP_1:53995 / DEP_DEEP:5177 / SIMPLE:2 |
| `pr_spmv_g12_pull_500k` | `0x121d0` | 2396 | AFFINE | 100.00% | AFFINE:2396 |
| `pr_spmv_g12_pull_500k` | `0x121d4` | 2396 | AFFINE | 100.00% | AFFINE:2396 |
| `pr_spmv_g12_pull_500k` | `0x12204` | 2396 | AFFINE | 99.96% | AFFINE:2395 / SIMPLE:1 |
| `tc_g12_hybrid_500k` | `0x13684` | 15002 | AFFINE | 98.44% | AFFINE:14768 / DEP_1:220 / SIMPLE:14 |
| `tc_g12_hybrid_500k` | `0x11450` | 12138 | AFFINE | 100.00% | AFFINE:12138 |
| `tc_g12_hybrid_500k` | `0x1145c` | 9675 | AFFINE | 100.00% | AFFINE:9675 |
| `tc_g12_hybrid_500k` | `0x13270` | 7712 | AFFINE | 99.01% | AFFINE:7636 / DEP_1:76 |
| `tc_g12_hybrid_500k` | `0x1326c` | 7647 | AFFINE | 98.72% | AFFINE:7549 / DEP_1:98 |
| `tc_g12_hybrid_500k` | `0x11474` | 7305 | AFFINE | 100.00% | AFFINE:7305 |
| `tc_g12_hybrid_500k` | `0x11478` | 7305 | AFFINE | 100.00% | AFFINE:7305 |
| `tc_g12_hybrid_500k` | `0x1147c` | 7305 | AFFINE | 54.91% | AFFINE:4011 / SIMPLE:3294 |
| `tc_g12_hybrid_500k` | `0x136a0` | 6249 | AFFINE | 97.22% | AFFINE:6075 / DEP_1:166 / SIMPLE:8 |
| `tc_g12_hybrid_500k` | `0x136a4` | 6249 | AFFINE | 97.22% | AFFINE:6075 / DEP_1:166 / SIMPLE:8 |
| `tc_g12_hybrid_500k` | `0x91744` | 2844 | AFFINE | 100.00% | AFFINE:2844 |
| `tc_g12_hybrid_500k` | `0x136d4` | 2083 | AFFINE | 96.50% | AFFINE:2010 / DEP_1:73 |
| `tc_g12_triangle_500k` | `0x1ca18` | 14512 | AFFINE | 100.00% | AFFINE:14512 |
| `tc_g12_triangle_500k` | `0x11450` | 9758 | AFFINE | 99.96% | AFFINE:9754 / SIMPLE:4 |
| `tc_g12_triangle_500k` | `0x1c940` | 8091 | AFFINE | 84.62% | AFFINE:6847 / DEP_1:1244 |
| `tc_g12_triangle_500k` | `0x1c954` | 8091 | DEP_1 | 89.63% | DEP_1:7252 / DEP_DEEP:838 / SIMPLE:1 |
| `tc_g12_triangle_500k` | `0x1145c` | 8016 | AFFINE | 99.99% | AFFINE:8015 / SIMPLE:1 |
| `tc_g12_triangle_500k` | `0x11474` | 5576 | AFFINE | 99.98% | AFFINE:5575 / SIMPLE:1 |
| `tc_g12_triangle_500k` | `0x11478` | 5576 | AFFINE | 99.98% | AFFINE:5575 / SIMPLE:1 |
| `tc_g12_triangle_500k` | `0x1147c` | 5576 | AFFINE | 55.00% | AFFINE:3067 / SIMPLE:2509 |
| `tc_g12_triangle_500k` | `0x1ca04` | 5241 | AFFINE | 100.00% | AFFINE:5241 |
| `tc_g12_triangle_500k` | `0x1ca08` | 5241 | AFFINE | 100.00% | AFFINE:5241 |
| `tc_g12_triangle_500k` | `0x91744` | 4768 | AFFINE | 100.00% | AFFINE:4768 |
| `tc_g12_triangle_500k` | `0x1cbcc` | 2860 | AFFINE | 92.66% | AFFINE:2650 / DEP_1:210 |

## Notes

- RISC-V PC values are not comparable to the x86 PC values in the original manual table; this report therefore re-discovers hot PCs from the RISC-V CSVs.
- Classification is produced by the RISC-V Boolean Forest by default (`ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc`). Rebuild `ChampSim_riscv` with `CPPFLAGS=-DTRACKMAKER_USE_MANUAL_CLASSIFIER` to switch back to the handwritten TrackMaker logic in `ChampSim_riscv/src/ooo_cpu.cc`.
- The QEMU plugin writes neutral RISC-V records: primary trace PC/memory fields plus optrace raw instruction words. RISC-V register, branch, RVC, and TrackMaker-token semantics are reconstructed inside `ChampSim_riscv`.
- Formal 50-PC traces use `start_at_targets=1`: the QEMU plugin waits until the first mapped RISC-V hotspot PC is executed, starts writing in the same run, and the runner checks that `Trace first IP == Anchor PC`.
- Trace generation is launched with `setarch x86_64 -R` when available and QEMU `-seed 1` to stabilize addresses and QEMU randomness. The formal window does not replay an earlier dynamic skip; it starts in the same run that reaches the target PC.
- Candidate-skip search is disabled by default and is available only with `--allow-fallback-windows`; `tc_g12_hybrid_500k` is a reference-only trace with no mapped 50-PC target and is not used by the 50-PC accuracy table.
- Benchmark code is compiled with `-march=rv64imafd -mabi=lp64d` and without `c` in the requested ISA string. Some statically linked runtime code may still contain compressed instructions; `ChampSim_riscv` decodes the RVC subset used by these workloads.
- Trace files, CSV datasets, compiled RISC-V binaries, and simulator stdout are rebuildable and ignored by git; this markdown is the compact tracked result.

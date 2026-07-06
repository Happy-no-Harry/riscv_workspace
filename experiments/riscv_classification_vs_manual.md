# RISC-V 人工热点 PC 对照表

本表以 `workplace/classification_vs_manual_new.md` 的 50 个 x86 人工热点为基准，按源码/反汇编角色映射到 RISC-V 编译结果中的相应 load PC；`RISC-V current` 来自 `ChampSim_riscv/bin/champsim` 的手写 TrackMaker 分类逻辑。

说明：`Expected` 使用 x86 人工表中的 `Prefetchability class`；`Strict match` 要求类别完全一致；`Coarse match` 把 `DEP_1` 和 `DEP_DEEP` 视为同一类 dependent。

| Program | Trace | x86 PC | RISC-V PC | Source role | Expected | RISC-V current | Strict | Coarse | Samples | Distribution | Note |
|---|---|---:|---:|---|---|---|---:|---:|---:|---|---|
| load_seq_sum | `load_seq_sum_500k` | `0x400550` | `0x1018c` | sequential array load | AFFINE | AFFINE (100.00%) | Y | Y | 1160 | AFFINE:1160 |  |
| load_stride_sum | `load_stride_sum_500k` | `0x400550` | `0x10194` | fixed-stride array load | AFFINE | AFFINE (100.00%) | Y | Y | 583 | AFFINE:583 |  |
| load_gather_sum | `load_gather_sum_500k` | `0x4005a0` | `0x101d8` | index array stream | AFFINE | AFFINE (99.97%) | Y | Y | 64257 | AFFINE:64237 / SIMPLE:20 |  |
| load_gather_sum | `load_gather_sum_500k` | `0x4005a6` | `0x101e8` | gathered data load | DEP_1 | DEP_1 (99.97%) | Y | Y | 64257 | DEP_1:64238 / SIMPLE:19 | Handwritten classifier keeps this as one load-derived chain despite explicit shift/add |
| load_chase_sum | `load_chase_sum_500k` | `0x400618` | `0x10270` | pointer-chase link load | DEP_DEEP | DEP_DEEP (99.97%) | Y | Y | 89961 | DEP_DEEP:89933 / SIMPLE:27 / AFFINE:1 |  |
| load_chase_sum | `load_chase_sum_500k` | `0x40061c` | `0x10278` | pointer-chase payload/load-use load | DEP_DEEP | DEP_DEEP (99.97%) | Y | Y | 89962 | DEP_DEEP:89933 / SIMPLE:28 / AFFINE:1 |  |
| PolyBench/atax | `atax_func_500k` | `0x4008f8` | `0x10280` | A row stream in dot product | AFFINE | AFFINE (99.97%) | Y | Y | 31807 | AFFINE:31796 / SIMPLE:11 |  |
| PolyBench/atax | `atax_func_500k` | `0x4008fe` | `0x10284` | x vector stream in dot product | AFFINE | AFFINE (99.97%) | Y | Y | 31807 | AFFINE:31796 / SIMPLE:11 |  |
| PolyBench/bicg | `bicg_func_500k` | `0x400908` | `0x102a0` | A/x/s/q fused loop load | AFFINE | AFFINE (99.97%) | Y | Y | 32123 | AFFINE:32113 / SIMPLE:10 |  |
| PolyBench/bicg | `bicg_func_500k` | `0x40090e` | `0x102a4` | A/x/s/q fused loop load | AFFINE | AFFINE (99.97%) | Y | Y | 32123 | AFFINE:32113 / SIMPLE:10 |  |
| PolyBench/bicg | `bicg_func_500k` | `0x400913` | `0x102a8` | A/x/s/q fused loop load | AFFINE | AFFINE (87.85%) | Y | Y | 32123 | AFFINE:28220 / SIMPLE:3903 |  |
| PolyBench/bicg | `bicg_func_500k` | `0x40091f` | `0x102c0` | A/x/s/q fused loop load | AFFINE | AFFINE (99.97%) | Y | Y | 32124 | AFFINE:32114 / SIMPLE:10 |  |
| PolyBench/bicg | `bicg_func_500k` | `0x400924` | `0x102c4` | A/x/s/q fused loop load | AFFINE | AFFINE (99.97%) | Y | Y | 32124 | AFFINE:32115 / SIMPLE:9 |  |
| PolyBench/bicg | `bicg_func_500k` | `0x40092f` | `0x102c8` | A/x/s/q fused loop load | AFFINE | AFFINE (87.85%) | Y | Y | 32124 | AFFINE:28220 / SIMPLE:3904 |  |
| PolyBench/mvt | `mvt_func_500k` | `0x4008a0` | `0x102a8` | A row stream in first MVT loop | AFFINE | AFFINE (99.97%) | Y | Y | 64247 | AFFINE:64230 / SIMPLE:17 |  |
| PolyBench/mvt | `mvt_func_500k` | `0x4008a5` | `0x102ac` | x1 vector stream in first MVT loop | AFFINE | AFFINE (99.97%) | Y | Y | 64246 | AFFINE:64229 / SIMPLE:17 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x403800` | `0x1279c` | BUStep parent/frontier scan | AFFINE | AFFINE (99.73%) | Y | Y | 4045 | AFFINE:4034 / SIMPLE:7 / DEP_1:4 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x40380f` | `0x127a8` | BUStep row-index base load | SIMPLE | SIMPLE (100.00%) | Y | Y | 1780 | SIMPLE:1780 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x403813` | `0x127b8` | BUStep in_neigh row end | AFFINE | AFFINE (99.66%) | Y | Y | 1780 | AFFINE:1774 / SIMPLE:6 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x403817` | `0x127bc` | BUStep in_neigh row start | AFFINE | AFFINE (99.66%) | Y | Y | 1780 | AFFINE:1774 / SIMPLE:6 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x403821` | `0x127c4` | BUStep bitmap base load | SIMPLE | SIMPLE (100.00%) | Y | Y | 1282 | SIMPLE:1282 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x403839` | `0x127d0` | BUStep neighbor id load | DEP_1 | DEP_1 (99.59%) | Y | Y | 1480 | DEP_1:1474 / SIMPLE:6 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x403843` | `0x127e4` | BUStep bitmap word load | DEP_DEEP | DEP_DEEP (97.43%) | Y | Y | 1480 | DEP_DEEP:1442 / DEP_1:32 / SIMPLE:6 |  |
| GAPBS/bfs | `bfs_bustep_500k` | `0x403860` | `0x12800` | BUStep next bitmap read-modify-write load | AFFINE | AFFINE (99.60%) | Y | Y | 1240 | AFFINE:1235 / SIMPLE:5 |  |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d00` | `0x121c0` | PageRankPull in_neigh row end | AFFINE | AFFINE (100.00%) | Y | Y | 4455 | AFFINE:4455 |  |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d05` | `0x121c4` | PageRankPull in_neigh row start | AFFINE | AFFINE (100.00%) | Y | Y | 4455 | AFFINE:4455 |  |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d18` | `0x121d0` | PageRankPull neighbor id row scan | AFFINE | AFFINE (85.08%) | Y | Y | 91931 | AFFINE:78219 / DEP_1:13689 / DEP_DEEP:20 / SIMPLE:3 |  |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d1f` | `0x121e0` | PageRankPull contribution load | DEP_1 | DEP_1 (88.73%) | Y | Y | 91931 | DEP_1:81572 / DEP_DEEP:10357 / SIMPLE:2 |  |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d2e` | `NO_LOAD` | PageRankPull damping constant load | SIMPLE | MISSING | N | N | 0 | - | RISC-V keeps this value in FP register/immediate path |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d3f` | `0x121f4` | PageRankPull out-degree row access | AFFINE | AFFINE (99.98%) | Y | Y | 4455 | AFFINE:4454 / SIMPLE:1 |  |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d57` | `NO_LOAD` | PageRankPull abs mask memory operand | SIMPLE | MISSING | N | N | 0 | - | RISC-V emits fabs, not a load |
| GAPBS/pr | `pr_g10_precall_1m` | `0x403d62` | `NO_LOAD` | PageRankPull error accumulation stack operand | SIMPLE | MISSING | N | N | 0 | - | RISC-V keeps the accumulator in FP register |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x4041c0` | `0x10998` | Afforest parent compression load | AFFINE | AFFINE (100.00%) | Y | Y | 8192 | AFFINE:8192 |  |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x4041c6` | `0x109a4` | Afforest parent-of-parent load | DEP_1 | DEP_1 (100.00%) | Y | Y | 8192 | DEP_1:8192 |  |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x404150` | `0x10900` | Afforest row end load | AFFINE | AFFINE (99.98%) | Y | Y | 8138 | AFFINE:8136 / SIMPLE:2 |  |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x404155` | `0x10904` | Afforest row start load | AFFINE | AFFINE (99.98%) | Y | Y | 8138 | AFFINE:8136 / SIMPLE:2 |  |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x404173` | `0x10924` | Afforest neighbor id load | DEP_1 | DEP_1 (99.97%) | Y | Y | 6202 | DEP_1:6200 / SIMPLE:1 / AFFINE:1 |  |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x404176` | `0x10928` | Afforest parent[u] load | AFFINE | AFFINE (99.98%) | Y | Y | 6202 | AFFINE:6201 / SIMPLE:1 |  |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x404179` | `0x10934` | Afforest parent[v] load | DEP_DEEP | DEP_DEEP (99.97%) | Y | Y | 6202 | DEP_DEEP:6200 / SIMPLE:1 / DEP_1:1 |  |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x4041aa` | `0x10978` | Afforest union-find chase load | DEP_DEEP | DEP_1 (73.04%) | N | Y | 6169 | DEP_1:4506 / DEP_DEEP:1663 |  |
| GAPBS/bc | `bc_g12_brandes_500k` | `0x404c01` | `0x1252c` | PBFS neighbor id load | AFFINE | AFFINE (94.63%) | Y | Y | 25392 | AFFINE:24029 / DEP_1:1128 / DEP_DEEP:233 / SIMPLE:2 |  |
| GAPBS/bc | `bc_g12_brandes_500k` | `0x404c0b` | `0x12538` | PBFS depth/frontier state load | DEP_1 | DEP_1 (97.27%) | Y | Y | 25392 | DEP_1:24698 / DEP_DEEP:692 / SIMPLE:2 |  |
| GAPBS/bc | `bc_g12_brandes_500k` | `0x404be4` | `0x1257c` | PBFS bitmap/score update load | DEP_1 | AFFINE (99.52%) | N | N | 10569 | AFFINE:10518 / DEP_1:48 / SIMPLE:3 |  |
| GAPBS/pr_spmv | `pr_spmv_g12_pull_500k` | `0x4057a0` | `0x121e0` | PageRankPull neighbor id row scan | AFFINE | AFFINE (90.24%) | Y | Y | 59174 | AFFINE:53399 / DEP_1:5772 / SIMPLE:3 |  |
| GAPBS/pr_spmv | `pr_spmv_g12_pull_500k` | `0x4057a7` | `0x121f0` | PageRankPull contribution load | DEP_1 | DEP_1 (91.25%) | Y | Y | 59174 | DEP_1:53995 / DEP_DEEP:5177 / SIMPLE:2 |  |
| GAPBS/pr_spmv | `pr_spmv_g12_pull_500k` | `0x4057b9` | `0x12204` | PageRankPull old score load | AFFINE | AFFINE (99.96%) | Y | Y | 2396 | AFFINE:2395 / SIMPLE:1 |  |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x404a00` | `0x1c940` | RISC-V relabel/triangle-order row scan | AFFINE | AFFINE (84.62%) | Y | Y | 8091 | AFFINE:6847 / DEP_1:1244 |  |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x404a0e` | `0x1c954` | RISC-V relabel indirection load | DEP_1 | DEP_1 (89.63%) | Y | Y | 8091 | DEP_1:7252 / DEP_DEEP:838 / SIMPLE:1 |  |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x404a20` | `0x1ca04` | RISC-V relabel local sort load | AFFINE | AFFINE (100.00%) | Y | Y | 5241 | AFFINE:5241 |  |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x404a34` | `0x1ca18` | RISC-V relabel local insertion-sort load | AFFINE | AFFINE (100.00%) | Y | Y | 14512 | AFFINE:14512 |  |

## Accuracy Summary

- Total x86 manual hotspot roles: 50
- RISC-V roles with no load-PC counterpart: 3
- Strict accuracy, counting no-load counterparts as incorrect: 45/50 = 90.00%
- Coarse dependent accuracy, counting no-load counterparts as incorrect: 46/50 = 92.00%
- Strict accuracy over RISC-V load counterparts only: 45/47 = 95.74%
- Coarse dependent accuracy over RISC-V load counterparts only: 46/47 = 97.87%

## Notes

- `NO_LOAD` 表示 x86 的热点 memory operand 在 RISC-V 编译结果中没有对应 load 指令，例如常量/栈值被保存在浮点寄存器中。
- BFS、PR、CC、BC、PR-SPMV、TC 已使用 RISC-V 专用 skip 重新生成 trace，避免旧窗口中的启动/构图代码污染。
- TC 的 RISC-V 热点主要落在 `RelabelByDegree`/排序路径；这是当前 RISC-V 编译和执行阶段中与 x86 triangle-loop 窗口最接近且有足够样本的 load 片段。

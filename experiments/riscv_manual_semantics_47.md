# RISC-V 原生人工语义标注（47 个 load PC）

本表是 RISC-V 版本**独立**的人工语义标注，不再沿用 x86 人工表的 `Expected`。
依据：当前手写 TrackMaker 分类逻辑（`ChampSim/src/ooo_cpu.cc`）在 RISC-V 上被视为语义正确，
每个 PC 的 RISC-V 语义类 = 该 PC 在当前 trace 窗口的 dominant 分类（已用 `datasets/*.csv` 复算），
并与反汇编角色（`experiments/disassembly/*.asm`）交叉确认。`与 x86 不同` 列标记与 x86 借用标签不一致之处。

> 多模态 PC（dominance < 90%，如 `0x121d0`）的单一语义类取 dominant；其 row 开头/稳定扫描两段行为见 [same_pc_multimodal](../../workplace/same_pc_multimodal_prefetchability.md)。

## Hot PC Semantics

| 程序 | Trace | RISC-V PC | x86 PC | 源角色 | RISC-V 语义 | x86 标签 | 与 x86 不同 | 多模态 | 样本数 | 分布 |
|---|---|---:|---:|---|---|---|:--:|:--:|---:|---|
| load_seq_sum | `load_seq_sum_500k` | `0x1018c` | `0x400550` | 顺序数组 load | **AFFINE** | AFFINE |  |  | 1160 | AFFINE:1160 |
| load_stride_sum | `load_stride_sum_500k` | `0x10194` | `0x400550` | 定步长数组 load | **AFFINE** | AFFINE |  |  | 583 | AFFINE:583 |
| load_gather_sum | `load_gather_sum_500k` | `0x101d8` | `0x4005a0` | 索引数组 stream | **AFFINE** | AFFINE |  |  | 64254 | AFFINE:64234 / SIMPLE:20 |
| load_gather_sum | `load_gather_sum_500k` | `0x101e8` | `0x4005a6` | gather 数据 load | **DEP_1** | DEP_1 |  |  | 64254 | DEP_1:64235 / SIMPLE:19 |
| load_chase_sum | `load_chase_sum_500k` | `0x10270` | `0x400618` | 指针追逐 link load | **DEP_DEEP** | DEP_DEEP |  |  | 89955 | DEP_DEEP:89927 / SIMPLE:27 / DEP_1:1 |
| load_chase_sum | `load_chase_sum_500k` | `0x10278` | `0x40061c` | 指针追逐 payload/load-use load | **DEP_DEEP** | DEP_DEEP |  |  | 89955 | DEP_DEEP:89926 / SIMPLE:28 / DEP_1:1 |
| PolyBench/atax | `atax_func_500k` | `0x10280` | `0x4008f8` | 点积中 A 行 stream | **AFFINE** | AFFINE |  |  | 31807 | AFFINE:31796 / SIMPLE:11 |
| PolyBench/atax | `atax_func_500k` | `0x10284` | `0x4008fe` | 点积中 x 向量 stream | **AFFINE** | AFFINE |  |  | 31807 | AFFINE:31789 / SIMPLE:18 |
| PolyBench/bicg | `bicg_func_500k` | `0x102a0` | `0x400908` | A/x/s/q 融合循环 load | **AFFINE** | AFFINE |  |  | 32122 | AFFINE:32112 / SIMPLE:10 |
| PolyBench/bicg | `bicg_func_500k` | `0x102a4` | `0x40090e` | A/x/s/q 融合循环 load | **AFFINE** | AFFINE |  |  | 32122 | AFFINE:32104 / SIMPLE:18 |
| PolyBench/bicg | `bicg_func_500k` | `0x102a8` | `0x400913` | A/x/s/q 融合循环 load | **AFFINE** | AFFINE |  | 是 | 32122 | AFFINE:28219 / SIMPLE:3903 |
| PolyBench/bicg | `bicg_func_500k` | `0x102c0` | `0x40091f` | A/x/s/q 融合循环 load | **AFFINE** | AFFINE |  |  | 32123 | AFFINE:32113 / SIMPLE:10 |
| PolyBench/bicg | `bicg_func_500k` | `0x102c4` | `0x400924` | A/x/s/q 融合循环 load | **AFFINE** | AFFINE |  |  | 32123 | AFFINE:32114 / SIMPLE:9 |
| PolyBench/bicg | `bicg_func_500k` | `0x102c8` | `0x40092f` | A/x/s/q 融合循环 load | **AFFINE** | AFFINE |  | 是 | 32123 | AFFINE:28219 / SIMPLE:3904 |
| PolyBench/mvt | `mvt_func_500k` | `0x102a8` | `0x4008a0` | MVT 第一循环 A 行 stream | **AFFINE** | AFFINE |  |  | 64242 | AFFINE:64225 / SIMPLE:17 |
| PolyBench/mvt | `mvt_func_500k` | `0x102ac` | `0x4008a5` | MVT 第一循环 x1 向量 stream | **AFFINE** | AFFINE |  |  | 64242 | AFFINE:64209 / SIMPLE:33 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x1279c` | `0x403800` | BUStep parent/frontier 扫描 | **AFFINE** | AFFINE |  |  | 4045 | AFFINE:4021 / DEP_1:17 / SIMPLE:7 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x127a8` | `0x40380f` | BUStep 行索引基址 load | **SIMPLE** | SIMPLE |  |  | 1780 | SIMPLE:1780 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x127b8` | `0x403813` | BUStep in_neigh row 末尾 | **AFFINE** | AFFINE |  |  | 1780 | AFFINE:1774 / SIMPLE:6 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x127bc` | `0x403817` | BUStep in_neigh row 起始 | **AFFINE** | AFFINE |  |  | 1780 | AFFINE:1774 / SIMPLE:6 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x127c4` | `0x403821` | BUStep bitmap 基址 load | **SIMPLE** | SIMPLE |  |  | 1282 | SIMPLE:1282 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x127d0` | `0x403839` | BUStep 邻居 id load | **DEP_1** | DEP_1 |  |  | 1480 | DEP_1:1474 / SIMPLE:6 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x127e4` | `0x403843` | BUStep bitmap 字 load | **DEP_DEEP** | DEP_DEEP |  |  | 1480 | DEP_DEEP:1442 / DEP_1:32 / SIMPLE:6 |
| GAPBS/bfs | `bfs_bustep_500k` | `0x12800` | `0x403860` | BUStep next bitmap 读改写 load | **AFFINE** | AFFINE |  |  | 1240 | AFFINE:1235 / SIMPLE:5 |
| GAPBS/pr | `pr_g10_precall_1m` | `0x121c0` | `0x403d00` | PageRankPull in_neigh row 末尾 | **AFFINE** | AFFINE |  |  | 4455 | AFFINE:4431 / DEP_1:24 |
| GAPBS/pr | `pr_g10_precall_1m` | `0x121c4` | `0x403d05` | PageRankPull in_neigh row 起始 | **AFFINE** | AFFINE |  |  | 4455 | AFFINE:4431 / DEP_1:24 |
| GAPBS/pr | `pr_g10_precall_1m` | `0x121d0` | `0x403d18` | PageRankPull 邻居 id 行扫描 | **AFFINE** | AFFINE |  | 是 | 91928 | AFFINE:73877 / DEP_1:18008 / DEP_DEEP:40 / SIMPLE:3 |
| GAPBS/pr | `pr_g10_precall_1m` | `0x121e0` | `0x403d1f` | PageRankPull 贡献值 load | **DEP_1** | DEP_1 |  | 是 | 91928 | DEP_1:81571 / DEP_DEEP:10355 / SIMPLE:2 |
| GAPBS/pr | `pr_g10_precall_1m` | `0x121f4` | `0x403d3f` | PageRankPull 出度行访问 | **AFFINE** | AFFINE |  |  | 4455 | AFFINE:4430 / DEP_1:24 / SIMPLE:1 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x10998` | `0x4041c0` | Afforest parent 压缩 load | **AFFINE** | AFFINE |  |  | 8192 | AFFINE:8190 / SIMPLE:2 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x109a4` | `0x4041c6` | Afforest parent-of-parent load | **DEP_1** | DEP_1 |  |  | 8192 | DEP_1:8192 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x10900` | `0x404150` | Afforest row 末尾 load | **AFFINE** | AFFINE |  |  | 8138 | AFFINE:8135 / SIMPLE:3 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x10904` | `0x404155` | Afforest row 起始 load | **AFFINE** | AFFINE |  |  | 8138 | AFFINE:8135 / SIMPLE:3 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x10924` | `0x404173` | Afforest 邻居 id load | **DEP_1** | DEP_1 |  |  | 6202 | DEP_1:6200 / SIMPLE:1 / AFFINE:1 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x10928` | `0x404176` | Afforest parent[u] load | **AFFINE** | AFFINE |  |  | 6202 | AFFINE:6200 / SIMPLE:2 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x10934` | `0x404179` | Afforest parent[v] load | **DEP_DEEP** | DEP_DEEP |  |  | 6202 | DEP_DEEP:6200 / SIMPLE:1 / DEP_1:1 |
| GAPBS/cc | `cc_g12_afforest_500k` | `0x10978` | `0x4041aa` | Afforest 并查集追逐 load | **DEP_1** | DEP_DEEP | 是 | 是 | 6169 | DEP_1:4506 / DEP_DEEP:1663 |
| GAPBS/bc | `bc_g12_brandes_500k` | `0x1252c` | `0x404c01` | PBFS 邻居 id load | **AFFINE** | AFFINE |  |  | 25392 | AFFINE:24029 / DEP_1:1128 / DEP_DEEP:233 / SIMPLE:2 |
| GAPBS/bc | `bc_g12_brandes_500k` | `0x12538` | `0x404c0b` | PBFS depth/frontier 状态 load | **DEP_1** | DEP_1 |  |  | 25392 | DEP_1:24698 / DEP_DEEP:692 / SIMPLE:2 |
| GAPBS/bc | `bc_g12_brandes_500k` | `0x1257c` | `0x404be4` | PBFS bitmap/score 更新 load | **AFFINE** | DEP_1 | 是 |  | 10569 | AFFINE:10518 / DEP_1:48 / SIMPLE:3 |
| GAPBS/pr_spmv | `pr_spmv_g12_pull_500k` | `0x121e0` | `0x4057a0` | PageRankPull 邻居 id 行扫描 | **AFFINE** | AFFINE |  | 是 | 59174 | AFFINE:50289 / DEP_1:8882 / SIMPLE:3 |
| GAPBS/pr_spmv | `pr_spmv_g12_pull_500k` | `0x121f0` | `0x4057a7` | PageRankPull 贡献值 load | **DEP_1** | DEP_1 |  |  | 59174 | DEP_1:53995 / DEP_DEEP:5177 / SIMPLE:2 |
| GAPBS/pr_spmv | `pr_spmv_g12_pull_500k` | `0x12204` | `0x4057b9` | PageRankPull 旧 score load | **AFFINE** | AFFINE |  |  | 2396 | AFFINE:2395 / SIMPLE:1 |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x1c940` | `0x404a00` | RISC-V relabel/三角定序 行扫描 | **AFFINE** | AFFINE |  | 是 | 8088 | AFFINE:6670 / DEP_1:1418 |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x1c954` | `0x404a0e` | RISC-V relabel 间接 load | **DEP_1** | DEP_1 |  | 是 | 8088 | DEP_1:7249 / DEP_DEEP:838 / SIMPLE:1 |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x1ca04` | `0x404a20` | RISC-V relabel 局部排序 load | **AFFINE** | AFFINE |  |  | 5241 | AFFINE:4800 / DEP_1:441 |
| GAPBS/tc | `tc_g12_triangle_500k` | `0x1ca18` | `0x404a34` | RISC-V relabel 局部插入排序 load | **AFFINE** | AFFINE |  |  | 14512 | AFFINE:13850 / DEP_1:662 |

## 小结

- 标注的 RISC-V load PC 总数：47
- 与借用的 x86 标签不同的：2
- 多模态 PC（dominance < 90%）：8
- RISC-V 语义类直方图：AFFINE:32, DEP_1:9, DEP_DEEP:4, SIMPLE:2

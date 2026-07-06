# RISC-V Boolean Forest Training Report

- input mode: single merged TrackMaker history (RISC-V single-register load -> one address source)
- trees: 7
- max_depth: 4
- min_leaf: 64
- boolean features: 27
- pruned tree nodes: 75
- observed max depth after pruning: 4
- used features after pruning: 15 (load_count_eq0, load_count_ge2, add_count_eq0, source_count_ge2, shift_count_ge1, history_valid, non_none_le2, non_none_ge3, last_is_ADD, non_none_eq0, non_none_le1, load_chain_ge2, load_derived, load_count_eq1, last_is_LOAD)
- training samples: 197371 capped from 47 PCs
- dynamic accuracy on all labeled hotspot rows: 0.958602
- PC dominant matches: 47/47
- overall distribution: {'AFFINE': 690914, 'DEP_1': 274035, 'DEP_DEEP': 206473, 'SIMPLE': 11121}

## Per-PC Results

| Trace | PC | Manual | Forest dominant | Match | Samples | Distribution |
|---|---:|---|---|---:|---:|---|
| atax_func_500k | `0x10280` | AFFINE | AFFINE | 1 | 31807 | AFFINE:31796 / SIMPLE:11 |
| atax_func_500k | `0x10284` | AFFINE | AFFINE | 1 | 31807 | AFFINE:31796 / SIMPLE:11 |
| bc_g12_brandes_500k | `0x1252c` | AFFINE | AFFINE | 1 | 25392 | AFFINE:24029 / DEP_1:1128 / DEP_DEEP:233 / SIMPLE:2 |
| bc_g12_brandes_500k | `0x12538` | DEP_1 | DEP_1 | 1 | 25392 | DEP_1:24698 / DEP_DEEP:692 / SIMPLE:2 |
| bc_g12_brandes_500k | `0x1257c` | AFFINE | AFFINE | 1 | 10569 | AFFINE:10518 / DEP_1:48 / SIMPLE:3 |
| bfs_bustep_500k | `0x1279c` | AFFINE | AFFINE | 1 | 4045 | AFFINE:4034 / SIMPLE:7 / DEP_1:4 |
| bfs_bustep_500k | `0x127a8` | SIMPLE | SIMPLE | 1 | 1780 | SIMPLE:1780 |
| bfs_bustep_500k | `0x127b8` | AFFINE | AFFINE | 1 | 1780 | AFFINE:1774 / SIMPLE:6 |
| bfs_bustep_500k | `0x127bc` | AFFINE | AFFINE | 1 | 1780 | AFFINE:1774 / SIMPLE:6 |
| bfs_bustep_500k | `0x127c4` | SIMPLE | SIMPLE | 1 | 1282 | SIMPLE:1282 |
| bfs_bustep_500k | `0x127d0` | DEP_1 | DEP_1 | 1 | 1480 | DEP_1:1474 / SIMPLE:6 |
| bfs_bustep_500k | `0x127e4` | DEP_DEEP | DEP_DEEP | 1 | 1480 | DEP_DEEP:1442 / DEP_1:32 / SIMPLE:6 |
| bfs_bustep_500k | `0x12800` | AFFINE | AFFINE | 1 | 1240 | AFFINE:1235 / SIMPLE:5 |
| bicg_func_500k | `0x102a0` | AFFINE | AFFINE | 1 | 32122 | AFFINE:32112 / SIMPLE:10 |
| bicg_func_500k | `0x102a4` | AFFINE | AFFINE | 1 | 32122 | AFFINE:32112 / SIMPLE:10 |
| bicg_func_500k | `0x102a8` | AFFINE | AFFINE | 1 | 32122 | AFFINE:28219 / SIMPLE:3903 |
| bicg_func_500k | `0x102c0` | AFFINE | AFFINE | 1 | 32123 | AFFINE:32113 / SIMPLE:10 |
| bicg_func_500k | `0x102c4` | AFFINE | AFFINE | 1 | 32123 | AFFINE:32114 / SIMPLE:9 |
| bicg_func_500k | `0x102c8` | AFFINE | AFFINE | 1 | 32123 | AFFINE:28219 / SIMPLE:3904 |
| cc_g12_afforest_500k | `0x10900` | AFFINE | AFFINE | 1 | 8138 | AFFINE:8136 / SIMPLE:2 |
| cc_g12_afforest_500k | `0x10904` | AFFINE | AFFINE | 1 | 8138 | AFFINE:8136 / SIMPLE:2 |
| cc_g12_afforest_500k | `0x10924` | DEP_1 | DEP_1 | 1 | 6202 | DEP_1:6200 / SIMPLE:1 / AFFINE:1 |
| cc_g12_afforest_500k | `0x10928` | AFFINE | AFFINE | 1 | 6202 | AFFINE:6201 / SIMPLE:1 |
| cc_g12_afforest_500k | `0x10934` | DEP_DEEP | DEP_DEEP | 1 | 6202 | DEP_DEEP:6200 / SIMPLE:1 / DEP_1:1 |
| cc_g12_afforest_500k | `0x10978` | DEP_1 | DEP_1 | 1 | 6169 | DEP_1:4506 / DEP_DEEP:1663 |
| cc_g12_afforest_500k | `0x10998` | AFFINE | AFFINE | 1 | 8192 | AFFINE:8192 |
| cc_g12_afforest_500k | `0x109a4` | DEP_1 | DEP_1 | 1 | 8192 | DEP_1:8192 |
| load_chase_sum_500k | `0x10270` | DEP_DEEP | DEP_DEEP | 1 | 89955 | DEP_DEEP:89927 / SIMPLE:27 / AFFINE:1 |
| load_chase_sum_500k | `0x10278` | DEP_DEEP | DEP_DEEP | 1 | 89955 | DEP_DEEP:89926 / SIMPLE:28 / AFFINE:1 |
| load_gather_sum_500k | `0x101d8` | AFFINE | AFFINE | 1 | 64254 | AFFINE:64234 / SIMPLE:20 |
| load_gather_sum_500k | `0x101e8` | DEP_1 | DEP_1 | 1 | 64254 | DEP_1:64235 / SIMPLE:19 |
| load_seq_sum_500k | `0x1018c` | AFFINE | AFFINE | 1 | 1160 | AFFINE:1160 |
| load_stride_sum_500k | `0x10194` | AFFINE | AFFINE | 1 | 583 | AFFINE:583 |
| mvt_func_500k | `0x102a8` | AFFINE | AFFINE | 1 | 64242 | AFFINE:64225 / SIMPLE:17 |
| mvt_func_500k | `0x102ac` | AFFINE | AFFINE | 1 | 64242 | AFFINE:64225 / SIMPLE:17 |
| pr_g10_precall_1m | `0x121c0` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4455 |
| pr_g10_precall_1m | `0x121c4` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4455 |
| pr_g10_precall_1m | `0x121d0` | AFFINE | AFFINE | 1 | 91928 | AFFINE:78219 / DEP_1:13686 / DEP_DEEP:20 / SIMPLE:3 |
| pr_g10_precall_1m | `0x121e0` | DEP_1 | DEP_1 | 1 | 91928 | DEP_1:81571 / DEP_DEEP:10355 / SIMPLE:2 |
| pr_g10_precall_1m | `0x121f4` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4454 / SIMPLE:1 |
| pr_spmv_g12_pull_500k | `0x121e0` | AFFINE | AFFINE | 1 | 59174 | AFFINE:53399 / DEP_1:5772 / SIMPLE:3 |
| pr_spmv_g12_pull_500k | `0x121f0` | DEP_1 | DEP_1 | 1 | 59174 | DEP_1:53995 / DEP_DEEP:5177 / SIMPLE:2 |
| pr_spmv_g12_pull_500k | `0x12204` | AFFINE | AFFINE | 1 | 2396 | AFFINE:2395 / SIMPLE:1 |
| tc_g12_triangle_500k | `0x1c940` | AFFINE | AFFINE | 1 | 8088 | AFFINE:6844 / DEP_1:1244 |
| tc_g12_triangle_500k | `0x1c954` | DEP_1 | DEP_1 | 1 | 8088 | DEP_1:7249 / DEP_DEEP:838 / SIMPLE:1 |
| tc_g12_triangle_500k | `0x1ca04` | AFFINE | AFFINE | 1 | 5241 | AFFINE:5241 |
| tc_g12_triangle_500k | `0x1ca18` | AFFINE | AFFINE | 1 | 14512 | AFFINE:14512 |

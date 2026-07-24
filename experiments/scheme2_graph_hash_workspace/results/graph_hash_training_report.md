# Scheme2 Graph Hash RF Training Report

- classifier: random forest over valid + 32 raw Zobrist hash bits
- exact hash table: disabled/removed
- hash update: `ROTL(H1,17) ^ ROTL(H2,11) ^ Seed[opcode]`
- rotation domain: 32 bit (`43 mod 32 = 11`)
- structured count/depth fields: none
- trees: 3
- max_depth: 12
- min_leaf: 32
- per_pc_samples: 5000
- boolean features: 33
- pruned tree nodes: 8813
- observed max depth after pruning: 12
- used features after pruning: 32 (hash_bit_31, hash_bit_9, hash_bit_6, hash_bit_21, hash_bit_18, hash_bit_15, hash_bit_5, hash_bit_0, hash_bit_10, hash_bit_16, hash_bit_25, hash_bit_23, hash_bit_8, hash_bit_17, hash_bit_1, hash_bit_2, hash_bit_26, hash_bit_30, hash_bit_27, hash_bit_4, hash_bit_11, hash_bit_7, hash_bit_28, hash_bit_22, hash_bit_3, hash_bit_13, hash_bit_14, hash_bit_29, hash_bit_20, hash_bit_12, hash_bit_24, hash_bit_19)
- training samples: 197371 capped from 47 PCs
- unique hashes on labeled rows: 10213
- conflicting hashes on labeled rows: 6
- unique feature vectors on labeled rows: 10213
- conflicting feature vectors on labeled rows: 6
- dynamic accuracy: 0.881600
- dynamic rows: 1182589
- PC dominant matches: 45/47
- overall distribution: {'AFFINE': 620771, 'DEP_1': 353543, 'DEP_DEEP': 185992, 'SIMPLE': 22283}

## Per-PC Results

| Trace | PC | Manual | Forest dominant | Match | Samples | Distribution |
|---|---:|---|---|---:|---:|---|
| atax_func_500k | `0x10280` | AFFINE | AFFINE | 1 | 31807 | AFFINE:31678 / SIMPLE:129 |
| atax_func_500k | `0x10284` | AFFINE | AFFINE | 1 | 31807 | AFFINE:31678 / SIMPLE:129 |
| bc_g12_brandes_500k | `0x1252c` | AFFINE | DEP_1 | 0 | 25392 | DEP_1:13558 / AFFINE:11489 / DEP_DEEP:333 / SIMPLE:12 |
| bc_g12_brandes_500k | `0x12538` | DEP_1 | DEP_1 | 1 | 25392 | DEP_1:23287 / AFFINE:2026 / DEP_DEEP:77 / SIMPLE:2 |
| bc_g12_brandes_500k | `0x1257c` | AFFINE | AFFINE | 1 | 10569 | AFFINE:5771 / DEP_1:4693 / DEP_DEEP:92 / SIMPLE:13 |
| bfs_bustep_500k | `0x1279c` | AFFINE | AFFINE | 1 | 4045 | AFFINE:3944 / DEP_DEEP:64 / SIMPLE:37 |
| bfs_bustep_500k | `0x127a8` | SIMPLE | SIMPLE | 1 | 1780 | SIMPLE:1780 |
| bfs_bustep_500k | `0x127b8` | AFFINE | AFFINE | 1 | 1780 | AFFINE:1774 / SIMPLE:6 |
| bfs_bustep_500k | `0x127bc` | AFFINE | AFFINE | 1 | 1780 | AFFINE:1688 / DEP_1:86 / SIMPLE:6 |
| bfs_bustep_500k | `0x127c4` | SIMPLE | SIMPLE | 1 | 1282 | SIMPLE:1282 |
| bfs_bustep_500k | `0x127d0` | DEP_1 | DEP_1 | 1 | 1480 | DEP_1:1431 / AFFINE:43 / SIMPLE:6 |
| bfs_bustep_500k | `0x127e4` | DEP_DEEP | DEP_DEEP | 1 | 1480 | DEP_DEEP:1416 / AFFINE:32 / DEP_1:26 / SIMPLE:6 |
| bfs_bustep_500k | `0x12800` | AFFINE | AFFINE | 1 | 1240 | AFFINE:1000 / DEP_1:199 / DEP_DEEP:36 / SIMPLE:5 |
| bicg_func_500k | `0x102a0` | AFFINE | AFFINE | 1 | 32123 | AFFINE:31826 / DEP_1:160 / SIMPLE:131 / DEP_DEEP:6 |
| bicg_func_500k | `0x102a4` | AFFINE | AFFINE | 1 | 32123 | AFFINE:31992 / SIMPLE:131 |
| bicg_func_500k | `0x102a8` | AFFINE | AFFINE | 1 | 32123 | AFFINE:28220 / SIMPLE:3903 |
| bicg_func_500k | `0x102c0` | AFFINE | AFFINE | 1 | 32124 | AFFINE:31828 / DEP_1:159 / SIMPLE:131 / DEP_DEEP:6 |
| bicg_func_500k | `0x102c4` | AFFINE | AFFINE | 1 | 32124 | AFFINE:31994 / SIMPLE:130 |
| bicg_func_500k | `0x102c8` | AFFINE | AFFINE | 1 | 32124 | AFFINE:28220 / SIMPLE:3904 |
| cc_g12_afforest_500k | `0x10900` | AFFINE | AFFINE | 1 | 8138 | AFFINE:8010 / SIMPLE:128 |
| cc_g12_afforest_500k | `0x10904` | AFFINE | AFFINE | 1 | 8138 | AFFINE:8010 / SIMPLE:128 |
| cc_g12_afforest_500k | `0x10924` | DEP_1 | DEP_1 | 1 | 6202 | DEP_1:6201 / SIMPLE:1 |
| cc_g12_afforest_500k | `0x10928` | AFFINE | AFFINE | 1 | 6202 | AFFINE:6088 / SIMPLE:114 |
| cc_g12_afforest_500k | `0x10934` | DEP_DEEP | DEP_DEEP | 1 | 6202 | DEP_DEEP:6201 / SIMPLE:1 |
| cc_g12_afforest_500k | `0x10978` | DEP_1 | DEP_1 | 1 | 6169 | DEP_1:6065 / AFFINE:95 / DEP_DEEP:9 |
| cc_g12_afforest_500k | `0x10998` | AFFINE | AFFINE | 1 | 8192 | AFFINE:8192 |
| cc_g12_afforest_500k | `0x109a4` | DEP_1 | DEP_1 | 1 | 8192 | DEP_1:8192 |
| load_chase_sum_500k | `0x10270` | DEP_DEEP | DEP_DEEP | 1 | 89961 | DEP_DEEP:87124 / SIMPLE:2837 |
| load_chase_sum_500k | `0x10278` | DEP_DEEP | DEP_DEEP | 1 | 89962 | DEP_DEEP:87124 / SIMPLE:2838 |
| load_gather_sum_500k | `0x101d8` | AFFINE | AFFINE | 1 | 64257 | AFFINE:62230 / SIMPLE:2027 |
| load_gather_sum_500k | `0x101e8` | DEP_1 | DEP_1 | 1 | 64257 | DEP_1:64238 / SIMPLE:19 |
| load_seq_sum_500k | `0x1018c` | AFFINE | AFFINE | 1 | 1160 | AFFINE:1124 / SIMPLE:36 |
| load_stride_sum_500k | `0x10194` | AFFINE | AFFINE | 1 | 583 | AFFINE:565 / SIMPLE:18 |
| mvt_func_500k | `0x102a8` | AFFINE | AFFINE | 1 | 64247 | AFFINE:62223 / SIMPLE:2024 |
| mvt_func_500k | `0x102ac` | AFFINE | AFFINE | 1 | 64246 | AFFINE:64111 / SIMPLE:135 |
| pr_g10_precall_1m | `0x121c0` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4316 / DEP_DEEP:113 / SIMPLE:26 |
| pr_g10_precall_1m | `0x121c4` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4316 / DEP_DEEP:113 / SIMPLE:26 |
| pr_g10_precall_1m | `0x121d0` | AFFINE | DEP_1 | 0 | 91931 | DEP_1:49025 / AFFINE:41984 / DEP_DEEP:874 / SIMPLE:48 |
| pr_g10_precall_1m | `0x121e0` | DEP_1 | DEP_1 | 1 | 91931 | DEP_1:81355 / AFFINE:10043 / DEP_DEEP:531 / SIMPLE:2 |
| pr_g10_precall_1m | `0x121f4` | AFFINE | AFFINE | 1 | 4455 | AFFINE:4315 / DEP_DEEP:113 / SIMPLE:27 |
| pr_spmv_g12_pull_500k | `0x121e0` | AFFINE | AFFINE | 1 | 59174 | AFFINE:29410 / DEP_1:28943 / DEP_DEEP:803 / SIMPLE:18 |
| pr_spmv_g12_pull_500k | `0x121f0` | DEP_1 | DEP_1 | 1 | 59174 | DEP_1:55242 / AFFINE:3678 / DEP_DEEP:252 / SIMPLE:2 |
| pr_spmv_g12_pull_500k | `0x12204` | AFFINE | AFFINE | 1 | 2396 | AFFINE:2321 / SIMPLE:75 |
| tc_g12_triangle_500k | `0x1c940` | AFFINE | AFFINE | 1 | 8091 | AFFINE:4727 / DEP_1:3262 / DEP_DEEP:93 / SIMPLE:9 |
| tc_g12_triangle_500k | `0x1c954` | DEP_1 | DEP_1 | 1 | 8091 | DEP_1:7421 / AFFINE:642 / DEP_DEEP:27 / SIMPLE:1 |
| tc_g12_triangle_500k | `0x1ca04` | AFFINE | AFFINE | 1 | 5241 | AFFINE:5020 / DEP_DEEP:221 |
| tc_g12_triangle_500k | `0x1ca18` | AFFINE | AFFINE | 1 | 14512 | AFFINE:14148 / DEP_DEEP:364 |

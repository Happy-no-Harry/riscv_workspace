# RISC-V Anchored Trace Windows

本文件记录最终 trace 的热点 PC 锚定方式。`anchor_first_seen` 是同一次 QEMU TCG plugin 运行中第一次执行 `anchor_pc` 的动态指令序号；最终 trace 从该 PC 开始写出，等价的 `trace_start_skip = anchor_first_seen - 1`。

说明：RISC-V 不能使用 Intel Pin；这里使用 `riscv_workspace/plugins/rv_champsim_trace.c` 的 QEMU plugin target-count/start-at-target 模式完成等价计数。正式 50-PC trace 会检查 `trace_first_ip == anchor_pc`；QEMU 以固定 `-seed 1` 运行，并在可用时通过 `setarch -R` 禁用宿主 ASLR。

| Trace | Binary | Target PCs | Dynamic missing | Anchor PC | Anchor first seen | Trace first IP | Trace start skip | Actual trace records | Requested limit | Trace end instruction |
|---|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| `atax_func_500k` | `trackmaker_atax` | `0x10280` `0x10284` | - | `0x10280` | 112057998 | `0x10280` | 112057997 | 500000 | 500000 | 112557997 |
| `bc_g12_brandes_500k` | `bc` | `0x1252c` `0x12538` `0x1257c` | - | `0x1252c` | 50291980 | `0x1252c` | 50291979 | 500000 | 500000 | 50791979 |
| `bfs_bustep_500k` | `bfs` | `0x1279c` `0x127a8` `0x127b8` `0x127bc` `0x127c4` `0x127d0` `0x127e4` `0x12800` | - | `0x1279c` | 11097507 | `0x1279c` | 11097506 | 72497 | 500000 | 11170003 |
| `bicg_func_500k` | `trackmaker_bicg` | `0x102a0` `0x102a4` `0x102a8` `0x102c0` `0x102c4` `0x102c8` | - | `0x102a0` | 112070644 | `0x102a0` | 112070643 | 500000 | 500000 | 112570643 |
| `cc_g12_afforest_500k` | `cc` | `0x10900` `0x10904` `0x10924` `0x10928` `0x10934` `0x10978` `0x10998` `0x109a4` | - | `0x10900` | 50278022 | `0x10900` | 50278021 | 500000 | 500000 | 50778021 |
| `load_chase_sum_500k` | `trackmaker_load_chase_sum` | `0x10270` `0x10278` | - | `0x10270` | 6555688 | `0x10270` | 6555687 | 500000 | 500000 | 7055687 |
| `load_gather_sum_500k` | `trackmaker_load_gather_sum` | `0x101d8` `0x101e8` | - | `0x101d8` | 5769268 | `0x101d8` | 5769267 | 500000 | 500000 | 6269267 |
| `load_seq_sum_500k` | `trackmaker_load_seq_sum` | `0x1018c` | - | `0x1018c` | 4196154 | `0x1018c` | 4196153 | 500000 | 500000 | 4696153 |
| `load_stride_sum_500k` | `trackmaker_load_stride_sum` | `0x10194` | - | `0x10194` | 20973386 | `0x10194` | 20973385 | 500000 | 500000 | 21473385 |
| `mvt_func_500k` | `trackmaker_mvt` | `0x102a8` `0x102ac` | - | `0x102a8` | 112092580 | `0x102a8` | 112092579 | 500000 | 500000 | 112592579 |
| `pr_g10_precall_1m` | `pr` | `0x121c0` `0x121c4` `0x121d0` `0x121e0` `0x121f4` | - | `0x121c0` | 11097237 | `0x121c0` | 11097236 | 1000000 | 1000000 | 12097236 |
| `pr_spmv_g12_pull_500k` | `pr_spmv` | `0x121e0` `0x121f0` `0x12204` | - | `0x121e0` | 50330402 | `0x121e0` | 50330401 | 500000 | 500000 | 50830401 |
| `tc_g12_hybrid_500k` | `tc` | - | - | `-` | - | `0x136a4` | - | 500000 | 500000 | - |
| `tc_g12_triangle_500k` | `tc` | `0x1c940` `0x1c954` `0x1ca04` `0x1ca18` | - | `0x1c940` | 51060715 | `0x1c940` | 51060714 | 500000 | 500000 | 51560714 |

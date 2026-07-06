# Full RISC-V Workload Rerun Report

日期：2026-07-06

## 本次目标

1. 将 `ChampSim_riscv` 默认分类器切换为 RISC-V Boolean Forest。
2. 重新运行全部固定 workload，重建程序、trace、dataset 和报告。
3. 验证 `tools/trace_from_hot_pcs.py` 的端到端功能。
4. 说明手工逻辑和布尔森林两种分类版本的切换方式。
5. 说明以 SPEC 程序为例的新程序热点 PC 分类流程。

## 分类器版本

已修改：

```text
ChampSim_riscv/src/ooo_cpu.cc
```

当前默认行为：

- 默认使用 `ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc`。
- 定义 `TRACKMAKER_USE_MANUAL_CLASSIFIER` 时切回手工 TrackMaker 逻辑。
- `TRACKMAKER_USE_RISCV_BOOLEAN_FOREST` 和 `TRACKMAKER_USE_MANUAL_CLASSIFIER` 不能同时定义。

默认布尔森林构建：

```bash
cd riscv_workspace/ChampSim_riscv
make clean
make -j"$(nproc)"
```

手工逻辑构建：

```bash
cd riscv_workspace/ChampSim_riscv
make clean
make -j"$(nproc)" CPPFLAGS=-DTRACKMAKER_USE_MANUAL_CLASSIFIER
```

## 已执行命令

重建默认布尔森林版本：

```bash
cd riscv_workspace/ChampSim_riscv
make -j"$(nproc)"
```

重新运行全部固定 workload：

```bash
cd riscv_workspace
python3 tools/run_riscv_classification.py
python3 tools/build_riscv_manual_table.py
```

更新报告说明：

```bash
python3 tools/run_riscv_classification.py --skip-build --skip-trace --skip-sim
```

验证 `trace_from_hot_pcs.py`：

```bash
python3 tools/trace_from_hot_pcs.py \
  --binary experiments/programs/trackmaker_load_seq_sum \
  --name trace_from_hot_pcs_smoke \
  --target-pc 0x1018c \
  --limit 20000 \
  --warmup 1000 \
  --simulate 5000
```

## 全 workload 校验结果

校验标准：

- trace/optrace record 数一致。
- 如果 workload 有 anchor PC，trace 第一条 PC 必须等于 anchor PC。
- CSV dataset 存在且非空。
- ChampSim stdout 存在且非空。

| Trace | Records | Loads | CSV rows | First IP | Anchor |
|---|---:|---:|---:|---:|---:|
| `load_seq_sum_500k` | 500000 | 1289 | 1163 | `0x1018c` | `0x1018c` |
| `load_stride_sum_500k` | 500000 | 648 | 585 | `0x10194` | `0x10194` |
| `load_gather_sum_500k` | 500000 | 142857 | 128900 | `0x101d8` | `0x101d8` |
| `load_chase_sum_500k` | 500000 | 200000 | 180462 | `0x10270` | `0x10270` |
| `atax_func_500k` | 500000 | 165691 | 149156 | `0x10280` | `0x10280` |
| `bicg_func_500k` | 500000 | 214256 | 193320 | `0x102a0` | `0x102a0` |
| `mvt_func_500k` | 500000 | 142845 | 128895 | `0x102a8` | `0x102a8` |
| `bfs_bustep_500k` | 72505 | 15062 | 25661 | `0x1279c` | `0x1279c` |
| `pr_g10_precall_1m` | 1000000 | 274879 | 261126 | `0x121c0` | `0x121c0` |
| `cc_g12_afforest_500k` | 500000 | 105812 | 94402 | `0x10900` | `0x10900` |
| `bc_g12_brandes_500k` | 500000 | 120292 | 109195 | `0x1252c` | `0x1252c` |
| `pr_spmv_g12_pull_500k` | 500000 | 139532 | 125892 | `0x121e0` | `0x121e0` |
| `tc_g12_hybrid_500k` | 500000 | 123319 | 112271 | `0x136b8` | `-` |
| `tc_g12_triangle_500k` | 500000 | 113197 | 102316 | `0x1c940` | `0x1c940` |

说明：

- `bfs_bustep_500k` 在 anchor 后程序自然结束，只产生 72,505 条记录；QEMU log 显示 `seen=11170002 emitted=72505`。该 trace 的 record/optrace 数一致，anchor 匹配，CSV 和 ChampSim 输出均正常。
- `tc_g12_hybrid_500k` 是 reference-only trace，没有 50-PC anchor；它不参与正式 50-PC 精度表。

人工热点对照表结果：

```text
strict 45/50
coarse 46/50
missing 3
```

## trace_from_hot_pcs.py 验证结果

Smoke test 输出目录：

```text
runs/trace_from_hot_pcs_smoke/
```

关键结果：

- Anchor PC：`0x1018c`
- Anchor first seen：`4196114`
- Trace records：`20000`
- Optrace records：`20000`
- Loads：`52`
- CSV rows：`16`
- 输出包含 `.champsim`、`.optrace`、`.summary.json`、`.targets.json`、`.csv`、`.champsim.out` 和 `manifest.json`。

该验证说明：给定 RISC-V ELF 和热点 PC 后，脚本可以完成插件编译、QEMU 锚点 trace 生成、trace/optrace 对齐检查、ChampSim 运行和 CSV 输出。

## SPEC 新程序流程

详见：

```text
docs/repository_structure.md
```

核心命令模板：

```bash
cd riscv_workspace
python3 tools/trace_from_hot_pcs.py \
  --binary /spec/run/505.mcf_r/run_base_refspeed_rv64/mcf_r.rv64 \
  --program-cwd /spec/run/505.mcf_r/run_base_refspeed_rv64 \
  --name spec_505_mcf_ref \
  --targets-file runs/spec_mcf/hot_pcs.json \
  --limit 1000000 \
  --warmup 200000 \
  --simulate 750000 \
  -- inp.in
```

`--program-cwd` 用于 SPEC run directory，保证程序能找到输入文件；`--targets-file` 是热点 PC JSON，例如：

```json
{
  "target_pcs": ["0x123456", "0x1234a0", "0x1234b8"]
}
```

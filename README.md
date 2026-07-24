# RISC-V ChampSim Classification Workspace

这个目录可以作为一个独立仓库使用，专门完成 RISC-V 程序的 TrackMaker/ChampSim 分类实验：给定 RISC-V 程序和热点 PC，生成 ChampSim trace/optrace，再在 RISC-V 专用 ChampSim 中输出分类数据集与报告。

完整目录说明见 [docs/repository_structure.md](docs/repository_structure.md)。

## 快速开始

```bash
cd /path/to/riscv_workspace
./setup_full_chain.sh
```

如果需要重建 RISC-V ChampSim：

```bash
cd /path/to/riscv_workspace/ChampSim_riscv
python3 ./config.sh champsim_config.json
make -j"$(nproc)"
```

## 固定 Workload 实验

运行已整理好的 demo、PolyBench、GAPBS 分类实验：

```bash
cd /path/to/riscv_workspace
python3 tools/anchor_riscv_windows.py
python3 tools/run_riscv_classification.py
python3 tools/build_riscv_manual_table.py
```

常用调试命令：

```bash
python3 tools/run_riscv_classification.py --only load_seq_sum_500k
python3 tools/run_riscv_classification.py --skip-build --only bfs_bustep_500k
python3 tools/run_riscv_classification.py --skip-build --skip-trace --skip-sim
```

主要结果：

- `experiments/report.md`
- `experiments/riscv_classification_vs_manual.md`
- `experiments/run_manifest.json`
- `experiments/effective_windows.json`

## 方案一与方案二

工作区包含两套独立的RISC-V ChampSim实验实现：

| 方案 | 在线寄存器状态 | 当前分类器 | 实现目录 |
|---|---|---|---|
| 方案一 | 10-bit Minimal Feature Fingerprint | 单棵7节点树 | `experiments/scheme1_feature_fingerprint_workspace/` |
| 方案二 | 32-bit ROTL+XOR+Seed Graph Hash | 3棵深度12 RF | `experiments/scheme2_graph_hash_workspace/` |

两个实验模拟器只保存各自修改的`inc/`、`src/`和配置文件；未修改的模块、vcpkg与TrackMaker
目录通过相对符号链接复用根目录`ChampSim_riscv`，避免在仓库中提交两套重复依赖。

方案一保存与分类任务直接相关的少量语义特征；方案二保存较通用的计算图hash：

```text
H = ROTL32(H1,17) ^ ROTL32(H2,11) ^ Seed32[opcode]
```

方案二的8K-entry带Tag分类表目前只有离线硬件结构评估，尚未替换
`ChampSim_riscv_graph_hash`中的RF分类器。三种结构的准确率和硬件资源对比见
[`experiments/scheme1_scheme2_current_comparison.md`](experiments/scheme1_scheme2_current_comparison.md)。

首次运行或修改源码后分别构建：

```bash
cd /path/to/riscv_workspace

cd experiments/scheme1_feature_fingerprint_workspace/ChampSim_riscv_feature_fp
python3 ./config.sh champsim_config.json
make -j"$(nproc)"

cd ../../scheme2_graph_hash_workspace/ChampSim_riscv_graph_hash
python3 ./config.sh champsim_config.json
make -j"$(nproc)"
```

### 运行一个已有的anchored workload

两个运行脚本都支持`--only <trace-name>`。例如只运行`load_seq_sum_500k`：

```bash
cd /path/to/riscv_workspace

python3 experiments/scheme1_feature_fingerprint_workspace/scripts/run_feature_fp_traces.py \
  --only load_seq_sum_500k

python3 experiments/scheme2_graph_hash_workspace/scripts/run_graph_hash_traces.py \
  --only load_seq_sum_500k
```

`--only`后可以给出一个或多个`tools/run_riscv_classification.py`中`WORKLOADS`已有的trace名称。
单程序输出分别位于：

```text
方案一：
  results/full_trace_datasets/<trace>.csv
  results/full_trace_outs/<trace>.out

方案二：
  results/graph_hash_datasets/<trace>.csv
  results/graph_hash_outs/<trace>.out
```

以上路径分别相对于对应的`scheme1_feature_fingerprint_workspace`和
`scheme2_graph_hash_workspace`。脚本生成的汇总仍使用全局人工标签表；只跑一个trace时，应查看
汇总中的该trace行或直接查看上述CSV，不要把其他未运行trace的`MISSING`当成分类错误。

### 用方案一、二运行一个给定程序

先按照下一节的方法为程序生成主trace和optrace。下面以`my_program`、最多500,000条指令为例：

```bash
cd /path/to/riscv_workspace
python3 tools/trace_from_hot_pcs.py \
  --binary /path/to/program.rv64 \
  --name my_program \
  --targets 0x1018c,0x10270 \
  --limit 500000
```

然后把同一对trace分别交给两个模拟器。这里不设置warmup，并运行最多500,000条详细模拟指令：

```bash
experiments/scheme1_feature_fingerprint_workspace/ChampSim_riscv_feature_fp/bin/champsim \
  --hide-heartbeat \
  --warmup-instructions 0 \
  --simulation-instructions 500000 \
  --trackmaker-dataset runs/my_program/my_program.scheme1.csv \
  --op-traces runs/my_program/my_program.optrace \
  runs/my_program/my_program.champsim \
  > runs/my_program/my_program.scheme1.out

experiments/scheme2_graph_hash_workspace/ChampSim_riscv_graph_hash/bin/champsim \
  --hide-heartbeat \
  --warmup-instructions 0 \
  --simulation-instructions 500000 \
  --trackmaker-dataset runs/my_program/my_program.scheme2.csv \
  --op-traces runs/my_program/my_program.optrace \
  runs/my_program/my_program.champsim \
  > runs/my_program/my_program.scheme2.out
```

`.champsim`与`.optrace`必须来自同一次trace生成并保持一一对齐。若需要warmup，生成的trace总长度
必须至少覆盖`warmup-instructions + simulation-instructions`。两个CSV包含每条动态load的分类
结果以及各方案的在线fingerprint/hash，可用于逐PC统计或后续训练。

## 任意 RISC-V 程序

已经有 RISC-V ELF 和热点 PC 时：

```bash
cd /path/to/riscv_workspace
python3 tools/trace_from_hot_pcs.py \
  --binary /path/to/program.rv64 \
  --name my_program \
  --targets 0x1018c,0x10270 \
  --limit 500000
```

带程序参数：

```bash
python3 tools/trace_from_hot_pcs.py \
  --binary experiments/programs/bfs \
  --name bfs_custom \
  --targets 0x1279c,0x127a8,0x127b8 \
  -- -g 10 -n 1
```

输出位于 `runs/<name>/`，包括 `.champsim`、`.optrace`、`summary.json`、`targets.json`、TrackMaker CSV 和 `manifest.json`。

SPEC 这类依赖运行目录输入文件的程序，额外传 `--program-cwd`：

```bash
python3 tools/trace_from_hot_pcs.py \
  --binary /spec/run/505.mcf_r/run_base_refspeed_rv64/mcf_r.rv64 \
  --program-cwd /spec/run/505.mcf_r/run_base_refspeed_rv64 \
  --name spec_505_mcf_ref \
  --targets-file runs/spec_mcf/hot_pcs.json \
  -- inp.in
```

## 分类器版本

`ChampSim_riscv` 默认使用 RISC-V Boolean Forest。切回手工逻辑：

```bash
cd /path/to/riscv_workspace/ChampSim_riscv
make clean
make -j"$(nproc)" CPPFLAGS=-DTRACKMAKER_USE_MANUAL_CLASSIFIER
```

再切回默认布尔森林：

```bash
make clean
make -j"$(nproc)"
```

## 布尔森林重训练

训练输入由两部分组成：

- `experiments/datasets/*.csv`：ChampSim 运行时用 `--trackmaker-dataset <csv>` 写出的动态 load 数据集。
- `experiments/riscv_manual_semantics_47.md`：每个 trace/PC 的人工语义标签，训练脚本会把 PC 标签广播到该 PC 的所有动态样本。

先生成或更新数据集：

```bash
cd /path/to/riscv_workspace
python3 tools/run_riscv_classification.py
```

已有自己的 RISC-V ELF 和热点 PC 时，也可以用 `trace_from_hot_pcs.py` 生成单独数据集；输出默认在
`runs/<name>/<name>.csv`。如果要纳入当前布尔森林训练，需要把 CSV 放到 `experiments/datasets/<trace>.csv`，
并在 `experiments/riscv_manual_semantics_47.md` 的 Hot PC Semantics 表中补上同名 `trace`、
对应 `PC` 和人工标签。

重训练命令：

```bash
python3 boolean_forest/train_riscv_boolean_forest.py \
  --data-dir experiments/datasets \
  --manual-md experiments/riscv_manual_semantics_47.md \
  --model-json boolean_forest/model/riscv_boolean_forest_model.json \
  --cpp-out boolean_forest/generated/riscv_trackmaker_boolean_forest.inc \
  --report-out boolean_forest/results/training_report.md
```

把新生成的 C++ include 应用到模拟器并重编译：

```bash
cp boolean_forest/generated/riscv_trackmaker_boolean_forest.inc \
   ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc
cd ChampSim_riscv
make clean
make -j"$(nproc)"
```

## 仓库边界

- RISC-V 链路所需源码和脚本都在本目录下，固定 workload 源码来自 `ChampSim_riscv/Track☆Maker/`。
- 外层 x86 `ChampSim/` 不参与 RISC-V 实验，也不需要修改。
- `downloads/`、`tools_local/`、`plugins/build/`、`experiments/{programs,traces,datasets,outs}/` 和 `runs/` 是本地生成目录，默认不建议提交。

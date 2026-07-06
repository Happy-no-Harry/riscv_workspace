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
./config.sh champsim_config.json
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

## 仓库边界

- RISC-V 链路所需源码和脚本都在本目录下，固定 workload 源码来自 `ChampSim_riscv/Track☆Maker/`。
- 外层 x86 `ChampSim/` 不参与 RISC-V 实验，也不需要修改。
- `downloads/`、`tools_local/`、`plugins/build/`、`experiments/{programs,traces,datasets,outs}/` 和 `runs/` 是本地生成目录，默认不建议提交。

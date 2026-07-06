# RISC-V Classification Repository Structure

本文档说明 `riscv_workspace/` 独立成仓后的目录职责、依赖边界和常用运行命令。所有 RISC-V 分类链路需要的源码、脚本、插件、模型和本地工具链路径都收敛在本目录下，不依赖外层 x86 `ChampSim/`。

## 目录结构

```text
riscv_workspace/
├── README.md
├── .gitignore
├── setup_full_chain.sh
├── ChampSim_riscv/
│   ├── bin/champsim
│   ├── inc/
│   ├── src/
│   └── Track☆Maker/
│       ├── demo/
│       └── benchmark/
├── plugins/
│   ├── rv_champsim_trace.c
│   └── build/
├── tools/
│   ├── run_riscv_classification.py
│   ├── anchor_riscv_windows.py
│   ├── trace_from_hot_pcs.py
│   ├── build_riscv_manual_table.py
│   └── inspect_trace.py
├── include/
│   └── gapbs_quiet_printf.h
├── boolean_forest/
├── experiments/
│   ├── anchored_windows.json
│   ├── effective_windows.json
│   ├── disassembly/
│   ├── baseline_before_riscv_refactor/
│   ├── report.md
│   └── riscv_classification_flow.md
├── downloads/
├── tools_local/
└── runs/
```

关键目录说明：

- `ChampSim_riscv/`：RISC-V 专用 ChampSim 副本。RISC-V raw 指令、寄存器、RVC、分支和 TrackMaker token 语义在这里恢复；不会修改外层 x86 `ChampSim/`。
- `ChampSim_riscv/Track☆Maker/`：固定 workload 的源码依赖，包括 demo、PolyBench 和 GAPBS。批量 runner 已改为从这里取源码，因此独立仓库不再依赖外层 `ChampSim/Track☆Maker`。
- `plugins/rv_champsim_trace.c`：QEMU TCG plugin，只负责捕获 PC、内存地址和 raw 指令字。`plugins/build/` 是本地编译输出。
- `tools/`：实验入口脚本。固定 14-workload 实验用 `run_riscv_classification.py`；任意 RISC-V 程序 + 热点 PC 用 `trace_from_hot_pcs.py`。
- `include/`：编译辅助头文件，例如 GAPBS quiet printf 头。
- `boolean_forest/`：RISC-V boolean forest 模型、生成文件和训练记录。
- `experiments/`：可复现实验配置、人工/自动对照结果、反汇编和报告。`experiments/programs`、`experiments/traces`、`experiments/datasets`、`experiments/outs` 是运行后生成目录。
- `downloads/` 与 `tools_local/`：`setup_full_chain.sh` 下载/构建出的 QEMU、host sysroot 和 RISC-V musl 交叉工具链。默认不建议入 git，但路径在仓库内，便于离线打包。
- `runs/`：`trace_from_hot_pcs.py` 的自定义单程序输出目录，默认不入 git。

## 环境准备

从独立仓库根目录运行：

```bash
cd /path/to/riscv_workspace
./setup_full_chain.sh
```

该脚本会在本仓库内创建：

```text
downloads/
tools_local/qemu-10.2.3/
tools_local/qemu-build/qemu-riscv64
tools_local/riscv64-linux-musl-cross/
tools_local/sysroot/
```

如果 `ChampSim_riscv/bin/champsim` 不存在或需要重建：

```bash
cd /path/to/riscv_workspace/ChampSim_riscv
./config.sh champsim_config.json
make -j"$(nproc)"
```

## 固定 Workload 分类实验

完整流程：

```bash
cd /path/to/riscv_workspace
python3 tools/anchor_riscv_windows.py
python3 tools/run_riscv_classification.py
python3 tools/build_riscv_manual_table.py
```

常用开发命令：

```bash
python3 tools/run_riscv_classification.py --only load_seq_sum_500k
python3 tools/run_riscv_classification.py --skip-build --only bfs_bustep_500k
python3 tools/run_riscv_classification.py --skip-build --skip-trace
python3 tools/run_riscv_classification.py --skip-build --skip-trace --skip-sim
```

固定流程的主要输入：

- workload 表：`tools/run_riscv_classification.py` 内的 `WORKLOADS`。
- RISC-V 热点 PC 锚点：`experiments/anchored_windows.json`。
- RISC-V/x86 人工热点映射：`tools/build_riscv_manual_table.py` 内的 `ROWS`。

固定流程的主要输出：

- `experiments/report.md`
- `experiments/riscv_classification_vs_manual.md`
- `experiments/run_manifest.json`
- `experiments/effective_windows.json`
- `experiments/traces/*.champsim`
- `experiments/traces/*.optrace`
- `experiments/datasets/*.csv`
- `experiments/outs/*.out`

其中 trace、dataset、stdout 属于可再生成输出，默认忽略。

## 任意 RISC-V 程序 + 热点 PC

如果已经有 RISC-V ELF：

```bash
cd /path/to/riscv_workspace
python3 tools/trace_from_hot_pcs.py \
  --binary /path/to/program.rv64 \
  --name my_program \
  --target-pc 0x1018c \
  --target-pc 0x10270 \
  --limit 500000
```

如果程序需要参数，把参数放在最后的 `--` 后面：

```bash
python3 tools/trace_from_hot_pcs.py \
  --binary experiments/programs/bfs \
  --name bfs_custom \
  --targets 0x1279c,0x127a8,0x127b8 \
  --limit 500000 \
  -- -g 10 -n 1
```

热点 PC 也可以写成 JSON 文件：

```json
{
  "target_pcs": ["0x1279c", "0x127a8", "0x127b8"]
}
```

然后运行：

```bash
python3 tools/trace_from_hot_pcs.py \
  --binary experiments/programs/bfs \
  --name bfs_from_json \
  --targets-file targets.json \
  -- -g 10 -n 1
```

该脚本会：

1. 编译 QEMU plugin。
2. 用 `qemu-riscv64 -plugin` 运行目标程序。
3. 等到第一个热点 PC 被动态执行时开始写 trace。
4. 生成 `.champsim` 与 `.optrace`。
5. 默认运行 `ChampSim_riscv/bin/champsim` 并输出 TrackMaker CSV。

输出位于：

```text
runs/<name>/<name>.champsim
runs/<name>/<name>.optrace
runs/<name>/<name>.summary.json
runs/<name>/<name>.targets.json
runs/<name>/<name>.csv
runs/<name>/manifest.json
```

只生成 trace、不运行 ChampSim：

```bash
python3 tools/trace_from_hot_pcs.py \
  --binary /path/to/program.rv64 \
  --name trace_only \
  --targets 0x1018c \
  --skip-sim
```

## 分类器版本切换

`ChampSim_riscv` 现在默认使用 RISC-V Boolean Forest 分类器：

```text
ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc
```

默认版本的构建方式：

```bash
cd /path/to/riscv_workspace/ChampSim_riscv
make clean
make -j"$(nproc)"
```

如果想显式指定布尔森林，也可以：

```bash
make clean
make -j"$(nproc)" CPPFLAGS=-DTRACKMAKER_USE_RISCV_BOOLEAN_FOREST
```

切换到手工 TrackMaker 逻辑：

```bash
cd /path/to/riscv_workspace/ChampSim_riscv
make clean
make -j"$(nproc)" CPPFLAGS=-DTRACKMAKER_USE_MANUAL_CLASSIFIER
```

注意：

- `TRACKMAKER_USE_RISCV_BOOLEAN_FOREST` 和 `TRACKMAKER_USE_MANUAL_CLASSIFIER` 不能同时定义。
- 切换版本后要重新运行 ChampSim 才会得到新分类结果；如果 trace 未变，可以只重跑模拟：

```bash
cd /path/to/riscv_workspace
python3 tools/run_riscv_classification.py --skip-build --skip-trace
```

- 固定 workload runner 默认调用 `ChampSim_riscv/bin/champsim`，因此切换版本的本质是重建这个二进制。

## SPEC 新程序示例

以 SPEC 程序为例，推荐流程是“先准备 RISC-V ELF 和输入目录，再确定热点 PC，最后用 `trace_from_hot_pcs.py` 生成 trace 并分类”。

1. 准备 RISC-V SPEC 二进制和运行目录

假设已经有：

```text
/spec/run/505.mcf_r/run_base_refspeed_rv64/
├── mcf_r.rv64
├── inp.in
└── 其他 SPEC 输入文件
```

如果需要本仓库工具链编译普通 C/C++ 程序，可参考上一节；SPEC CPU 通常会通过自己的 config/build 流程交叉编译，最终只要得到可由 `qemu-riscv64` 运行的 RISC-V ELF 即可。

2. 反汇编并定位候选热点 PC

```bash
cd /path/to/riscv_workspace
mkdir -p runs/spec_mcf
tools_local/riscv64-linux-musl-cross/bin/riscv64-linux-musl-objdump \
  -d /spec/run/505.mcf_r/run_base_refspeed_rv64/mcf_r.rv64 \
  > runs/spec_mcf/mcf_r.asm
```

热点 PC 可以来自已有 profile、采样器、人工反汇编分析，或你已经定位好的 load PC。写成 JSON：

```json
{
  "target_pcs": ["0x123456", "0x1234a0", "0x1234b8"]
}
```

保存为：

```text
runs/spec_mcf/hot_pcs.json
```

3. 生成 trace 并运行分类

SPEC 程序通常依赖当前工作目录里的输入文件，所以要传 `--program-cwd`：

```bash
cd /path/to/riscv_workspace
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

4. 查看输出

```text
runs/spec_505_mcf_ref/spec_505_mcf_ref.champsim
runs/spec_505_mcf_ref/spec_505_mcf_ref.optrace
runs/spec_505_mcf_ref/spec_505_mcf_ref.summary.json
runs/spec_505_mcf_ref/spec_505_mcf_ref.targets.json
runs/spec_505_mcf_ref/spec_505_mcf_ref.csv
runs/spec_505_mcf_ref/manifest.json
```

`manifest.json` 会记录命中的 anchor PC、第一次动态执行序号、trace 起始 skip、程序参数和输出路径。CSV 里的 `pc_hex` 与 `label_name` 就是后续做热点 PC 分类统计的基础。

## 编译 RISC-V 程序

可以用本仓库内的 musl 交叉工具链编译 C/C++ 程序：

```bash
tools_local/riscv64-linux-musl-cross/bin/riscv64-linux-musl-gcc \
  -O3 -g -static -fno-pic -no-pie \
  -march=rv64imafd -mabi=lp64d \
  -o runs/my_program/my_program.rv64 \
  path/to/my_program.c
```

C++ 程序使用：

```bash
tools_local/riscv64-linux-musl-cross/bin/riscv64-linux-musl-g++ \
  -std=c++11 -O3 -g -static -fno-pic -no-pie \
  -march=rv64imafd -mabi=lp64d \
  -o runs/my_program/my_program.rv64 \
  path/to/my_program.cc
```

查看反汇编和 PC：

```bash
tools_local/riscv64-linux-musl-cross/bin/riscv64-linux-musl-objdump \
  -d runs/my_program/my_program.rv64 > runs/my_program/my_program.asm
```

## 上传独立仓库建议

建议纳入 git：

- `README.md`
- `.gitignore`
- `setup_full_chain.sh`
- `ChampSim_riscv/`
- `plugins/`
- `tools/`
- `include/`
- `boolean_forest/`
- `experiments/*.md`
- `experiments/*.json`
- `experiments/disassembly/`
- `experiments/baseline_before_riscv_refactor/`
- `docs/`

建议不纳入 git，除非确实需要离线二进制包：

- `downloads/`
- `tools_local/`
- `plugins/build/`
- `experiments/programs/`
- `experiments/traces/`
- `experiments/datasets/`
- `experiments/outs/`
- `runs/`

## 边界说明

- 本仓库化路径不修改外层 x86 `ChampSim/`。
- QEMU plugin 不做 RISC-V 到 x86/Pin 风格语义转换；语义恢复集中在 `ChampSim_riscv`。
- 固定 workload 的源码依赖已经在 `ChampSim_riscv/Track☆Maker` 内闭合。
- `trace_from_hot_pcs.py` 是后续“给定 RISC-V 程序和热点 PC 信息直接生成 trace 并分类”的推荐入口。

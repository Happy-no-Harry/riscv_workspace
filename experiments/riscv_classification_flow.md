# 当前 RISC-V 分类流程详解

本文只讲当前 RISC-V 版本如何从 benchmark 源码走到 ChampSim/TrackMaker 分类结果。
重构历史、与 x86 版本的差异、验证对比见 `riscv_champsim_refactor.md`；本文关注“现在实际
怎么跑、每一步产生什么文件、语义在哪里恢复”。

## 总览

当前 RISC-V 分类链路可以分成七层：

```text
源码与 workload 表
  ↓
RISC-V 交叉编译
  ↓
热点 PC 锚定窗口
  ↓
QEMU TCG plugin 采集 trace/optrace
  ↓
ChampSim_riscv merged reader 合并两份输入
  ↓
ChampSim_riscv 内部恢复 RISC-V 语义并传播 TrackMaker history
  ↓
CSV dataset + report.md
```

核心入口是：

```bash
python3 tools/anchor_riscv_windows.py
python3 tools/run_riscv_classification.py
```

第一条命令生成或更新 RISC-V 热点 PC 锚点窗口；第二条命令构建程序、生成 trace、运行
RISC-V 专用 ChampSim，并汇总分类报告。

## 关键文件

| 角色 | 路径 |
|---|---|
| 主 runner | `tools/run_riscv_classification.py` |
| 锚点窗口生成 | `tools/anchor_riscv_windows.py` |
| QEMU trace plugin | `plugins/rv_champsim_trace.c` |
| RISC-V ChampSim 副本 | `ChampSim_riscv/` |
| RISC-V 指令语义恢复 | `ChampSim_riscv/inc/instruction.h` |
| trace/optrace 合并读取 | `ChampSim_riscv/inc/tracereader.h` |
| TrackMaker 分类逻辑 | `ChampSim_riscv/src/ooo_cpu.cc` |
| RISC-V boolean forest | `ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc` |
| 锚点窗口记录 | `experiments/anchored_windows.json` |
| CSV 输出目录 | `experiments/datasets/` |
| 汇总报告 | `experiments/report.md` |

## 1. Workload 和源码来源

`run_riscv_classification.py` 里定义了当前要跑的 workload 列表。每个 workload 包含：

- `name`：人读的 workload 名。
- `trace`：trace/dataset/report 使用的名字，例如 `load_seq_sum_500k`。
- `binary`：交叉编译后的 RISC-V 静态二进制名。
- `argv`：运行 benchmark 时传给二进制的参数。
- `skip`、`limit`：兼容旧流程的默认窗口参数；正式 50-PC 流程优先使用锚点窗口。
- `warmup`、`simulate`：传给 ChampSim 的 `-w` 和 `-i`。

源码家族与 x86 实验对应：

- TrackMaker demo：`ChampSim_riscv/Track☆Maker/demo/`。
- PolyBench：`ChampSim_riscv/Track☆Maker/benchmark/polybench-c-3.2/`。
- GAPBS：`ChampSim_riscv/Track☆Maker/benchmark/gapbs/src/`。

这样做的目的是让 RISC-V 与 x86 使用同一批算法/benchmark 源码，只在 ISA、编译器、trace
生成和语义恢复阶段分开。

## 2. 工具链和构建

runner 先检查这些工具是否存在：

```text
tools_local/riscv64-linux-musl-cross/bin/riscv64-linux-musl-gcc
tools_local/riscv64-linux-musl-cross/bin/riscv64-linux-musl-g++
tools_local/qemu-build/qemu-riscv64
ChampSim_riscv/bin/champsim
```

缺失时需要先运行：

```bash
./setup_full_chain.sh
```

RISC-V benchmark 编译参数集中在 `COMMON_CFLAGS`：

```text
-O3 -g -static -fno-pic -no-pie -march=rv64imafd -mabi=lp64d
```

几个细节：

- 二进制是静态链接，减少运行环境变化。
- benchmark 自身请求的 ISA 不含 `c`，但静态链接进来的运行时代码可能含 RVC 压缩指令。
  因此 `ChampSim_riscv` 内部必须能解码 RVC。
- GAPBS 构建时会预包含 `include/gapbs_quiet_printf.h`，关闭墙钟计时相关的
  `printf`，减少 trace 窗口前的指令计数漂移。

QEMU plugin 也由 runner 构建：

```text
gcc -fPIC -shared -O2 -Wall -Wextra ... \
  -o plugins/build/rv_champsim_trace.so \
  plugins/rv_champsim_trace.c
```

## 3. 锚点窗口如何确定

正式 50-PC RISC-V 对比不直接复用 x86 的动态 `skip`。原因是 RISC-V 与 x86 的启动路径、
库代码、指令条数都不同，直接拿 x86 skip 会得到不同语义位置的窗口。

当前做法是 PC 锚定：

1. `build_riscv_manual_table.py` 维护 x86 热点 load PC 到 RISC-V load PC 的人工角色映射。
2. `anchor_riscv_windows.py` 读取这些 RISC-V 目标 PC。
3. 对每个 workload，用 QEMU plugin 的 target-count 模式从程序入口开始跑。
4. plugin 记录每个目标 PC 第一次动态执行到的指令序号 `first_seen`。
5. 取最早命中的目标 PC 作为 `anchor_pc`。
6. 正式 trace 生成时使用同一次运行内的 `start_at_targets=1`，命中第一个目标 PC 后立刻开始写
   trace。

锚点信息写入：

```text
experiments/anchored_windows.json
experiments/anchored_windows.md
```

其中最关键的字段是：

- `target_pcs`：这个 trace 关心的一组 RISC-V 热点 PC。
- `anchor_pc`：实际最早命中的 PC。
- `anchor_first_seen`：从程序入口开始计数时第一次命中 `anchor_pc` 的动态指令序号。
- `trace_start_skip = anchor_first_seen - 1`：等价的 skip 记录，仅用于说明和报告。
- `trace_length`：正式 trace 要写出的动态指令数。

正式生成 trace 后，runner 会检查：

```text
trace 第一条 IP == anchor_pc
```

这个检查很重要。它保证窗口是在“同一次运行中等到目标 PC 后立即开始”，而不是先探测出一个
skip，再另起一次运行去 replay skip。

## 4. QEMU plugin 生成 trace/optrace

trace 生成命令由 runner 拼出来，形态类似：

```bash
qemu-riscv64 \
  -seed 1 \
  -plugin rv_champsim_trace.so,trace=...champsim,optrace=...optrace,skip=0,limit=500000,exit_at_limit=1,targets=...,target_log=...,start_at_targets=1 \
  experiments/programs/<binary> <argv...>
```

如果 host 支持 `setarch`，runner 会再包一层：

```bash
setarch $(uname -m) -R qemu-riscv64 ...
```

这里有两个稳定性设置：

- QEMU 使用 `-seed 1`，并设置 `QEMU_RAND_SEED=1`。
- `setarch -R` 关闭 host 地址空间随机化对这次运行的影响。

plugin 同时写两个二进制文件：

```text
experiments/traces/<trace>.champsim
experiments/traces/<trace>.optrace
```

### `.champsim` 主 trace

主 trace 仍使用 ChampSim 的 `input_instr` 二进制布局。当前 RISC-V plugin 实际填入：

- `ip`：动态指令 PC。
- `source_memory[]`：QEMU memory callback 捕获到的 load 虚拟地址。
- `destination_memory[]`：QEMU memory callback 捕获到的 store 虚拟地址。

它不再填入有效的 RISC-V 源/目的寄存器集合，也不再把 `jal`/`jalr` 伪装成 x86/Pin 风格的
sp/ip 模式。也就是说，主 trace 在当前 RISC-V 链路里主要负责承载：

```text
PC + 真实内存访问地址 + 与 ChampSim input_instr 布局对齐
```

### `.optrace` sidecar

optrace 使用 `op_trace_instr` 布局。当前有效字段是：

- `instr_num`：plugin 写出的动态指令序号。
- `ip`：与主 trace 对齐的 PC。
- `opcode`：raw RISC-V 指令字。16 位 RVC 指令也放在这个 32 位字段的低位。
- `branch_taken`：根据下一条动态 PC 是否等于 `ip + instruction_size` 推出来的 taken hint。
- `mem_operand_count`：plugin 记录到的内存操作数个数，主要用于检查和调试。

`category`、`token`、`flags` 字段仍在结构体里，但 plugin 当前写的是中性默认值；
`ChampSim_riscv` 会根据 raw opcode 重新计算 RISC-V category、TrackMaker token 和 branch
flags。换句话说，当前 optrace 的主要作用是给 ChampSim 附加“主 trace 没有的 raw RISC-V
指令字”。

### pending/flush 机制

QEMU 的指令执行回调在当前指令执行时触发，而是否 taken 需要知道下一条动态 PC。plugin 因此
使用 pending 机制：

1. 当前指令执行时先把上一条 pending 指令 flush。
2. flush 时用“当前指令 PC”作为上一条指令的 next PC。
3. 若 `next_ip != prev_ip + prev_size`，上一条记录的 `branch_taken = 1`。
4. 当前指令成为新的 pending。
5. memory callback 在当前 pending 上补 load/store 地址。

这种机制让 plugin 不必理解分支类型，只需记录动态控制流是否非顺序。具体是条件分支、直接
跳转、间接调用还是 return，留给 `ChampSim_riscv` 解码 raw 指令来判断。

### plugin 里不再保留 ISA 语义恢复

`rv_champsim_trace.c` 已删除旧版 RISC-V 解码、寄存器映射和 token 生成残留。`tb_trans_cb()`
注册执行回调时只保存：

```text
ip + raw instruction bytes + instruction size
```

真正的寄存器、分支和 TrackMaker token 恢复只发生在 `ChampSim_riscv` 内部。

## 5. trace 生成后的检查

每次 QEMU 生成 trace/optrace 后，runner 调用：

```bash
python3 tools/inspect_trace.py \
  <trace>.champsim \
  <trace>.optrace \
  --json <trace>.summary.json
```

summary 用来记录：

- trace record 数。
- load/store 数。
- 前几条 IP。
- trace/optrace 是否能同步读取。

对 anchored trace，runner 还会额外检查第一条 IP 是否等于 `anchor_pc`。如果不等，说明窗口
锚定失败，runner 会直接报错停止。

## 6. ChampSim_riscv 如何读取两份输入

runner 调用 RISC-V 专用 ChampSim：

```bash
ChampSim_riscv/bin/champsim \
  --hide-heartbeat \
  -w <warmup> \
  -i <simulate> \
  --trackmaker-dataset experiments/datasets/<trace>.csv \
  --op-traces experiments/traces/<trace>.optrace \
  experiments/traces/<trace>.champsim
```

这里主 trace 和 optrace 是两个输入文件：

- `.champsim` 保持 ChampSim 原有的 `input_instr` 格式，承载 PC 和内存地址。
- `.optrace` 是 sidecar，承载 raw RISC-V 指令字和动态序号。

分成两个文件的好处是：不需要改变主 trace 的二进制布局，也能给 RISC-V 版本增加 ISA 语义
恢复所需的 raw opcode。

合并逻辑在 `ChampSim_riscv/inc/tracereader.h` 的 `bulk_merged_tracereader`：

1. 从主 trace 读一条 `input_instr`。
2. 从 optrace 读一条 `op_trace_instr`。
3. 检查两边 PC 是否一致。
4. 记录第一条 optrace 的 `instr_num` 作为 base。
5. 检查后续 `instr_num - base == local_instr_num`。
6. 调用 `instr.apply_op_trace(op_trace)`。
7. 把指令放入 buffer。
8. buffer 填完后调用 `set_branch_targets()` 批量设置 branch target。

如果主 trace 和 optrace EOF 不一致、PC 不一致、动态指令序号不连续，ChampSim 会直接抛错。
这避免 silent mismatch。

## 7. RISC-V 语义在哪里恢复

RISC-V 语义恢复在 `ChampSim_riscv/inc/instruction.h`。

`ooo_model_instr::apply_op_trace()` 做几件事：

1. 从 optrace 取 `opcode` 字段。
2. 调用 `champsim::riscv_trace::decode(trace.opcode)`。
3. 解码 RV64/RVC 指令。
4. 得到：
   - category：load/store/ALU/shift/mul/branch/jump/system/other。
   - TrackMaker token：`LOAD`、`MOV`、`ADD`、`SHIFT`、`MUL`、`OTHER`。
   - RISC-V 源寄存器。
   - RISC-V 目的寄存器。
   - 分支类型：direct jump、conditional、direct call、indirect call、return、indirect 等。
5. 清空主 trace 里原有的寄存器集合。
6. 按 RISC-V 原生 architectural id 写回 `source_registers` 和 `destination_registers`。
7. 设置 `is_branch`、`branch`、`branch_taken`。

当前不再把 RISC-V GPR 映射成旧 x86/Pin 风格编号。`ChampSim_riscv` 内部使用的编号规则是：

| RISC-V 寄存器 | ChampSim_riscv 内部 id |
|---|---:|
| `x0` | 0，表示空槽 |
| GPR `x1-x31` | 直接使用 1-31 |
| `x2/sp` | 2，`sp` 是 `x2` 的 ABI 别名 |
| `a0-a5` | 10, 11, 12, 13, 14, 15，即 `x10-x15` 的 ABI 别名 |
| `s0-s5` | 8, 9, 18, 19, 20, 21，即 `x8-x9,x18-x21` 的 ABI 别名 |
| FP 寄存器 | `64 + fN` |
| synthetic flags | 96，占位；RISC-V 没有 flags 寄存器 |
| synthetic IP | 97，用于 PC/控制流依赖 |

表中的 `sp`、`a0-a5`、`s0-s5` 不是第二套寄存器，而是对同一批 `xN` 的 ABI 名称说明。
因此它们与 `GPR x1-x31` 使用相同 id 是有意的，不会产生冲突。除了 FP 寄存器和 synthetic
PC/flags 需要放进不冲突的编号区间，整数寄存器都按 RISC-V ISA 编号直接进入 ChampSim 逻辑。
ABI reset、stack pointer 过滤、call/return 识别等逻辑也对应使用这些 RISC-V 编号，而不是旧
x86 编号。

## 8. 分支 target 如何恢复

plugin 只告诉 ChampSim “这条动态指令是否非顺序跳转”，不告诉它分支类型和 target。

`apply_op_trace()` 先根据 raw opcode 标记分支类型。之后
`bulk_merged_tracereader` 在 buffer 上调用 `set_branch_targets()`：

- 对 taken 分支，target 来自下一条动态指令的 PC。
- 对非 taken 条件分支，target 保持顺序路径语义。
- call/return/indirect/direct 等类型来自 RISC-V opcode 解码结果。

顺序不能反过来：必须先做 RISC-V 分支语义恢复，再设置 branch target。否则主 trace 中没有旧
sp/ip 伪装字段，ChampSim 会把这些控制流当作普通指令。

## 9. TrackMaker history 如何传播

TrackMaker 分类逻辑在 `ChampSim_riscv/src/ooo_cpu.cc`。

每条指令进入 ChampSim 后，RISC-V opcode 已经变成了 TrackMaker token。token 大致表示该
指令对地址生成链的贡献：

| token | 含义 |
|---|---|
| `LOAD` | 通过 load 得到一个寄存器值 |
| `MOV` | 传递/拷贝，不增加新的地址生成复杂度 |
| `ADD` / `LEA` | 加法、地址偏移、线性更新 |
| `SHIFT` | 移位，常见于缩放索引 |
| `MUL` | 乘法，通常更复杂 |
| `OTHER` | 未归入上述类别的操作 |

`propagate_register_history()` 在 in-order dispatch 处推进 architectural register history。
这里有一个重要设计：history 是程序顺序的数据流属性，不是乱序调度属性。如果放在乱序调度阶段，
年轻指令可能先于老指令读写 history，call/return reset 也可能时序错乱，导致分类不稳定。

传播过程可以概括为：

1. 读取当前指令源寄存器的 history。
2. 忽略纯 stack pointer / instruction pointer / flags 这类不代表数据结构基址的来源。
3. 多源寄存器时用 `choose_prefetch_address_history()` 选择更代表地址来源的 history。
4. 对普通操作 append 当前指令 token。
5. 对 `MOV` 和栈槽 reload 做 pass-through/清洁处理，避免把函数栈保存恢复误判成真正的
   数据结构 load 依赖。
6. 写入目的寄存器 history。
7. 遇到 call 时清空 ABI argument registers 的 history。
8. 遇到 return 时清空 callee-saved registers 的 history。

这些 reset 直接使用 RISC-V psABI 寄存器编号：

```text
argument regs: a0-a5 → x10,x11,x12,x13,x14,x15
callee-saved regs: s0-s5 → x8,x9,x18,x19,x20,x21
```

## 10. load 如何被分类

当一条指令含有 `source_memory`，即它是 load 或带读内存的指令时，`do_scheduling()` 会调用
`record_trackmaker_load_stats()`。此时使用的是 dispatch 阶段预先算好的
`trackmaker_address_history`。

当前默认分类器是 RISC-V Boolean Forest：

```text
ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc
```

它仍由 `classify_trackmaker_load()` 调用，只是默认分支会进入
`trackmaker_riscv_boolean_forest::classify(history)`。手工规则仍保留为可切换版本，规则摘要如下：

- history 为空或无效：`SIMPLE`。
- 含乘法：`COMPLEX`。
- history 中有两个或更多 load：`DEP_DEEP`。
- history 中恰好一个 load 且没有 mul/other：`DEP_1`。
- 没有 load/mul，且含 add/shift：`AFFINE`。
- 没有 load/mul/other，token 很少：`SIMPLE`。
- other 与 load/shift/add 混合：`COMPLEX`。
- 其他情况：`UNKNOWN`。

切回手工规则时定义：

```text
TRACKMAKER_USE_MANUAL_CLASSIFIER
```

重新构建：

```bash
cd ChampSim_riscv
make clean
make -j"$(nproc)" CPPFLAGS=-DTRACKMAKER_USE_MANUAL_CLASSIFIER
```

恢复默认布尔森林版本：

```bash
make clean
make -j"$(nproc)"
```

## 11. CSV dataset 写出什么

ChampSim 通过 `--trackmaker-dataset <csv>` 写出每条 load 的分类记录。CSV 位于：

```text
experiments/datasets/<trace>.csv
```

主要字段包括：

- `phase` / `warmup`：这一行属于 warmup 还是 simulation。
- `instr_id`：ChampSim 内部动态指令 id。
- `pc_u64` / `pc_hex`：load PC。
- `label_id` / `label_name`：分类结果。
- `load_derived`、`history_valid`、`depth`、`complexity`。
- `source_count`、`last_token`、`last_token_name`。
- `history_bits`、`normalized_history_bits`。
- 每个 source slot 的 arch reg、physical reg、producer instr id。
- 归一化 history token 序列。
- boolean forest 需要的一组 one-hot 特征列。
- token 计数与 `has_load`、`has_add`、`has_shift`、`has_mul`、`has_other`。

runner 汇总报告时只统计 `warmup == 0` 的 simulation 阶段记录。warmup 行仍写入 CSV，是为了
调试和完整复现实验过程。

## 12. RISC-V Boolean Forest 如何重训练

当前布尔森林的训练脚本是：

```text
boolean_forest/train_riscv_boolean_forest.py
```

它不是直接从 `label_name` 学习当前分类器的输出，而是使用两类输入：

1. 动态特征数据集：`experiments/datasets/<trace>.csv`。
2. 人工语义标签表：`experiments/riscv_manual_semantics_47.md`。

标签表中每一行提供一个 `(trace, PC) -> semantic label` 映射。训练脚本读取 CSV 后，只保留
`warmup == 0` 的 simulation 行；如果某行的 `pc_hex` 能在标签表中找到，就把该 PC 的人工标签
广播给这条动态 load 样本。也就是说，重训练时真正的监督信号来自
`riscv_manual_semantics_47.md`，CSV 提供的是该 PC 在运行中的 normalized history 和布尔特征。

标准重训练命令如下，在 `riscv_workspace` 根目录执行：

```bash
python3 boolean_forest/train_riscv_boolean_forest.py \
  --data-dir experiments/datasets \
  --manual-md experiments/riscv_manual_semantics_47.md \
  --model-json boolean_forest/model/riscv_boolean_forest_model.json \
  --cpp-out boolean_forest/generated/riscv_trackmaker_boolean_forest.inc \
  --report-out boolean_forest/results/training_report.md
```

默认训练参数为：

```text
--trees 7
--max-depth 4
--min-leaf 64
--per-pc-samples 5000
--seed 42
```

这些参数可以直接加在命令后覆盖。例如希望每个 PC 采样更多动态实例：

```bash
python3 boolean_forest/train_riscv_boolean_forest.py \
  --data-dir experiments/datasets \
  --manual-md experiments/riscv_manual_semantics_47.md \
  --model-json boolean_forest/model/riscv_boolean_forest_model.json \
  --cpp-out boolean_forest/generated/riscv_trackmaker_boolean_forest.inc \
  --report-out boolean_forest/results/training_report.md \
  --per-pc-samples 10000
```

训练会更新三个文件：

```text
boolean_forest/model/riscv_boolean_forest_model.json
boolean_forest/generated/riscv_trackmaker_boolean_forest.inc
boolean_forest/results/training_report.md
```

其中 `generated/riscv_trackmaker_boolean_forest.inc` 是可编译进 ChampSim 的静态森林实现。
要让 `ChampSim_riscv` 使用新模型，需要把它复制到源码目录并重编译：

```bash
cp boolean_forest/generated/riscv_trackmaker_boolean_forest.inc \
   ChampSim_riscv/src/riscv_trackmaker_boolean_forest.inc

cd ChampSim_riscv
make clean
make -j"$(nproc)"
```

如果只想复查训练质量，看：

```text
boolean_forest/results/training_report.md
```

重点关注：

- dynamic accuracy on all labeled hotspot rows。
- PC dominant matches。
- Per-PC Results 中人工标签和 forest dominant 是否一致。

## 13. 如何输入新的训练数据集

训练脚本只要求 `--data-dir` 下存在若干 `<trace>.csv`，且这些文件名中的 `<trace>` 能和
`riscv_manual_semantics_47.md` 里的 trace 名匹配。

固定 workload 的数据集由正式 runner 生成：

```bash
python3 tools/run_riscv_classification.py
```

生成位置：

```text
experiments/datasets/<trace>.csv
```

任意 RISC-V ELF 的数据集可以用热点 PC 工具生成：

```bash
python3 tools/trace_from_hot_pcs.py \
  --binary /path/to/program.rv64 \
  --name my_trace \
  --targets 0x1018c,0x10270 \
  --limit 500000
```

这个命令的 CSV 默认位于：

```text
runs/my_trace/my_trace.csv
```

要把它作为当前布尔森林训练输入，按下面步骤接入：

1. 复制或移动 CSV 到训练数据目录：

```bash
cp runs/my_trace/my_trace.csv experiments/datasets/my_trace.csv
```

2. 在 `experiments/riscv_manual_semantics_47.md` 的 `## Hot PC Semantics` 表中添加同名
   `my_trace` 的 PC 标签行。训练脚本读取的是表中的 trace、RISC-V PC 和人工标签列，标签必须是：

```text
SIMPLE
AFFINE
DEP_1
DEP_DEEP
COMPLEX
UNKNOWN
```

3. 重新运行第 12 节的训练命令。

CSV 至少需要包含训练脚本实际读取的字段：

```text
warmup
pc_hex
normalized_history_token_0 ... normalized_history_token_5
load_derived
load_chain_depth
last_token
source_count
history_valid
```

由 `ChampSim_riscv --trackmaker-dataset <csv>` 生成的 CSV 已经包含这些字段；手工准备 CSV 时需要保持
列名一致。训练脚本会忽略没有人工标签的 PC，因此新数据集只有在标签表中补了对应 PC 后才会参与训练。

## 14. report.md 如何生成

所有 workload 跑完后，runner 读取：

```text
experiments/datasets/*.csv
```

对每个 trace 统计：

- simulation 阶段总 load 样本数。
- overall label distribution。
- 每个 PC 的 label 分布。
- 每个 PC 的 dominant label。
- top-N load PC。

最终写入：

```text
experiments/report.md
experiments/run_manifest.json
```

`run_manifest.json` 保存本次运行实际使用的 trace、anchor、skip、summary 等信息；`report.md`
是适合人工阅读的压缩结果。

## 15. 常用运行方式

完整正式流程：

```bash
python3 tools/anchor_riscv_windows.py
python3 tools/run_riscv_classification.py
```

只跑一个 workload：

```bash
python3 tools/run_riscv_classification.py --only load_seq_sum_500k
```

跳过构建，只重新生成 trace 并模拟：

```bash
python3 tools/run_riscv_classification.py --skip-build --only load_seq_sum_500k
```

复用已有 trace，只重跑 ChampSim 和报告：

```bash
python3 tools/run_riscv_classification.py --skip-build --skip-trace
```

复用已有 CSV，只重写报告：

```bash
python3 tools/run_riscv_classification.py --skip-build --skip-trace --skip-sim
```

如果某个 trace 没有锚点 PC，正式流程会报错。只有兼容旧窗口搜索时才使用：

```bash
python3 tools/run_riscv_classification.py --allow-fallback-windows
```

## 16. 当前流程的边界

当前边界可以用一句话概括：

```text
QEMU plugin 只记录动态事实；RISC-V ISA 语义和 TrackMaker 分类语义属于 ChampSim_riscv。
```

具体来说：

- plugin 负责：动态 PC、raw 指令字、指令长度、load/store 虚拟地址、窗口开始/结束、目标 PC
  first-hit 记录。
- plugin 不负责：RISC-V 寄存器语义、call/return 类型、RVC 语义、TrackMaker token、
  boolean forest 分类。
- `ChampSim_riscv` 负责：合并 trace/optrace、检查对齐、解码 RV64/RVC、写入 RISC-V 原生寄存器 id、
  设置分支类型和 target、传播 register history、输出 load 分类。

这样得到的 trace/optrace 更接近 RISC-V 程序的动态事实；为了分类需要的人为语义都集中在
RISC-V 专用模拟器中，后续修改也应优先放在 `ChampSim_riscv/`。

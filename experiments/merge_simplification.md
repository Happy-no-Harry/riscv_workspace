# 寄存器历史合并的简化（RISC-V）

目标：在保持分类准确率的前提下，尽量从 `propagate_register_history` 中移除手工调过的
合并逻辑。合并发生在唯一的多源归约点 `choose_prefetch_address_history`
（[ooo_cpu.cc](../../ChampSim/src/ooo_cpu.cc)）。

> **状态：已采纳。** 下文的最小合并现在是 `ChampSim/` 和
> `workplace/boolean_forest_workspace/ChampSim_bf/` 两者的**默认且唯一**合并逻辑。
> `prefetch_priority` 阶梯和独立的 load_derived 分支已删除；用来生成下方 A/B 表的
> 实验性 `--trackmaker-merge-mode` flag 在决策后已移除。A/B 数字保留作为依据。

## 合并做什么、在哪里触发

只有当一条指令有 ≥2 个 GPR 源历史需要折叠进一个目的寄存器时才需要合并。在 RISC-V 中
这**只发生在寄存器-寄存器 ALU**（`add/sub/sll/.../mul rd,rs1,rs2` 及压缩的 `c.add`…）。
load、store、branch 和所有 I-type 都是单源，所以 load 这个分类目标**从不合并**。最典型
的双源用法是 CSR 地址生成，例如 BFS 的 `add a3,a5,a7`（load 派生基址 `a5` + 仿射循环
计数 `a7`）。

## 三种合并变体对比

| 变体 | 保留的逻辑 | 手工启发式 |
|---|---|---|
| **基线** `choose_prefetch_address_history` | affine/invariant 调和 + load_derived 检查 + `prefetch_priority` 6 级阶梯 + dominant 兜底 | 最多 |
| **最小** `choose_address_history_minimal` | affine/invariant 调和 + 单调 `choose_dominant_history` | 一条 |
| **纯单调** `choose_dominant_history` | 仅 load_derived / load_chain / complexity / depth | 无 |

三者在相同的 14 条 RISC-V trace、相同窗口上运行；逐 PC dominant 从重新生成的 CSV
重算，并与 47 个 RISC-V 原生语义标签（`riscv_manual_semantics_47.md`）对照。

## 结果

| 变体 | PC dominant == 标签 | 相对基线的逐指令变化 | 布尔森林 动态acc / PC |
|---|---:|---:|---|
| 基线 | **47 / 47** | — | 0.958602 / 47-47 |
| 最小 | **47 / 47** | **43 / 1,554,156 (0.0028%)** | 0.958602 / 47-47（模型逐字节相同）|
| 纯单调 | 44 / 47 | — | — |

纯单调恰好回退了三条 BFS CSR 索引数组 load：

```
bfs 0x127b8 (in_neigh row 末尾)  AFFINE -> DEP_1
bfs 0x127bc (in_neigh row 起始)  AFFINE -> DEP_1
bfs 0x127d0 (邻居 id load)        DEP_1  -> DEP_DEEP
```

它们通过 `a3 = a5 + a7` 读取，其中 `a5` 是 load 派生基址、`a7` 是仿射循环计数。删掉
调和会让 load 派生基址胜出，把一个仿射的索引数组扫描误标为依赖 load。所以
affine-vs-invariant-base 调和是 RISC-V 里**唯一**仍在做实事的启发式。

## 跨 ISA 对照：合并简化是 RISC-V 的优势吗？

同一个带 flag 的二进制也能分类 x86 trace（`trace_expanded/`）。在**两种 ISA**上跑同样
的 3-模式 A/B（各 14 条 trace、相同窗口），可以隔离出 RISC-V 是否真的对合并简化更宽容：

| 指标 | x86 | RISC-V |
|---|---:|---:|
| **最小（mode 1）** vs 基线 — 逐指令改类 | 207 / 1,959,438 (0.0106%) | 43 / 1,554,156 (0.0028%) |
| **最小（mode 1）** vs 基线 — 热点 PC dominant 变化 | 1 / 276 | 0 / 256 |
| **纯单调（mode 2）** vs 基线 — 逐指令改类 | 22,693 (1.16%) | 14,379 (0.93%) |
| **纯单调（mode 2）** vs 基线 — 热点 PC dominant 变化 | 13 / 276 | 18 / 256 |

（热点 PC = 每条 trace 中样本 ≥50 的 top-200；dominant 与各自 ISA 自身的基线合并 dominant 对照。）

### 诚实解读——合并不是 RISC-V 取胜的地方

1. **删掉 `prefetch_priority` 阶梯（最小合并）在两种 ISA 上都几乎无损**，不只是 RISC-V
   （x86：1/276 个 PC 翻转、0.01% 指令；RISC-V：0/256、0.003%）。RISC-V 只是*略微*更干净。
   所以这个阶梯在 x86 上同样是死重量——这个简化是通用的，不是 RISC-V 专属。
2. **affine/invariant 调和在两种 ISA 上都是必需的**：纯单调在 x86 上破坏 13 个 PC、在
   RISC-V 上破坏 **18** 个。RISC-V 实际上对删掉它*略微更敏感*，因为 RISC-V 把每个
   `base + 循环计数` 都物化成一条流经合并的显式 R-type `add`——所以依赖调和的合并点
   *更多*，而不是更少。

**结论：合并简化不是 RISC-V 的优势。** 单寄存器框架把合并从 load 现场*搬到*了显式
R-type add；它并没有消除合并，两种 ISA 都需要那一条调和、也都同等地能丢掉其余部分。
真正经过验证的 RISC-V 优势在合并的**上游——load 分类现场**：单源 load 只读一条历史，
这正是把布尔森林从 120 个特征压到 27 个、把 PC 复现从 43/50 提升到 47/47 的原因
（`boolean_forest/results/comparison_x86_vs_riscv.md`）。这个合并实验是一个有用的反向
对照：它表明该优势专属于分类、不延伸到传播。

### 净建议

最小合并（`choose_address_history_minimal` = 一条调和 + 单调兜底）对**两种 ISA**都是
合适的低人工逻辑规则——它以可忽略的代价丢掉了优先级阶梯。它并非由 RISC-V 独有地启用。

## 复现

最小合并现在是默认行为（无 flag）。重新生成结果：

```
make -C ChampSim -j4 bin/champsim
ChampSim/bin/champsim --hide-heartbeat -w <W> -i <I> \
  --trackmaker-dataset <out.csv> --op-traces <t.optrace> <t.champsim>
```

上方 A/B 表是在 flag 被移除之前用 `--trackmaker-merge-mode 0|1|2`（0=旧基线、
1=最小/现默认、2=纯单调）生成的；随后把 mode-1 设为唯一代码路径，完成了这次简化。

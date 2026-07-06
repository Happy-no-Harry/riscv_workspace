# 布尔森林：x86 与 RISC-V 对比

两个用于 TrackMaker load 分类的静态布尔森林分类器，使用**相同算法**（gini 分裂、
按 PC 蓄水池采样、平衡 bootstrap、剪枝后多数投票森林）在**相同 benchmark 家族**上
训练。唯一的差异是 (a) 产生 trace 的 ISA 前端，以及 (b) 该前端自然带来的特征表示。

- x86 模型 + 报告：`workplace/boolean_forest_workspace/`（训练脚本
  `training/train_boolean_forest.py`）。
- RISC-V 模型 + 报告：`riscv_workspace/boolean_forest/`（训练脚本
  `train_riscv_boolean_forest.py`）。
- RISC-V 标签：`riscv_workspace/experiments/riscv_manual_semantics_47.md`
  （每个 PC 一个语义类，= 当前手写分类器的 dominant，按任务前提视为 ground truth）。

> 在寄存器历史合并被简化为最小形式（调和 + 单调 dominant）并在两个模拟器中设为默认
> 之后，已重新验证（见 `riscv_workspace/experiments/merge_simplification.md`）。两个
> 森林都与简化前**逐字节相同**——本文档中的所有数字均未变化。

## 关键数字

| 指标 | x86 森林 | RISC-V 森林 |
|---|---:|---:|
| 候选布尔特征（可用）| 120 | **27** |
| 剪枝后实际使用的特征 | 50 | **15** |
| 树数量 | 9 | **7** |
| 最大深度 | 5 | **4** |
| 剪枝后树节点总数 | 177 | **75** |
| 动态（逐指令）准确率 | 0.9581 | **0.9586** |
| PC dominant 命中 | 43 / 50 (86.0%) | **47 / 47 (100%)** |

RISC-V 模型用 **约 1/2.4 的节点、约 1/3.3 的实用特征、更浅更窄的森林**达到了**相同的
动态准确率**，并且**完美**复现了分类器的逐 PC dominant。

## 为什么动态准确率相同（约 95.8%）且就此封顶

两个森林都在约 95.8% 的逐指令准确率上停滞，原因**相同**：不可消除的*同一 PC 多模态*
load（见 `workplace/same_pc_multimodal_prefetchability.md`）。一条 CSR 邻居扫描 load
通过一个被每轮常量步长自增的基址寄存器读取（x86 `add $4,%rax` ↔ RISC-V
`addi a4,a4,4`）；在前 ≤6 个 row 位置上 row-start LOAD 仍在 6-token 窗口内（→ `DEP_1`），
之后被挤出窗口（→ `AFFINE`）。单一的逐 PC 标签无法同时描述两个阶段，因此任何逐指令
分类器都会*正确地*预测出少数阶段，却在对照 PC 标签时被判为"错"。

具体地，RISC-V `0x121d0`（PageRank 邻居 id 读取）标签为 `AFFINE`，但森林预测为
`AFFINE:78219 / DEP_1:13686`；其中约 15% 的 `DEP_1` 就是 row 开头那批实例。这种阶段
划分与 ISA 无关，所以它在两边设定了相同的准确率上限。**因此区分两者的不是模型容量，
而是表示成本与 dominant 复现保真度。**

## 为什么 RISC-V 更小、且达到 47/47——单寄存器 load 框架

下面两个效应都可追溯到一个 ISA 事实：RISC-V 的 load 是 `ld rd, imm(rs1)`——恰好
**一个**地址源寄存器；而 x86 的 load 带 base+index（`(%rbase,%rindex,scale)`），最多
有数个地址源。

### 1. 特征空间：单一历史 vs 四个源历史

x86 分类器在 load 现场合并多个源寄存器历史（`ChampSim/src/ooo_cpu.cc` 里的
`choose_prefetch_address_history`）。为了逼近它，x86 森林暴露了**每源 25 个布尔特征
× 4 个源 + 少量全局 = 120 个特征**，训练时不得不把分裂分散到 `src0..src3`（它用到的
50 个特征包含 `src1_*`、`src2_*` 谓词）。

RISC-V 的 load 只有一个地址源，所以合并后（post-merge）的历史*就是*那一个源的历史。
因此 RISC-V 森林消费的是在线分类器本身使用的那**单一**归一化历史——**27 个特征**，
剪枝后只剩 **15** 个。准确率相同，模型约 1/3。这是直接源于 ISA 的复杂度收益。

### 2. dominant 保真度：没有合并需要重新学习 → 47/47 vs 43/50

x86 标签是干净的——它们与 x86 分类器自身的逐 PC dominant **50/50** 一致。所以 x86
森林的 7 个 PC 失配是**真正的模型误差**，不是标签噪声。这 7 个全是图算法的
base/row/scan load，且全部是 `AFFINE ↔ DEP_1` 混淆：

| x86 PC | 角色 | 标签 | 森林 dominant |
|---:|---|---|---|
| `0x403800` | BUStep parent/frontier 扫描 | AFFINE | DEP_1 |
| `0x403813` | in_neigh row 末尾 | AFFINE | DEP_1 |
| `0x403817` | in_neigh row 起始 | AFFINE | DEP_1 |
| `0x403839` | 邻居 id load（多模态）| DEP_1 | AFFINE |
| `0x403d00` | PR in_neigh row 末尾 | AFFINE | DEP_1 |
| `0x403d05` | PR in_neigh row 起始 | AFFINE | DEP_1 |
| `0x4057b9` | PR-SPMV old-score load | AFFINE | DEP_1 |

这些 load 同时有一个 load 派生的基址寄存器*和*一个仿射更新的地址分量。分类器的合并
有意调和它们（`is_local_affine_history` 优先于 `is_invariant_base_load_history`），
选中 `AFFINE`。而森林读取的是原始的逐源特征，看到一个 load 派生源就默认走 `DEP_1`
读法——也就是说它没能复现合并仲裁。剩下那个失配（`0x403839`）是多模态边界情形，
森林把 AFFINE/DEP_1 的切分点放在了与分类器不同的 row 位置上。

在 RISC-V 上**没有合并**：单一源历史正是分类器的决策输入，所以森林在每个 PC 上都能
复现分类器的 dominant → **47/47**。那些击败 x86 森林的同类图 load（in_neigh row
起始/末尾、邻居 id）在这里被完美分类（`0x121c0/0x121c4` row 末尾/起始 `AFFINE` 100%、
`0x121d0` `AFFINE`、`0x121e0` `DEP_1`），因为 x86 藏在寻址模式里的索引缩放/基址加法，
在 RISC-V 中被物化成显式的 `slli`/`add` token、落在*那一个寄存器*的历史里——对单一
历史特征集完全可见。

## 结论

- **在可学习信号上准确率相等**（约 95.8% 动态），因为两种 ISA 共享同一个多模态上限。
- **RISC-V 在成本与 dominant 保真度上胜出**，两项胜出都来自单寄存器 load 框架：
  单一地址源 ⇒ (1) 同等准确率下约 1/3 的特征/节点；(2) 没有多源合并需要森林去逼近，
  所以逐 PC dominant 命中从 43/50 提升到 47/47。
- 实际含义：在 RISC-V 上，一个*极小*的静态森林（15 个有效谓词、深度 4）就足以复现
  手写 TrackMaker 分类器；在 x86 上，达到同样的保真度需要建模源合并，而同等小的森林
  无法完全捕捉它。

## 复现

```
python3 riscv_workspace/boolean_forest/train_riscv_boolean_forest.py \
  --data-dir   riscv_workspace/experiments/datasets \
  --manual-md  riscv_workspace/experiments/riscv_manual_semantics_47.md \
  --model-json riscv_workspace/boolean_forest/model/riscv_boolean_forest_model.json \
  --cpp-out    riscv_workspace/boolean_forest/generated/riscv_trackmaker_boolean_forest.inc \
  --report-out riscv_workspace/boolean_forest/results/training_report.md
```

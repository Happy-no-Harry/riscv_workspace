# 方案二：32-bit ROTL + XOR + Seed（改进 Zobrist）实验

## 位宽选择

当前只有 8 类 token，原始窗口最多保留 6 个 token，理论序列空间为 `8^6 = 262,144`。
实际 64-bit 实验在全部 simulation 中观察到 75,691 个唯一 hash。以 `n=75,691` 个均匀随机
状态按生日界 `n(n-1)/(2*2^b)` 估算：

| 位宽 | 预期随机碰撞对 |
|---:|---:|
| 16 | 约 43,700 |
| 20 | 约 2,731 |
| 24 | 约 171 |
| 28 | 约 10.7 |
| 32 | 约 0.67 |
| 64 | 约 1.6e-10 |

因此选择 **32 bit**：状态和 XOR 数据通路相对 64 bit 减半，同时在当前规模下预期新增随机
碰撞不足 1 对。24/28 bit 虽然更小，但不能同时满足“尽量少产生碰撞”。32 bit 也具有自然的
C++/RTL 数据通路宽度。

## 实现

每个 opcode/token 使用一个固定随机 32-bit Seed，寄存器历史严格按下式生成：

```text
H = ROTL32(H1, 17) ^ ROTL32(H2, 11) ^ Seed32[opcode]
```

旋转在32-bit域内进行，右源直接旋转11位。`H1/H2` 按 RISC-V 源
操作数顺序排列，缺失或尚无历史的源取 0。旋转是布线，Seed 是 8 项固定常量表，不需要运行时
PRNG。load 的 32-bit hash 直接作为 RF 输入；输入为 `valid + hash_bit[0..31]`，不含 PC、
人工计数、depth、last-token 或其他解码字段。

源码已真正缩窄为 `uint32_t`，并非先生成 64-bit 再截断。Seed、寄存器表、旋转、XOR、CSV
和 RF 特征均为 32 bit。

## 训练与完整实验

完成硬件规模搜索后，最终采用 3 棵树、最大深度 12、min leaf 32、每个标注 PC 最多
5000 个样本。修改传播逻辑后重新采集 14 条 anchored trace，重新训练 RF，重新编译，再完整
重跑 14 条 trace。

```bash
python3 experiments/scheme2_graph_hash_workspace/scripts/train_graph_hash_classifier.py \
  --data-dir experiments/scheme2_graph_hash_workspace/results/graph_hash_datasets \
  --manual-md experiments/riscv_manual_semantics_47.md \
  --model-json experiments/scheme2_graph_hash_workspace/model/graph_hash_classifier_model.json \
  --cpp-out experiments/scheme2_graph_hash_workspace/generated/riscv_trackmaker_graph_hash_classifier.inc \
  --report-out experiments/scheme2_graph_hash_workspace/results/graph_hash_training_report.md \
  --trees 3 --max-depth 12 --min-leaf 32 --per-pc-samples 5000

cp experiments/scheme2_graph_hash_workspace/generated/riscv_trackmaker_graph_hash_classifier.inc \
  experiments/scheme2_graph_hash_workspace/ChampSim_riscv_graph_hash/src/

experiments/scheme2_graph_hash_workspace/scripts/run_graph_hash_traces.py
```

首次构建方案二模拟器时先生成本地配置：

```bash
cd experiments/scheme2_graph_hash_workspace/ChampSim_riscv_graph_hash
python3 ./config.sh champsim_config.json
make -j"$(nproc)"
cd ../../..
```

## 最终结果

| 项目 | 旧 64-bit | 当前 32-bit |
|---|---:|---:|
| 寄存器 hash | 64 bit | **32 bit** |
| RF Boolean 输入（含 valid） | 65 | **33** |
| dynamic accuracy | 0.786423 | **0.881600** |
| PC dominant | 39/47 | **45/47** |
| 全部 simulation 唯一 hash | 75,691 | 14,329 |
| 标注行唯一 hash | 61,844 | 10,213 |
| 标注行跨类别 hash 冲突 | 12 | **6** |
| RF 剪枝后节点 | 35,595 | **8,813** |
| 生成分类器 | 约 2.1 MB | **565,428 B（约 552 KiB）** |

跨类别冲突数是基于人工标签的冲突代理，不是精确的“不同计算图碰撞”计数；当前数据没有保存
完整计算图，无法直接证明每个相同 hash 是否来自不同历史。不过，32-bit 的生日界风险低，且实测
跨类别冲突没有增加。唯一 hash 数下降还受到 32-bit 旋转代数和 Seed 改变的影响，不能全部解释为
随机碰撞。

32-bit 版本不仅状态减半，RF 规模搜索后准确率提高到 0.881600、PC 提高到 45/47。不过 32-bit
和 64-bit 是在各自位宽内递归旋转，不是简单截断关系，因此准确率提升应视为该哈希实例的实验
结果，不能推导为“位宽越小准确率越高”。

## 硬件资源

相对 64-bit 方案：

- 每寄存器 hash 从 64 bit 降为 32 bit，减少 50%；
- RF 输入从 65 降为 33，减少 49.2%；
- hash 组合逻辑从约 128 个二输入 XOR 等价降为约 64 个，减少 50%；
- 8 个 Seed 常量从 512 bit 降为 256 bit；
- RF 节点从 35,595 降为 8,813，减少约 75.2%；
- 生成分类器从约 2.1 MB 降为约 552 KiB。

RF 搜索的完整 24 个配置与 Pareto 标记见 `results/graph_hash_rf_size_sweep.md`。相对当前方案一
的 10-bit minimal fingerprint + 7-node tree，方案二总资源仍更大。精确 PPA
仍需同一 RTL、工艺库与时序约束下综合；这里报告的是状态位、XOR 等价数和树节点结构代理。

详细数据见 `results/graph_hash_training_report.md` 与
`results/graph_hash_full_trace_summary.md`。

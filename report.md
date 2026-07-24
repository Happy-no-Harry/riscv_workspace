# Hash方案：32-bit ROTL + XOR + Seed（改进 Zobrist）实验


## 实现

每个 opcode/token 使用一个固定随机 32-bit Seed，寄存器历史严格按下式生成：

```text
H = ROTL32(H1, 17) ^ ROTL32(H2, 11) ^ Seed32[opcode]
```

旋转在32-bit域内进行。`H1/H2` 按 RISC-V 源
操作数顺序排列，缺失或尚无历史的源取 0。load 的 32-bit hash 直接作为 RF 输入；输入为 `valid + hash_bit[0..31]`。

## RF规模搜索


| 配置 | 节点 | Dynamic accuracy | PC |
|---|---:|---:|---:|
| 21树/depth10/leaf8 | 33,503 | 0.861714 | 42/47 |
| 1树/depth12/leaf32 | 2,885 | 0.864757 | 44/47 |
| **3树/depth12/leaf32（最终）** | **8,813** | **0.881600** | **45/47** |
| 5树/depth12/leaf32 | 14,693 | 0.884423 | 44/47 |

完成硬件规模搜索后，最终采用 3 棵树、最大深度 12、min leaf 32的RF，始终难以达到最高准确率。


## 为什么RF不是hash的天然匹配

RF依赖单bit/阈值切分后子空间内的类别纯度；Zobrist hash刻意把相近计算历史打散，所以树很难
利用语义局部性，只能用较深路径近似记忆hash组合。规模搜索证明RF并非一定不可用，但资源效率
仍不理想。

## 已实测替代：带tag组相联分类表

结构与CPU中的小型预测表一致：hash低位索引set，多个way并行比较tag，命中后读出3-bit类别；
miss使用训练集多数类别。无需乘法、排序或深树，容量、way数和tag宽度均可直接控制。

| 配置 | 静态存储 | Hit rate | Accuracy | PC |
|---|---:|---:|---:|---:|
| 1K entry / 4-way | 3.50 KiB | 0.686578 | 0.827351 | 43/47 |
| 2K entry / 4-way | 6.75 KiB | 0.741614 | 0.850948 | 43/47 |
| **4K entry / 4-way** | **13.00 KiB** | **0.825485** | **0.893177** | **45/47** |
| 8K entry / 1-way | 23.00 KiB | 0.862026 | 0.912674 | 47/47 |
| 8K entry / 4-way | 25.00 KiB | 0.924166 | 0.941475 | 47/47 |

4K/4-way已经超过最终3树RF的动态准确率并保持45/47；8K配置达到47/47。其优势是主体可实现
为SRAM/tag RAM，而不是数千个树节点。缺点是它是profile-trained身份表：对未见hash没有语义
泛化，当前结果必须用跨trace/跨输入holdout复核。

# 特征方案优化：Minimal Feature Fingerprint

## 最小寄存器状态


```cpp
struct register_fingerprint {
  uint8_t valid : 1;
  uint8_t has_affine_op : 1;
  uint8_t non_none_count : 2;
  uint8_t recent_load_mask : 6;
};
```

| 字段 | 有效位 | 含义 |
|---|---:|---|
| `valid` | 1 | shadow状态是否有效；无效地址分类为SIMPLE |
| `has_affine_op` | 1 | 所选数据流链是否出现ADD/LEA/SHIFT |
| `non_none_count` | 2 | 饱和的0/1/2+ token数，用于识别单次invariant LOAD |
| `recent_load_mask` | 6 | 最近六个实际token中的LOAD位置 |

有效信息共10 bit。

## Token更新

每个非`NONE` token都推进6位窗口，连续ADD不再折叠：

```text
recent_load_mask = (recent_load_mask << 1) & 0x3f
LOAD             -> recent_load_mask[0] = 1
ADD/LEA/SHIFT    -> has_affine_op = 1
任意非NONE       -> non_none_count = min(2, non_none_count + 1)
```


## 最小合并

当前merge仍是二选一继承，不做逐字段相加：

1. 只有一侧有效时选择有效侧。
2. local affine与invariant base load相遇时选择affine侧。
3. 否则选择最近六个token中LOAD更多的一侧。
4. LOAD数相同则保留lhs。

谓词为：

```text
local affine =
  valid && popcount(recent_load_mask) == 0 && has_affine_op

invariant base load =
  valid && popcount(recent_load_mask) == 1 && non_none_count == 1
```


## 最小分类器

确定性搜索覆盖1/3棵树、深度2至6，并对实际进入树的特征反向消融。最小通过模型为：

```text
invalid             -> SIMPLE
valid, LOAD count 0 -> AFFINE
valid, LOAD count 1 -> DEP_1
valid, LOAD count 2+-> DEP_DEEP
```

它是单树退化Boolean Forest：3个决策节点、4个叶节点、共7节点，无多树投票逻辑。
`load_count`由6位mask组合popcount生成，不占寄存器状态位。


# 三种方案对比

## 对比口径

- 方案一：10-bit Minimal Fingerprint + 1棵7节点分类树；
- 方案二RF：32-bit ROTL+XOR+Seed Hash + 3棵深度12 RF；
- 方案二Tag：相同32-bit Hash + 8K-entry、1-way带tag直接映射分类表。

## 总览

| 项目 | 方案一：Minimal Fingerprint | 方案二：3-tree RF | 方案二：8K/1-way Tag表 |
|---|---:|---:|---:|
| Dynamic accuracy | **0.951111** | 0.881600 | 0.912674 |
| PC dominant | **47/47** | 45/47 | **47/47** |
| 每寄存器历史状态 | **10 bit** | 33 bit | 33 bit |
| 分类器主体 | 1棵7节点树（最长3个predicate） | 3棵深度12树 | 8192 sets × 1 way |
| 分类器规模 | **7 nodes** | 8,813 nodes | 8,192 entries |
| 分类器单镜像存储 | **40 bit规则表** | 317,376 bit / 38.74 KiB规则表 | **188,416 bit / 23 KiB** |
| 含寄存器历史/Seed总状态 | **2,600 bit / 0.317 KiB** | 326,080 bit / 39.80 KiB | **197,120 bit / 24.06 KiB** |

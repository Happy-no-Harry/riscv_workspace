# 方案一、方案二RF与方案二带Tag组相联分类器对比

## 对比口径

三种方案使用相同的实验数据口径：14条anchored trace、1,182,589条标注动态load、47个
RISC-V人工语义PC。

- 方案一：10-bit Minimal Fingerprint + 1棵7节点分类树；
- 方案二RF：32-bit ROTL+XOR+Seed Hash + 3棵深度12 RF；
- 方案二Tag：相同32-bit Hash + 8K-entry、1-way带tag直接映射分类表。

方案一和方案二RF已经接入ChampSim并完成最终完整trace重跑。方案二Tag是用相同动态行做的
离线硬件结构评估，尚未替换ChampSim中的RF；因此其结果表示候选上限，仍需接入以及跨trace
holdout验证。

## 总览

| 项目 | 方案一：Minimal Fingerprint | 方案二：3-tree RF | 方案二：8K/1-way Tag表 |
|---|---:|---:|---:|
| Dynamic accuracy | **0.951111** | 0.881600 | 0.912674 |
| PC dominant | **47/47** | 45/47 | **47/47** |
| Dynamic table hit rate | 不适用 | 不适用 | 0.862026 |
| 每寄存器历史状态 | **10 bit** | 33 bit | 33 bit |
| 256个arch-reg状态 | **2,560 bit** | 8,448 bit | 8,448 bit |
| Hash Seed常量 | 不适用 | 256 bit | 256 bit |
| 分类器主体 | 1棵7节点树（最长3个predicate） | 3棵深度12树 | 8192 sets × 1 way |
| 分类器规模 | **7 nodes** | 8,813 nodes | 8,192 entries |
| 分类器单镜像存储 | **40 bit规则表** | 317,376 bit / 38.74 KiB规则表 | **188,416 bit / 23 KiB** |
| 含寄存器历史/Seed总状态 | **2,600 bit / 0.317 KiB** | 326,080 bit / 39.80 KiB | **197,120 bit / 24.06 KiB** |
| 生成C++分类器 | **546 B** | 565,428 B | 不适用（表数据23 KiB） |
| Boolean Forest规则数 | **4** | 4,408 | 不适用 |
| 全并行matcher | **12 XOR + 12 AND + 4 zero-compare** | 145,464 XOR + 145,464 AND + 4,408 zero-compare | 不适用 |
| 执行方式 | 4规则可全并行 | 必须大规模并行或banked多拍扫描 | 1次表读 + 1次tag compare |
| 当前验证状态 | 已接入、完整重跑 | 已接入、完整重跑 | 离线评估，未接入 |

## 历史状态与Hash生成资源

### 方案一

每寄存器保存：

```text
valid             1 bit
has_affine_op     1 bit
non_none_count    2 bit
recent_load_mask  6 bit
total            10 bit
```

256个架构寄存器共2,560 bit。更新逻辑包括6-bit mask移动、小型饱和计数和多源merge选择。它的
状态最小，但保留的是为当前分类任务人工选择的语义特征，而不是通用计算图身份。

### 两种方案二

两种方案二共享相同历史生成器：

```text
H = ROTL32(H1,17) ^ ROTL32(H2,11) ^ Seed32[opcode]
```

每寄存器为`valid + 32-bit hash = 33 bit`，256个寄存器共8,448 bit。旋转为布线；32-bit
三输入XOR约等价为64个二输入XOR；8个32-bit Seed共256 bit，并需要opcode选择逻辑。

因此只比较历史状态时，方案一比方案二少5,888 bit，即减少69.7%。方案二的优势不是比当前
Minimal Fingerprint更小，而是用固定32 bit保存更通用的历史身份。

## 分类器硬件资源

### 给定Boolean Forest RTL方法的评估口径

资源评估采用`loadable_boolean_forest_method.html`给出的RTL映射：不在硬件中逐节点遍历树，
而是把每条root-to-leaf路径编译为一条规则：

```text
{ valid, tree_id, class_id, mask[feature_count-1:0],
  value[feature_count-1:0], optional_counter }

match = (((feature_bits XOR value) AND mask) == 0)
```

原HTML针对二分类使用1-bit vote。当前TrackMaker是多分类，因此这里采用HTML允许的“输出扩展为
class id”方式，用3-bit TrackMaker class ID替换1-bit vote；每棵树命中的叶规则给出一个类别，
多树再做plurality vote。以下表项位宽均按这个直接编码计算。

基础单镜像、不含在线counter时：

```text
entry_bits = valid(1) + tree_id_bits + class_id(3) + mask(F) + value(F)
table_bits = leaf_rule_count × entry_bits
```

同时给出HTML建议的每规则3-bit校准counter和active/shadow双缓冲成本。header、checksum、加载接口、
tree reducer、类别投票器、SRAM端口与布线尚未计入，因此结果仍是RTL结构估算，不是最终PPA。

### 方案一：7节点树 / 4条规则

- 单树、3个predicate、7个节点、4条叶规则；
- 叶路径最多关心3 bit，平均2.25 bit；
- 单树不需要tree_id字段，每规则为`1 + 3 + 3 + 3 = 10 bit`；
- 单镜像规则表为`4 × 10 = 40 bit`；
- 加3-bit counter后为52 bit；active/shadow双缓冲后为104 bit；
- 连同256个寄存器的2,560-bit历史状态，总明确状态为2,600 bit（0.3174 KiB）；
- 双缓冲且带counter时总状态为2,664 bit（0.3252 KiB）。

4条规则全并行matcher只需要12个bitwise XOR、12个bitwise AND和4个3-bit zero-compare，
适合直接用组合逻辑实现，不值得占用SRAM宏。

这是三种方案中分类器资源最少的实现。

### 方案二：3-tree RF / 4,408条规则

- 3棵树、33个predicate、最大深度12、8,813个节点、4,408条叶规则；
- 每条路径最多关心12 bit，平均关心10.7786 bit，但固定规则仍保存完整33-bit mask/value；
- `tree_id_bits = ceil(log2(3)) = 2`，每规则为`1 + 2 + 3 + 33 + 33 = 72 bit`；
- 单镜像规则表为`4,408 × 72 = 317,376 bit = 38.7422 KiB`；
- 加3-bit counter后每规则75 bit，共330,600 bit = 40.3564 KiB；
- 连同8,448-bit寄存器hash和256-bit Seed，单镜像总状态为326,080 bit = 39.8047 KiB；
- active/shadow双缓冲且带counter时，总状态为669,904 bit = 81.7754 KiB；
- 3棵树命中类别最后需要3路plurality vote；
- 生成C++代码为565,428 B，只能作为逻辑规模代理，不能直接等同RTL面积。

如果4,408条规则全部并行匹配，通用可加载matcher需要：

```text
4,408 × 33 = 145,464 bitwise XOR
4,408 × 33 = 145,464 bitwise AND
4,408 个33-bit zero-compare
约 4,408 × 32 = 141,056 个二输入OR等价用于归零检测
```

这对CPU预测路径通常过大，因此实际应使用banked matcher。只考虑扫描规则、不含归约和SRAM延迟：

| 并行rule lanes | 每lane匹配逻辑 | 最少扫描周期 |
|---:|---:|---:|
| 32 | 1,056 XOR + 1,056 AND + 32 compare | 138 |
| 64 | 2,112 XOR + 2,112 AND + 64 compare | 69 |
| 128 | 4,224 XOR + 4,224 AND + 128 compare | 35 |
| 256 | 8,448 XOR + 8,448 AND + 256 compare | 18 |

因此给定RTL方法揭示了RF真正的主要问题：规则RAM约38.74 KiB本身尚可，但4,408条规则在
面积和延迟之间形成很差的折中。HTML建议树深3到5，而当前最大深度12明显超出其推荐范围。

相对此前21-tree/33,503-node RF，当前3-tree版本：

| 项目 | 旧RF | 当前RF | 变化 |
|---|---:|---:|---:|
| Trees | 21 | 3 | -85.7% |
| Nodes | 33,503 | 8,813 | -73.7% |
| Dynamic accuracy | 0.861714 | 0.881600 | +0.019886 |
| PC dominant | 42/47 | 45/47 | +3 |

### 方案二：8K-entry/1-way带Tag表

8K/1-way意味着8192个set，每个set只有1个entry，属于直接映射表：

```text
index = hash[12:0]            13 bit
tag   = hash[31:13]           19 bit
entry = valid(1) + tag(19) + class(3) = 23 bit
```

分类表总存储为`8192 × 23 = 188,416 bit = 23 KiB`。加上寄存器hash状态和Seed常量，明确可计数
的静态状态约为：

```text
188,416 + 8,448 + 256 = 197,120 bit = 24.0625 KiB
```

每次分类需要一次set读取、一个19-bit tag比较和miss fallback，不需要多路比较或way选择MUX。
主体适合映射到SRAM/tag RAM，容量可直接控制。相比RF，它更符合随机hash的“身份查询”性质。

不同容量的实测折中：

| 配置 | 分类表存储 | Accuracy | PC |
|---|---:|---:|---:|
| 2K/4-way | 6.75 KiB | 0.850948 | 43/47 |
| 4K/4-way | 13.00 KiB | 0.893177 | 45/47 |
| **8K/1-way（主对比）** | **23.00 KiB** | **0.912674** | **47/47** |
| 8K/4-way | 25.00 KiB | 0.941475 | 47/47 |

### 8K/1-way与8K/4-way为什么不同

两者都有8,192个entry，但组织方式不同：

| 项目 | 8K/1-way | 8K/4-way |
|---|---:|---:|
| Sets | 8,192 | 2,048 |
| Ways/set | 1 | 4 |
| Index bits | 13 | 11 |
| Tag bits | 19 | 21 |
| Entry bits | 23 | 25 |
| 总存储 | 23 KiB | 25 KiB |
| Dynamic hit rate | 0.862026 | **0.924166** |
| Dynamic accuracy | 0.912674 | **0.941475** |
| PC dominant | 47/47 | 47/47 |

1-way中每个hash只有一个候选位置：如果多个热hash映射到同一index，只能保留其中一个，其他
hash发生冲突miss。4-way允许同一set同时保存4个不同tag，因此显著降低set冲突，动态命中率从
86.20%提高到92.42%，进而提高动态准确率。

4-way的代价是set数减少导致tag从19 bit增至21 bit，并且每次查询需要4个21-bit tag并行比较、
命中编码和4选1 MUX。因此它比1-way多2 KiB表存储，比较逻辑、读端口活动和动态功耗也更高。
两者PC都是47/47，说明新增命中主要改善同一PC内部的动态实例，而没有改变这些PC的dominant类别。

## 准确率与资源结论

1. **方案一综合表现最好**：0.951111、47/47，同时只有10-bit寄存器状态和7节点分类器。
2. **方案二RF经过缩减后仍不适合该Boolean Forest fabric**：单镜像规则RAM约38.74 KiB，
   但4,408条规则全并行需要145,464组bit匹配逻辑；即使256 lanes也至少扫描18拍。
3. **8K/1-way Tag表比3-tree RF更适合hash**：使用23 KiB规则表存储，动态准确率提高
   0.031074，PC从45/47提高到47/47，并避免深度12的树遍历和多路tag比较。
4. 8K/4-way再增加2 KiB以及4路比较逻辑，将动态准确率提高到0.941475，但PC仍为47/47；如果
   目标优先考虑硬件资源，8K/1-way是更好的主对比点。
5. 8K/1-way Tag表依赖profile中见过的hash，miss率为13.80%；RF虽也受训练数据影响，但仍能
   对任意hash产生输出。最终选择必须增加跨trace/跨输入holdout，不能只依据当前同数据口径结果。

## PPA边界

以上是状态bit、规则表项、matcher位宽和扫描周期等可复核的RTL结构代理，不是标准单元综合结果。
精确面积、时序与功耗必须把三种方案写成同一RTL风格，并使用同一SRAM宏、工艺库、频率和端口
约束进行综合。尤其不能把C++文件大小直接当作硅面积。

结果来源：

- 方案一：`experiments/scheme1_feature_fingerprint_workspace/results/full_trace_summary.md`
- 方案二RF：`experiments/scheme2_graph_hash_workspace/results/graph_hash_training_report.md`
- 方案二Tag：`experiments/scheme2_graph_hash_workspace/results/tagged_hash_classifier_sweep.md`
- Boolean Forest RTL估算：`experiments/scheme2_graph_hash_workspace/results/loadable_boolean_forest_resources.md`
- RTL方法：`loadable_boolean_forest_method.html`

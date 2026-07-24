# Hash分类器规模搜索与硬件替代方案

## RF规模搜索

在 32-bit hash 数据上测试了 24 个组合：树数 `1/3/5/7/9/11`，并组合深度/min-leaf
`8/8`、`10/16`、`12/32`、`14/64`。搜索阶段使用每 PC 3000 样本，候选配置再用每 PC
5000 样本正式训练并完整重跑。

关键结果：

| 配置 | 节点 | Dynamic accuracy | PC |
|---|---:|---:|---:|
| 旧配置：21树/depth10/leaf8 | 33,503 | 0.861714 | 42/47 |
| 1树/depth12/leaf32（正式模型首树） | 2,885 | 0.864757 | 44/47 |
| **3树/depth12/leaf32（最终）** | **8,813** | **0.881600** | **45/47** |
| 5树/depth12/leaf32 | 14,693 | 0.884423 | 44/47 |

5树只比3树增加0.002823动态准确率，却增加66.7%节点且PC少1个；因此最终采用3树。相对旧
配置，节点减少73.7%，动态准确率增加0.019886，PC增加3个。

完整搜索见 `results/graph_hash_rf_size_sweep.md/json`。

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

完整测试见 `results/tagged_hash_classifier_sweep.md/json`。

## 进一步推荐

1. **首选：带tag组相联表**。允许在线更新时最直接，可增加2-bit confidence与简单替换策略；
   先做跨trace holdout，再决定4K还是8K。
2. **静态部署：Bloomier/XOR retrieval结构**。Bloomier filter用于紧凑编码静态部分函数；Xor
   filter固定三次随机访问且存储接近信息下界。将payload从membership bit扩展成3-bit类别即可形成
   静态hash到类别映射，另加短fingerprint或fallback处理未见key。
3. **需要在线自适应：TAGE式多bank tagged table**。用多个不同索引/不同tag宽度的表和confidence
   选择结果，资源与延迟都可按bank数控制；这比在随机hash bit上训练深树更符合CPU预测器实现。

不优先推荐线性/感知器：随机hash通常破坏类别的线性结构，虽然MAC/XNOR部署规则，但需要大量
权重才能记住任意hash到类别的映射。

参考：

- Graf & Lemire, *Xor Filters: Faster and Smaller Than Bloom and Cuckoo Filters*, JEA 2020:
  https://arxiv.org/abs/1912.08258
- Chazelle et al., *The Bloomier Filter: An Efficient Data Structure for Static Support*:
  https://www.cs.princeton.edu/courses/archive/spr05/cos598E/bib/chazelle-bloomier.pdf
- Seznec & Michaud, *A case for (partially) TAgged GEometric history length branch prediction*:
  https://jilp.org/vol8/v8paper1.pdf

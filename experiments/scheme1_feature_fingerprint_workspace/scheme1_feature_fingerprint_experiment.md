# 方案一：Minimal Feature Fingerprint

## 当前结论

方案一已经从多字段统计指纹迭代为最小在线 fingerprint。最终实现不保存完整 token
history，只为每个架构寄存器保存10个语义位，并使用单棵深度2、总计7节点的分类树。

相同14条 anchored trace、1,182,589条标注动态实例的闭环结果：

| 指标 | 原始 `ChampSim_riscv` | 当前方案一 |
|---|---:|---:|
| PC dominant accuracy | 47/47 | **47/47** |
| dynamic accuracy | 0.958602 | **0.951111** |
| 寄存器语义状态 | 74 bit | **10 bit** |
| C++对象大小 | 12 byte | **2 byte** |
| Boolean features/decisions | 27 | **3** |
| trees | 7 | **1** |
| pruned nodes | 75 | **7** |

主验收指标PC dominant保持100%；动态准确率比原始方案低0.007491。结构位数和节点数是
硬件资源代理，实际面积、功耗和时序仍需同一RTL及工艺库综合确认。

## 最小寄存器状态

当前 `register_fingerprint` 定义在
`ChampSim_riscv_feature_fp/inc/instruction.h`：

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

有效信息共10 bit。两个未参与任何读写的命名padding字段（`unused`和`unused2`）
已经删除；编译器在两个`uint8_t`位域存储单元内保留隐式padding，C++对象仍为2 byte，
并由`static_assert`约束。

已经删除的状态包括：完整`history_bits`、所有操作计数器、`load_count`缓存、
`load_derived`、`load_chain_depth`、`depth`、`complexity`、`source_count`和
`last_token`。

## 程序序传播

`propagate_register_fingerprint()`在dispatch阶段严格按程序序执行：

1. 保存当前指令的源/目的架构寄存器编号。
2. 从`arch_fingerprint_table`读取有效地址源。
3. 过滤SP、IP、FLAGS及不应贡献地址历史的自写源。
4. 多源依次调用`merge_fingerprint()`，得到`address_fingerprint`。
5. 把地址指纹保存到ROB指令，供scheduling阶段分类。
6. 复制为目的指纹，再用当前op token调用`append_token()`。
7. 写回所有目的架构寄存器。
8. call时清空参数寄存器，return时清空callee-saved寄存器。

load分类使用步骤4得到的地址指纹，不包含该load自身；该load的目的指纹才会写入LOAD，
供后续依赖链使用。MOV和纯栈reload生成干净有效状态，避免ABI spill/reload污染。

## Token更新

每个非`NONE` token都推进6位窗口，连续ADD不再折叠：

```text
recent_load_mask = (recent_load_mask << 1) & 0x3f
LOAD             -> recent_load_mask[0] = 1
ADD/LEA/SHIFT    -> has_affine_op = 1
任意非NONE       -> non_none_count = min(2, non_none_count + 1)
```

取消写入时连续ADD归一化是恢复准确率的关键：旧LOAD必须随每个实际token老化，不能因为
连续ADD被折叠而长期留在mask中。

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

`has_affine_op`和`non_none_count`是经在线消融确认的必要merge元数据。去掉前者对应的
affine/invariant例外会降到43/47，去掉`non_none_count`会降到45/47。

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

## 迭代时间线

| 版本 | PC | Dynamic | 结论 |
|---|---:|---:|---|
| 离线旧history投影 | 47/47 | 0.960357 | 不能代表在线传播 |
| 在线累计fingerprint | 39/47 | 0.825014 | 在线/离线语义不一致 |
| deep RF + LOAD mask | 41/47 | 0.883759 | 连续ADD导致LOAD不老化 |
| 取消ADD写入归一化 | 47/47 | 0.963853 | 恢复正确窗口推进 |
| 字段与RF最小化 | **47/47** | **0.951111** | 最终10-bit/7-node实现 |

旧模型和旧训练报告已经删除；迭代结论统一保留在上表和
`minimal_fingerprint_experiment.md`中，避免把中间产物误认为当前接入实现。

## 复现

```bash
python3 experiments/scheme1_feature_fingerprint_workspace/scripts/search_minimal_fingerprint_forest.py \
  --data-dir experiments/scheme1_feature_fingerprint_workspace/results/full_trace_datasets \
  --manual-md experiments/riscv_manual_semantics_47.md \
  --output experiments/scheme1_feature_fingerprint_workspace/model/minimal_fingerprint_search.json \
  --per-pc-samples 1000

cd experiments/scheme1_feature_fingerprint_workspace/ChampSim_riscv_feature_fp
python3 ./config.sh champsim_config.json
make -j4 bin/champsim
cd ../../..

python3 experiments/scheme1_feature_fingerprint_workspace/scripts/run_feature_fp_traces.py
```

当前结果：

- `results/full_trace_summary.md`
- `results/full_trace_summary.json`
- `model/minimal_fingerprint_search.json`
- `minimal_fingerprint_experiment.md`（完整消融表与资源比较）

构建时仍可能打印缺少`catch.hpp`的测试依赖噪声，但`bin/champsim`目标成功链接并可运行。

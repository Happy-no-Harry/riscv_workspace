# RISC-V vs x86 分类不一致详细分析（问题 1 + 边界问题修复后）

> **状态更新（2026-06-19）：**
> - **第一阶段 — 问题 1（ABI 寄存器复位编号硬编码）已修复**：47 个 RISC-V load 子集精度从 strict **40/47 (85.11%)** 提升到 **45/47 (95.74%)**，coarse 从 **43/47 (91.49%)** 提升到 **46/47 (97.87%)**。但 5 个 BFS 基址型 PC 虽然 dominant 翻转正确，占比却只有 ~50–57%（边界），远低于 x86 的 99–100%。
> - **第二阶段 — 边界问题（"第一类"）已彻底修复**：根因是 **RISC-V plugin 完全没有解码压缩指令（RVC，16-bit）**，导致 RVC 编译的库代码（libc/libstdc++）里的压缩返回 `c.jr ra` 未被识别为 `BRANCH_RETURN`，callee-saved 复位从不触发，被复用为 scratch 的 callee-saved 寄存器（x8/x9）把 load 派生历史跨调用边界泄漏进 BUStep 的基址指针。补齐 RVC 解码后，5 个 BFS PC 的 dominant 占比升到 **99.6–100%**，与 x86 持平。strict/coarse 总数不变（45/47、46/47），但置信度从边界变为压倒性。
>
> 本文保留原始机械性根因分析，并在每个受影响 PC 下给出两阶段（ABI 修复后 / RVC 修复后）的实测结果。

本文对照 `riscv_workspace/experiments/riscv_classification_vs_manual.md` 中的热点角色，给出每一个 PC 分类结果不一致的**机械性**根因。分析基于以下已实证的信息：

- 分类器源码：[ChampSim/src/ooo_cpu.cc](../../ChampSim/src/ooo_cpu.cc)（`classify_trackmaker_load`、`do_scheduling`）
- RISC-V plugin 寄存器映射与指令解码：[riscv_workspace/plugins/rv_champsim_trace.c](../plugins/rv_champsim_trace.c)
- 每个 PC 的真实 `normalized_history_bits` 解码结果（从 `datasets/*.csv` 直接统计）
- RISC-V 反汇编：`riscv_workspace/experiments/disassembly/`

---

## 分类器工作原理摘要（分析前提）

### history window 与 token 编码

分类器对每个 load 的**地址寄存器**追踪一个长度 6 的 token 滑动窗口（`TRACKMAKER_HISTORY_LENGTH=6`，[ooo_cpu.cc:130](../../ChampSim/src/ooo_cpu.cc#L130)），每个 token 3 bit：

| 值 | 名称 | 对应 RISC-V 指令 |
|---|---|---|
| 0 | NONE | 无操作（空槽） |
| 1 | LOAD | `lw/ld/flw/fld` 等 |
| 2 | MOV | `lui`、`mv`(`addi rd,rs,0`)、`sext.w`(`addiw rd,rs,0`) |
| 3 | ADD | `addi/add/addiw/addw/auipc`（非零立即数） |
| 4 | SHIFT | `slli/srli/srai/sll/srl/sra/slliw` |
| 5 | MUL | `mul/mulw` 等 |
| 6 | LEA | （RISC-V 无 LEA，x86 专用） |
| 7 | OTHER | `branch/jal/jalr/FP-arith` 等 |

> **修复变更（见下文"修复实施"）：** `mv rd,rs`（`addi rd,rs,0`）与 `sext.w rd,rs`（`addiw rd,rs,0`）从原来归为 **ADD** 改为归为 **MOV**，且在 simulator 侧作为**透传（pass-through）**处理——目标寄存器原样继承源寄存器历史，不追加任何 token。这与 x86 寄存器到寄存器搬移（无 op_trace 记录）的行为对齐。

`normalize`（`compress_consecutive_add_like`）会将连续的 ADD/LEA 压缩为一个，再对 6 槽计数。**注意：连续的 SHIFT 不压缩**（这是 BC `0x1257c` 出现多个 SHL token 的原因）。

### 分类规则

```
normalized_load_count >= 2  →  DEP_DEEP
normalized_load_count == 1  →  DEP_1   (前提：无 MUL/OTHER)
no load, has add/shift      →  AFFINE
else                        →  SIMPLE
```

### ABI 寄存器复位（修复前的关键缺陷）

`do_scheduling` 在处理 call/return 指令时会清零特定寄存器的历史（[ooo_cpu.cc:907-916](../../ChampSim/src/ooo_cpu.cc#L907)）：

```cpp
// call 时清零参数寄存器
constexpr std::array<uint8_t, 6> SYSV_ARGUMENT_REGS{3, 4, 8, 9, 11, 12};
// return 时清零被调用者保存寄存器
constexpr std::array<uint8_t, 6> SYSV_CALLEE_SAVED_REGS{5, 7, 15, 16, 17, 18};
```

这些是 **x86 Pin 工具的寄存器编号**（rdi=3, rsi=4, rdx=8, rcx=9, r8=11, r9=12；rbp=5, rbx=7, r12-r15=15-18）。

**修复前**，RISC-V plugin 对所有通用寄存器使用 `trace_reg_id = 32 + rv_reg`，得到的 trace ID（a0=42, s0=40, s5=53 …）与上述 x86 清零列表完全不相交。同时 RISC-V 的 `jal`/`jalr` 在修复前没有被识别为 call/return（分支类型推断依赖 sp/ip 的读写模式），因此 call/return 时的历史清零在 RISC-V trace 上是**双重空操作**：既清错了寄存器号，又压根没触发清零。寄存器历史跨调用/跨迭代持续累积，污染后续 load 的地址历史。这是导致 BFS 多处 mismatch 以及 BC `0x1257c`、CC `0x10978` 偏差的根本机制缺陷。

---

## 修复实施（问题 1）

修复需要 **plugin 侧 4 处改动 + simulator 侧 1 处改动**协同生效，缺一不可：

### 改动 1 — `trace_reg_id` 的 ABI 重映射 [rv_champsim_trace.c:132-148](../plugins/rv_champsim_trace.c#L132)

把 RISC-V ABI 寄存器映射到与 x86 清零列表一致的 trace ID，使 `SYSV_*` 复位对 RISC-V 生效：

```c
switch (rv_reg) {
/* 参数寄存器 a0-a5 (x10-x15) → SYSV_ARGUMENT_REGS {3,4,8,9,11,12} */
case 10: return 3;   case 11: return 4;   case 12: return 8;
case 13: return 9;   case 14: return 11;  case 15: return 12;
/* 被调用者保存 s0-s5 (x8-x9, x18-x21) → SYSV_CALLEE_SAVED_REGS {5,7,15,16,17,18} */
case 8:  return 5;   case 9:  return 7;   case 18: return 15;
case 19: return 16;  case 20: return 17;  case 21: return 18;
}
return 32 + rv_reg;   /* 其余寄存器维持 32+rv_reg */
```

### 改动 2 — `mv`/`sext.w` 识别为 MOV [rv_champsim_trace.c:244-249](../plugins/rv_champsim_trace.c#L244)

```c
} else if (funct3 == 0 && ((raw >> 20) & 0xfffU) == 0) {
  /* addi rd,rs,0 (mv) 或 addiw rd,rs,0 (sext.w, imm=0)：寄存器拷贝 */
  d.category = CAT_ALU;
  d.token = TK_OP_MOV;
} else { ... }
```

### 改动 3 — `jal ra,offset` 识别为直接调用 [rv_champsim_trace.c:295-304](../plugins/rv_champsim_trace.c#L295)

`rd==1`（写 `ra`）时，发射 sp+ip 同时出现在 src 与 dst，触发 `BRANCH_DIRECT_CALL`：

```c
if (rd == 1) {                              // jal ra,offset → 直接调用
  set_src(&d, 2, INTERNAL_IP_REG, -2, -2);  // sp + ip
  set_dst(&d, 2, INTERNAL_IP_REG);          // sp + ip
} else {                                    // jal x0/rd,offset → 无条件跳转
  set_src(&d, INTERNAL_IP_REG, -2, -2, -2);
  set_dst(&d, rd, INTERNAL_IP_REG);
}
```

### 改动 4 — `jalr` 识别为返回 / 间接调用 [rv_champsim_trace.c:310-328](../plugins/rv_champsim_trace.c#L310)

```c
if (rd == 0 && rs1 == 1) {                  // jalr x0,0(ra) → 返回
  set_src(&d, 2, -2, -2, -2);               // 仅 sp（src 无 ip）
  set_dst(&d, 2, INTERNAL_IP_REG);          // sp + ip  → BRANCH_RETURN
} else if (rd == 1) {                       // jalr ra,imm(rs1) → 间接调用
  set_src(&d, 2, rs1, INTERNAL_IP_REG, -2);
  set_dst(&d, 2, INTERNAL_IP_REG);          // → BRANCH_INDIRECT_CALL
} else {                                    // 其余 → 间接跳转/尾调用
  set_src(&d, rs1, -2, -2, -2);
  set_dst(&d, rd, INTERNAL_IP_REG);
}
```

### 改动 5 — simulator 侧 MOV 透传 [ooo_cpu.cc:871-878](../../ChampSim/src/ooo_cpu.cc#L871)

```cpp
if (instr.op_trace.token == TK_OP_MOV) {
  /* 透传：目标继承源历史。当源被 ABI 复位清空（valid=false）时，
   * 产生空的 {bits=0, valid=true}，而非追加 MOV token。
   * 这与 x86 寄存器到寄存器搬移（无 op_trace）的行为一致。 */
  destination_history.valid = true;
} else {
  destination_history = append_token(destination_history, instr.op_trace.token);
}
```

**为何 5 处缺一不可：**
- 没有改动 3/4，`jal`/`jalr` 不被识别为 call/return，复位根本不触发。
- 没有改动 1，即便复位触发也清错了寄存器号。
- 没有改动 2/5，`mv` 会注入 ADD token：源被清空后 `mv` 产生 `{[ADD]}` 而非空，使本应 SIMPLE 的 load 变成 AFFINE、本应 AFFINE 的 affine 索引被污染（详见 BFS `0x127a8`/`0x127c4`）。

---

## 修复实施（第一类边界问题 / RVC 解码）

问题 1 修复后，5 个 BFS 基址型 PC 的 dominant 虽已正确，但占比仅 ~50–57%（见各 PC "ABI 修复后" 表）。逐指令追踪（`TM_DEBUG` 临时插桩）显示：BUStep 入口 `mv s0,a0` **每次都正确地把 s0 清成空**（ABI 复位生效），污染的少数样本来自一段**没有 BUStep 入口**的执行区间——其中 callee-saved 寄存器 x8（s0）被库函数当作 scratch 使用并写成 `[LD ADD]`，且该值跨越 **约 10 个连续 `BRANCH_DIRECT_CALL` 而中间没有任何 `BRANCH_RETURN`** 后存活到 `0x127a8`。

### 根因：plugin 完全未解码压缩指令（RVC）

[rv_champsim_trace.c](../plugins/rv_champsim_trace.c) 的 `decode_rv` 旧实现对非 4 字节指令直接 `return d`（空解码）：

```c
if (size != 4) { return d; }   // 16-bit 压缩指令 → 无寄存器、非分支、非 load 的空操作
```

RV64GC 的库代码（libc/libstdc++）大量使用 16-bit 压缩指令。于是：
- 压缩返回 **`c.jr ra`** 不被识别为 `BRANCH_RETURN` → **callee-saved 复位（清 x8/x9/…）从不触发**；
- 压缩调用 `c.jalr`、跳转 `c.j`、分支 `c.beqz/c.bnez` 同样丢失。

结果：库函数把 callee-saved 寄存器（x8=s0、x9=s1）当 scratch 写成 load 派生历史后，由于"返回"不可见，复位永远不清它们，污染就跨调用边界存活，泄漏进 BUStep 的基址指针。这正是"第一类"边界污染的机械根因——本质仍是 callee-saved 历史未在函数边界净化，但触发点是**缺失的 RVC 返回解码**，而非 ABI 编号。

### 修复：补齐 RVC 解码 [rv_champsim_trace.c](../plugins/rv_champsim_trace.c)（`decode_rvc`）

新增 `decode_rvc(struct decoded_instr*, uint32_t)`，按 RV64GC 压缩编码（quadrant=`raw&3`、funct3=`raw>>13`）解码 TrackMaker 模型所需的全部字段：

- **控制流（关键）：** `c.j`（直接跳转）、`c.jr ra`（→ `BRANCH_RETURN`）、`c.jr rs1`（间接跳转）、`c.jalr`（→ `BRANCH_INDIRECT_CALL`）、`c.beqz`/`c.bnez`（条件分支）——沿用与 32-bit `jal`/`jalr` 一致的 sp/ip 源/目的模式触发正确分支类型。
- **访存：** `c.lw`/`c.ld`/`c.lwsp`/`c.ldsp`（load）、`c.sw`/`c.sd`/`c.swsp`/`c.sdsp`（store）、`c.fld*`/`c.fsd*`（FP，目的为 FP 寄存器，不污染整数历史）。
- **算术（建立寄存器历史）：** `c.li`/`c.lui`（常量→MOV）、`c.mv`（→MOV）、`c.add`/`c.addi`/`c.addiw`/`c.addi4spn`/`c.addi16sp`/`c.sub`/`c.and|or|xor`（→ADD）、`c.slli`/`c.srli`/`c.srai`（→SHIFT）、`c.andi`（→ADD，与 32-bit 逻辑运算一致）。

### 配套的 simulator 侧改动（[ooo_cpu.cc](../../ChampSim/src/ooo_cpu.cc)）

1. **寄存器历史按程序序传播（`propagate_register_history`）**：把 TrackMaker 的 arch-history 读写与 ABI 复位从乱序的 `do_scheduling` 移到顺序派遣（dispatch）阶段。这是一处正确性加固——历史是程序序数据流影子量，不应依赖乱序时序；`do_scheduling` 仅保留寄存器重命名与统计记录（使用已算好的 `address_history`）。
2. **栈槽 reload 视为干净（`is_stack_slot_reload`）**：地址纯 sp 相对的 load（即寄存器溢出/恢复 `ld s0,off(sp)`、`c.ldsp` 等）不是数据结构访问，目的寄存器不带 load 派生历史（与 `mv` 同样透传为空），避免溢出恢复重新注入 `[LD]`。

### 效果

| BFS PC | 期望 | ABI 修复后 dominant | RVC 修复后 dominant |
|---|---|---|---|
| `0x127a8` | SIMPLE | SIMPLE 57.2% | **SIMPLE 100.0%**（1780/1780） |
| `0x127b8` | AFFINE | AFFINE 56.9% | **AFFINE 99.7%**（1774；SIMPLE 6） |
| `0x127bc` | AFFINE | AFFINE 56.9% | **AFFINE 99.7%**（1774；SIMPLE 6） |
| `0x127c4` | SIMPLE | SIMPLE 50.4% | **SIMPLE 100.0%**（1282/1282） |
| `0x127d0` | DEP_1 | DEP_1 49.9% | **DEP_1 99.6%**（1474；SIMPLE 6） |

`[LD ADD]`/`[ADD LD LD ADD]` 等污染模态全部消失，与 x86 的 99–100% 单模态持平。其余 40 个此前正确的 PC 无回归；CC `0x10978`、BC `0x1257c` 的残留属问题 3/2（与 RVC 无关），不变。

---

## 各 PC 详细分析（含修复后结果）

---

### BFS PC 0x127a8（Expected: SIMPLE）—— ✅ 修复后正确

**对应 x86 PC：** `0x40380f: mov 0x28(%rbx),%rax` —— 加载 `in_neigh` CSR 结构体的 `.begin` 字段（固定偏移 40 字节）。

**RISC-V 指令：** `ld a5,40(s0)`；BUStep 入口 `mv s0,a0`（a0 为图对象参数）。

**修复前（DEP_1 dominant，strict mismatch）：**

| 分类 | normalized history | 样本数 |
|---|---|---:|
| DEP_1 | [ADD LD] | 762 |
| SIMPLE | (empty) | 724 |
| AFFINE | [ADD] | 294 |

`mv s0,a0` 注入了 ADD token，加之 a0/s0 历史从未被清零，分类漂移成三模态，dominant 落在 DEP_1。

**ABI 修复后（边界，total=1780）：**

| 分类 | normalized history | 样本数 | 占比 |
|---|---|---:|---:|
| **SIMPLE** | (empty) | **1018** | **57.2%** |
| DEP_1 | [LD ADD] | 762 | 42.8% |

**RVC 修复后（最终）：SIMPLE 1780/1780 = 100.0%**，DEP_1 模态消失。

**机制说明：**
- `jal` 现被识别为直接调用，调用点清零 `SYSV_ARGUMENT_REGS`（含 a0=3）。BUStep 入口 `mv s0,a0` 透传已清空的 a0 → `hist[s0]={bits=0,valid=true}` → `ld a5,40(s0)` 的地址历史为空 → **SIMPLE**。
- 改动 2/5 消除了原来的 AFFINE `[ADD]` 模态（294 个样本并入 SIMPLE：724+294=1018）。
- 残留 42.8% 的 `[LD ADD]`（DEP_1）来自一段没有 BUStep 入口的执行区间：callee-saved x8（s0）被 RVC 库代码当 scratch 写成 `[LD ADD]`，而其间的压缩返回 `c.jr ra` 未被解码 → callee-saved 复位不触发 → 污染存活。**补齐 RVC 解码后该模态完全消失，dominant 升到 100%。**

---

### BFS PC 0x127b8（Expected: AFFINE）—— ✅ 修复后正确

**对应 x86 PC：** `0x403813: mov (%rax,%r8,8),%r9` —— `in_neigh[u]` CSR 行的行尾指针。

**RISC-V 指令序列：**

```asm
127a8: ld  a5,40(s0)       # hist[a5] = hist[s0] + LOAD
127b0: add a3,a5,a7        # a7 是 8 的倍数步进计数器（affine）
127b8: ld  t1,0(a3)        # row end; address = a3
```

`choose_prefetch_address_history(hist[a5], hist[a7])`：当 `hist[s0]` 为空时 `hist[a5]=[LD]` 满足 `is_invariant_base_load`（load=1 且 non_none=1），affine 的 a7 胜出 → `hist[a3]=[ADD]` → AFFINE。

**ABI 修复后（边界，total=1780）：**

| 分类 | normalized history | 样本数 | 占比 |
|---|---|---:|---:|
| **AFFINE** | [ADD] | **1012** | **56.9%** |
| DEP_DEEP | [ADD LD LD ADD] | 762 | 42.8% |
| SIMPLE | (empty) | 6 | 0.3% |

**RVC 修复后（最终）：AFFINE 1774/1780 = 99.7%**（SIMPLE 6），DEP_DEEP 模态消失。

**机制说明：** s0 被复位清空的多数路径走 AFFINE（a5 成为 invariant base，affine 步进计数器胜出）；残留 42.8% 来自 s0 被 RVC 库代码污染成 2 层 load（`[ADD LD LD ADD]` → DEP_DEEP）的区间——补齐 RVC 解码后该污染消失。**dominant 从 DEP_DEEP 翻转为 AFFINE 并升到 99.7%。**

---

### BFS PC 0x127bc（Expected: AFFINE）—— ✅ 修复后正确

**对应 x86 PC：** `0x403817: mov -0x8(%rax,%r8,8),%rax` —— `in_neigh[u]` 行的行首指针。

**RISC-V 指令序列：**

```asm
127a8: ld   a5,40(s0)
127ac: slli a4,a1,0x3      # a4 = u<<3; hist[a4] = [ADD SHL]
127b4: add  a5,a5,a4       # a5 ← choose(hist[a5_old], hist[a4]) + ADD（原地覆写）
127bc: ld   a4,0(a5)       # row start; address = 更新后的 a5
```

**ABI 修复后（边界，total=1780）：**

| 分类 | normalized history | 样本数 | 占比 |
|---|---|---:|---:|
| **AFFINE** | [ADD SHL ADD] | **1012** | **56.9%** |
| DEP_DEEP | [ADD LD LD ADD] | 762 | 42.8% |
| SIMPLE | (empty) | 6 | 0.3% |

**RVC 修复后（最终）：AFFINE 1774/1780 = 99.7%**（SIMPLE 6），DEP_DEEP 模态消失。

**机制说明：** 与 `0x127b8` 同源；区别在于经过 `slli`（SHIFT）后 AFFINE 路径的历史为 `[ADD SHL ADD]`（load_count=0 → AFFINE）。残留 DEP_DEEP 与 `0x127b8` 同因（RVC 库代码污染 s0），补齐 RVC 解码后消失。**dominant 翻转为 AFFINE 并升到 99.7%。**

---

### BFS PC 0x127c4（Expected: SIMPLE）—— ✅ 修复后正确（边际）

**对应 x86 PC：** `0x403821: mov 0x0(%rbp),%r10` —— frontier bitmap 基址（bitmap_in.start）。

**RISC-V 指令：** `ld t3,0(s1)`；BUStep 入口 `mv s1,a2`（a2 = bitmap_in 参数）。

**修复前（DEP_1 dominant，strict mismatch）：** DEP_1 `[ADD LD ADD]` 636 / SIMPLE (empty) 604 / AFFINE `[ADD]` 42。

**ABI 修复后（边界，total=1282）：**

| 分类 | normalized history | 样本数 | 占比 |
|---|---|---:|---:|
| **SIMPLE** | (empty) | **646** | **50.4%** |
| DEP_1 | [ADD LD] | 636 | 49.6% |

**RVC 修复后（最终）：SIMPLE 1282/1282 = 100.0%**，DEP_1 模态消失。

**机制说明：** 与 `0x127a8` 对称——调用点清零 a2（参数寄存器），s1 透传得到空历史 → SIMPLE。残留 49.6% 的 DEP_1 同样来自 RVC 库代码污染 callee-saved s1（x9）、压缩返回未解码导致复位不触发。补齐 RVC 解码后污染消失，**dominant 升到 100%。**

---

### BFS PC 0x127d0（Expected: DEP_1）—— ✅ 修复后正确（边际，由 coarse 升级为 strict）

**对应 x86 PC：** `0x403839: movslq (%rax),%rdx` —— 从 `in_neigh[u]` 行内读取邻居 ID。

**RISC-V 指令：** `lw a3,0(a4)`，a4 来自 `0x127bc` 的 load。a4 历史 = `0x127bc` 的地址历史 + LOAD。

**修复前（DEP_DEEP dominant，仅 coarse match）：** DEP_DEEP 778 / DEP_1 696。

**ABI 修复后（边界，total=1480）：**

| 分类 | normalized history | 样本数 | 占比 |
|---|---|---:|---:|
| **DEP_1** | [LD ADD SHL ADD] | 640 | 43.2% |
| DEP_DEEP | [LD ADD LD LD ADD] | 636 | 43.0% |
| DEP_1 | [ADD LD ADD SHL ADD] | 95 | 6.4% |
| DEP_DEEP | [ADD LD ADD LD LD ADD] | 84 | 5.7% |
| 其余 | … | <30 | <2% |

合计 **DEP_1 = 738 (49.9%)** vs DEP_DEEP = 736 (49.7%)。

**RVC 修复后（最终）：DEP_1 1474/1480 = 99.6%**（SIMPLE 6），DEP_DEEP 模态消失。

**机制说明：** 当上游 `0x127bc` 走 AFFINE 路径（地址历史 `[…SHL ADD]`、无 load）时，a4 = append LOAD 仅含 1 个 LOAD → DEP_1；当上游 s0 被 RVC 库代码污染时叠加更多 LOAD → DEP_DEEP。补齐 RVC 解码后上游 s0 不再被污染，污染链消失，**dominant 稳定为 DEP_1 (99.6%)，strict 匹配**（此前仅 coarse、且边界）。

---

### PR 0x403d2e / 0x403d57 / 0x403d62 → NO_LOAD（Expected: SIMPLE）—— ISA 形态差异（与问题 1 无关，修复后不变）

这三个 x86 PC 在 RISC-V 上**没有对应的 load 指令**，属于 ISA 级结构性差异，修复问题 1 不影响它们：

| x86 PC | x86 指令 | x86 语义 | RISC-V 对应 |
|---|---|---|---|
| `0x403d2e` | `addss 0x14(%rsp),%xmm0` | SSE ALU 直接带 memory operand（damping factor 0.85） | `fmul.s fa5,fa5,fs2`（常量驻留 FP 寄存器 fs2） |
| `0x403d57` | `andps 0xb202(%rip),%xmm1` | RIP-relative 加载 sign-mask 实现 `fabs()` | `fabs.s fa4,fa4`（原生指令，编码 `fsgnj.s`） |
| `0x403d62` | `addsd 0x8(%rsp),%xmm1` | 从 stack slot 读 error 累加器中间值 | `fcvt.d.s fa4,fa4`（error 保持在 FP 寄存器链） |

**结论：** 全部属于 **x86 ABI/ISA 特有的 memory operand 形态**（SSE ALU 直接带 mem operand、andps mask、stack 临时槽），在 RISC-V load/store ISA 下编译器借助 32 个 FP 寄存器完全消除这些 load。既非分类器 bug，也非人工标注错误，而是两个 ISA 架构语义的结构性差异。47 项 RISC-V load 子集基准已将这 3 个无对应 PC 排除在外。

---

### CC 0x10978（Expected: DEP_DEEP → RISC-V: DEP_1）—— ⚠️ 仍 strict mismatch（coarse match ✓，修复后有改善）

**对应 x86 PC：** `0x4041aa: mov (%r11),%r10` —— Afforest union-find 内层收敛检查：`parent[max(u,v)]`。

**RISC-V 指令序列：**

```asm
10954: lw  a1,0(a4)       # parent[u]; a1 = [ADD ... LD]
10958: lw  a5,0(a5)       # parent[v]; a5 = [... LD]
10960: mv  a0,a5          # max 选择；MOV 透传，a0 历史 = a5 历史
1096c: sext.w t5,a0       # addiw t5,a0,0 → MOV 透传（修复后），t5 = a0 历史
10970: slli a3,t5,0x2     # SHIFT
10974: add  a3,a2,a3      # a3 = parent_array_base + byte_offset
10978: lw  a4,0(a3)       # address = a3
```

**修复前（DEP_1 100%）：** 全部为 `[ADD LD ADD SHL ADD]`（`mv`/`sext.w` 都注入了 ADD token）。

**修复后实测（total=6169）：**

| 分类 | normalized history | 样本数 | 占比 |
|---|---|---:|---:|
| DEP_1 | [ADD SHL LD ADD] | 4198 | 68.0% |
| **DEP_DEEP** | [ADD SHL LD ADD SHL LD] | **1663** | **27.0%** |
| DEP_1 | [ADD SHL LD ADD SHL ADD] | 308 | 5.0% |

合计 DEP_1 = 73.0% / DEP_DEEP = 27.0%。

**机制说明：**
- 改动 2/5 使 `mv a0,a5` 与 `sext.w t5,a0` 不再注入 ADD token，历史结构从 `[ADD LD ADD SHL ADD]` 变为更贴近真实数据流的 `[ADD SHL LD ADD]`。
- **修复带来改善：** 27% 的执行现在能在 6-token 窗口内看到第二层 `parent[parent[…]]` 的 load（`[ADD SHL LD ADD SHL LD]` → DEP_DEEP），而修复前为 0%。
- **但 dominant 仍是 DEP_1：** 73% 的执行中，两跳指针追逐之间隔着 `sext.w`/`slli`/`add` 等地址算术，把第一层 load 顶出窗口，窗口内只剩 1 个 LOAD。这是**问题 3（窗口深度 vs 语义深度）**的残留，非 ABI 复位缺陷。
- coarse 上两者都是 dependent → **coarse match 保持**；strict 仍不匹配，但偏差已从"100% 单跳"缓和为"73%/27% 双模态"。

---

### BC 0x1257c（Expected: DEP_1 → RISC-V: AFFINE）—— ❌ 修复后 strict + coarse 均不匹配（机制已变）

**对应 x86 PC：** `0x404be4: mov (%r15,%rdx,8),%rdx` —— PBFS 阶段 bitmap 字读取（read-modify-write 的 word load）。

**RISC-V 指令序列：**

```asm
12564: ld   a3,0(s5)       # a3 = *s5（bitmap 基址解引用）
12568: srai a4,a4,0x2      # SHIFT（a4 为 affine 循环量）
1256c: srli a1,a4,0x6      # SHIFT
12570: slli a1,a1,0x3      # SHIFT（连续 SHIFT 不压缩）
12578: add  a3,a3,a1       # a3 = bitmap_base + byte_offset
1257c: ld   a1,0(a3)       # reads bitmap word; address = a3
```

**修复前（DEP_DEEP `[LD LD ADD]` 99.97%，曾为 coarse match）：** s5（x21）修复前映射到 trace ID 53，**不在** 旧 `SYSV_CALLEE_SAVED_REGS` 中，跨函数返回不清零；s5 自身从内存加载，`ld a3,0(s5)` 后 `hist[a3]=[LD LD]`（2 层 load），choose 选 a3（load 派生）→ `[LD LD ADD]` → DEP_DEEP。

**修复后实测（total=10569）：**

| 分类 | normalized history | 样本数 | 占比 |
|---|---|---:|---:|
| **AFFINE** | [ADD SHL SHL SHL ADD] | **10518** | **99.5%** |
| DEP_1 | [ADD SHL SHL SHL ADD LD] | 48 | 0.5% |
| SIMPLE | (empty) | 3 | 0.0% |

辅证：`0x12564`（`ld a3,0(s5)`）修复后为 **SIMPLE 100% (empty)**，证明 `hist[s5]` 已被返回清零。

**机制说明（修复将偏差从 DEP_DEEP 转为 AFFINE）：**
- 改动 1 使 s5（x21）映射到 `SYSV_CALLEE_SAVED_REGS` 的 18，改动 3/4 使 `jalr` 被识别为返回 → 每次返回清零 s5。
- 于是 `0x12564: ld a3,0(s5)` 中 `hist[s5]` 为空 → `hist[a3]=[LD]`，恰好满足 `is_invariant_base_load`（load=1 且 non_none=1）。
- bit 索引链 `srai/srli/slli` 作用于 affine 循环量 a4，`hist[a1]=[ADD SHL SHL SHL]`（3 个 SHL 不被压缩），属 affine 且**无 load**。
- `add a3,a3,a1`：`choose(hist[a3]=[LD] invariant_base, hist[a1] affine)` → **affine 索引胜出**，append ADD → `[ADD SHL SHL SHL ADD]` → load_count=0 → **AFFINE**。

**为何 x86 是 DEP_1 而 RISC-V 现在是 AFFINE？**
- x86 中 bit 索引 `rdx` 自身来自上一次 load（顶点值），携带 load 派生历史；加上 base load 共同使窗口内含 LOAD → DEP_1。
- RISC-V 的 bit 索引由循环归纳变量经纯移位算术得到（无 load），一旦 s5 清零使 base 成为 invariant base load，affine 索引便压过 base → AFFINE。
- 这是**编译器对 bit 索引物化方式的 codegen 差异**（问题 2/3 类），在问题 1 修复后浮现。换言之：修复正确地消除了 bitmap 基址被重复计为 2 层 load 的虚假 DEP_DEEP，但暴露出 RISC-V 的索引是纯移位链。
- **代价：** 此 PC 从修复前的 coarse match（DEP_DEEP 属 dependent）退化为 coarse 也不匹配（AFFINE）。这是修复后唯一一个 coarse 也不匹配的 PC。

---

## 汇总：修复前后分类差异对照

| PC | Expected | 原始 | ABI 修复后 | RVC 修复后（最终） | strict | coarse | 差异来源 |
|---|---|---|---|---|:---:|:---:|---|
| BFS `0x127a8` | SIMPLE | DEP_1 | SIMPLE (57.2%) | **SIMPLE (100.0%)** | ✅ | ✅ | 问题 1 + RVC 已修复 |
| BFS `0x127b8` | AFFINE | DEP_DEEP | AFFINE (56.9%) | **AFFINE (99.7%)** | ✅ | ✅ | 问题 1 + RVC 已修复 |
| BFS `0x127bc` | AFFINE | DEP_DEEP | AFFINE (56.9%) | **AFFINE (99.7%)** | ✅ | ✅ | 问题 1 + RVC 已修复 |
| BFS `0x127c4` | SIMPLE | DEP_1 | SIMPLE (50.4%) | **SIMPLE (100.0%)** | ✅ | ✅ | 问题 1 + RVC 已修复 |
| BFS `0x127d0` | DEP_1 | DEP_DEEP | DEP_1 (49.9%) | **DEP_1 (99.6%)** | ✅ | ✅ | 问题 1 + RVC 已修复（coarse→strict，且边界→压倒） |
| PR `0x403d2e` | SIMPLE | NO_LOAD | NO_LOAD | NO_LOAD | — | — | ISA 结构性差异（不可修复） |
| PR `0x403d57` | SIMPLE | NO_LOAD | NO_LOAD | NO_LOAD | — | — | ISA 结构性差异（不可修复） |
| PR `0x403d62` | SIMPLE | NO_LOAD | NO_LOAD | NO_LOAD | — | — | ISA 结构性差异（不可修复） |
| CC `0x10978` | DEP_DEEP | DEP_1 (100%) | DEP_1 73% / DEP_DEEP 27% | DEP_1 73% / DEP_DEEP 27% | ❌ | ✅ | 问题 3：窗口深度限制（coarse 仍匹配） |
| BC `0x1257c` | DEP_1 | DEP_DEEP | AFFINE (99.5%) | AFFINE (99.5%) | ❌ | ❌ | 问题 2/3：codegen 差异（索引为纯移位链） |

**精度变化：**

| 指标 | 原始 | ABI 修复后 | RVC 修复后 |
|---|---|---|---|
| strict（精确匹配） | 40/47 = 85.11% | 45/47 = 95.74% | **45/47 = 95.74%** |
| coarse（DEP_1≡DEP_DEEP） | 43/47 = 91.49% | 46/47 = 97.87% | **46/47 = 97.87%** |
| 5 个 BFS 基址型 PC 的 dominant 占比 | mismatch | ~50–57%（边界） | **99.6–100%（压倒，≈x86）** |

> strict/coarse 总数在 RVC 阶段不变，但"第一类"边界问题（dominant 仅 ~50%）被彻底解决：5 个 BFS PC 从勉强翻转变为与 x86 一致的 99–100% 单模态置信。coarse 明细：45 个 strict 正确 + CC `0x10978`（DEP_1 vs DEP_DEEP，同属 dependent）= 46 coarse 正确；唯一 coarse 不匹配为 BC `0x1257c`（AFFINE vs DEP_1）。

---

## 剩余问题与后续方向

### 问题 1：ABI 寄存器复位编号硬编码 —— ✅ 已修复

通过 plugin 侧寄存器重映射 + `mv`/`sext.w` 透传 + `jal`/`jalr` 的 call/return 识别 + simulator 侧 MOV 透传共 5 处改动解决，使 5 个 BFS strict mismatch 的 dominant 翻转正确。后续若要彻底通用化，可在 trace format 中增加 ISA 标识字段，由 simulator 按 ISA 动态选择 ABI 寄存器集合，避免 plugin 侧硬编码映射。

### 第一类边界问题：plugin 未解码 RVC 压缩指令 —— ✅ 已修复

问题 1 修复后 5 个 BFS 基址型 PC 的 dominant 仅 ~50–57%（边界）。根因是 plugin 对 16-bit 压缩指令直接 `return d`（空解码），使 RVC 库代码中的压缩返回 `c.jr ra` 未被识别为 `BRANCH_RETURN`，callee-saved 复位从不触发，污染跨调用边界泄漏进 BUStep 基址指针。**补齐 `decode_rvc`（完整 RV64GC 压缩解码）后，5 个 PC 的 dominant 升到 99.6–100%，与 x86 持平。** 配套加固：寄存器历史改为按程序序在 dispatch 传播（`propagate_register_history`，解耦乱序时序），栈槽 reload 视为干净历史（`is_stack_slot_reload`）。详见上文"修复实施（第一类边界问题 / RVC 解码）"。

### 问题 2：ISA 级结构性缺失（影响 3 个 NO_LOAD）—— 不可修复

x86 memory operand（SSE ALU+mem、andps mask、stack slot）在 RISC-V load/store ISA 下被编译器消除。这是跨 ISA benchmark 的固有限制，已通过"仅含 RISC-V load PC 的 47 项子集"作为基准来规避。

### 问题 3：窗口深度与语义期望的分歧（影响 CC 0x10978 残留 strict mismatch）

CC union-find 的 `0x10978` 在语义上是 DEP_DEEP（两跳 `parent[parent[…]]`），但 6-token 窗口被 `sext.w`/`slli`/`add` 等地址算术占据，73% 的执行只能看到 1 个 LOAD。修复问题 1 后已有 27% 升为 DEP_DEEP，但 dominant 仍是 DEP_1。要进一步提升需增加窗口长度或引入跨窗口链追踪——这是 6-token 限制与语义深度之间的固有张力，非 bug。

### 新增观察：BC 0x1257c 的 codegen 差异（问题 1 修复后浮现）

修复 s5 清零后，bitmap 基址解引用成为 invariant base load，使纯移位的 bit 索引链被判为 AFFINE。x86 因索引 `rdx` 携带 load 历史而为 DEP_1。这是 RISC-V 与 x86 在 bit 索引物化方式上的 codegen 差异，与 ABI 复位无关，属问题 2/3 类的体现，单一 PC 的偏差不影响整体子集精度的显著提升。

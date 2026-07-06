/*
 *    Copyright 2023 The ChampSim Contributors
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#ifndef INSTRUCTION_H
#define INSTRUCTION_H

#include <algorithm>
#include <array>
#include <cstdint>
#include <functional>
#include <limits>
#include <string_view>
#include <vector>

#include "address.h"
#include "champsim.h"
#include "chrono.h"
#include "trace_instruction.h"

// branch types
enum branch_type {
  BRANCH_DIRECT_JUMP = 0,
  BRANCH_INDIRECT,
  BRANCH_CONDITIONAL,
  BRANCH_DIRECT_CALL,
  BRANCH_INDIRECT_CALL,
  BRANCH_RETURN,
  BRANCH_OTHER,
  NOT_BRANCH
};

using PHYSICAL_REGISTER_ID = int16_t; // signed to use -1 to indicate no physical register

using namespace std::literals::string_view_literals;
inline constexpr std::array branch_type_names{"BRANCH_DIRECT_JUMP"sv, "BRANCH_INDIRECT"sv,      "BRANCH_CONDITIONAL"sv,
                                              "BRANCH_DIRECT_CALL"sv, "BRANCH_INDIRECT_CALL"sv, "BRANCH_RETURN"sv};

namespace champsim
{
template <typename T>
struct program_ordered {
  using id_type = uint64_t;
  id_type instr_id = 0;

  /**
   * Return a functor that matches this element's ID.
   * \overload
   */
  static auto matches_id(id_type id)
  {
    return [id](const T& instr) {
      return instr.instr_id == id;
    };
  }

  /**
   * Return a functor that matches this element's ID.
   */
  static auto matches_id(const T& instr) { return precedes(instr.instr_id); }

  /**
   * Order two elements of this type in the program.
   */
  static bool program_order(const T& lhs, const T& rhs) { return lhs.instr_id < rhs.instr_id; }

  /**
   * Return a functor that tests whether an instruction precededes the given instruction ID.
   * \overload
   */
  static auto precedes(id_type id)
  {
    return [id](const T& instr) {
      return instr.instr_id < id;
    };
  }

  /**
   * Return a functor that tests whether an instruction precededes the given instruction.
   */
  static auto precedes(const T& instr) { return precedes(instr.instr_id); }
};
} // namespace champsim

// Per-register TrackMaker dataflow history. This is a program-order shadow of
// the architectural register state (load/op-token provenance used by the
// handwritten load classifier), independent of out-of-order timing.
struct register_history {
  bool valid = false;
  bool load_derived = false;
  uint8_t depth = 0;
  uint8_t complexity = 0;
  uint8_t source_count = 0;
  uint8_t last_token = TK_OP_NONE;
  uint8_t load_chain_depth = 0;
  uint32_t history_bits = 0;
};

namespace champsim::riscv_trace
{
constexpr uint8_t FP_REG_BASE = 64;
constexpr int INTERNAL_IP_REG = -1;
constexpr int RV_REG_ZERO = 0;
constexpr int RV_REG_RA = 1;
constexpr int RV_REG_SP = 2;

enum category : uint32_t {
  CAT_OTHER = 0,
  CAT_LOAD = 1,
  CAT_STORE = 2,
  CAT_ALU = 3,
  CAT_SHIFT = 4,
  CAT_MUL = 5,
  CAT_BRANCH = 6,
  CAT_JUMP = 7,
  CAT_SYSTEM = 8,
};

struct decoded_instr {
  uint32_t category = CAT_OTHER;
  uint8_t token = TK_OP_OTHER;
  bool is_branch = false;
  branch_type branch = NOT_BRANCH;
  std::array<int, NUM_INSTR_SOURCES> src = {-2, -2, -2, -2};
  std::array<int, NUM_INSTR_DESTINATIONS> dst = {-2, -2};
};

inline int fp_reg(int rv_reg) { return FP_REG_BASE + rv_reg; }

inline int riscv_arch_reg_id(int rv_reg)
{
  if (rv_reg >= FP_REG_BASE && rv_reg < FP_REG_BASE + 32) {
    return rv_reg;
  }
  if (rv_reg < 0) {
    return champsim::REG_INSTRUCTION_POINTER;
  }
  if (rv_reg == RV_REG_ZERO) {
    return 0;
  }
  return rv_reg;
}

inline void set_src(decoded_instr& d, int a, int b = -2, int c = -2, int e = -2)
{
  d.src = {a, b, c, e};
}

inline void set_dst(decoded_instr& d, int a, int b = -2)
{
  d.dst = {a, b};
}

inline void mark_branch(decoded_instr& d, branch_type kind)
{
  d.is_branch = true;
  d.branch = kind;
}

inline void decode_rvc(decoded_instr& d, uint32_t raw)
{
  const unsigned q = raw & 0x3U;
  const unsigned f3 = (raw >> 13) & 0x7U;
  const int rd_full = static_cast<int>((raw >> 7) & 0x1fU);
  const int rs2_full = static_cast<int>((raw >> 2) & 0x1fU);
  const unsigned bit12 = (raw >> 12) & 0x1U;
  const int rds = static_cast<int>(((raw >> 7) & 0x7U) + 8);
  const int rs2s = static_cast<int>(((raw >> 2) & 0x7U) + 8);

  if (q == 0) {
    switch (f3) {
    case 0: // C.ADDI4SPN
      d.category = CAT_ALU;
      d.token = TK_OP_ADD;
      set_src(d, 2);
      set_dst(d, rds);
      break;
    case 1: // C.FLD
      d.category = CAT_LOAD;
      d.token = TK_OP_LOAD;
      set_src(d, rds);
      set_dst(d, fp_reg(rs2s));
      break;
    case 2: // C.LW
    case 3: // C.LD
      d.category = CAT_LOAD;
      d.token = TK_OP_LOAD;
      set_src(d, rds);
      set_dst(d, rs2s);
      break;
    case 5: // C.FSD
      d.category = CAT_STORE;
      set_src(d, rds, fp_reg(rs2s));
      break;
    case 6: // C.SW
    case 7: // C.SD
      d.category = CAT_STORE;
      set_src(d, rds, rs2s);
      break;
    default:
      break;
    }
    return;
  }

  if (q == 1) {
    switch (f3) {
    case 0: // C.ADDI / C.NOP
    case 1: // C.ADDIW
      if (rd_full != 0) {
        d.category = CAT_ALU;
        d.token = TK_OP_ADD;
        set_src(d, rd_full);
        set_dst(d, rd_full);
      }
      break;
    case 2: // C.LI
      if (rd_full != 0) {
        d.category = CAT_ALU;
        d.token = TK_OP_MOV;
        set_dst(d, rd_full);
      }
      break;
    case 3:
      if (rd_full == 2) {
        d.category = CAT_ALU;
        d.token = TK_OP_ADD;
        set_src(d, 2);
        set_dst(d, 2);
      } else if (rd_full != 0) {
        d.category = CAT_ALU;
        d.token = TK_OP_MOV;
        set_dst(d, rd_full);
      }
      break;
    case 4: {
      const unsigned sub = (raw >> 10) & 0x3U;
      if (sub == 0 || sub == 1) {
        d.category = CAT_SHIFT;
        d.token = TK_OP_SHIFT;
        set_src(d, rds);
        set_dst(d, rds);
      } else if (sub == 2) {
        d.category = CAT_ALU;
        d.token = TK_OP_ADD;
        set_src(d, rds);
        set_dst(d, rds);
      } else {
        d.category = CAT_ALU;
        d.token = TK_OP_ADD;
        set_src(d, rds, rs2s);
        set_dst(d, rds);
      }
      break;
    }
    case 5: // C.J
      d.category = CAT_JUMP;
      mark_branch(d, BRANCH_DIRECT_JUMP);
      set_src(d, INTERNAL_IP_REG);
      set_dst(d, INTERNAL_IP_REG);
      break;
    case 6: // C.BEQZ
    case 7: // C.BNEZ
      d.category = CAT_BRANCH;
      mark_branch(d, BRANCH_CONDITIONAL);
      set_src(d, rds, INTERNAL_IP_REG);
      set_dst(d, INTERNAL_IP_REG);
      break;
    default:
      break;
    }
    return;
  }

  switch (f3) {
  case 0: // C.SLLI
    if (rd_full != 0) {
      d.category = CAT_SHIFT;
      d.token = TK_OP_SHIFT;
      set_src(d, rd_full);
      set_dst(d, rd_full);
    }
    break;
  case 1: // C.FLDSP
    d.category = CAT_LOAD;
    d.token = TK_OP_LOAD;
    set_src(d, 2);
    set_dst(d, fp_reg(rd_full));
    break;
  case 2: // C.LWSP
  case 3: // C.LDSP
    if (rd_full != 0) {
      d.category = CAT_LOAD;
      d.token = TK_OP_LOAD;
      set_src(d, 2);
      set_dst(d, rd_full);
    }
    break;
  case 4:
    if (bit12 == 0) {
      if (rs2_full == 0) {
        d.category = CAT_JUMP;
        if (rd_full == 1) {
          mark_branch(d, BRANCH_RETURN);
          set_src(d, 2);
          set_dst(d, 2, INTERNAL_IP_REG);
        } else {
          mark_branch(d, BRANCH_INDIRECT);
          set_src(d, rd_full);
          set_dst(d, INTERNAL_IP_REG);
        }
      } else if (rd_full != 0) {
        d.category = CAT_ALU;
        d.token = TK_OP_MOV;
        set_src(d, rs2_full);
        set_dst(d, rd_full);
      }
    } else {
      if (rs2_full == 0) {
        if (rd_full != 0) {
          d.category = CAT_JUMP;
          mark_branch(d, BRANCH_INDIRECT_CALL);
          set_src(d, 2, rd_full, INTERNAL_IP_REG);
          set_dst(d, 2, INTERNAL_IP_REG);
        }
      } else if (rd_full != 0) {
        d.category = CAT_ALU;
        d.token = TK_OP_ADD;
        set_src(d, rd_full, rs2_full);
        set_dst(d, rd_full);
      }
    }
    break;
  case 5: // C.FSDSP
    d.category = CAT_STORE;
    set_src(d, 2, fp_reg(rs2_full));
    break;
  case 6: // C.SWSP
  case 7: // C.SDSP
    d.category = CAT_STORE;
    set_src(d, 2, rs2_full);
    break;
  default:
    break;
  }
}

inline decoded_instr decode(uint32_t raw)
{
  decoded_instr d{};
  if ((raw & 0x3U) != 0x3U) {
    decode_rvc(d, raw);
    return d;
  }

  const uint32_t opcode = raw & 0x7fU;
  const int rd = (raw >> 7) & 0x1fU;
  const int funct3 = (raw >> 12) & 0x7U;
  const int rs1 = (raw >> 15) & 0x1fU;
  const int rs2 = (raw >> 20) & 0x1fU;
  const int funct7 = (raw >> 25) & 0x7fU;
  const int rs3 = (raw >> 27) & 0x1fU;

  switch (opcode) {
  case 0x03: // integer loads
    d.category = CAT_LOAD;
    d.token = TK_OP_LOAD;
    set_src(d, rs1);
    set_dst(d, rd);
    break;
  case 0x07: // FP loads
    d.category = CAT_LOAD;
    d.token = TK_OP_LOAD;
    set_src(d, rs1);
    set_dst(d, fp_reg(rd));
    break;
  case 0x23: // stores
    d.category = CAT_STORE;
    set_src(d, rs1, rs2);
    break;
  case 0x27: // FP stores
    d.category = CAT_STORE;
    set_src(d, rs1, fp_reg(rs2));
    break;
  case 0x13:
  case 0x1b:
    if (funct3 == 1 || funct3 == 5) {
      d.category = CAT_SHIFT;
      d.token = TK_OP_SHIFT;
    } else if (funct3 == 0 && ((raw >> 20) & 0xfffU) == 0) {
      d.category = CAT_ALU;
      d.token = TK_OP_MOV;
    } else {
      d.category = CAT_ALU;
      d.token = TK_OP_ADD;
    }
    set_src(d, rs1);
    set_dst(d, rd);
    break;
  case 0x33:
  case 0x3b:
    if (funct7 == 1) {
      d.category = CAT_MUL;
      d.token = TK_OP_MUL;
    } else if (funct3 == 1 || funct3 == 5) {
      d.category = CAT_SHIFT;
      d.token = TK_OP_SHIFT;
    } else {
      d.category = CAT_ALU;
      d.token = TK_OP_ADD;
    }
    set_src(d, rs1, rs2);
    set_dst(d, rd);
    break;
  case 0x37: // LUI
    d.category = CAT_ALU;
    d.token = TK_OP_MOV;
    set_dst(d, rd);
    break;
  case 0x17: // AUIPC
    d.category = CAT_ALU;
    d.token = TK_OP_ADD;
    set_src(d, INTERNAL_IP_REG);
    set_dst(d, rd);
    break;
  case 0x63:
    d.category = CAT_BRANCH;
    mark_branch(d, BRANCH_CONDITIONAL);
    set_src(d, rs1, rs2, INTERNAL_IP_REG);
    set_dst(d, INTERNAL_IP_REG);
    break;
  case 0x6f:
    d.category = CAT_JUMP;
    if (rd == 1) {
      mark_branch(d, BRANCH_DIRECT_CALL);
      set_src(d, 2, INTERNAL_IP_REG);
      set_dst(d, 2, INTERNAL_IP_REG);
    } else {
      mark_branch(d, BRANCH_DIRECT_JUMP);
      set_src(d, INTERNAL_IP_REG);
      set_dst(d, rd, INTERNAL_IP_REG);
    }
    break;
  case 0x67:
    d.category = CAT_JUMP;
    if (rd == 0 && rs1 == 1) {
      mark_branch(d, BRANCH_RETURN);
      set_src(d, 2);
      set_dst(d, 2, INTERNAL_IP_REG);
    } else if (rd == 1) {
      mark_branch(d, BRANCH_INDIRECT_CALL);
      set_src(d, 2, rs1, INTERNAL_IP_REG);
      set_dst(d, 2, INTERNAL_IP_REG);
    } else {
      mark_branch(d, BRANCH_INDIRECT);
      set_src(d, rs1);
      set_dst(d, rd, INTERNAL_IP_REG);
    }
    break;
  case 0x73:
    d.category = CAT_SYSTEM;
    break;
  case 0x43:
  case 0x47:
  case 0x4b:
  case 0x4f:
    d.category = CAT_MUL;
    d.token = TK_OP_MUL;
    set_src(d, fp_reg(rs1), fp_reg(rs2), fp_reg(rs3));
    set_dst(d, fp_reg(rd));
    break;
  case 0x53:
    if (funct7 == 0x08 || funct7 == 0x0c) {
      d.category = CAT_MUL;
      d.token = TK_OP_MUL;
    } else if (funct7 == 0x00 || funct7 == 0x04 || funct7 == 0x10 || funct7 == 0x14) {
      d.category = CAT_ALU;
      d.token = TK_OP_ADD;
    }
    set_src(d, fp_reg(rs1), fp_reg(rs2));
    set_dst(d, fp_reg(rd));
    break;
  default:
    break;
  }

  return d;
}

inline void append_reg(std::vector<PHYSICAL_REGISTER_ID>& regs, int reg)
{
  if (reg <= 0) {
    return;
  }
  auto arch_reg = riscv_arch_reg_id(reg);
  if (arch_reg <= 0) {
    return;
  }
  auto rv_reg = static_cast<PHYSICAL_REGISTER_ID>(arch_reg);
  if (std::find(std::begin(regs), std::end(regs), rv_reg) == std::end(regs)) {
    regs.push_back(rv_reg);
  }
}
} // namespace champsim::riscv_trace

struct ooo_model_instr : champsim::program_ordered<ooo_model_instr> {
  struct op_trace_metadata {
    bool valid = false;
    uint32_t category = 0;
    uint32_t opcode = 0;
    uint8_t token = TK_OP_NONE;
    uint8_t flags = 0;
    uint8_t branch_taken = 0;
    uint8_t mem_operand_count = 0;
  };

  champsim::address ip{};
  champsim::chrono::clock::time_point ready_time{};

  bool is_branch = false;
  bool branch_taken = false;
  bool branch_prediction = false;
  bool branch_mispredicted = false; // A branch can be mispredicted even if the direction prediction is correct when the predicted target is not correct

  std::array<uint8_t, 2> asid = {std::numeric_limits<uint8_t>::max(), std::numeric_limits<uint8_t>::max()};

  branch_type branch{NOT_BRANCH};
  champsim::address branch_target{};

  bool dib_checked = false;
  bool fetch_issued = false;
  bool fetch_completed = false;
  bool decoded = false;
  bool scheduled = false;
  bool executed = false;
  bool completed = false;

  unsigned completed_mem_ops = 0;
  int num_reg_dependent = 0;

  std::vector<PHYSICAL_REGISTER_ID> destination_registers = {}; // output registers
  std::vector<PHYSICAL_REGISTER_ID> source_registers = {};      // input registers

  std::vector<champsim::address> destination_memory = {};
  std::vector<champsim::address> source_memory = {};
  op_trace_metadata op_trace = {};

  // TrackMaker address-history of this instruction's load, computed in program
  // order at dispatch (see O3_CPU::propagate_register_history) and consumed by
  // do_scheduling when recording load-classification stats.
  register_history trackmaker_address_history = {};
  bool trackmaker_history_propagated = false;

  // these are indices of instructions in the ROB that depend on me
  std::vector<std::reference_wrapper<ooo_model_instr>> registers_instrs_depend_on_me;

private:
  template <typename T>
  ooo_model_instr(T instr, std::array<uint8_t, 2> local_asid) : ip(instr.ip), is_branch(instr.is_branch), branch_taken(instr.branch_taken), asid(local_asid)
  {
    std::remove_copy(std::begin(instr.destination_registers), std::end(instr.destination_registers), std::back_inserter(this->destination_registers), 0);
    std::remove_copy(std::begin(instr.source_registers), std::end(instr.source_registers), std::back_inserter(this->source_registers), 0);

    auto dmem_end = std::remove(std::begin(instr.destination_memory), std::end(instr.destination_memory), uint64_t{0});
    std::transform(std::begin(instr.destination_memory), dmem_end, std::back_inserter(this->destination_memory), [](auto x) { return champsim::address{x}; });

    auto smem_end = std::remove(std::begin(instr.source_memory), std::end(instr.source_memory), uint64_t{0});
    std::transform(std::begin(instr.source_memory), smem_end, std::back_inserter(this->source_memory), [](auto x) { return champsim::address{x}; });

    bool writes_sp = std::count(std::begin(destination_registers), std::end(destination_registers), champsim::REG_STACK_POINTER);
    bool writes_ip = std::count(std::begin(destination_registers), std::end(destination_registers), champsim::REG_INSTRUCTION_POINTER);
    bool reads_sp = std::count(std::begin(source_registers), std::end(source_registers), champsim::REG_STACK_POINTER);
    bool reads_flags = std::count(std::begin(source_registers), std::end(source_registers), champsim::REG_FLAGS);
    bool reads_ip = std::count(std::begin(source_registers), std::end(source_registers), champsim::REG_INSTRUCTION_POINTER);
    bool reads_other = std::count_if(std::begin(source_registers), std::end(source_registers), [](uint8_t r) {
      return r != champsim::REG_STACK_POINTER && r != champsim::REG_FLAGS && r != champsim::REG_INSTRUCTION_POINTER;
    });

    // determine what kind of branch this is, if any
    if (!reads_sp && !reads_flags && writes_ip && !reads_other) {
      // direct jump
      is_branch = true;
      branch_taken = true;
      branch = BRANCH_DIRECT_JUMP;
    } else if (!reads_sp && !reads_ip && !reads_flags && writes_ip && reads_other) {
      // indirect branch
      is_branch = true;
      branch_taken = true;
      branch = BRANCH_INDIRECT;
    } else if (!reads_sp && reads_ip && !writes_sp && writes_ip && (reads_flags || reads_other)) {
      // conditional branch
      is_branch = true;
      branch_taken = instr.branch_taken; // don't change this
      branch = BRANCH_CONDITIONAL;
    } else if (reads_sp && reads_ip && writes_sp && writes_ip && !reads_flags && !reads_other) {
      // direct call
      is_branch = true;
      branch_taken = true;
      branch = BRANCH_DIRECT_CALL;
    } else if (reads_sp && reads_ip && writes_sp && writes_ip && !reads_flags && reads_other) {
      // indirect call
      is_branch = true;
      branch_taken = true;
      branch = BRANCH_INDIRECT_CALL;
    } else if (reads_sp && !reads_ip && writes_sp && writes_ip) {
      // return
      is_branch = true;
      branch_taken = true;
      branch = BRANCH_RETURN;
    } else if (writes_ip) {
      // some other branch type that doesn't fit the above categories
      is_branch = true;
      branch_taken = instr.branch_taken; // don't change this
      branch = BRANCH_OTHER;
    } else {
      branch_taken = false;
    }
  }

public:
  ooo_model_instr(uint8_t cpu, input_instr instr) : ooo_model_instr(instr, {cpu, cpu}) {}
  ooo_model_instr(uint8_t /*cpu*/, cloudsuite_instr instr) : ooo_model_instr(instr, {instr.asid[0], instr.asid[1]}) {}

  void apply_op_trace(const op_trace_instr& trace)
  {
    const auto rv_decoded = champsim::riscv_trace::decode(trace.opcode);

    op_trace.valid = true;
    op_trace.category = rv_decoded.category;
    op_trace.opcode = trace.opcode;
    op_trace.token = rv_decoded.token;
    op_trace.flags = 0;
    op_trace.branch_taken = rv_decoded.is_branch ? trace.branch_taken : 0;
    op_trace.mem_operand_count = static_cast<uint8_t>(std::size(source_memory) + std::size(destination_memory));

    if (rv_decoded.is_branch) {
      op_trace.flags |= 1U << 0U;
    }
    if (op_trace.mem_operand_count != 0) {
      op_trace.flags |= 1U << 1U;
    }
    if (rv_decoded.token == TK_OP_MOV) {
      op_trace.flags |= 1U << 3U;
    }

    source_registers.clear();
    destination_registers.clear();
    for (auto reg : rv_decoded.src) {
      champsim::riscv_trace::append_reg(source_registers, reg);
    }
    for (auto reg : rv_decoded.dst) {
      champsim::riscv_trace::append_reg(destination_registers, reg);
    }

    is_branch = rv_decoded.is_branch;
    branch = rv_decoded.is_branch ? rv_decoded.branch : NOT_BRANCH;
    branch_taken = rv_decoded.is_branch ? trace.branch_taken : false;
  }

  [[nodiscard]] std::size_t num_mem_ops() const { return std::size(destination_memory) + std::size(source_memory); }
};

#endif

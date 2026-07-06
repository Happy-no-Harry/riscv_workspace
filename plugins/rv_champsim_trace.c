#include <qemu/qemu-plugin.h>

#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

QEMU_PLUGIN_EXPORT int qemu_plugin_version = QEMU_PLUGIN_VERSION;

enum {
  NUM_INSTR_DESTINATIONS = 2,
  NUM_INSTR_SOURCES = 4,
  TK_OP_OTHER = 7,
  FLAG_IS_MEMORY = 1U << 1,
  CAT_OTHER = 0,
};

struct input_instr {
  uint64_t ip;
  uint8_t is_branch;
  uint8_t branch_taken;
  uint8_t destination_registers[NUM_INSTR_DESTINATIONS];
  uint8_t source_registers[NUM_INSTR_SOURCES];
  uint64_t destination_memory[NUM_INSTR_DESTINATIONS];
  uint64_t source_memory[NUM_INSTR_SOURCES];
};

struct op_trace_instr {
  uint64_t instr_num;
  uint64_t ip;
  uint32_t category;
  uint32_t opcode;
  uint8_t token;
  uint8_t flags;
  uint8_t branch_taken;
  uint8_t mem_operand_count;
};

struct decoded_instr {
  uint64_t ip;
  uint32_t raw;
  uint8_t size;
};

struct pending_instr {
  bool valid;
  struct decoded_instr dec;
  uint64_t source_memory[NUM_INSTR_SOURCES];
  uint64_t destination_memory[NUM_INSTR_DESTINATIONS];
  uint8_t source_memory_count;
  uint8_t destination_memory_count;
};

static FILE *trace_file;
static FILE *optrace_file;
static uint64_t seen_count;
static uint64_t emitted_count;
static uint64_t skip_count;
static uint64_t limit_count = UINT64_MAX;
static bool exit_at_limit = true;
static bool finalized;
static struct pending_instr pending;

#define MAX_TARGET_PCS 128
static uint64_t target_pcs[MAX_TARGET_PCS];
static uint64_t target_first_seen[MAX_TARGET_PCS];
static size_t target_pc_count;
static size_t target_found_count;
static bool exit_at_targets;
static bool start_at_targets;
static bool target_started;
static const char *target_log_path;

static uint32_t read_le32(const uint8_t *buf, size_t len)
{
  uint32_t out = 0;
  for (size_t i = 0; i < len && i < 4; ++i) {
    out |= ((uint32_t)buf[i]) << (8U * i);
  }
  return out;
}

static bool should_emit_current(void)
{
  if (start_at_targets && !target_started) {
    return false;
  }
  return seen_count > skip_count && emitted_count < limit_count;
}

static void close_outputs(void)
{
  if (trace_file) {
    fclose(trace_file);
    trace_file = NULL;
  }
  if (optrace_file) {
    fclose(optrace_file);
    optrace_file = NULL;
  }
}

static void write_target_log(void)
{
  if (!target_log_path) {
    return;
  }
  FILE *f = fopen(target_log_path, "w");
  if (!f) {
    fprintf(stderr, "rv_champsim_trace: failed to open target log %s\n", target_log_path);
    return;
  }
  fprintf(f, "{\n");
  fprintf(f, "  \"seen\": %llu,\n", (unsigned long long)seen_count);
  fprintf(f, "  \"targets\": [\n");
  for (size_t i = 0; i < target_pc_count; ++i) {
    fprintf(f, "    {\"pc\": \"0x%llx\", \"first_seen\": ",
            (unsigned long long)target_pcs[i]);
    if (target_first_seen[i]) {
      fprintf(f, "%llu", (unsigned long long)target_first_seen[i]);
    } else {
      fprintf(f, "null");
    }
    fprintf(f, "}%s\n", (i + 1 == target_pc_count) ? "" : ",");
  }
  fprintf(f, "  ]\n");
  fprintf(f, "}\n");
  fclose(f);
}

static void flush_pending(uint64_t next_ip)
{
  if (!pending.valid) {
    return;
  }

  bool control_flow_changed = next_ip != pending.dec.ip + pending.dec.size;

  if (trace_file && optrace_file) {
    struct input_instr out;
    memset(&out, 0, sizeof(out));
    out.ip = pending.dec.ip;
    for (size_t i = 0; i < pending.source_memory_count && i < NUM_INSTR_SOURCES; ++i) {
      out.source_memory[i] = pending.source_memory[i];
    }
    for (size_t i = 0; i < pending.destination_memory_count && i < NUM_INSTR_DESTINATIONS; ++i) {
      out.destination_memory[i] = pending.destination_memory[i];
    }

    struct op_trace_instr op;
    memset(&op, 0, sizeof(op));
    op.instr_num = emitted_count;
    op.ip = pending.dec.ip;
    op.category = CAT_OTHER;
    op.opcode = pending.dec.raw;
    op.token = TK_OP_OTHER;
    op.branch_taken = control_flow_changed ? 1 : 0;
    op.mem_operand_count = pending.source_memory_count + pending.destination_memory_count;
    if (op.mem_operand_count != 0) {
      op.flags |= FLAG_IS_MEMORY;
    }

    fwrite(&out, sizeof(out), 1, trace_file);
    fwrite(&op, sizeof(op), 1, optrace_file);
    ++emitted_count;
    if (exit_at_limit && emitted_count >= limit_count) {
      pending.valid = false;
      close_outputs();
      write_target_log();
      if (!finalized) {
        fprintf(stderr, "rv_champsim_trace: seen=%llu emitted=%llu\n",
                (unsigned long long)seen_count, (unsigned long long)emitted_count);
        finalized = true;
      }
      exit(0);
    }
  }

  pending.valid = false;
}

static void insn_exec_cb(unsigned int vcpu_index, void *userdata)
{
  (void)vcpu_index;
  struct decoded_instr *dec = (struct decoded_instr *)userdata;

  flush_pending(dec->ip);
  ++seen_count;

  for (size_t i = 0; i < target_pc_count; ++i) {
    if (target_first_seen[i] == 0 && dec->ip == target_pcs[i]) {
      target_first_seen[i] = seen_count;
      ++target_found_count;
      fprintf(stderr, "rv_champsim_trace: target_pc=0x%llx first_seen=%llu\n",
              (unsigned long long)dec->ip, (unsigned long long)seen_count);
    }
  }
  if (start_at_targets && !target_started && target_found_count != 0) {
    target_started = true;
    skip_count = seen_count - 1;
  }
  if (exit_at_targets && target_pc_count != 0 && target_found_count == target_pc_count) {
    close_outputs();
    write_target_log();
    if (!finalized) {
      fprintf(stderr, "rv_champsim_trace: seen=%llu emitted=%llu targets=%zu/%zu\n",
              (unsigned long long)seen_count, (unsigned long long)emitted_count,
              target_found_count, target_pc_count);
      finalized = true;
    }
    exit(0);
  }

  if (!should_emit_current()) {
    return;
  }

  memset(&pending, 0, sizeof(pending));
  pending.valid = true;
  pending.dec = *dec;
}

static void mem_cb(unsigned int vcpu_index, qemu_plugin_meminfo_t info, uint64_t vaddr, void *userdata)
{
  (void)vcpu_index;
  (void)userdata;
  if (!pending.valid) {
    return;
  }
  if (qemu_plugin_mem_is_store(info)) {
    if (pending.destination_memory_count < NUM_INSTR_DESTINATIONS) {
      pending.destination_memory[pending.destination_memory_count++] = vaddr;
    }
  } else {
    if (pending.source_memory_count < NUM_INSTR_SOURCES) {
      pending.source_memory[pending.source_memory_count++] = vaddr;
    }
  }
}

static void tb_trans_cb(qemu_plugin_id_t id, struct qemu_plugin_tb *tb)
{
  (void)id;
  size_t n = qemu_plugin_tb_n_insns(tb);
  for (size_t i = 0; i < n; ++i) {
    struct qemu_plugin_insn *insn = qemu_plugin_tb_get_insn(tb, i);
    uint8_t bytes[4] = {0};
    size_t size = qemu_plugin_insn_size(insn);
    qemu_plugin_insn_data(insn, bytes, sizeof(bytes));
    struct decoded_instr *dec = calloc(1, sizeof(*dec));
    if (!dec) {
      abort();
    }
    dec->ip = qemu_plugin_insn_vaddr(insn);
    dec->raw = read_le32(bytes, size);
    dec->size = (uint8_t)size;
    qemu_plugin_register_vcpu_insn_exec_cb(insn, insn_exec_cb, QEMU_PLUGIN_CB_NO_REGS, dec);
    qemu_plugin_register_vcpu_mem_cb(insn, mem_cb, QEMU_PLUGIN_CB_NO_REGS, QEMU_PLUGIN_MEM_RW, dec);
  }
}

static void atexit_cb(qemu_plugin_id_t id, void *userdata)
{
  (void)id;
  (void)userdata;
  if (finalized) {
    return;
  }
  flush_pending(UINT64_MAX);
  close_outputs();
  write_target_log();
  fprintf(stderr, "rv_champsim_trace: seen=%llu emitted=%llu\n",
          (unsigned long long)seen_count, (unsigned long long)emitted_count);
  finalized = true;
}

static const char *arg_value(const char *arg, const char *name)
{
  size_t n = strlen(name);
  if (strncmp(arg, name, n) == 0 && arg[n] == '=') {
    return arg + n + 1;
  }
  return NULL;
}

static void parse_targets(const char *value)
{
  const char *p = value;
  while (*p && target_pc_count < MAX_TARGET_PCS) {
    char *end = NULL;
    uint64_t pc = strtoull(p, &end, 0);
    if (end == p) {
      break;
    }
    bool exists = false;
    for (size_t i = 0; i < target_pc_count; ++i) {
      if (target_pcs[i] == pc) {
        exists = true;
        break;
      }
    }
    if (!exists) {
      target_pcs[target_pc_count++] = pc;
    }
    p = end;
    if (*p == ',' || *p == ':') {
      ++p;
    } else {
      break;
    }
  }
}

QEMU_PLUGIN_EXPORT int qemu_plugin_install(qemu_plugin_id_t id, const qemu_info_t *info, int argc, char **argv)
{
  (void)info;
  const char *trace_path = "riscv.qemu.champsim";
  const char *optrace_path = "riscv.qemu.optrace";

  for (int i = 0; i < argc; ++i) {
    const char *value;
    if ((value = arg_value(argv[i], "trace"))) {
      trace_path = value;
    } else if ((value = arg_value(argv[i], "optrace"))) {
      optrace_path = value;
    } else if ((value = arg_value(argv[i], "skip"))) {
      skip_count = strtoull(value, NULL, 0);
    } else if ((value = arg_value(argv[i], "limit"))) {
      limit_count = strtoull(value, NULL, 0);
    } else if ((value = arg_value(argv[i], "exit_at_limit"))) {
      exit_at_limit = strtoull(value, NULL, 0) != 0;
    } else if ((value = arg_value(argv[i], "targets"))) {
      parse_targets(value);
    } else if ((value = arg_value(argv[i], "target_log"))) {
      target_log_path = value;
    } else if ((value = arg_value(argv[i], "exit_at_targets"))) {
      exit_at_targets = strtoull(value, NULL, 0) != 0;
    } else if ((value = arg_value(argv[i], "start_at_targets"))) {
      start_at_targets = strtoull(value, NULL, 0) != 0;
    }
  }

  trace_file = fopen(trace_path, "wb");
  optrace_file = fopen(optrace_path, "wb");
  if (!trace_file || !optrace_file) {
    fprintf(stderr, "rv_champsim_trace: failed to open trace outputs\n");
    return 1;
  }

  qemu_plugin_register_vcpu_tb_trans_cb(id, tb_trans_cb);
  qemu_plugin_register_atexit_cb(id, atexit_cb, NULL);
  return 0;
}

#pragma once

/*
 * GAPBS prints wall-clock timings before entering several kernels. The elapsed
 * time value changes across runs, and libc floating-point formatting can execute
 * a slightly different instruction path before the hotspot PC. The RISC-V trace
 * experiment does not use those timing lines, so compile them out for stable
 * dynamic anchor counts.
 */
#ifdef TRACKMAKER_QUIET_GAPBS_PRINTF
#include <stdio.h>
#undef printf
#define printf(...) ((int)0)
#endif

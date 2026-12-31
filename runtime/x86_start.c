/* The start of a translated program that has a `main`, which `x86arm` calls `x86.main`: it gets a stack of its own, of 8 MB
   as Linux gives it, with a page below it that nobody may touch. A `main` of the AArch64 code goes before this one. */
#define _GNU_SOURCE
#include <stdint.h>
#include <stdio.h>
#include <sys/mman.h>
#include <unistd.h>

uint64_t x86_call(void *f, void *stack_top, const uint64_t args[6]);
extern void x86_main(void) __asm__("x86.main") __attribute__((weak));
extern char *x86_stack_low, *x86_stack_high, *x86_exit_stack;   /* x86_library.c: where the handlers of atexit run */

#ifndef X86_STACK_AT   /* a wish for its address; tests/run.py uses it, as qemu has the stacks in another order than Linux */
#define X86_STACK_AT 0
#endif

__attribute__((weak)) int main(int argc, char **argv) {
  if (!x86_main) { fputs("x86_start: the translated program has no main\n", stderr); return 127; }
  size_t size = 8 << 20, guard = sysconf(_SC_PAGESIZE);
  char *stack = mmap((void *)X86_STACK_AT, guard + size, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
  if (stack == MAP_FAILED || mprotect(stack, guard, PROT_NONE)) { perror("x86_start"); return 127; }
  x86_stack_low = stack + guard;
  x86_stack_high = stack + guard + size;
  int status = (int)x86_call(x86_main, x86_stack_high, (uint64_t[6]){(uint64_t)argc, (uint64_t)argv, (uint64_t)environ});
  x86_exit_stack = x86_stack_high;
  return status;
}

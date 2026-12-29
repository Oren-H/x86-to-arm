/* Functions of the C library that need more than other registers, for translated code: they come here from their adapters
   by x86_library.s, which gives the stack of the caller as the seventh argument. */
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdint.h>
#include <stdlib.h>

uint64_t x86_call(void *f, void *stack_top, const uint64_t args[6]);

/* Functions with a comparison: that one is translated code, so it has to be called as such, on the caller's stack below
   the return address, which is the word before `stack`. */
struct compare { void *f, *stack; };

static int compare(const void *a, const void *b, void *c) {
  struct compare *x = c;
  return (int)x86_call(x->f, x->stack, (uint64_t[6]){(uint64_t)a, (uint64_t)b});
}

static struct compare comparison(void *f, uint64_t stack) {
  return (struct compare){f, (void *)((stack - 8) & -16ul)};
}

void x86_qsort(void *base, size_t n, size_t size, void *f, uint64_t r8, uint64_t r9, uint64_t stack) {
  struct compare c = comparison(f, stack);
  qsort_r(base, n, size, compare, &c);
}

void *x86_bsearch(const void *key, const char *base, size_t n, size_t size, void *f, uint64_t r9, uint64_t stack) {
  struct compare c = comparison(f, stack);
  size_t low = 0;
  while (low < n) {
    size_t mid = low + (n - low) / 2;
    int r = compare(key, base + mid * size, &c);
    if (r == 0) return (void *)(base + mid * size);
    if (r < 0) n = mid; else low = mid + 1;
  }
  return 0;
}

/* Four flags have other numbers on x86-64. */
int x86_open(const char *path, int flags, mode_t mode) {
  static const int other[4][2] = {{040000, O_DIRECT}, {0100000, 0400000 /* O_LARGEFILE */}, {0200000, O_DIRECTORY},
                                  {0400000, O_NOFOLLOW}};
  int f = flags & ~0740000;
  for (int i = 0; i < 4; i++) if (flags & other[i][0]) f |= other[i][1];
  return open(path, f, mode);
}

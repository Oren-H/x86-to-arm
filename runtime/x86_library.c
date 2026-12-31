/* Functions of the C library that need more than other registers, for translated code: they come here from their adapters
   by x86_library.s, which gives the stack of the caller as the seventh argument. */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdint.h>
#include <stdlib.h>
#include <unistd.h>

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

/* `__longjmp_chk` of glibc refuses a jump into a frame that has returned, with this message (x86_setjmp.s). */
void x86_longjmp_fail(void) {
  static const char message[] = "*** longjmp causes uninitialized stack frame ***: terminated\n";
  if (write(2, message, sizeof message - 1) < 0) { /* nothing to be done */ }
  abort();
}

/* Handlers of signals. A handler is translated code, so the library gets `relay`, which calls the handler as such, with
   a stack of its own on the stack of the AArch64 code: the program's own stack at x4 may be in use by the library at
   that moment. The handler gets no third argument: a `ucontext_t` holds the registers of the machine, so it is not the
   same on both. Linux has the signals 1 to 64. On x86-64 glibc sets SA_RESTORER (0x04000000) in every disposition and
   the kernel reports it, so a query of one that the program set gets it here too. */
static void (*handlers[65])(int, siginfo_t *, void *);
static int flags[65];   /* the flags that the program gave for them */
static char set[65];    /* the program set this signal */

static void relay(int sig, siginfo_t *info, void *context) {
  _Alignas(16) char stack[1 << 18];
  void (*h)(int, siginfo_t *, void *) = handlers[sig];
  (void)context;
  if (h) x86_call((void *)h, stack + sizeof stack, (uint64_t[6]){(uint64_t)sig, (uint64_t)info, 0});
}

int x86_sigaction(int sig, const struct sigaction *act, struct sigaction *old) {
  struct sigaction mine, before;
  const struct sigaction *a = act;
  if (sig < 1 || sig > 64) { errno = EINVAL; return -1; }
  if (act && act->sa_handler != SIG_DFL && act->sa_handler != SIG_IGN) {
    mine = *act;
    mine.sa_sigaction = relay;
    mine.sa_flags |= SA_SIGINFO;
    a = &mine;
  }
  void (*was)(int, siginfo_t *, void *) = handlers[sig];
  int was_flags = flags[sig], was_set = set[sig];
  if (act) { handlers[sig] = a == &mine ? act->sa_sigaction : 0; flags[sig] = act->sa_flags; set[sig] = 1; }
  if (sigaction(sig, a, &before)) { handlers[sig] = was; flags[sig] = was_flags; set[sig] = was_set; return -1; }
  if (old) {
    *old = before;
    if (before.sa_sigaction == relay) old->sa_sigaction = was;
    /* a handler, or what the kernel left of one after SA_RESETHAND */
    if (before.sa_sigaction == relay || (before.sa_handler == SIG_DFL && was)) old->sa_flags = was_flags;
    if (was_set) old->sa_flags |= 0x04000000;
  }
  return 0;
}

/* signal as glibc has it: the signal is held while its handler runs, and system calls go on after it */
void *x86_signal(int sig, void *handler) {
  struct sigaction sa, old;
  if (sig < 1 || sig > 64 || handler == SIG_ERR) { errno = EINVAL; return SIG_ERR; }
  sa.sa_handler = (void (*)(int))handler;
  sa.sa_flags = SA_RESTART;
  sigemptyset(&sa.sa_mask);
  sigaddset(&sa.sa_mask, sig);
  if (x86_sigaction(sig, &sa, &old) < 0) return SIG_ERR;
  return (void *)old.sa_handler;
}

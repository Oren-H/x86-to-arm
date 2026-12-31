/* Ways out of a call other than a return: setjmp and longjmp, signals, and faults. The comparison of qsort and the
   handlers of signals are called by the library; a longjmp out of them has to leave its frames too. */
#define _GNU_SOURCE
#include <setjmp.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#include <sys/wait.h>
#include <unistd.h>
#define NOT_INLINE __attribute__((noinline))

static jmp_buf top, sort_env;
static sigjmp_buf sig_env;
static volatile sig_atomic_t seen, last;
static int comparisons;

/* down the stack, and out of it from the depth `stop` */
NOT_INLINE static int depth(int n, int stop) {
  char pad[200];
  memset(pad, n, sizeof pad);
  if (n == stop) longjmp(top, n + 100);
  return depth(n + 1, stop) + pad[n % 200];
}

NOT_INLINE static void across(int stop) {
  volatile int kept = 5;
  int r = setjmp(top);
  if (r == 0) { kept = 7; printf("%d\n", depth(0, stop)); }
  else printf("jumped: %d, kept %d\n", r, kept);
}

/* every name: the macros, and the functions behind them in parentheses. A longjmp with 0 comes back as 1. */
NOT_INLINE static void names(void) {
  jmp_buf a, b;
  volatile int step = 0;
  int r = _setjmp(a);
  printf("_setjmp %d\n", r);
  if (r < 3) { step++; _longjmp(a, r + 1); }
  r = (setjmp)(b);
  printf("setjmp %d\n", r);
  if (r == 0) (longjmp)(b, 0);
  if (r == 1) (_longjmp)(b, 5);
  if (r == 5) (siglongjmp)(b, 6);
  printf("step %d\n", step);
}

static int ints(const void *a, const void *b) {
  int x = *(const int *)a, y = *(const int *)b;
  return (x > y) - (x < y);
}
static int bail(const void *a, const void *b) {
  if (++comparisons == 7) longjmp(sort_env, 1);
  return ints(a, b);
}

/* out of the library: qsort calls the comparison */
NOT_INLINE static void sort_escape(void) {
  int v[20];
  for (int i = 0; i < 20; i++) v[i] = (i * 7919) % 23;
  if (setjmp(sort_env) == 0) { qsort(v, 20, sizeof *v, bail); puts("sorted?"); }
  else printf("left the sort after %d comparisons\n", comparisons);
  qsort(v, 20, sizeof *v, ints);
  for (int i = 0; i < 20; i++) printf("%d ", v[i]);
  printf("\n");
}

static void on_signal(int sig) { seen++; last = sig; }
static void on_info(int sig, siginfo_t *info, void *context) {
  (void)context;
  last = sig * 1000 + (info->si_signo == sig) * 100 + (info->si_pid == getpid()) * 10 + (info->si_code == SI_USER);
}
static void escape(int sig) { siglongjmp(sig_env, sig); }

static void signals(void) {
  struct sigaction sa, old;
  sigset_t set, before;
  void (*prev)(int);
  seen = 0;
  prev = signal(SIGUSR1, on_signal);
  printf("%d\n", prev == SIG_DFL);
  raise(SIGUSR1);
  kill(getpid(), SIGUSR1);
  printf("%d %d\n", (int)seen, (int)last);
  prev = signal(SIGUSR1, SIG_IGN);
  printf("%d\n", prev == on_signal);
  raise(SIGUSR1);
  printf("%d\n", (int)seen);
  /* sigaction with the details of the signal, and what a query gets */
  memset(&sa, 0, sizeof sa);
  sa.sa_sigaction = on_info;
  sa.sa_flags = SA_SIGINFO | SA_RESTART;
  sigemptyset(&sa.sa_mask);
  sigaction(SIGUSR2, &sa, &old);
  printf("%d %x\n", old.sa_handler == SIG_DFL, old.sa_flags);
  kill(getpid(), SIGUSR2);
  printf("%d\n", (int)last);
  raise(SIGUSR2);
  printf("%d\n", (int)last);
  sigaction(SIGUSR2, 0, &old);
  printf("%d %x %d\n", old.sa_sigaction == on_info, old.sa_flags, sigismember(&old.sa_mask, SIGUSR2));
  sigaction(SIGUSR1, 0, &old);
  printf("%d %x %d\n", old.sa_handler == SIG_IGN, old.sa_flags, sigismember(&old.sa_mask, SIGUSR1));
  /* one shot: after it the kernel has put the default back */
  sa.sa_handler = on_signal;
  sa.sa_flags = SA_RESETHAND;
  sigaction(SIGUSR2, &sa, 0);
  raise(SIGUSR2);
  sigaction(SIGUSR2, 0, &old);
  printf("%d %d %d %x\n", (int)seen, (int)last, old.sa_handler == SIG_DFL, old.sa_flags);
  /* held back while blocked */
  signal(SIGUSR1, on_signal);
  seen = 0;
  sigemptyset(&set);
  sigaddset(&set, SIGUSR1);
  sigprocmask(SIG_BLOCK, &set, &before);
  raise(SIGUSR1);
  printf("blocked: %d %d\n", (int)seen, sigismember(&before, SIGUSR1));
  sigpending(&set);
  printf("pending: %d\n", sigismember(&set, SIGUSR1));
  sigprocmask(SIG_SETMASK, &before, 0);
  printf("delivered: %d\n", (int)seen);
  /* out of a handler, with the mask saved and restored: the signal comes again */
  signal(SIGUSR1, escape);
  if (sigsetjmp(sig_env, 1) == 0) { raise(SIGUSR1); puts("not here"); }
  else puts("escaped");
  if (sigsetjmp(sig_env, 1) == 0) { raise(SIGUSR1); puts("not here"); }
  else puts("escaped again");
  /* without the mask the signal stays blocked, as it was in the handler */
  if (sigsetjmp(sig_env, 0) == 0) { raise(SIGUSR1); puts("not here"); }
  else puts("escaped without the mask");
  signal(SIGUSR1, on_signal);
  seen = 0;
  raise(SIGUSR1);
  printf("held: %d\n", (int)seen);
  sigemptyset(&set);
  sigprocmask(SIG_SETMASK, &set, 0);
  printf("released: %d\n", (int)seen);
}

/* a fault in a child, and how it ended; what the child, or qemu for it, says about that is not wanted */
static void child(const char *what, void (*f)(void)) {
  int status;
  pid_t p;
  fflush(stdout);
  p = fork();
  if (p == 0) { dup2(open("/dev/null", O_WRONLY), 2); f(); _exit(0); }
  waitpid(p, &status, 0);
  printf("%s: %s %d\n", what, WIFSIGNALED(status) ? "signal" : "exit", WIFSIGNALED(status) ? WTERMSIG(status) : WEXITSTATUS(status));
}
static void trap(void) { __builtin_trap(); }
static void store_null(void) { *(volatile int *)0 = 1; }
static void load_null(void) { volatile int x = *(volatile int *)0; (void)x; }
static void proved_null(void) { int *p = 0; *p = 7; }   /* gcc writes a store to the address 0 and a ud2 */
static void aborted(void) { abort(); }
static void fine(void) { _exit(3); }

int main(void) {
  across(12);
  across(3);
  names();
  sort_escape();
  signals();
  child("trap", trap);
  child("store", store_null);
  child("load", load_null);
  child("proved", proved_null);
  child("abort", aborted);
  child("exit", fine);
  return 0;
}

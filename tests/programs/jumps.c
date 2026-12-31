/* Ways out of a call other than a return: setjmp and longjmp, signals, and faults. The comparison of qsort and the
   handlers of signals are called by the library; a longjmp out of them has to leave its frames too. */
#define _GNU_SOURCE
#include <errno.h>
#include <limits.h>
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

/* The registers that a function keeps, after the first return of sigsetjmp in out[0], and as the result after the second,
   for which they are lost first. rdx points to out[1] at the siglongjmp, which has to leave that alone. */
unsigned long registers(sigjmp_buf env, int savemask, unsigned long *out);
__asm__(".globl registers\nregisters:\n"
        "pushq %rbx\npushq %rbp\npushq %r12\npushq %r13\npushq %r14\npushq %r15\nsubq $24, %rsp\n"
        "movq %rdi, 0(%rsp)\nmovq %rdx, 8(%rsp)\n"
        "movl $1, %ebx\nmovl $0x20, %ebp\nmovl $0x300, %r12d\nmovl $0x4000, %r13d\nmovl $0x50000, %r14d\nmovl $0x600000, %r15d\n"
        "call __sigsetjmp@PLT\ntestl %eax, %eax\njne .Lagain\n"
        "movq 8(%rsp), %rdx\nleaq (%rbx,%rbp), %rcx\naddq %r12, %rcx\naddq %r13, %rcx\naddq %r14, %rcx\naddq %r15, %rcx\n"
        "movq %rcx, 0(%rdx)\naddq $8, %rdx\n"
        "xorl %ebx, %ebx\nxorl %ebp, %ebp\nxorl %r12d, %r12d\nxorl %r13d, %r13d\nxorl %r14d, %r14d\nxorl %r15d, %r15d\n"
        "movq 0(%rsp), %rdi\nmovl $7, %esi\nsubq $256, %rsp\ncall siglongjmp@PLT\n"
        ".Lagain:\nmovl %eax, %eax\nshlq $32, %rax\naddq %rbx, %rax\naddq %rbp, %rax\naddq %r12, %rax\naddq %r13, %rax\n"
        "addq %r14, %rax\naddq %r15, %rax\n"
        "addq $24, %rsp\npopq %r15\npopq %r14\npopq %r13\npopq %r12\npopq %rbp\npopq %rbx\nret\n");

NOT_INLINE static void kept(int savemask) {
  sigjmp_buf env;
  unsigned long out[3] = {0, 0x1234, 0x5678};
  unsigned long r = registers(env, savemask, out);
  printf("registers: %lx %lx %lx %lx\n", out[0], r, out[1], out[2]);
}

/* rsp modulo 16 in a function that the library calls: the alignment with which it was called shows in it */
#define STACK_MOD_16 ({ unsigned long sp; __asm__("movq %%rsp, %0" : "=r"(sp)); (int)(sp & 15); })
static int sort_stack;

/* a comparison that saves the signal mask, and jumps every other time: the frames of the library have to stay whole */
static int hops(const void *a, const void *b) {
  sigjmp_buf env;
  volatile int again = 0;
  comparisons++;
  sort_stack |= STACK_MOD_16;
  if (sigsetjmp(env, 1) == 0 && comparisons % 2) siglongjmp(env, 1);
  else again++;
  return again == 1 ? ints(a, b) : 0;
}
NOT_INLINE static void sort_hops(void) {
  int v[20];
  for (int i = 0; i < 20; i++) v[i] = (i * 7919) % 23;
  comparisons = sort_stack = 0;
  qsort(v, 20, sizeof *v, hops);
  printf("%d comparisons, stack %d:", comparisons, sort_stack);
  for (int i = 0; i < 20; i++) printf(" %d", v[i]);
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

static void members(const char *what, const sigset_t *set) {
  printf("%s:", what);
  for (int i = 1; i <= 64; i++) if (i != 32 && i != 33 && sigismember(set, i) == 1) printf(" %d", i);
  printf("\n");
}
static void block(int a, int b, int c) {
  sigset_t set;
  sigemptyset(&set);
  if (a) sigaddset(&set, a);
  if (b) sigaddset(&set, b);
  if (c) sigaddset(&set, c);
  sigprocmask(SIG_SETMASK, &set, 0);
}

/* The mask as it was at the sigsetjmp comes back, or stays as it is at the siglongjmp. The one saved in between is another. */
NOT_INLINE static void masks(int savemask) {
  sigjmp_buf other;
  sigset_t now;
  block(SIGUSR2, 40, 60);
  if (sigsetjmp(sig_env, savemask) == 0) { block(SIGUSR1, 60, 0); if (sigsetjmp(other, 1) == 0) siglongjmp(sig_env, 1); }
  sigprocmask(SIG_SETMASK, 0, &now);
  members(savemask ? "mask saved" : "mask not saved", &now);
  block(0, 0, 0);
}

static sigset_t in_handler;
static int handler_stack;
static void look(int sig) { last = sig; handler_stack = STACK_MOD_16; sigprocmask(SIG_BLOCK, 0, &in_handler); }

/* a handler with much on its stack, in which another one runs */
static void inner(int sig) { char big[200000]; memset(big, sig, sizeof big); last = big[sig * 1000]; }
static void outer(int sig) {
  char big[200000];
  int same = 0;
  memset(big, sig, sizeof big);
  raise(SIGUSR2);
  for (size_t i = 0; i < sizeof big; i++) same += big[i] == sig;
  printf("%d bytes in a handler are the same after signal %d\n", same, (int)last);
}

static void dispositions(void) {
  static const int numbers[] = {0, -1, 65, 1 << 30, INT_MIN, SIGKILL, SIGSTOP, 32, 33, 64, 1};
  struct sigaction sa, old;
  void (*prev)(int);
  memset(&sa, 0, sizeof sa);
  sa.sa_handler = look;
  sa.sa_flags = SA_NODEFER;
  sigaddset(&sa.sa_mask, SIGUSR2);
  sigaddset(&sa.sa_mask, 50);
  for (unsigned i = 0; i < sizeof numbers / sizeof *numbers; i++) {
    int n = numbers[i], r;
    errno = 0;
    r = sigaction(n, 0, &old);
    printf("signal %d: %d %d", n, r, errno);
    if (r == 0) printf(" %d %x", old.sa_handler == SIG_DFL, old.sa_flags);
    errno = 0;
    r = sigaction(n, &sa, 0);
    printf(", %d %d", r, errno);
    r = sigaction(n, 0, &old);
    if (r == 0) printf(" %d %d %x", old.sa_handler == SIG_DFL, old.sa_handler == look, old.sa_flags);
    errno = 0;
    prev = signal(n, SIG_DFL);
    printf(", %d %d %d\n", prev == SIG_ERR, prev == look, errno);
  }
  /* the mask of a handler, with the signal itself or without it, and that a query changes nothing */
  sigaction(SIGUSR1, &sa, 0);
  sigaction(SIGUSR1, 0, &old);
  printf("%d %x\n", old.sa_handler == look, old.sa_flags);
  members("asked for", &old.sa_mask);
  raise(SIGUSR1);
  members("in the handler", &in_handler);
  printf("stack %d\n", handler_stack);
  signal(60, look);   /* 60 and not 64, which qemu does not deliver */
  sigaction(60, 0, &old);
  printf("%d %x\n", old.sa_handler == look, old.sa_flags);
  members("asked for", &old.sa_mask);
  raise(60);
  printf("%d\n", (int)last);
  members("in the handler", &in_handler);
  /* what is no handler, and what the last one left */
  errno = 0;
  prev = signal(SIGUSR1, SIG_ERR);
  printf("%d %d\n", prev == SIG_ERR, errno);
  sa.sa_handler = on_signal;
  sa.sa_flags = 0;
  sigaction(SIGUSR1, &sa, &old);
  printf("%d %x\n", old.sa_handler == look, old.sa_flags);
  signal(SIGUSR1, outer);
  signal(SIGUSR2, inner);
  raise(SIGUSR1);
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
static void default_again(void) { signal(SIGUSR1, on_signal); signal(SIGUSR1, SIG_DFL); raise(SIGUSR1); }

/* longjmp as it is called with _FORTIFY_SOURCE: it refuses to jump to where a function has returned */
void checked(jmp_buf, int) __asm__("__longjmp_chk");
static int checked_bail(const void *a, const void *b) {
  if (++comparisons == 7) checked(sort_env, 3);
  return ints(a, b);
}
NOT_INLINE static void mark(int n) { char pad[3000]; memset(pad, n, sizeof pad); last = pad[n]; if (setjmp(top)) puts("not here"); }
static int marks(const void *a, const void *b) { mark(1); return ints(a, b); }
/* from a comparison to a function that has returned before the sort; its frame is larger than what the sort needs */
NOT_INLINE static void deep_mark(int n) { char pad[100000]; memset(pad, n, sizeof pad); last = pad[n]; if (setjmp(top)) puts("not here"); }
static int to_top(const void *a, const void *b) { (void)a; (void)b; checked(top, 1); return 0; }
static void from_comparison(void) { int v[] = {2, 1}; deep_mark(1); qsort(v, 2, sizeof *v, to_top); }
static void to_function(void) { mark(1); checked(top, 1); }
static void to_comparison(void) { int v[] = {2, 1}; qsort(v, 2, sizeof *v, marks); checked(top, 1); }

/* The same with handlers of signals, whose stack is another one on ARM, above or below that of the program */
static void checked_escape(int sig) { checked(sig_env, sig); }
static void marks_there(int sig) { mark(sig); }
static void marks_and_jumps(int sig) { mark(sig); checked(top, 1); }
static void out_of_handler(void) {
  int r;
  signal(SIGUSR1, checked_escape);
  if ((r = sigsetjmp(sig_env, 1)) == 0) raise(SIGUSR1);
  dprintf(2, "out of the handler: %d\n", r);
}
static void into_handler(void) { signal(SIGUSR1, marks_there); raise(SIGUSR1); checked(top, 1); }
static void in_one_handler(void) { signal(SIGUSR1, marks_and_jumps); raise(SIGUSR1); }
/* exit in a handler: on ARM the function of atexit has a new stack */
static void leaves(int sig) { exit(sig); }
static void checked_back(void) { checked(sig_env, 5); }
static void out_of_exit(void) {
  int r;
  atexit(checked_back);
  signal(SIGUSR1, leaves);
  if ((r = sigsetjmp(sig_env, 1)) == 0) raise(SIGUSR1);
  dprintf(2, "out of exit: %d\n", r);
}

/* f on a stack of the program's own, in its data */
void on_stack(void (*f)(void), void *top_of_stack);
__asm__(".globl on_stack\non_stack:\n"
        "pushq %rbx\nmovq %rsp, %rbx\nmovq %rsi, %rsp\ncall *%rdi\nmovq %rbx, %rsp\npopq %rbx\nret\n");
static _Alignas(16) char low_stack[1 << 20];
static void (*to_run)(void);
static void low(void) { on_stack(to_run, low_stack + sizeof low_stack); }

/* the end of a child, and the first line that it writes to stderr; qemu may say more after it */
static void child_says(const char *what, void (*f)(void)) {
  int status, ends[2];
  size_t n = 0;
  long got;
  char said[1000], *end;
  pid_t p;
  fflush(stdout);
  memset(said, 'x', sizeof said);
  if (pipe(ends)) return;
  p = fork();
  if (p == 0) { dup2(ends[1], 2); f(); _exit(0); }
  close(ends[1]);
  while (n < sizeof said && (got = read(ends[0], said + n, sizeof said - n)) > 0) n += got;
  close(ends[0]);
  waitpid(p, &status, 0);
  end = memchr(said, '\n', sizeof said - 1);
  printf("%s: %s %d, %.*s%s\n", what, WIFSIGNALED(status) ? "signal" : "exit", WIFSIGNALED(status) ? WTERMSIG(status) : WEXITSTATUS(status),
         end ? (int)(end - said) : 0, said, end && !end[1] ? " and a 0" : "");
}

NOT_INLINE static void checks(void) {
  volatile int v[20];
  int r = setjmp(top);
  if (r < 2) checked(top, r + 1);
  printf("checked: %d\n", r);
  for (int i = 0; i < 20; i++) v[i] = -i;
  comparisons = 0;
  if ((r = setjmp(sort_env)) == 0) { qsort((int *)v, 20, sizeof *v, checked_bail); puts("sorted?"); }
  else printf("out of the sort: %d\n", r);
  child_says("to a function that has returned", to_function);
  child_says("to a comparison that has returned", to_comparison);
  child_says("from a comparison to a function that has returned", from_comparison);
  static const struct { const char *what; void (*f)(void); } cases[] = {
    {"out of a handler", out_of_handler}, {"to a handler that has returned", into_handler},
    {"to a function that has returned, in a handler", in_one_handler}, {"out of a function of atexit", out_of_exit},
    {"to a function that has returned", to_function}, {"to a comparison that has returned", to_comparison}};
  for (unsigned i = 0; i < sizeof cases / sizeof *cases; i++) {
    if (i < 4) child_says(cases[i].what, cases[i].f);
    printf("on another stack, ");
    to_run = cases[i].f;
    child_says(cases[i].what, low);
  }
}

int main(void) {
  kept(1);
  kept(0);
  across(12);
  across(3);
  names();
  sort_escape();
  sort_hops();
  signals();
  masks(1);
  masks(0);
  dispositions();
  child("trap", trap);
  child("store", store_null);
  child("load", load_null);
  child("proved", proved_null);
  child("abort", aborted);
  child("exit", fine);
  child("default", default_again);
  checks();
  return 0;
}

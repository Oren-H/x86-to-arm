/* The end of a program: atexit, on_exit, __cxa_atexit and at_quick_exit, whose handlers are called by the library. Each
   case is a child of its own; the program itself ends out of a handler, with a status from there. */
#define _GNU_SOURCE
#include <fcntl.h>
#include <setjmp.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>
#define NOT_INLINE __attribute__((noinline))

int __cxa_atexit(void (*)(void *), void *, void *);

static int count;
static const int *local;   /* a variable of the function that calls exit */
static jmp_buf env;

static void one(void) { printf("one %d\n", ++count); }
static void two(void) { printf("two %d\n", ++count); }
static void status(int s, void *p) { printf("on_exit %d %s\n", s, (const char *)p); }
static void number(int s, void *p) { printf("on_exit %d %ld\n", s, (long)(intptr_t)p); }
static void object(void *p) { printf("object %s\n", (const char *)p); }
static void raw(void) { if (write(1, "raw\n", 4) != 4) abort(); }
static void raw2(void) { if (write(1, "raw2\n", 5) != 5) abort(); }

static void mixed(void) {
  printf("%d", atexit(one));
  printf("%d", on_exit(status, "first"));
  printf("%d", __cxa_atexit(object, "a", 0));
  printf("%d", atexit(two));
  printf("%d", on_exit(number, (void *)-5L));
  printf("%d", atexit(one));   /* twice */
  printf("%d\n", __cxa_atexit(object, "b", &count));
}
static int mixed_return(void) { mixed(); return 300; }
static int mixed_exit(void) { mixed(); exit(-2); }
static int none_at_exit(void) { mixed(); fflush(stdout); _exit(4); }
static int none_at_Exit(void) { mixed(); fflush(stdout); _Exit(5); }
static void no_messages(void) { dup2(open("/dev/null", O_WRONLY), 2); }   /* of qemu about a signal */
static int none_at_abort(void) { mixed(); fflush(stdout); no_messages(); abort(); }
static int none_at_signal(void) { mixed(); fflush(stdout); no_messages(); raise(SIGTERM); return 0; }

/* handlers that register others: these come next */
static void adds_more(void) { puts("adds more"); atexit(one); on_exit(status, "late"); atexit(two); }
static int inside(void) { atexit(one); atexit(adds_more); on_exit(status, "last"); return 6; }

static void again(int s, void *p) {
  intptr_t n = (intptr_t)p;
  printf("again %d %d\n", s, (int)n);
  if (n < 9) on_exit(again, (void *)(n + 1));
  if (n % 2) exit(s + 1);
}
static int nested(void) { atexit(one); on_exit(again, 0); exit(80); }

/* handlers on the stack below one that is still in use */
static int depth_left = 40;
static void deeper(void) {
  int v[100];
  for (int i = 0; i < 100; i++) v[i] = depth_left * i;
  if (depth_left-- > 0) { atexit(deeper); local = v; exit(depth_left); }
  printf("deepest %d\n", local[99]);
}
static int below(void) { atexit(one); atexit(deeper); exit(70); }

/* more than the 32 that C promises, and each of them leaves by exit */
static void next_status(int s, void *p) { printf("%d:%d ", s, (int)(intptr_t)p); exit(s + 1); }
static int many(void) {
  int bad = 0;
  for (int i = 0; i < 100; i++) bad += on_exit(next_status, (void *)(intptr_t)i) != 0;
  for (int i = 0; i < 100; i++) bad += atexit(i % 3 ? one : two) != 0;
  printf("%d\n", bad);
  return 7;
}

/* exit deep down: the frames above it are still there, and the handler has room of its own */
NOT_INLINE static int sum(int n) {
  volatile char pad[1000];
  memset((char *)pad, n, sizeof pad);
  return n == 0 ? 0 : sum(n - 1) + pad[n % 1000] % 7;
}
static void deep_handler(void) { printf("%d %d %d\n", local[0], local[999], sum(4000)); }
NOT_INLINE static int down(int n) {
  int v[1000];
  for (int i = 0; i < 1000; i++) v[i] = n * i;
  if (n == 500) { local = v; exit(8); }
  return n > 1000 ? 0 : down(n + 1) + v[n];
}
static int deep(void) { atexit(deep_handler); return down(1); }

static int leaves(const void *a, const void *b) {
  (void)a; (void)b;
  exit(9);
}
static int in_sort(void) {
  int v[4] = {4, 3, 2, 1};
  on_exit(status, "sort");
  qsort(v, 4, sizeof *v, leaves);
  return 0;
}

/* exit from the handler of a signal, and a handler that needs a lot of its stack */
static int calls;
static void in_new_stack(int s, void *p) { printf("%d %d %d\n", s, sum(4000), (int)(intptr_t)p); if (++calls < 5) exit(s + 1); }
static void big(void) {
  volatile char room[3 << 20];
  for (size_t i = 0; i < sizeof room; i += 1000) room[i] = (char)i;
  printf("big %d %d\n", room[0], room[3000000]);
}
static void on_signal(int sig) { exit(sig + 20); }
static int in_signal(void) {
  atexit(big);
  on_exit(status, "signal");
  for (int i = 0; i < 7; i++) on_exit(in_new_stack, (void *)(intptr_t)i);
  signal(SIGUSR1, on_signal);
  raise(SIGUSR1);
  return 0;
}

/* a signal in a handler, a comparison there, and what it leaves in memory */
static void counts(int sig) { count += sig; }
static int ints(const void *a, const void *b) { return *(const int *)a - *(const int *)b; }
static void busy(void) {
  int v[6] = {5, 2, 9, 1, 7, 3};
  signal(SIGUSR2, counts);
  raise(SIGUSR2);
  qsort(v, 6, sizeof *v, ints);
  for (int i = 0; i < 6; i++) printf("%d ", v[i]);
  printf("%d\n", count);
}
static int works(void) { atexit(one); atexit(busy); return 10; }

/* back into the program: exit is over then, and what is left runs at the next one */
static void back(void) { puts("back"); longjmp(env, 1); }
static int jumps_back(void) {
  atexit(one);
  atexit(back);
  atexit(two);
  if (setjmp(env) == 0) exit(11);
  puts("in the program again");
  atexit(two);
  return 12;
}

/* quick_exit: its own handlers, and nothing is flushed */
static void quick_more(void) { raw(); at_quick_exit(raw2); at_quick_exit(raw); }
static void quick_leaves(void) { raw2(); quick_exit(14); }
static int quick(void) {
  int bad = atexit(one) + at_quick_exit(raw) + at_quick_exit(raw2) + at_quick_exit(quick_more) + at_quick_exit(quick_leaves);
  for (int i = 0; i < 40; i++) bad += at_quick_exit(i % 3 ? raw : raw2);
  printf("%d\n", bad);
  fflush(stdout);
  printf("never written\n");
  quick_exit(13);
}
static int not_quick(void) { at_quick_exit(raw); atexit(one); return 15; }
static void to_exit(void) { raw(); exit(17); }
static int quick_to_exit(void) { at_quick_exit(raw2); at_quick_exit(to_exit); on_exit(status, "from quick"); quick_exit(16); }

/* a child inherits the handlers, and those that it adds are its own */
static int forks(void) {
  int s;
  on_exit(status, "of both");
  at_quick_exit(raw);
  fflush(stdout);
  if (fork() == 0) { atexit(two); exit(18); }
  wait(&s);
  printf("%d\n", WEXITSTATUS(s));
  fflush(stdout);
  if (fork() == 0) { at_quick_exit(raw2); quick_exit(19); }
  wait(&s);
  printf("%d\n", WEXITSTATUS(s));
  return 20;
}

static int null_function(void) {
  no_messages();
  void (*volatile f)(void) = 0;
  return atexit(f);
}
static int null_on_exit(void) {
  no_messages();
  void (*volatile f)(int, void *) = 0;
  return on_exit(f, 0);
}
static int null_at_quick(void) {
  no_messages();
  void (*volatile f)(void) = 0;
  at_quick_exit(f);
  quick_exit(21);
}

/* where a handler has its stack: rsp modulo 16, and whether it is just below the function that called exit */
static char *leaver;
#define STACK ({ char *sp; __asm__("movq %%rsp, %0" : "=r"(sp)); sp; })
static void where(void) {
  char *sp = STACK;
  dprintf(1, "stack %d, below %d\n", (int)((uintptr_t)sp & 15), sp < leaver && leaver - sp < 100000);
}
static void aligned(void) { dprintf(1, "stack %d\n", (int)((uintptr_t)STACK & 15)); }
static int where_exit(void) { atexit(where); leaver = STACK; exit(22); }
static int where_quick(void) { at_quick_exit(where); leaver = STACK; quick_exit(23); }
static int where_signal(void) { atexit(aligned); signal(SIGUSR1, on_signal); raise(SIGUSR1); return 0; }

/* what C++ compilers call: the handler has an argument, and the library passes the status after it */
extern int __cxa_atexit(void (*)(void *), void *, void *);
static void two_arguments(void *p, int s) { printf("%d %d\n", (int)(intptr_t)p, s); }
static int cxa(void) { __cxa_atexit((void (*)(void *))two_arguments, (void *)77, 0); return 24; }

static int overflow_status(void) { on_exit(status, "large"); exit(0x12345678); }

static void child(const char *what, int (*f)(void)) {
  int s;
  pid_t p;
  printf("-- %s\n", what);
  fflush(stdout);
  p = fork();
  if (p == 0) exit(f());
  waitpid(p, &s, 0);
  printf("%s %d\n", WIFSIGNALED(s) ? "signal" : "exit", WIFSIGNALED(s) ? WTERMSIG(s) : WEXITSTATUS(s));
}

static void last(int s, void *p) { printf("last %d %d\n", s, *(int *)p); exit(*(int *)p); }

int main(void) {
  static int end = 42;
  child("return", mixed_return);
  child("exit", mixed_exit);
  child("_exit", none_at_exit);
  child("_Exit", none_at_Exit);
  child("abort", none_at_abort);
  child("signal", none_at_signal);
  child("inside", inside);
  child("nested", nested);
  child("below", below);
  child("many", many);
  child("deep", deep);
  child("in a sort", in_sort);
  child("in a signal", in_signal);
  child("works", works);
  child("back", jumps_back);
  child("quick_exit", quick);
  child("not quick", not_quick);
  child("quick to exit", quick_to_exit);
  child("fork", forks);
  child("null", null_function);
  child("large status", overflow_status);
  child("null for on_exit", null_on_exit);
  child("null for at_quick_exit", null_at_quick);
  child("stack at exit", where_exit);
  child("stack at quick_exit", where_quick);
  child("stack at exit in a signal", where_signal);
  child("__cxa_atexit", cxa);
  count = 0;
  atexit(one);
  on_exit(last, &end);
  atexit(two);
  puts("main returns");
  return 1;
}

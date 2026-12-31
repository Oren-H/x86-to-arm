/* A handler of a signal that changes the same memory as the program that it interrupts, with atomic operations. A child
   sends the signals as fast as it can. If an operation were a load and a store with a gap between them, some changes
   would be lost. How often the handler runs is another number each time, so only what is lost is printed. */
#include <signal.h>
#include <stdatomic.h>
#include <stdio.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

enum { ENOUGH = 3000 };
static atomic_int handled, added, subtracted, taken, looped;
static _Atomic unsigned char small;
static _Atomic unsigned long bits;

static void add_by_loop(int n) {
  int old = atomic_load(&looped);
  while (!atomic_compare_exchange_weak(&looped, &old, old + n)) {}
}
static void handler(int signal) {
  (void)signal;
  atomic_fetch_add(&handled, 1);
  atomic_fetch_add(&added, 1);
  if (atomic_fetch_sub(&subtracted, 1) == 0) atomic_thread_fence(memory_order_seq_cst);
  atomic_fetch_add(&taken, 1);
  atomic_fetch_add(&small, 1);
  atomic_fetch_xor(&bits, 2);
  add_by_loop(1);
}

int main(void) {
  struct sigaction a = {0};
  a.sa_handler = handler;
  if (sigaction(SIGUSR1, &a, 0)) return 1;
  pid_t me = getpid(), child = fork();
  if (child < 0) return 1;
  if (child == 0) {
    unsigned x = 1;   /* waits for another time before each, so that they come at every place of the loop */
    while (getppid() == me && kill(me, SIGUSR1) == 0) {
      x = x * 1103515245 + 12345;
      for (volatile unsigned k = x >> 22; k; k--) {}
    }
    _exit(0);
  }
  int rounds = 0, took = 0;
  while (atomic_load(&handled) < ENOUGH) {
    atomic_fetch_add(&added, 1);
    atomic_fetch_sub(&subtracted, 1);
    took += atomic_exchange(&taken, 0);
    atomic_fetch_add(&small, 1);
    atomic_fetch_xor(&bits, 1);
    add_by_loop(1);
    rounds++;
  }
  a.sa_handler = SIG_IGN;
  sigaction(SIGUSR1, &a, 0);
  kill(child, SIGKILL);
  waitpid(child, 0, 0);
  int all = rounds + handled;
  printf("lost: %d by addition, %d by subtraction, %d by exchange, %d in a loop, %d of 8 bits, %lx of single bits\n", all - added,
         all + subtracted, handled - took - taken, all - looped, (unsigned char)(all - small),
         bits ^ (unsigned long)((rounds & 1) | (handled & 1) << 1));
  return 0;
}

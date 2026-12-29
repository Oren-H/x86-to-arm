/* files_a.c and files_b.c have static functions and static data of the same names, with different content, and the names
   of some of them have external linkage in the other file. gcc also numbers the local labels of both from the start. */
#include <stdint.h>
#define OWN static __attribute__((noinline, noclone))
typedef int64_t i64;

static i64 state[4] = {3, 5, 7, 11};
static const int weights[8] = {1, 10, 100, 1000, 10000, 100000, 1000000, 10000000};
static i64 total = 40;
i64 only_a = 17;                       /* static in files_b.c */

OWN i64 step(i64 x) { return 3 * x + state[x & 3]; }
OWN i64 mix(i64 x, i64 y) { state[y & 3] += x; return step(x) ^ weights[y & 7]; }
OWN int choose(int x) {
  switch (x & 7) {
    case 0: return 5; case 1: return x + 1; case 2: return x * 3; case 3: return -x; case 5: return 77;
    default: return x ^ 21;
  }
}

i64 shared(i64 x) { return x - 1000; } /* static in files_b.c */
i64 files_a(i64 x, i64 y) { total += mix(x, y); return total + only_a * choose((int)x) + shared(y); }

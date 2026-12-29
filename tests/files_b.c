/* See files_a.c. */
#include <stdint.h>
#define OWN static __attribute__((noinline, noclone))
typedef int64_t i64;

static const int weights[8] = {-7, 6, -5, 4, -3, 2, -1, 9};
static i64 state[4] = {100, -200, 300, -400};
static i64 total = -9;
static i64 only_a = 1;

OWN i64 mix(i64 x, i64 y) { state[x & 3] -= y; return x * weights[y & 7]; }
OWN i64 step(i64 x) { return x - 2 * state[x & 3]; }
OWN i64 shared(i64 x) { return only_a++ + (x >> 3); }
OWN int choose(int x) {
  switch (x & 7) {
    case 0: return x - 9; case 1: return 6; case 2: return ~x; case 4: return x * 5; case 6: return 1;
    default: return x + 100;
  }
}

i64 files_a(i64 x, i64 y);
i64 files_b(i64 x, i64 y) { total ^= mix(x, y) + step(y); return total + only_a * choose((int)x) + shared(y); }
i64 files_ab(i64 x, i64 y) { return files_a(x, y) - 3 * files_b(y, x); }

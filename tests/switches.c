/* Compiled by gcc with jump tables into tests/switches.s, which is checked in (tests/run.py --compile makes it anew). */
#include <stdint.h>
typedef uint64_t u64; typedef uint32_t u32;

/* a gap, a default and cases that fall through */
int sw_dense(int x, int y, unsigned z) {
  switch (x & 15) {
    case 0: return y + 1;
    case 1: y ^= 5; /* fall through */
    case 2: return y * 3;
    case 3: y -= z; /* fall through */
    case 4: y ^= z; break;
    case 5: return 100 - y;
    case 7: return y >> 3;
    case 8: return z / 7;
    case 9: return y < (int)z;
    default: return -1;
  }
  return y + 7;
}

/* a switch in a loop, with a loop in one case */
u64 sw_loop(u64 a, u64 code, u64 b) {
  for (int i = 0; i < 16; i++, code >>= 4)
    switch (code & 15) {
      case 0: a += b; break;
      case 1: a -= 3 * b; break;
      case 2: a *= b | 1; break;
      case 3: a ^= a >> 13; break;
      case 4: b = ~b; break;
      case 5: if (a < b) a = b - a; continue;
      case 6: { u64 t = a; a = b; b = t; break; }
      case 7: for (u32 k = b & 7; k; k--) a = a * 5 + k; break;
      case 8: if ((int64_t)a < 0) return a ^ b; break;
      case 9: a = (a << 9) - (a >> 50); break;
      default: a++;
    }
  return a + b;
}

/* two tables, the second reached from a case of the first */
u32 sw_nested(u32 x, u32 y, u32 z) {
  switch (x) {
    case 10: return 3; case 11: return y; case 12: z += y; /* fall through */
    case 13:
      switch (y % 9) {
        case 0: return z; case 1: return z + 9; case 2: return z ^ y; case 3: return z >> 5; case 4: return 2 * z;
        case 5: z++; /* fall through */
        case 6: return z & 0xfff; case 7: return y - z; default: return 77;
      }
    case 14: return y | z; case 15: return y & ~z; case 16: return y * z; case 126: return x;
    default: return x > 100 ? x - y : sw_nested(10 + x % 8, y, z);
  }
}

/* calls through a pointer */
typedef u64 (*fn)(u64, u64);
static __attribute__((noinline)) u64 f0(u64 a, u64 b) { return a + 2 * b; }
static __attribute__((noinline)) u64 f1(u64 a, u64 b) { return a ^ b; }
static __attribute__((noinline)) u64 f2(u64 a, u64 b) { return a > b ? a - b : 5; }
static __attribute__((noinline)) u64 twice(volatile fn *f, u64 a, u64 b) { return (*f)((*f)(a, b), b) + 1; }
u64 sw_call(u64 x, u64 a, u64 b) {
  volatile fn f = x % 3 == 0 ? f0 : x % 3 == 1 ? f1 : f2;
  return twice(&f, a, b) - f(b, a);
}

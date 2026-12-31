/* The parity flag as gcc uses it: compiled with -O2, -O0 and -Os into tests/parity_c.s, parity_O0.s and parity_Os.s, which
   are checked in (tests/run.py --compile makes them anew). */
#include <stdint.h>
#ifndef NAME
#define NAME(f) f
#endif
typedef int64_t i64; typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef uint64_t u64;
#define P __builtin_parity
#define PL __builtin_parityl

u32 NAME(par8)(u8 x) { return P(x); }
u32 NAME(par16)(u16 x) { return P(x); }
u32 NAME(par32)(u32 x) { return P(x); }
u32 NAME(par64)(u64 x) { return PL(x); }
u32 NAME(par128)(u64 x, u64 y) { return PL(x) ^ PL(y); }
u32 NAME(even32)(u32 x) { return !P(x); }
u32 NAME(even8)(u8 x) { return !P(x); }
/* the result of the last xor is overwritten before the flag is read */
u32 NAME(par_choose)(u32 x, u32 a) { return P(x) ? a * 3 : a + 7; }
u32 NAME(par_choose8)(u8 x, u32 a) { return P(x) ? a : 7; }
u64 NAME(par_choose64)(u64 x, u64 a, u64 b) { return PL(x) ? a : b; }
/* a branch */
static __attribute__((noinline)) u32 step(u32 a) { return a * 0x5bd1e995 + 1; }
u32 NAME(par_branch)(u32 x, u32 a) { if (P(x)) return step(a); return step(a + 1) + 3; }
u32 NAME(par_branch8)(u64 x, u32 a) { u8 b = x >> 9; if (P(b)) return step(a); return step(a + 1) + 3; }
u32 NAME(par_mask)(u32 x, u32 y) { return P(x & y) + 2 * P(x & 0xb5) + 4 * P((u8)(x + y)) + 8 * P((x >> 3) & 0xff) - P(x | y); }
u32 NAME(par_zero)(u8 x) { return (x == 0) + 2 * P(x) + 4 * (x > 100); }
u32 NAME(par_popcount)(u32 x) { return __builtin_popcount(x) & 1; }
u32 NAME(lfsr)(u32 s, u8 n) { for (u32 i = 0; i < n; i++) s = s * 2 + P(s & 0x80200003u); return s; }
/* the bytes of x, y and z: a sum, and one with a branch */
i64 NAME(par_bytes)(u64 x, u64 y, u64 z) {
  u64 a[3] = {x, y, z}; const u8 *p = (const u8 *)a; i64 s = 0;
  for (int i = 0; i < 24; i++) { s = s * 3 + P(p[i]); if (P(p[i] ^ i)) s += i; }
  return s;
}
/* a check of a Hamming code, and its repair */
u32 NAME(hamming)(u32 x) {
  u32 e = P(x & 0x55555555) | P(x & 0x66666666) << 1 | P(x & 0x78787878) << 2 | P(x & 0x7f807f80) << 3 | P(x & 0x7fff8000) << 4;
  if (e) x ^= 1u << (e - 1);
  return x;
}

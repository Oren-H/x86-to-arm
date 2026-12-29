/* Division of char and short, and code for which gcc uses ah, bh, ch and dh: compiled with -O2, -O0 and -Os into
   tests/small_c.s, small_O0.s and small_Os.s, which are checked in (tests/run.py --compile makes them anew). */
#include <stdint.h>
#ifndef NAME
#define NAME(f) f
#endif
typedef int64_t i64; typedef int32_t i32; typedef int16_t i16; typedef int8_t i8; typedef uint16_t u16; typedef uint8_t u8;
typedef uint32_t u32; typedef uint64_t u64;

/* quotient and remainder, by a variable and by constants */
#define DIV(name, T) \
  i64 NAME(name##_divide)(T a, T b) { if (b == 0) b = 3; T q = a / b, r = a % b; return q + 1000003 * (i64)r; } \
  i64 NAME(name##_quotient)(T a, T b) { return (T)(a / (T)(b | 1)); } \
  i64 NAME(name##_remainder)(T a, T b) { return (T)(a % (T)(b | 1)); } \
  i64 NAME(name##_constants)(T a) { return a / 7 + 3 * (i64)(a % 7) + 5 * (i64)(a / 100) + 7 * (i64)(a % 100) + 11 * (i64)(T)(a / 13); }
DIV(i8, i8) DIV(u8, u8) DIV(i16, i16) DIV(u16, u16)

i64 NAME(date)(u16 day, u8 k) { u16 y = day / 365, d = day % 365; u8 m = d / 31, r = d % 31; k = k % 7; return y * 10000 + m * 100 + r + k; }
i32 NAME(gcd8)(u8 a, u8 b) { while (b) { u8 t = a % b; a = b; b = t; } return a; }
i32 NAME(gcd16)(u16 a, u16 b) { while (b) { u16 t = a % b; a = b; b = t; } return a; }

/* the second byte of a number, and its bytes one by one */
i32 NAME(second)(u32 x) { return (x >> 8) & 0xff; }
i32 NAME(second_signed)(i32 x) { return (i8)(x >> 8); }
i32 NAME(bytes)(u32 x, u32 y) { return ((x >> 8) & 0xff) * (y & 0xff) + ((y >> 8) & 0xff) * (x & 0xff) + ((x >> 24) ^ ((y >> 16) & 0xff)); }
u32 NAME(set_second)(u32 x, u32 y) { return (x & ~0xff00u) | (y & 0xff) << 8; }
u32 NAME(blend)(u32 x, u32 y) { u32 r = 0; for (int i = 0; i < 32; i += 8) r |= ((((x >> i) & 0xff) * 3 + ((y >> i) & 0xff)) >> 2) << i; return r; }
u32 NAME(flip_second)(u32 x) { x ^= 0x1500; if (!(x & 0x4000)) x |= 0x2200; return (x & 0x0800) ? x & ~0x3000u : x; }
/* small counters with a carry */
u32 NAME(count)(u64 a, u64 b, u8 c, u16 d) { c += a < b; d -= b < c; c -= a + b < b; d += (a >> 3) < b; c++; d--; return c * 65536u + (u16)-d + (u8)-c; }
/* the check of a size, as in front of malloc */
u64 NAME(sizes)(u64 a, u64 b, u32 c, u32 d) { u64 r; u32 s; a >>= b & 31; if (__builtin_mul_overflow(a, b, &r)) r = 7; if (__builtin_mul_overflow(c, d, &s)) s = 9; return r + s; }
typedef struct { u8 a, b, c, d; } four;
four NAME(rotate_four)(four x, u8 k) { four y = {x.b, (u8)(x.c + k), x.d, x.a}; if (y.b > y.c) y.b -= y.d; return y; }
i32 NAME(sum_four)(four x, four y) { return (x.a == y.b) + 2 * (x.b < y.a) + 4 * (x.b == y.b) + 8 * (x.b & 1) + x.c * y.d; }
void NAME(put)(u8 *p, i64 n, u32 x) { for (i64 i = 0; i + 1 < n; i += 2) { p[i] = x >> 8; p[i + 1] ^= x; x = x * 5 + p[i + 1]; } }
u32 NAME(crc_step)(const u8 *p, i64 n) {
  static const u16 t[16] = {0, 0x1021, 0x2042, 0x3063, 0x4084, 0x50a5, 0x60c6, 0x70e7, 0x8108, 0x9129, 0xa14a, 0xb16b, 0xc18c, 0xd1ad, 0xe1ce, 0xf1ef};
  u16 c = 0xffff;
  for (i64 i = 0; i < n; i++) { c = c << 4 ^ t[(c >> 12) ^ (p[i] >> 4)]; c = c << 4 ^ t[(c >> 12) ^ (p[i] & 15)]; }
  return c;
}
void NAME(swap16)(u16 *p, i64 n) { for (i64 i = 0; i < n; i++) p[i] = (u16)(p[i] << 8 | p[i] >> 8) + (p[i] >> 8); }

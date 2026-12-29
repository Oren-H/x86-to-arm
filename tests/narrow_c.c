/* Arithmetic on short and signed char, as gcc writes it: compiled with -O2 into tests/narrow_c.s and with -O0 into
   tests/narrow_O0.s, which are checked in (tests/run.py --compile makes them anew). The two need different names. */
#include <stdint.h>
#ifndef NAME
#define NAME(f) f
#endif
typedef int64_t i64; typedef int32_t i32; typedef int16_t i16; typedef int8_t i8; typedef uint16_t u16; typedef uint8_t u8;

i64 NAME(short_arith)(i16 a, i16 b, i16 c) { i16 s = a + b, d = a - c, p = a * b; return s + 3 * (i64)d + 5 * (i64)p + 7 * (i64)(i16)(p - s) + 11 * (i64)(i16)-c; }
i64 NAME(char_arith)(i8 a, i8 b, i8 c) { i8 s = a + b, d = a - c, p = a * b; return s + 3 * (i64)d + 5 * (i64)p + 7 * (i64)(i8)(p - s) + 11 * (i64)(i8)-c; }

i64 NAME(short_const)(i16 a) { return a / 7 + 3 * (i64)(a % 7) + 5 * (i64)(a / 10) + 7 * (i64)(a % 1000) + 11 * (i64)(a / -3) + 13 * (i64)(a / 3); }
/* only some constants for char: for others, as 7, and where it needs quotient and remainder, gcc uses ah with -O2 */
i64 NAME(char_const)(i8 a, i8 b) { return a / 10 + 3 * (i64)(b % 10); }
i64 NAME(char_const2)(i8 a, i8 b) { return a % 100 + 3 * (i64)(b / 3); }
i8 NAME(char_quot5)(i8 a) { return a / 5; }
i16 NAME(short_quot3)(i16 a, i16 b) { return a * b - a / 3; }
i16 NAME(short_quot10)(i16 a) { return a / 10; }
i8 NAME(char_quot3)(i8 a, i8 b) { return a * b - a / 3; }
i16 NAME(short_powers)(i16 a) { return a / 2 + 3 * (a % 4) + 5 * (a / 16) + 7 * (a % 1024); }
i8 NAME(char_powers)(i8 a) { return a / 2 + 3 * (a % 4) + 5 * (a / 16); }
i16 NAME(short_shift)(i16 a, i32 k) { i16 x = a >> 3; x ^= x >> 1; x += (i16)(a >> (k & 15)); return x << 2; }
i8 NAME(char_shift)(i8 a, i32 k) { i8 x = a >> 3; x ^= x >> 1; x += (i8)(a >> (k & 7)); return x << 2; }
u16 NAME(ushort_shift)(u16 a, i32 k) { u16 x = a >> 3; x ^= x >> 1; x += (u16)(a >> (k & 15)); return x << 2; }
u8 NAME(uchar_shift)(u8 a, i32 k) { u8 x = a >> 3; x ^= x >> 1; x += (u8)(a >> (k & 7)); return x << 2; }
i16 NAME(short_div)(i16 a, i16 b) { return b == 0 ? 0 : a / b; }

i64 NAME(short_compare)(i16 a, i16 b, u16 c, u16 d) { return (a < b) + 2 * (a <= b) + 4 * (c < d) + 8 * (a == (i16)c) + 16 * (a > 1000) + 32 * (b < -5) + (a > b ? a : b) * (i64)64; }
i64 NAME(char_compare)(i8 a, i8 b, u8 c, u8 d) { return (a < b) + 2 * (a <= b) + 4 * (c < d) + 8 * (a == (i8)c) + 16 * (a > 100) + 32 * (b < -5) + (a > b ? a : b) * (i64)64; }
i64 NAME(widen)(i16 a, i8 b) { return (i64)a * b + ((i64)b << 20) + (i32)a * 3; }
i16 NAME(char_to_short)(i8 a, i8 b) { i16 x = a; return x * b + x; }

/* arrays: the buffers of the driver */
i64 NAME(sum_short)(const i16 *p, i64 n) { i64 s = 0; for (i64 i = 0; i < n; i++) s = 3 * s + p[i]; return s; }
i32 NAME(sum_char)(const i8 *p, i32 n) { i32 s = 0; for (i32 i = 0; i < n; i++) s = 3 * s + p[i]; return s; }
i16 NAME(max_short)(const i16 *p, i64 n) { i16 m = -32768; for (i64 i = 0; i < n; i++) if (p[i] > m) m = p[i]; return m; }
i32 NAME(dot)(const i16 *p, const i8 *q, i32 n) { i32 s = 0; for (i32 i = 0; i < n; i++) s += p[i] * q[i]; return s; }
void NAME(scale)(i16 *p, i64 n, i32 k) { for (i64 i = 0; i < n; i++) p[i] = p[i] * k / 7 - p[i] / 5; }
void NAME(fade)(i8 *p, i64 n) { for (i64 i = 0; i < n; i++) p[i] = p[i] - p[i] / 4; }

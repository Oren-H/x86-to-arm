/* float and double as gcc writes them: compiled with -O0, -O2 and -Os (tests/run.py --compile). Numbers come in and go out
   as their bits, so NaNs and the sign of zero count. */
#include <math.h>
#include <stdarg.h>
#include <stdint.h>
#include <string.h>
#ifndef NAME
#define NAME(f) f
#endif
typedef uint64_t u64; typedef int64_t i64; typedef uint32_t u32;
#define HIDDEN static __attribute__((noinline))
HIDDEN double d(u64 x) { double r; memcpy(&r, &x, 8); return r; }
HIDDEN u64 bits(double x) { u64 r; memcpy(&r, &x, 8); return r; }
HIDDEN float f(u64 x) { u32 y = x; float r; memcpy(&r, &y, 4); return r; }
HIDDEN u64 fbits(float x) { u32 r; memcpy(&r, &x, 4); return r; }

u64 NAME(f_poly)(u64 a, u64 b, u64 c) { double x = d(a); return bits(((x * 3 - d(b)) * x + 0.1) / (x - d(c))); }
u64 NAME(f_polyf)(u64 a, u64 b, u64 c) { float x = f(a); return fbits(((x * 3 - f(b)) * x + 0.1f) / (x - f(c))); }
u64 NAME(f_mixed)(u64 a, u64 b, u64 c) { return bits(f(a) * d(b) + (float)d(c)) ^ fbits((float)(d(a) - f(b))); }
u64 NAME(f_compare)(u64 a, u64 b) {
  double x = d(a), y = d(b);
  return (x < y) | (x <= y) << 1 | (x == y) << 2 | (x != y) << 3 | (x > y) << 4 | (x >= y) << 5 | !(x < y) << 6 | !(x >= y) << 7 |
         (u64)(x == 0) << 8 | (u64)(x < 0) << 9 | (u64)__builtin_isunordered(x, y) << 10 | (u64)__builtin_islessgreater(x, y) << 11 | (u64)(x != x) << 12;
}
u64 NAME(f_comparef)(u64 a, u64 b) {
  float x = f(a), y = f(b); int n = 0;
  if (x < y) n += 1; if (x == y) n += 2; if (x >= y) n += 4; if (x != 1.5f) n += 8; if (!(x > y)) n += 16; if (x == y || x > 7) n += 32;
  return n;
}
u64 NAME(f_choose)(u64 a, u64 b, u64 c) { double x = d(a), y = d(b), z = d(c); return bits((x < y ? x : y) + (x > z ? x : z)) ^ bits(x == y ? z : x) ^ bits(x >= 0 ? x : -x); }
u64 NAME(f_sign)(u64 a, u64 b) { return bits(fabs(d(a)) - -d(b)) + bits(copysign(d(a), d(b))) + fbits(-fabsf(f(a))) + (signbit(d(b)) != 0); }
u64 NAME(f_root)(u64 a, u64 b) { return bits(__builtin_sqrt(fabs(d(a)))) + fbits(__builtin_sqrtf(fabsf(f(b)))); }
u64 NAME(f_from)(u64 a, u64 b) {
  return bits((double)(int)a) + 3 * bits((double)(i64)a) + 5 * bits((double)a) + 7 * bits((double)(u32)a) + 11 * fbits((float)(int)b) +
         13 * fbits((float)(i64)b) + 17 * fbits((float)b) + 19 * fbits((float)(u32)b) + 23 * bits((double)(short)a) + 29 * bits((double)(unsigned char)b);
}
u64 NAME(f_to)(u64 a) { /* in the ranges where C says what the answer is */
  double x = d(a); u64 r = 0;
  if (x > -2147483649.0 && x < 2147483648.0) r += (u64)(int)x * 3 + (u64)(short)(int)x;
  if (x >= -0x1p63 && x < 0x1p63) r += (u64)(i64)x * 5;
  if (x > -1 && x < 0x1p64) r += (u64)x * 7;
  if (x > -1 && x < 0x1p32) r += (u64)(u32)x * 11;
  float y = f(a);
  if (y >= -0x1p31f && y < 0x1p31f) r += (u64)(int)y * 13;
  if (y > -1 && y < 0x1p64f) r += (u64)y * 17;
  return r;
}
/* an iteration that ends by a comparison */
u64 NAME(f_newton)(u64 a) {
  double x = fabs(d(a)), r = x > 1 ? x : 1; int n = 0;
  if (!(x < 1e300)) return 7;
  for (; n < 700; n++) { double s = 0.5 * (r + x / r); if (s == r || fabs(s - r) < 1e-15 * r) break; r = s; }
  return bits(r) + n;
}
u64 NAME(f_mandel)(u64 a, u64 b) {
  double cx = (i64)(a % 3000) / 1000.0 - 2, cy = (i64)(b % 2400) / 1000.0 - 1.2, x = 0, y = 0; int n = 0;
  while (n < 200 && x * x + y * y <= 4) { double t = x * x - y * y + cx; y = 2 * x * y + cy; x = t; n++; }
  return bits(x) ^ bits(y) ^ n;
}
/* arrays, structures and results in xmm0 and xmm1 */
struct pair { double x, y; }; struct mix { float a; int b; double c; char e; float g[3]; };
HIDDEN struct pair turn(struct pair p, struct pair q) { return (struct pair){p.x * q.x - p.y * q.y, p.x * q.y + p.y * q.x}; }
HIDDEN struct mix change(struct mix m) { m.a += m.b; m.c *= m.a; m.g[m.e & 1] = (float)m.c; m.b = m.g[0] < m.g[1]; return m; }
u64 NAME(f_struct)(u64 a, u64 b, u64 c, u64 e) {
  struct pair p = turn((struct pair){d(a), d(b)}, (struct pair){d(c), d(e)}); p = turn(p, p);
  struct mix m = change((struct mix){f(a), (int)b, d(c), (char)e, {f(b), f(c), 1}});
  return bits(p.x) + 3 * bits(p.y) + 5 * fbits(m.a) + 7 * m.b + 11 * bits(m.c) + 13 * fbits(m.g[0]) + 17 * fbits(m.g[1]);
}
u64 NAME(f_matrix)(u64 a, u64 b, u64 c, u64 e) {
  double m[4][4], n[4][4], r[4][4]; float s = 0;
  for (int i = 0; i < 4; i++) for (int j = 0; j < 4; j++) m[i][j] = (int)(a >> (i * 4 + j)) * 0.5, n[i][j] = (int)(b >> (j * 4 + i)) / 3.0;
  m[c & 3][e & 3] = d(c); n[e >> 2 & 3][c >> 2 & 3] = d(e);
  for (int i = 0; i < 4; i++) for (int j = 0; j < 4; j++) { double t = 0; for (int k = 0; k < 4; k++) t += m[i][k] * n[k][j]; r[i][j] = t; }
  u64 h = 0;
  for (int i = 0; i < 4; i++) for (int j = 0; j < 4; j++) h = h * 31 + bits(r[i][j]), s += (float)r[j][i];
  return h ^ fbits(s);
}
/* more arguments than registers, and `...` of its own */
HIDDEN double many(double a, int i, double b, float c, double e, i64 j, double g, float h, double k, double l, double m, float n, double o) {
  return a - b * i + c - e * 2 + g / j - h + k - l + m * n - o;
}
HIDDEN double sum(int n, ...) {
  va_list l; double s = 0; va_start(l, n);
  for (int i = 0; i < n; i++) s = i % 3 == 2 ? s + va_arg(l, int) : s * 0.5 + va_arg(l, double);
  va_end(l); return s;
}
u64 NAME(f_many)(u64 a, u64 b, u64 c, u64 e) {
  double x = d(a), y = d(b), z = d(c);
  return bits(many(x, (int)e, y, f(b), z, (i64)e | 1, x, f(c), y, z, 1.5, f(e), x)) +
         bits(sum(16, x, y, (int)a, z, 1.0, (int)b, 2.0, x, 7, y, z, 9, 0.25, y, (int)e, x)) + bits(sum(2, y, z));
}
/* a union, a table, a call through a pointer and a static number */
static double counter = 0.5;
static double twice(double x) { return x + x; } static double inverse(double x) { return 1 / x; } static double less(double x) { return x - 1; }
static double (*const table[])(double) = {twice, inverse, less, fabs};
u64 NAME(f_table)(u64 a, u64 b) {
  static const double steps[] = {0.1, -2.5, 1e-310, 3e200};
  double x = d(a);
  for (int i = 0; i < 8; i++, b >>= 4) { x = table[b & 3](x) + steps[b >> 2 & 3]; counter = counter * 0.5 + (b & 7); }
  return bits(x) + bits(counter);
}
/* integers and numbers in one word, as in a table of exponents */
u64 NAME(f_exponent)(u64 a, u64 b) {
  double x = d(a); u64 u = bits(x); int e = (int)(u >> 52 & 0x7ff) - 1023;
  union { double x; u64 u; } p; p.u = (u64)((b % 2046) + 1) << 52;
  return bits(x * p.x) + e + (u64)(i64)(int)(e * 0.30102999566398119521);
}
/* the float is the upper half of the double, so gcc writes `.set .LC1,.LC0+4` */
u64 NAME(f_constants)(u64 a, u64 b) { return bits(d(a) * 8.0 + f(b) * 2.5f); }
/* called with numbers in xmm0 to xmm3, and its answer is one */
double NAME(f_direct)(double a, float b, i64 i, double c, float e) { return a * b - c / i + e; }

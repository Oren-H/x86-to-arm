/* Floating point and the C library: printf and scanf of numbers, strtod, qsort of doubles, and the functions of libm that
   X86Arm/CLibrary.lean lists, on numbers at the edges. Results are printed as their bits too, so the sign of a NaN counts. */
#include <float.h>
#include <math.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static unsigned long long bits(double x) { uint64_t r; memcpy(&r, &x, 8); return r; }
static unsigned fbits(float x) { uint32_t r; memcpy(&r, &x, 4); return r; }
static double number(uint64_t x) { double r; memcpy(&r, &x, 8); return r; }
static float fnumber(uint32_t x) { float r; memcpy(&r, &x, 4); return r; }

static void say(const char *format, ...) {
  char text[400]; va_list l, m;
  va_start(l, format); va_copy(m, l);
  vprintf(format, l); vsnprintf(text, sizeof text, format, m);
  va_end(l); va_end(m); printf(" [%zu %s]\n", strlen(text), text);
}

static int order(const void *a, const void *b) { double x = *(double *)a, y = *(double *)b; return (x > y) - (x < y); }

static double (*const one[])(double) = {floor, ceil, trunc, round, rint, nearbyint, fabs, sqrt};
static float (*const onef[])(float) = {floorf, ceilf, truncf, roundf, rintf, nearbyintf, fabsf, sqrtf};
static double (*const two[])(double, double) = {fmod, copysign};
static float (*const twof[])(float, float) = {fmodf, copysignf};

static void math(void) {
  static const uint64_t edge[] = {0, 1, 0x000fffffffffffff, 0x0010000000000000, 0x3fe0000000000000, 0x3fdfffffffffffff, 0x3ff0000000000000,
    0x3ff8000000000000, 0x4004000000000000, 0x4059000000000001, 0x4330000000000001, 0x4340000000000001, 0x7fefffffffffffff, 0x7ff0000000000000,
    0x7ff8000000000000, 0x7ff8000000000123, 0x7ff0000000000001, 0x7ff4000000000000, 0x432fffffffffffff, 0x3fb999999999999a};
  static const uint32_t edgef[] = {0, 1, 0x7fffff, 0x800000, 0x3f000000, 0x3effffff, 0x3f800000, 0x3fc00000, 0x40200000, 0x42c80001, 0x4b000001,
    0x4b800001, 0x7f7fffff, 0x7f800000, 0x7fc00000, 0x7fc00123, 0x7f800001, 0x7fa00000, 0x4affffff, 0x3dcccccd};
  enum { N = sizeof edge / sizeof *edge };
  for (int i = 0; i < 2 * N; i++) {
    double x = number(edge[i / 2] | (uint64_t)(i & 1) << 63), part; float y = fnumber(edgef[i / 2] | (uint32_t)(i & 1) << 31), partf; int e = 0, f = 0;
    printf("%llx %x:", bits(x), fbits(y));
    for (int k = 0; k < 8; k++) printf(" %llx %x", bits(one[k](x)), fbits(onef[k](y)));
    printf("\n frexp %llx", bits(frexp(x, &e)));
    printf(" %x", fbits(frexpf(y, &f)));
    if (isfinite(x)) printf(" %d %d", e, f);
    printf(" modf %llx", bits(modf(x, &part))); printf(" %llx", bits(part));
    printf(" %x", fbits(modff(y, &partf))); printf(" %x", fbits(partf));
    for (int k = -1100; k <= 1100; k += 275)
      printf(" %llx %llx %llx %x %x", bits(ldexp(x, k)), bits(scalbn(x, k)), bits(scalbln(x, k)), fbits(ldexpf(y, k / 8)), fbits(scalbnf(y, k / 8)));
    printf("\n");
    for (int j = 0; j < 2 * N; j++) {
      double z = number(edge[j / 2] | (uint64_t)(j & 1) << 63); float w = fnumber(edgef[j / 2] | (uint32_t)(j & 1) << 31);
      for (int k = 0; k < 2; k++) printf(" %llx %x", bits(two[k](x, z)), fbits(twof[k](y, w)));
    }
    printf("\n");
  }
}

int main(void) {
  double v[40]; int n = 0; float f; char word[20];
  while (n < 40 && scanf("%lf", &v[n]) == 1) n++;
  if (scanf("%19s %f", word, &f) == 2) printf("%d numbers, %s %f\n", n, word, f);
  double sum = 0, square = 0;
  for (int i = 0; i < n; i++) sum += v[i], square += v[i] * v[i];
  qsort(v, n, sizeof *v, order);
  for (int i = 0; i < n; i++) printf("%.17g%c", v[i], i + 1 < n ? ' ' : '\n');
  double middle = 2.5, *found = bsearch(&middle, v, n, sizeof *v, order);
  printf("mean %.10f deviation %.10f median %g found %d\n", sum / n, sqrt((square - sum * sum / n) / (n - 1)), v[n / 2], found ? (int)(found - v) : -1);
  say("%f %5.2f %-12.3e| %g %a %+.0f %s %d %c %08.3f %E %G", 1.0 / 3, -2.345, 12345.678, 1e-5, 0.1, 2.5, "text", 42, 'x', 3.14159, 1e100, 1e-300);
  say("%d %f %d %f %d %f %d %f %d %f %d %f %f %f %f %f %f", 1, 1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5, 5.5, 6, 6.5, 7.5, 8.5, 9.5, 10.5, 11.5);
  say("%*.*f %f %f %f %f", 12, 3, M_PI, INFINITY, -INFINITY, sqrt(-1.0), fmod(1, 0));
  printf("%g %d %g %g %g %g %g %s %g %g %g %d\n", sum, 1, sum + 1, sum + 2, sum + 3, sum + 4, sum + 5, "six", sum + 6, sum + 7, sum + 8, 2);
  static const char *const text[] = {"3.25", "-1e-310", "0x1.8p3", "1e400", "  +7.5rest", "nan", "-inf", "none", "0.1", "123456789012345678901234567890", "2.2250738585072011e-308"};
  for (unsigned i = 0; i < sizeof text / sizeof *text; i++) {
    char *end, *endf;
    double x = strtod(text[i], &end); float y = strtof(text[i], &endf);
    printf("%s: %llx %d %x %d %llx\n", text[i], bits(x), (int)(end - text[i]), fbits(y), (int)(endf - text[i]), bits(atof(text[i])));
  }
  double x, y; int k;
  k = sscanf("1.5,2.5e3;17", "%lf,%lf;%d", &x, &y, &n); printf("%d %g %g %d\n", k, x, y, n);
  srand48(42); printf("%.17g %.17g %ld\n", drand48(), drand48(), lrand48());
  printf("%f %f\n", difftime(1000, 10), (double)(clock() >= 0));
  math();
  return (int)(sum / 10);
}

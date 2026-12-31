/* Every function of libm/, musl's math translated along with the program, on numbers at the edges and on pseudo-random
   ones. Results are printed with %a, so the two machines have to agree in every bit, the sign of a NaN included. run.py
   also compares each result with Python's math, which is glibc's, within a few units of the last place, and the Bessel
   functions, which Python does not have, with an integral and the Wronskian. */
#define _GNU_SOURCE   /* sincos */
#include <float.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

typedef double (*one)(double);
typedef double (*two)(double, double);
typedef float (*onef)(float);
typedef float (*twof)(float, float);
typedef double (*intone)(int, double);
typedef float (*intonef)(int, float);

static const struct { const char *name; one f; } ones[] = {
  {"sin", sin}, {"cos", cos}, {"tan", tan}, {"asin", asin}, {"acos", acos}, {"atan", atan},
  {"sinh", sinh}, {"cosh", cosh}, {"tanh", tanh}, {"asinh", asinh}, {"acosh", acosh}, {"atanh", atanh},
  {"exp", exp}, {"exp2", exp2}, {"expm1", expm1}, {"log", log}, {"log2", log2}, {"log10", log10}, {"log1p", log1p},
  {"cbrt", cbrt}, {"erf", erf}, {"erfc", erfc}, {"tgamma", tgamma}, {"lgamma", lgamma}, {"j0", j0}, {"j1", j1}, {"y0", y0},
  {"y1", y1}};
static const struct { const char *name; two f; } twos[] = {{"atan2", atan2}, {"pow", pow}, {"hypot", hypot}};
static const struct { const char *name; onef f; } onesf[] = {
  {"sinf", sinf}, {"cosf", cosf}, {"tanf", tanf}, {"asinf", asinf}, {"acosf", acosf}, {"atanf", atanf},
  {"sinhf", sinhf}, {"coshf", coshf}, {"tanhf", tanhf}, {"asinhf", asinhf}, {"acoshf", acoshf}, {"atanhf", atanhf},
  {"expf", expf}, {"exp2f", exp2f}, {"expm1f", expm1f}, {"logf", logf}, {"log2f", log2f}, {"log10f", log10f},
  {"log1pf", log1pf}, {"cbrtf", cbrtf}, {"erff", erff}, {"erfcf", erfcf}, {"tgammaf", tgammaf}, {"lgammaf", lgammaf},
  {"j0f", j0f}, {"j1f", j1f}, {"y0f", y0f}, {"y1f", y1f}};
static const struct { const char *name; twof f; } twosf[] = {{"atan2f", atan2f}, {"powf", powf}, {"hypotf", hypotf}};
static const struct { const char *name; intone f; } ints[] = {{"jn", jn}, {"yn", yn}};
static const struct { const char *name; intonef f; } intsf[] = {{"jnf", jnf}, {"ynf", ynf}};
static const int orders[] = {0, 1, 2, 3, 5, 10, 25, 100, -1, -2, -7};

/* zeros, ones, the smallest and the largest numbers, multiples of pi, where exp overflows and underflows, arguments of
   sin that take the long way of reduction, infinities and NaNs */
static const double edges[] = {
  0.0, -0.0, 1.0, -1.0, 0.5, -0.5, 2.0, -2.0, 3.0, 10.0, 0.1, 0.3, 0.7, 0.9999999999, 1.0000000001, 1e-5, 1e-10, 1e-20,
  1e-300, 0x1p-1022, 0x1p-1074, -0x1p-1074, 0x1.fffffffffffffp1023, -0x1.fffffffffffffp1023, 1e300, 1e22, 1e16, 1e15, 1e6,
  100.0, -100.0, 709.0, 709.78, 710.0, -708.0, -745.0, -746.0, 88.7, -103.9, 1023.0, 1024.0, -1075.0,
  0.7853981633974483, 1.5707963267948966, -1.5707963267948966, 3.141592653589793, 6.283185307179586, 0x1.921fb54442d18p+1,
  1e22 * 3.141592653589793, 2.718281828459045, 0.6931471805599453, 0x1p52, 0x1p53, 0x1p63, -0x1p63,
  INFINITY, -INFINITY, NAN, -NAN};
static const float edgesf[] = {FLT_MAX, -FLT_MAX, FLT_MIN, 0x1p-149f, -0x1p-149f, 88.7f, 89.0f, -103.9f, -104.0f, 1e-45f, 1e38f};
#define COUNT(a) (sizeof(a) / sizeof *(a))

static uint64_t state = 0x9E3779B97F4A7C15ull;
static uint64_t next(void) {
  state = state * 6364136223846793005ull + 1442695040888963407ull;
  return state ^ state >> 29;
}
/* a number with a random sign, an exponent between -e and e, and random bits */
static double any(int e) {
  uint64_t r = next();
  int exponent = (int)((r >> 52) % (2 * e + 1)) - e;
  uint64_t bits = (uint64_t)(1023 + exponent) << 52 | (r & 0xFFFFFFFFFFFFFull) | (next() & 1) << 63;
  double d;
  memcpy(&d, &bits, 8);
  return d;
}

int main(void) {
  for (size_t i = 0; i < COUNT(ones); i++) {
    for (size_t j = 0; j < COUNT(edges); j++) printf("%s(%a) = %a\n", ones[i].name, edges[j], ones[i].f(edges[j]));
    for (int k = 0; k < 60; k++) {
      double x = any(k < 30 ? 4 : 40);
      printf("%s(%a) = %a\n", ones[i].name, x, ones[i].f(x));
    }
  }
  for (size_t i = 0; i < COUNT(twos); i++) {
    for (size_t j = 0; j < COUNT(edges); j += 3)
      for (size_t k = 0; k < COUNT(edges); k += 3)
        printf("%s(%a, %a) = %a\n", twos[i].name, edges[j], edges[k], twos[i].f(edges[j], edges[k]));
    for (int k = 0; k < 100; k++) {
      double x = any(k < 50 ? 4 : 40), y = any(k < 50 ? 4 : 10);
      printf("%s(%a, %a) = %a\n", twos[i].name, x, y, twos[i].f(x, y));
    }
  }
  for (size_t i = 0; i < COUNT(onesf); i++) {
    for (size_t j = 0; j < COUNT(edges); j++) {
      float x = (float)edges[j];
      printf("%s(%a) = %a\n", onesf[i].name, x, onesf[i].f(x));
    }
    for (size_t j = 0; j < COUNT(edgesf); j++) printf("%s(%a) = %a\n", onesf[i].name, edgesf[j], onesf[i].f(edgesf[j]));
    for (int k = 0; k < 60; k++) {
      float x = (float)any(k < 30 ? 4 : 40);
      printf("%s(%a) = %a\n", onesf[i].name, x, onesf[i].f(x));
    }
  }
  for (size_t i = 0; i < COUNT(twosf); i++) {
    for (size_t j = 0; j < COUNT(edges); j += 3)
      for (size_t k = 0; k < COUNT(edges); k += 3) {
        float x = (float)edges[j], y = (float)edges[k];
        printf("%s(%a, %a) = %a\n", twosf[i].name, x, y, twosf[i].f(x, y));
      }
    for (int k = 0; k < 100; k++) {
      float x = (float)any(k < 50 ? 4 : 40), y = (float)any(k < 50 ? 4 : 10);
      printf("%s(%a, %a) = %a\n", twosf[i].name, x, y, twosf[i].f(x, y));
    }
  }
  for (size_t i = 0; i < COUNT(ints); i++)
    for (size_t j = 0; j < COUNT(orders); j++) {
      for (size_t k = 0; k < COUNT(edges); k++)
        printf("%s(%d, %a) = %a\n", ints[i].name, orders[j], edges[k], ints[i].f(orders[j], edges[k]));
      for (int k = 0; k < 20; k++) {
        double x = any(k < 10 ? 4 : 8);
        printf("%s(%d, %a) = %a\n", ints[i].name, orders[j], x, ints[i].f(orders[j], x));
      }
    }
  for (size_t i = 0; i < COUNT(intsf); i++)
    for (size_t j = 0; j < COUNT(orders); j++) {
      for (size_t k = 0; k < COUNT(edges); k++) {
        float x = (float)edges[k];
        printf("%s(%d, %a) = %a\n", intsf[i].name, orders[j], x, intsf[i].f(orders[j], x));
      }
      for (int k = 0; k < 20; k++) {
        float x = (float)any(k < 10 ? 4 : 8);
        printf("%s(%d, %a) = %a\n", intsf[i].name, orders[j], x, intsf[i].f(orders[j], x));
      }
    }
  /* the sign that lgamma leaves behind, in two ways, and sin and cos together */
  for (size_t j = 0; j < COUNT(edges); j++) {
    int sign = 7;
    double r = lgamma_r(edges[j], &sign);
    signgam = 7;
    double l = lgamma(edges[j]);
    printf("lgamma_r(%a) = %a with sign %d; lgamma gives %a and signgam %d\n", edges[j], r, sign, l, signgam);
    double sn, cs;
    float snf, csf;
    sincos(edges[j], &sn, &cs);
    sincosf((float)edges[j], &snf, &csf);
    printf("sincos(%a) = %a %a, sincosf %a %a\n", edges[j], sn, cs, snf, csf);
  }
  /* called by name, as a program does */
  double s = 0;
  for (int k = 0; k < 40; k++) {
    double x = any(3);
    s += sin(x) * cos(x) + exp(x) * log(fabs(x) + 1) + pow(fabs(x), 0.5) - atan2(x, 1) + (double)sinf((float)x)
         + erf(x) * tgamma(fabs(x) + 1) + j0(x) + jn(3, x) + lgamma(x);
  }
  printf("by name %a\n", s);
  return 0;
}

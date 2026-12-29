/* Static data, some with a value and some that starts as zero (gcc: .comm), and its parts at fixed places. Compiled twice,
   so that two files have static data of the same names; START makes it differ. */
#include <stdint.h>
typedef int64_t i64;
static i64 table[6] = {START, 2, 3, START + 4, 5, 6};
static i64 zeros[2000];
static struct { signed char a; short b; int c; i64 d[3]; } record;
static const short shorts[5] = {1, -2, START, -4, 5};
static int count;
static signed char byte;
int NAME(visible)[4];
extern i64 shared_zeros[2];              /* .comm in statics.s */

i64 NAME(elements)(i64 a, i64 b) {
  table[2] += a; table[5] ^= b; zeros[1999] += table[4]; zeros[3]--;
  count += (int)table[1]; byte++; NAME(visible)[2] += byte;
  return table[2] + table[5] + zeros[1999] * 3 + zeros[3] + shorts[1] * count + shorts[4] + NAME(visible)[2];
}
i64 NAME(fields)(i64 a, i64 b) {
  record.a += a; record.b ^= b; record.c -= (int)a; record.d[1] += b; record.d[2] = record.d[1] ^ record.c;
  return record.a + record.b + record.d[2] + (record.a > 0 ? record.c : 7);
}
i64 NAME(pointer)(i64 a, i64 b) {
  static i64 *last = 0;
  i64 *p = a & 1 ? &table[3] : &zeros[1000], *q = last;
  last = p; *p += b;
  return *p + (q ? *q : 0) + (p == q);
}
i64 NAME(counter)(i64 a, i64 b) {
  static int calls; static i64 best = START;
  calls++; if (a > best) best = a; else if (b < 0) best = START;
  shared_zeros[0] += calls;
  return calls * 1000003 + best + zeros[a & 1023] + (&zeros[1500] - &zeros[7]);
}

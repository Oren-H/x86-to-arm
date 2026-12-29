/* What gcc makes of copies of structs, arrays of variable length and single bits: rep movs, rep stos, leave, bt, bts, bsf.
   Compiled several times, with NAME for the names. */
typedef unsigned long u64;
#define FN __attribute__((noinline)) u64
struct big { u64 a[20]; };
struct odd { char c[77]; };
static struct big store[3];

FN NAME(structs)(u64 a, u64 b, u64 c, u64 d) {
  struct big x = {{a, b, c, d}}, y = x;
  y.a[c % 20] += b; store[a % 3] = y; x = store[b % 3];
  u64 r = 0;
  for (int i = 0; i < 20; i++) r = r * 31 + x.a[i] + y.a[i];
  store[d % 3] = (struct big){{0}};
  return r;
}
static struct odd __attribute__((noinline)) NAME(shifted)(const struct odd *p, int n) {
  struct odd q = *p;
  for (int i = 0; i < 77; i++) q.c[i] += n * i;
  return q;
}
FN NAME(odds)(u64 a, u64 b, u64 c, u64 d) {
  struct odd x;
  __builtin_memset(&x, (int)a, sizeof x);
  x.c[b % 77] = c;
  x = NAME(shifted)(&x, (int)d);
  u64 r = 0;
  for (int i = 0; i < 77; i++) r = r * 33 + (unsigned char)x.c[i];
  return r;
}
FN NAME(variable)(u64 a, u64 b, u64 c, u64 d) {
  int n = a % 60 + 1;
  u64 v[n], w[b % 9 + 1];
  for (int i = 0; i < n; i++) v[i] = c * i ^ d;
  for (unsigned i = 0; i < b % 9 + 1; i++) w[i] = v[i % n] + i;
  u64 r = 0;
  for (int i = 0; i < n; i++) r = r * 7 + v[n - 1 - i] + w[i % (b % 9 + 1)];
  return r;
}
FN NAME(bitset)(u64 a, u64 b, u64 c, u64 d) {
  u64 set[4] = {a, b, c, d};
  for (int i = 0; i < 40; i++) {
    unsigned k = (a >> (i % 50)) + i * d;
    if (set[k / 64 % 4] >> (k % 64) & 1) set[(k + 1) % 4] ^= 1ul << (k * 7 % 64);
    else set[k / 64 % 4] |= 1ul << (k % 64);
    set[i % 4] &= ~(1ul << (b + i) % 64);
  }
  return set[0] ^ set[1] * 3 ^ set[2] * 5 ^ set[3] * 7;
}
FN NAME(positions)(u64 a, u64 b, u64 c, u64 d) {
  u64 r = __builtin_ffsl(a) * 100 + __builtin_ffs((int)b);
  for (u64 x = c; x; x &= x - 1) r = r * 67 + __builtin_ctzl(x);
  for (unsigned x = (unsigned)d; x; x &= x - 1) r = r * 37 + __builtin_ctz(x);
  return r;
}
FN NAME(vowels)(u64 a, u64 b, u64 c, u64 d) {
  u64 v[4] = {a, b, c, d}; int n = 0;
  for (int i = 0; i < 32; i++)
    switch ((v[i / 8] >> (i % 8 * 8)) & 127) {
      case 'a': case 'e': case 'i': case 'o': case 'u': case 'A': case 'E': case 'I': case 'O': case 'U': n += i;
    }
  return n;
}

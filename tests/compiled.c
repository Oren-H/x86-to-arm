/* Compiled by gcc for x86-64 into tests/compiled.s, which is checked in (tests/run.py --compile makes it anew). */
#include <stdint.h>
typedef uint64_t u64; typedef uint32_t u32; typedef uint8_t u8;

u64 gcd(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }

u64 fib(u64 n) { n &= 15; return n < 2 ? n : fib(n - 1) + fib(n - 2); }

u32 collatz(u32 n) { u32 k = 0; while (n > 1 && k < 500) { n = n & 1 ? 3 * n + 1 : n / 2; k++; } return k; }

long order(long a, long b, unsigned long c, unsigned long d) {
  return (a < b) + 2 * (a <= b) + 4 * (c < d) + 8 * (c <= d) + 16 * ((int)a < (int)b) + 32 * ((u8)c < (u8)d)
       + 64 * ((short)a >= (short)b) + (a == b ? 1000 : 0);
}

/* FNV-1a over a buffer */
u64 hash(const u8 *p, u64 n) { u64 h = 0xcbf29ce484222325; for (u64 i = 0; i < n; i++) h = (h ^ p[i]) * 0x100000001b3; return h; }

void sort(int64_t *a, u64 n) {
  for (u64 i = 1; i < n; i++) {
    int64_t x = a[i]; u64 j = i;
    for (; j > 0 && a[j - 1] > x; j--) a[j] = a[j - 1];
    a[j] = x;
  }
}

/* CRC-32 with a table of 16 numbers in .rodata */
static const u32 nibble[16] = {
  0x00000000, 0x1db71064, 0x3b6e20c8, 0x26d930ac, 0x76dc4190, 0x6b6b51f4, 0x4db26158, 0x5005713c,
  0xedb88320, 0xf00f9344, 0xd6d6a3e8, 0xcb61b38c, 0x9b64c2b0, 0x86d3d2d4, 0xa00ae278, 0xbdbdf21c };
u32 crc32(const u8 *p, u64 n) {
  u32 c = ~0u;
  while (n--) { c ^= *p++; c = c >> 4 ^ nibble[c & 15]; c = c >> 4 ^ nibble[c & 15]; }
  return ~c;
}

/* a variable in .data and one in .bss */
u64 state = 88172645463325252; u64 calls;
u64 next(void) { calls++; state ^= state << 13; state ^= state >> 7; state ^= state << 17; return state + calls; }

int same(const char *s) { const char *t = "x86 to arm"; while (*s && *s == *t) s++, t++; return *s == *t; }

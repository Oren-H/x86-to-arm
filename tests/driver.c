/* Calls every test function with many arguments and prints the answers. It is built twice: for x86-64 with the original
   assembly, and for AArch64 with its translation (ARM is defined there). The two outputs have to be the same. */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
typedef uint64_t u64;

#ifdef ARM
extern u64 x86_call(void *f, void *stack_top, const u64 args[6]);
static _Alignas(16) unsigned char stack[1 << 16];
static u64 call(void *f, u64 a, u64 b, u64 c, u64 d) {
  u64 args[6] = {a, b, c, d, 0, 0};
  return x86_call(f, stack + sizeof stack, args);
}
#else
static u64 call(void *f, u64 a, u64 b, u64 c, u64 d) { return ((u64 (*)(u64, u64, u64, u64))f)(a, b, c, d); }
#endif

#define FUNCTIONS(X) X(gcd, 64) X(fib, 64) X(collatz, 32) X(order, 64) X(next, 64) \
  X(add128, 64) X(sub128, 64) X(mulmod, 64) X(keepcarry, 64) X(bits, 64) X(narrow, 64) X(memory, 64) \
  X(rot64, 64) X(rot32, 64) X(rot16, 64) X(rot8, 64) X(rotedge, 64) X(rotmem, 64) X(rotflags, 64) \
  X(rotloop, 64) X(rotx, 64) \
  X(dense, 64) X(machine, 64) X(apply, 64) X(through, 64) X(sw_dense, 32) X(sw_loop, 64) X(sw_nested, 32) X(sw_call, 64)
#define DECLARE(f, w) extern void f(void);
FUNCTIONS(DECLARE)
extern void hash(void), sort(void), crc32(void), same(void);

static u64 seed = 1;
static u64 rnd(void) { seed ^= seed << 13; seed ^= seed >> 7; seed ^= seed << 17; return seed; }
/* numbers near the ends of each width come often */
static u64 arg(void) {
  static const u64 edge[] = {0, 1, 2, 0x7f, 0x80, 0xff, 0x100, 0x7fff, 0x8000, 0xffff, 0x10000, 0x7fffffff, 0x80000000,
    0xffffffff, 0x100000000, 0x7fffffffffffffff, 0x8000000000000000, 0xffffffffffffffff};
  u64 r = rnd();
  switch (r >> 61) {
    case 0: case 1: case 2: return edge[(r >> 8) % (sizeof edge / sizeof *edge)] + (r & 3) - 1;
    case 3: return r & 0xff;
    case 4: return r >> 32;
    default: return rnd();
  }
}

#define MANY(f, w) for (int i = 0; i < 2000; i++) { \
  u64 a = arg(), b = i % 5 ? arg() : a, c = arg(), d = i % 7 ? arg() : c; \
  u64 r = call((void *)f, a, b, c, d); if (w == 32) r = (uint32_t)r; \
  printf(#f " %llx %llx %llx %llx = %llx\n", (long long)a, (long long)b, (long long)c, (long long)d, (long long)r); }

int main(void) {
  FUNCTIONS(MANY)
  for (int n = 0; n < 200; n++) {
    unsigned char buf[200]; int64_t v[40]; u64 sum = 0;
    for (int i = 0; i < 200; i++) buf[i] = rnd() >> 9;
    for (int i = 0; i < 40; i++) v[i] = arg();
    call((void *)sort, (u64)v, n % 41, 0, 0);
    for (int i = 0; i < 40; i++) sum = sum * 31 + v[i];
    printf("%d: hash %llx crc %x sort %llx\n", n, (long long)call((void *)hash, (u64)buf, n, 0, 0),
           (unsigned)call((void *)crc32, (u64)buf, n, 0, 0), (long long)sum);
  }
  static const char *const s[] = {"", "x86", "x86 to arm", "x86 to arm!", "arm"};
  for (int i = 0; i < 5; i++) printf("same %d\n", (int)call((void *)same, (u64)s[i], 0, 0, 0));
  return 0;
}

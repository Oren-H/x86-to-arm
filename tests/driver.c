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
  X(dense, 64) X(machine, 64) X(apply, 64) X(through, 64) X(sw_dense, 32) X(sw_loop, 64) X(sw_nested, 32) X(sw_call, 64) \
  X(quot64, 64) X(rem64, 64) X(quot32, 64) X(rem32, 64) X(both64, 64) X(floordiv, 64) X(gcd_signed, 64) \
  X(constants, 64) X(decimal, 64) X(extend, 64) X(idiv_rdx, 64) X(divide_const, 64) \
  X(imul64, 64) X(imul32, 64) X(mul64, 64) X(mul32, 64) X(mulbranch, 64) \
  X(high_signed, 64) X(high_unsigned, 64) X(halves, 64) X(high_mixed, 64) X(long7, 64) X(long10, 64) X(long1000, 64) \
  X(long_minus3, 64) X(long_powers, 64) X(long_big, 64) X(int_constants, 64) X(int_powers, 64) X(ulong_constants, 64) \
  X(digits, 64) X(year, 64) X(signext, 64) X(shift8, 64) X(shift16, 64) X(mulnarrow, 64) \
  X(bind_a, 64) X(bind_b, 64) X(uses_a, 64) X(uses_b, 64) X(jumps_a, 64) X(jumps_b, 64) \
  X(files_a, 64) X(files_b, 64) X(files_ab, 64) \
  X(offsets, 64) X(far, 64) X(commons, 64) X(by_table, 64) X(elements, 64) X(fields, 64) X(pointer, 64) X(counter, 64) \
  X(elements_O0, 64) X(fields_O0, 64) X(pointer_O0, 64) X(counter_O0, 64) \
  X(pointed, 64) X(called, 64) X(jumped, 64) X(walk, 64) X(lengths, 64) X(operate, 64) X(cells, 64) X(search, 64) \
  X(lengths_Os, 64) X(operate_Os, 64) X(cells_Os, 64) X(search_Os, 64) \
  X(copy_b, 64) X(over_b, 64) X(back_b, 64) X(fill_b, 64) X(once_b, 64) X(copy_w, 64) X(over_w, 64) X(back_w, 64) \
  X(fill_w, 64) X(once_w, 64) X(copy_l, 64) X(over_l, 64) X(back_l, 64) X(fill_l, 64) X(once_l, 64) X(copy_q, 64) \
  X(over_q, 64) X(back_q, 64) X(fill_q, 64) X(once_q, 64) X(first_q, 64) X(trail_q, 64) X(test_q, 64) \
  X(write_q, 64) X(first_l, 64) X(trail_l, 64) X(test_l, 64) X(write_l, 64) X(frame, 64) X(structs, 64) \
  X(odds, 64) X(variable, 64) X(bitset, 64) X(positions, 64) X(vowels, 64) X(structs_O0, 64) X(odds_O0, 64) \
  X(variable_O0, 64) X(bitset_O0, 64) X(positions_O0, 64) X(vowels_O0, 64) X(structs_Os, 64) X(odds_Os, 64) \
  X(variable_Os, 64) X(bitset_Os, 64) X(positions_Os, 64) X(vowels_Os, 64) \
  X(divb_all, 64) X(idivb_all, 64) X(divw_all, 64) X(idivw_all, 64) X(cwtd_all, 64) X(high_moves, 64) \
  X(high_adds, 64) X(high_logic, 64) X(high_compare, 64) X(high_one, 64) X(carry_b, 64) X(carry_w, 64) X(mul_flags, 64) X(swap_32, 64)
#define SMALL(X, O) \
  X(i8_divide##O, 64) X(i8_quotient##O, 64) X(i8_remainder##O, 64) X(i8_constants##O, 64) \
  X(u8_divide##O, 64) X(u8_quotient##O, 64) X(u8_remainder##O, 64) X(u8_constants##O, 64) \
  X(i16_divide##O, 64) X(i16_quotient##O, 64) X(i16_remainder##O, 64) X(i16_constants##O, 64) \
  X(u16_divide##O, 64) X(u16_quotient##O, 64) X(u16_remainder##O, 64) X(u16_constants##O, 64) \
  X(date##O, 64) X(gcd8##O, 32) X(gcd16##O, 32) X(second##O, 32) X(second_signed##O, 32) X(bytes##O, 32) \
  X(set_second##O, 32) X(blend##O, 32) X(flip_second##O, 32) X(rotate_four##O, 32) X(sum_four##O, 32) \
  X(count##O, 32) X(sizes##O, 64)
#define NARROW(X, O) \
  X(short_arith##O, 64) X(char_arith##O, 64) X(short_const##O, 64) X(char_const##O, 64) X(char_const2##O, 64) \
  X(char_quot5##O, 64) X(short_quot3##O, 64) X(short_quot10##O, 64) X(char_quot3##O, 64) X(short_powers##O, 64) \
  X(char_powers##O, 64) X(short_shift##O, 64) X(char_shift##O, 64) X(ushort_shift##O, 64) X(uchar_shift##O, 64) \
  X(short_div##O, 64) X(short_compare##O, 64) X(char_compare##O, 64) X(widen##O, 64) X(char_to_short##O, 64)
#define DECLARE(f, w) extern void f(void);
FUNCTIONS(DECLARE) NARROW(DECLARE,) NARROW(DECLARE, _O0) SMALL(DECLARE,) SMALL(DECLARE, _O0) SMALL(DECLARE, _Os)
#define BYTES(O) put##O(void), crc_step##O(void), swap16##O(void)
extern void BYTES(), BYTES(_O0), BYTES(_Os);
#define ARRAYS(O) sum_short##O(void), sum_char##O(void), max_short##O(void), dot##O(void), scale##O(void), fade##O(void)
extern void ARRAYS(), ARRAYS(_O0);
extern void hash(void), sort(void), crc32(void), same(void);
extern void idivq_all(void), idivl_all(void), idivq_self(void), idivl_self(void), both32(void);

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

/* The division of `high:low` by b, 2 * w bits by w, if x86-64 has no fault there: every number that f writes. */
static void divide(const char *name, void (*f)(void), int w, int n, u64 high, u64 low, u64 b) {
  __int128 a, q; int64_t c = w == 64 ? (int64_t)b : (int32_t)b;
  if (w == 64) a = (__int128)((unsigned __int128)high << 64 | low); else a = (int64_t)(high << 32 | (uint32_t)low);
  if (c == 0 || (c == -1 && w == 64 && a == (__int128)((unsigned __int128)1 << 127))) return;
  q = a / c;
  if (q != (w == 64 ? (__int128)(int64_t)q : (__int128)(int32_t)q)) return;
  u64 out[40] = {0};
  call((void *)f, high, low, b, (u64)out);
  printf("%s %llx %llx %llx =", name, (long long)high, (long long)low, (long long)b);
  for (int i = 0; i < n; i++) printf(" %llx", (long long)out[i]);
  printf("\n");
}

static void signed_division(void) {
  static const int64_t edge[] = {0, 1, 2, 3, 7, 10, 0x7ffffffe, 0x7fffffff, 0x80000000, 0x80000001, 0xffffffff, 0x100000000,
    INT64_MAX - 1, INT64_MAX, INT64_MIN, INT64_MIN + 1, -1, -2, -3, -7, -10, INT32_MIN, INT32_MIN + 1, -0x100000000};
  enum { N = sizeof edge / sizeof *edge };
  int random = 0;
  for (int i = 0; i < N * N + 3000; i++) {
    /* a / b; then a dividend made as q * b + r, which needs up to 128 bits, and those one below and above */
    if (i >= N * N) random = 1;
    int64_t a = random ? (int64_t)arg() : edge[i / N], b = random ? (int64_t)arg() : edge[i % N];
    __int128 r = b ? (__int128)(arg() % (b < 0 ? -(u64)b : (u64)b)) : 0, m = (__int128)a * b;
    divide("idivq_all", idivq_all, 64, 36, a >> 63, a, b);
    u64 j1 = rnd() << 32, j2 = rnd() << 32; /* upper halves that must not matter */
    divide("idivl_all", idivl_all, 32, 36, j1 | (uint32_t)((int32_t)a >> 31), a, b);
    for (int k = -1; k <= 1; k++) {
      __int128 n = k ? m + k : a < 0 != b < 0 ? m - r : m + r;
      divide("idivq_all", idivq_all, 64, 36, (u64)(n >> 64), (u64)n, b);
      divide("idivq_self", idivq_self, 64, 2, (u64)(n >> 64), (u64)n, (u64)n);
      int64_t l = (int64_t)(int32_t)a * (int32_t)b + (k ? k : (int32_t)b ? r % (int32_t)b : 0);
      divide("idivl_all", idivl_all, 32, 36, j1 | (uint32_t)(l >> 32), j2 | (uint32_t)l, b);
      divide("idivl_self", idivl_self, 32, 2, (u64)(l >> 32), (u64)l, (u64)l);
    }
    /* small high halves, for a division by rax itself */
    divide("idivq_self", idivq_self, 64, 2, (u64)(a >> 32), b, b);
    divide("idivl_self", idivl_self, 32, 2, (u64)(a % 100000), b, b);
    int32_t d = b;
    printf("both32 %x %x = %llx\n", (int)a, d, (long long)call((void *)both32, a, (u64)&d, 0, 0));
#define EDGE(f) printf(#f " %llx %llx = %llx\n", (long long)a, (long long)b, (long long)call((void *)f, a, b, 0, 0));
    EDGE(quot64) EDGE(rem64) EDGE(quot32) EDGE(rem32) EDGE(both64) EDGE(floordiv) EDGE(gcd_signed) EDGE(constants)
    EDGE(decimal) EDGE(extend) EDGE(idiv_rdx) EDGE(divide_const)
  }
}

/* the functions on arrays of short and signed char */
static void arrays(void) {
  for (int n = 0; n < 300; n++) {
    int16_t p[64]; int8_t q[64];
    for (int i = 0; i < 64; i++) p[i] = arg(), q[i] = arg();
    int k = arg();
#define EACH(O) \
    printf("arrays" #O " %d %llx %x", n, (long long)call((void *)sum_short##O, (u64)p, n % 65, 0, 0), \
           (unsigned)call((void *)sum_char##O, (u64)q, n % 65, 0, 0)); \
    printf(" %x %x", (int16_t)call((void *)max_short##O, (u64)p, n % 65, 0, 0), \
           (unsigned)call((void *)dot##O, (u64)p, (u64)q, n % 65, 0)); \
    call((void *)scale##O, (u64)p, n % 65, k, 0); call((void *)fade##O, (u64)q, n % 65, 0, 0); \
    for (int i = 0; i < 64; i++) printf(" %x %x", p[i], q[i]); \
    printf("\n");
    EACH() EACH(_O0)
#define SWAP(O) \
    call((void *)put##O, (u64)q, n % 65, k, 0); call((void *)swap16##O, (u64)p, n % 65, 0, 0); \
    printf("bytes" #O " %d %x", n, (unsigned)call((void *)crc_step##O, (u64)q, n % 65, 0, 0)); \
    for (int i = 0; i < 64; i++) printf(" %x %x", p[i], q[i]); \
    printf("\n");
    SWAP() SWAP(_O0) SWAP(_Os)
  }
}

int main(void) {
  FUNCTIONS(MANY)
  NARROW(MANY,)
  NARROW(MANY, _O0)
  SMALL(MANY,)
  SMALL(MANY, _O0)
  SMALL(MANY, _Os)
  arrays();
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
  signed_division();
  return 0;
}

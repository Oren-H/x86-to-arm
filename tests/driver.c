/* Calls every test function with many arguments and prints the answers. It is built twice: for x86-64 with the original
   assembly, and for AArch64 with its translation (ARM is defined there). The two outputs have to be the same. */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "floats.h"
#include "parity.h"
#include "atomics.h"
typedef uint64_t u64;

#ifdef ARM
extern u64 x86_call(void *f, void *stack_top, const u64 args[6]);
static _Alignas(16) unsigned char stack[1 << 16];
static u64 call(void *f, u64 a, u64 b, u64 c, u64 d) {
  u64 args[6] = {a, b, c, d, 0, 0};
  return x86_call(f, stack + sizeof stack, args);
}
/* with numbers of floating point, which stay in their registers: x86_call as a function that has them too */
static double call_direct(void *f, double a, float b, int64_t i, double c, float e) {
  u64 args[6] = {(u64)i};
  double (*volatile direct)(void *, void *, const u64 *, double, float, double, float) = (void *)x86_call;
  return direct(f, stack + sizeof stack, args, a, b, c, e);
}
#else
static u64 call(void *f, u64 a, u64 b, u64 c, u64 d) { return ((u64 (*)(u64, u64, u64, u64))f)(a, b, c, d); }
static double call_direct(void *f, double a, float b, int64_t i, double c, float e) {
  return ((double (*)(double, float, int64_t, double, float))f)(a, b, i, c, e);
}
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
#define PARITY_C(X, O) \
  X(par8##O) X(par16##O) X(par32##O) X(par64##O) X(par128##O) X(even32##O) X(even8##O) X(par_choose##O) X(par_choose8##O) \
  X(par_choose64##O) X(par_branch##O) X(par_branch8##O) X(par_mask##O) X(par_zero##O) X(par_popcount##O) X(lfsr##O) \
  X(par_bytes##O) X(hamming##O)
#define FLOATS_C(X, O) \
  X(f_poly##O) X(f_polyf##O) X(f_mixed##O) X(f_compare##O) X(f_comparef##O) X(f_choose##O) X(f_sign##O) X(f_root##O) X(f_from##O) \
  X(f_to##O) X(f_newton##O) X(f_mandel##O) X(f_struct##O) X(f_matrix##O) X(f_many##O) X(f_table##O) X(f_exponent##O) X(f_constants##O)
#define VECTORS_T(X, T) X(T##_add) X(T##_sub) X(T##_mul) X(T##_and) X(T##_shl) X(T##_shr) X(T##_shls) X(T##_shrs) X(T##_min) X(T##_max) \
  X(T##_eq) X(T##_neg) X(T##_abs) X(T##_mean) X(T##_mulc) X(T##_div)
#define VECTORS(X) VECTORS_T(X, v_i8) VECTORS_T(X, v_u8) VECTORS_T(X, v_i16) VECTORS_T(X, v_u16) VECTORS_T(X, v_i32) VECTORS_T(X, v_u32) \
  VECTORS_T(X, v_i64) VECTORS_T(X, v_u64) X(v_8to16) X(v_u8to32) X(v_16to64) X(v_u32to64) X(v_32to64) X(v_64to8) X(v_32to16) X(v_clip8) X(v_clip16) \
  X(v_swap) X(v_swap8) X(v_pairs) X(v_sum8) X(v_sum16) X(v_sum32) X(v_dot16) X(v_dot8) X(v_dot32) X(v_sad) X(v_xor) X(v_max16) X(v_min8) X(v_max32) \
  X(v_count) X(v_adds) X(v_addus) X(v_avg) X(v_mulhi) X(v_madd) X(v_sadw) X(v_pack) X(v_packd) X(v_bytes) X(v_words) X(v_insert) X(v_count2) X(v_mask) X(v_length)
#define VECTORS_F(X) X(v_itof) X(v_itod) X(v_ftoi) X(v_dtoi) X(v_ftod) X(v_dtof) X(v_stof)
#define ATOMICS_C(X, O) X(at_fetch##O, 64) X(at_quiet##O, 64) X(at_flags##O, 64) X(at_exchange##O, 64) X(at_others##O, 64)
#define DECLARE(f, w) extern void f(void);
#define DECLARE1(f) extern void f(void);
FLOATS(DECLARE1) INTEGERS(DECLARE1) VECTORS(DECLARE1) VECTORS_F(DECLARE1) FLOATS_C(DECLARE1,) FLOATS_C(DECLARE1, _O0) FLOATS_C(DECLARE1, _Os)
FUNCTIONS(DECLARE) NARROW(DECLARE,) NARROW(DECLARE, _O0) SMALL(DECLARE,) SMALL(DECLARE, _O0) SMALL(DECLARE, _Os)
PARITY(DECLARE1) PARITY_C(DECLARE1,) PARITY_C(DECLARE1, _O0) PARITY_C(DECLARE1, _Os)
ATOMICS(DECLARE) ATOMICS_C(DECLARE,) ATOMICS_C(DECLARE, _O0) ATOMICS_C(DECLARE, _Os)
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

/* Every low byte of the first argument, and with it every one of the second. */
#define EACH_BYTE(f) for (int i = 0; i < 1024; i++) { \
  u64 a = (arg() & ~0xffull) | (i & 0xff), b = (arg() & ~0xffull) | (i * 5 + (i >> 8) & 0xff), c = arg(), d = arg(); \
  printf(#f " %llx %llx %llx %llx = %llx\n", (long long)a, (long long)b, (long long)c, (long long)d, (long long)call((void *)f, a, b, c, d)); }

/* The bits of numbers for floating point, one double or two floats: the ends of the ranges, zeros, infinities, NaNs of both
   kinds, and sizes where conversions to integers round or have no answer. */
static u64 fbits(void) {
  static const u64 doubles[] = {0, 1, 0xfffffffffffff, 0x10000000000000, 0x7fefffffffffffff, 0x7ff0000000000000, 0x7ff8000000000000,
    0x7ff8000000000123, 0x7ff0000000000001, 0x7ff4000000000000, 0x3ff0000000000000, 0x3ff8000000000000, 0x4004000000000000,
    0x3fe0000000000000, 0x3fdfffffffffffff, 0x41dfffffffc00000, 0x41dfffffffe00000, 0x41e0000000000000, 0x41e0000000100000,
    0x41efffffffe00000, 0x41f0000000000000, 0x43e0000000000000, 0x43dfffffffffffff, 0x43f0000000000000, 0x43efffffffffffff, 0x47efffffe0000000,
    0x47effffff0000000, 0x3810000000000000, 0x36a0000000000000, 0x3690000000000000, 0x3ff0000010000000, 0x3ff0000030000000};
  static const uint32_t floats[] = {0, 1, 0x7fffff, 0x800000, 0x7f7fffff, 0x7f800000, 0x7fc00000, 0x7fc00123, 0x7f800001, 0x7fa00000, 0x3f800000,
    0x3fc00000, 0x40200000, 0x3f000000, 0x4effffff, 0x4f000000, 0x4f7fffff, 0x4f800000, 0x5effffff, 0x5f000000, 0x5f7fffff, 0x5f800000};
#define PICK(a) a[(r >> 8) % (sizeof a / sizeof *a)]
  u64 r = rnd(), sign = rnd() & 0x8000000080000000;
  switch (r >> 61) {
    case 0: case 1: sign &= ~0xffffffffull; return PICK(doubles) ^ sign;
    case 2: { u64 a = PICK(floats); r = rnd(); return (a << 32 | PICK(floats)) ^ sign; }
    case 3: return ((u64)(1023 - 3 + (r >> 8) % 70) << 52 | (rnd() >> 12)) ^ (sign & 1ull << 63);
    case 4: { double x = (int)(r >> 40) / 8.0; u64 b; memcpy(&b, &x, 8); return b; }
    case 5: { u64 a = 127 - 3 + (r >> 8) % 70; return (rnd() << 32 | a << 23 | (r >> 40 & 0x7fffff)) ^ sign; }
    case 6: return ((u64)(1023 - 160 + (r >> 8) % 320) << 52 | (rnd() >> 12)) ^ (sign & 1ull << 63);
    default: return rnd();
  }
}
#define FEW(f) for (int i = 0; i < 400; i++) { \
  u64 a = fbits(), b = i % 5 ? fbits() : a, c = fbits(), d = i % 7 ? fbits() : c; \
  if (i % 11 == 0) b = a ^ 0x8000000080000000; if (i % 13 == 0) c = a; \
  printf(#f " %llx %llx %llx %llx = %llx\n", (long long)a, (long long)b, (long long)c, (long long)d, (long long)call((void *)f, a, b, c, d)); }

/* Half a vector: numbers of one size, many of them near the ends of its range. */
static u64 vector_half(void) {
  int bits = 8 << (rnd() >> 62);
  u64 top = 1ull << (bits - 1), all = top * 2 - 1, v = 0;
  for (int i = 0; i < 64; i += bits) {
    u64 r = rnd(), edge[] = {0, 1, top - 1, top, top + 1, all, all - 1, top >> 1};
    v |= ((r >> 62 ? edge[(r >> 8) % 8] : r >> 20) & all) << i;
  }
  return v;
}
/* of x = b:a and y = d:c some are equal, and c is often a count for a shift */
#define PACKED(f) for (int i = 0; i < 400; i++) { \
  u64 a = vector_half(), b = vector_half(), c = i % 5 ? vector_half() : a ^ (rnd() & rnd() & rnd()), d = i % 7 ? vector_half() : b; \
  if (i % 3 == 0) c = rnd() % 70; if (i % 40 == 0) c = 1ull << (rnd() >> 58); \
  printf(#f " %llx %llx %llx %llx = %llx\n", (long long)a, (long long)b, (long long)c, (long long)d, (long long)call((void *)f, a, b, c, d)); }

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
  PARITY(EACH_BYTE)
  PARITY_C(EACH_BYTE,)
  PARITY_C(EACH_BYTE, _O0)
  PARITY_C(EACH_BYTE, _Os)
  ATOMICS(MANY)
  ATOMICS_C(MANY,) ATOMICS_C(MANY, _O0) ATOMICS_C(MANY, _Os)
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
  FLOATS(FEW)
  INTEGERS(PACKED)
  INTEGERS(FEW)
  VECTORS(PACKED)
  VECTORS_F(FEW)
  VECTORS_F(PACKED)
#define EACH_LEVEL(X) X() X(_O0) X(_Os)
#define LEVEL(O) for (int k = 0; k < 6; k++) { FLOATS_C(FEW, O) }
  EACH_LEVEL(LEVEL)
#define DIRECT(O) extern void f_direct##O(void); \
  for (int i = 1; i < 50; i++) printf("f_direct" #O " %d %a\n", i, call_direct((void *)f_direct##O, i * 0.7, 1.1f * i, i, 100.0 / i, -i));
  EACH_LEVEL(DIRECT)
  /* numbers that live over a call: the compiler for AArch64 has them in d8 to d15 */
  volatile double start = 0.3;
  double k[8]; for (int i = 0; i < 8; i++) k[i] = start * i;
  double k0 = k[0] + 1, k1 = k[1] + 1, k2 = k[2] + 1, k3 = k[3] + 1, k4 = k[4] + 1, k5 = k[5] + 1, k6 = k[6] + 1, k7 = k[7] + 1;
  u64 r = call((void *)fclobber, ~0ull / 3, 0, 0, 0);
  printf("fclobber %llx %a %a %a %a %a %a %a %a\n", (long long)r, k0, k1, k2, k3, k4, k5, k6, k7);
  return 0;
}

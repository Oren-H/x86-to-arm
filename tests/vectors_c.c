/* Loops on arrays of integers, which gcc makes into instructions on vectors, and some with the instructions by name.
   Each function takes numbers and returns one: it fills its arrays from them. */
#include <emmintrin.h>
#include <stdint.h>
#include <string.h>
typedef uint64_t u64;
#define N 67   /* not a multiple of a vector: the rest runs one by one */

__attribute__((noinline)) static void fill(void *p, int bytes, u64 a, u64 b) {
  unsigned char *c = p;
  for (int i = 0; i < bytes; i += 8) {
    memcpy(c + i, &a, bytes - i < 8 ? bytes - i : 8);
    a = i % 24 == 16 ? a * 6364136223846793005u + 1442695040888963407u : a << 7 | a >> 57;
    a ^= b;
  }
}
__attribute__((noinline)) static u64 sum(const void *p, int bytes) {
  const unsigned char *c = p;
  u64 h = bytes;
  for (int i = 0; i < bytes; i++) { h = h * 1099511628211u + c[i]; __asm__("" : "+r"(h)); }
  return h;
}

/* Each operation on each kind of number; `s` is a count of a shift that the compiler does not know. */
#define LOOP(name, T, e) \
  __attribute__((noinline)) static void name##_loop(T *restrict z, const T *restrict x, const T *restrict y, int s) { \
    for (int i = 0; i < N; i++) z[i] = (T)(e); } \
  u64 NAME(name)(u64 a, u64 b, u64 c, u64 d) { \
    T x[N], y[N], z[N]; fill(x, sizeof x, a, b); fill(y, sizeof y, c, d); \
    name##_loop(z, x, y, d % (8 * sizeof(T))); return sum(z, sizeof z); }
#define EACH(P, T, U) \
  LOOP(P##_add, T, x[i] + y[i]) LOOP(P##_sub, T, x[i] - y[i]) LOOP(P##_mul, T, x[i] * y[i]) LOOP(P##_and, T, (x[i] & ~y[i]) ^ (x[i] | 5)) \
  LOOP(P##_shl, T, x[i] << 3) LOOP(P##_shr, T, x[i] >> 5) LOOP(P##_shls, T, x[i] << s) LOOP(P##_shrs, T, x[i] >> s) \
  LOOP(P##_min, T, x[i] < y[i] ? x[i] : y[i]) LOOP(P##_max, T, x[i] > y[i] ? x[i] : y[i]) LOOP(P##_eq, T, x[i] == y[i] ? 7 : x[i]) \
  LOOP(P##_neg, T, -x[i] + 3) LOOP(P##_abs, T, (T)(x[i] < 0 ? -x[i] : x[i])) LOOP(P##_mean, T, ((U)x[i] + (U)y[i] + 1) >> 1) \
  LOOP(P##_mulc, T, x[i] * 13 + i) LOOP(P##_div, T, x[i] / 10)
EACH(v_i8, int8_t, int) EACH(v_u8, uint8_t, unsigned) EACH(v_i16, int16_t, int) EACH(v_u16, uint16_t, unsigned)
EACH(v_i32, int32_t, int64_t) EACH(v_u32, uint32_t, u64) EACH(v_i64, int64_t, int64_t) EACH(v_u64, uint64_t, u64)

/* From one size to another, and to and from floating point. */
#define CONVERT(name, T, S, e) \
  __attribute__((noinline)) static void name##_loop(T *restrict z, const S *restrict x) { for (int i = 0; i < N; i++) z[i] = (T)(e); } \
  u64 NAME(name)(u64 a, u64 b, u64 c, u64 d) { S x[N + 1]; T z[N]; fill(x, sizeof x, a ^ c, b ^ d); name##_loop(z, x); return sum(z, sizeof z); }
CONVERT(v_8to16, int16_t, int8_t, x[i]) CONVERT(v_u8to32, int32_t, uint8_t, x[i]) CONVERT(v_16to64, int64_t, int16_t, x[i])
CONVERT(v_u32to64, u64, uint32_t, x[i]) CONVERT(v_32to64, int64_t, int32_t, x[i]) CONVERT(v_64to8, uint8_t, u64, x[i] >> 9) CONVERT(v_32to16, int16_t, int32_t, x[i])
CONVERT(v_clip8, uint8_t, int16_t, x[i] < 0 ? 0 : x[i] > 255 ? 255 : x[i]) CONVERT(v_clip16, int16_t, int32_t, x[i] < -32768 ? -32768 : x[i] > 32767 ? 32767 : x[i])
CONVERT(v_itof, float, int32_t, x[i]) CONVERT(v_itod, double, int32_t, x[i]) CONVERT(v_ftoi, int32_t, float, x[i]) CONVERT(v_dtoi, int32_t, double, x[i])
CONVERT(v_ftod, double, float, x[i]) CONVERT(v_dtof, float, double, x[i]) CONVERT(v_stof, float, int16_t, x[i] * 0.5f)
CONVERT(v_swap, uint32_t, uint32_t, x[N - 1 - i]) CONVERT(v_swap8, uint8_t, uint8_t, x[N - 1 - i]) CONVERT(v_pairs, uint16_t, uint16_t, x[i ^ 1])

/* Reductions. */
#define REDUCE(name, T, R, start, e) \
  __attribute__((noinline)) static R name##_loop(const T *restrict x, const T *restrict y) { R r = start; for (int i = 0; i < N; i++) e; return r; } \
  u64 NAME(name)(u64 a, u64 b, u64 c, u64 d) { T x[N], y[N]; fill(x, sizeof x, a, b); fill(y, sizeof y, c, d); return name##_loop(x, y); }
REDUCE(v_sum8, uint8_t, uint32_t, 0, r += x[i]) REDUCE(v_sum16, int16_t, int32_t, 0, r += x[i]) REDUCE(v_sum32, int32_t, int64_t, 0, r += x[i])
REDUCE(v_dot16, int16_t, int32_t, 0, r += x[i] * y[i]) REDUCE(v_dot8, int8_t, int32_t, 0, r += x[i] * y[i]) REDUCE(v_dot32, uint32_t, u64, 0, r += (u64)x[i] * y[i])
REDUCE(v_sad, uint8_t, uint32_t, 0, r += x[i] < y[i] ? y[i] - x[i] : x[i] - y[i]) REDUCE(v_xor, uint8_t, uint8_t, 1, r ^= x[i] & y[i])
REDUCE(v_max16, int16_t, int16_t, -32768, r = x[i] > r ? x[i] : r) REDUCE(v_min8, uint8_t, uint8_t, 255, r = x[i] < r ? x[i] : r)
REDUCE(v_max32, int32_t, int32_t, INT32_MIN, r = x[i] > r ? x[i] : r) REDUCE(v_count, uint16_t, int64_t, 0, r += x[i] > y[i])

/* The instructions that gcc makes of no loop. */
#define TWO(name, e) \
  u64 NAME(name)(u64 a, u64 b, u64 c, u64 d) { \
    __m128i x = _mm_set_epi64x(b, a), y = _mm_set_epi64x(d, c), z = e; return sum(&z, sizeof z); }
TWO(v_adds, _mm_xor_si128(_mm_adds_epi8(x, y), _mm_subs_epi16(x, y))) TWO(v_addus, _mm_sub_epi64(_mm_adds_epu16(x, y), _mm_subs_epu8(x, y)))
TWO(v_avg, _mm_add_epi8(_mm_avg_epu8(x, y), _mm_avg_epu16(y, x))) TWO(v_mulhi, _mm_add_epi32(_mm_mulhi_epi16(x, y), _mm_mulhi_epu16(x, y)))
TWO(v_madd, _mm_madd_epi16(x, y)) TWO(v_sadw, _mm_sad_epu8(x, y)) TWO(v_pack, _mm_add_epi8(_mm_packs_epi16(x, y), _mm_packus_epi16(y, x)))
TWO(v_packd, _mm_packs_epi32(_mm_srai_epi32(x, 12), y)) TWO(v_bytes, _mm_or_si128(_mm_slli_si128(x, 5), _mm_srli_si128(y, 9)))
TWO(v_words, _mm_shufflelo_epi16(_mm_shufflehi_epi16(x, 0x93), 0x1e)) TWO(v_insert, _mm_insert_epi16(_mm_insert_epi16(x, c, 3), _mm_extract_epi16(y, 6), 7))
TWO(v_count2, _mm_sll_epi16(_mm_sra_epi32(x, _mm_and_si128(y, _mm_set_epi64x(-1, 63))), _mm_srli_epi64(y, 60)))
u64 NAME(v_mask)(u64 a, u64 b, u64 c, u64 d) {
  __m128i x = _mm_set_epi64x(b, a), y = _mm_set_epi64x(d, c);
  return _mm_movemask_epi8(x) + ((u64)_mm_movemask_epi8(_mm_cmpgt_epi8(x, y)) << 16) + ((u64)_mm_movemask_epi8(_mm_cmpeq_epi16(x, y)) << 32);
}
/* strlen with the instructions, on a string inside a buffer */
u64 NAME(v_length)(u64 a, u64 b, u64 c, u64 d) {
  char s[96]; fill(s, sizeof s, a | 0x0101010101010101, 0);
  for (int i = 0; i < 96; i++) s[i] |= 1;
  s[16 + b % 80] = 0; s[16 + c % 80] = 0; s[95] = 0;
  const char *p = s + d % 16;
  for (u64 n = 0;; n += 16) {
    int m = _mm_movemask_epi8(_mm_cmpeq_epi8(_mm_loadu_si128((const __m128i *)(p + n)), _mm_setzero_si128()));
    if (m) return n + __builtin_ctz(m);
  }
}

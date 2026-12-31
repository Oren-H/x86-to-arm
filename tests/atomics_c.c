/* The atomic operations of C11 as gcc writes them, for one thread: results, and flags where gcc uses those of the locked
   instruction. NAME gives the functions their names at each level of optimization. */
#include <stdatomic.h>
#include <stdint.h>
static _Atomic int8_t c;
static _Atomic uint16_t h;
static _Atomic int32_t i;
static _Atomic uint64_t l;
static _Atomic(char *) p;
static atomic_flag flag;
static _Atomic _Bool yes;

uint64_t NAME(at_fetch)(uint64_t a, uint64_t b) {
  atomic_store(&c, a); atomic_store(&h, a >> 3); atomic_store(&i, a); atomic_store_explicit(&l, a, memory_order_release);
  uint64_t r = (uint8_t)atomic_fetch_add(&c, b);
  r = r * 31 + atomic_fetch_add(&h, b); r = r * 31 + (uint32_t)atomic_fetch_add(&i, b); r = r * 31 + atomic_fetch_add(&l, b);
  r = r * 31 + (uint8_t)atomic_fetch_sub(&c, 5); r = r * 31 + atomic_fetch_sub(&h, b >> 7);
  r = r * 31 + (uint32_t)atomic_fetch_sub(&i, b >> 5); r = r * 31 + atomic_fetch_sub_explicit(&l, b >> 9, memory_order_relaxed);
  r = r * 31 + (uint8_t)atomic_fetch_or(&c, 9); r = r * 31 + atomic_fetch_and(&h, b); r = r * 31 + (uint32_t)atomic_fetch_xor(&i, b);
  r = r * 31 + atomic_fetch_xor(&l, a >> 3);
  return r * 31 + (uint8_t)c + h + (uint32_t)i + atomic_load_explicit(&l, memory_order_acquire);
}
uint64_t NAME(at_quiet)(uint64_t a, uint64_t b) {   /* no result is used */
  c = a; h = a; i = a; l = a;
  c += b; c |= 3; c ^= b; c &= 0x7d; h -= b; h |= b; h ^= 0x101; h &= ~b; h++;
  i += 1; i -= b; i |= 0x10010; i &= b | 0xffff; i ^= -1; i--; i++;
  l += b; l -= 77; l |= b >> 1; l ^= a << 9; l &= ~7ul; l--;
  return (uint8_t)c + ((uint64_t)h << 8) + ((uint64_t)(uint32_t)i << 24) ^ l;
}
uint64_t NAME(at_flags)(uint64_t a, uint64_t b) {
  uint64_t r = 0;
  i = a & 3; l = a % 5; h = b; c = b;
  r = r * 2 + (atomic_fetch_sub(&i, 1) == 1); r = r * 2 + (atomic_fetch_sub(&l, 1) == 1); r = r * 2 + (atomic_fetch_add(&i, 1) == -1);
  r = r * 2 + (atomic_fetch_add(&i, (int)b) + (int)b < 0); r = r * 2 + ((atomic_fetch_and(&h, 0xf0) & 0xf0) == 0);
  r = r * 2 + ((atomic_fetch_or(&c, (int8_t)(a & 0x81)) | (int8_t)(a & 0x81)) == 0); r = r * 2 + (atomic_fetch_xor(&i, (int)a) == (int)a);
  for (int k = 0; k < 20; k++) if (atomic_fetch_sub_explicit(&l, b >> 60, memory_order_acq_rel) == b >> 60) r += 1 << 20;
  r = r * 2 + !!(atomic_fetch_or(&i, 8) & 8); r = r * 2 + !!(atomic_fetch_and(&i, ~(1 << 31)) & (1 << 31));
  r = r * 2 + !!(atomic_fetch_xor(&l, 1ul << 40) & (1ul << 40)); r = r * 2 + !(atomic_fetch_or(&l, 1ul << 63) >> 63);
  r = r * 2 + !!(atomic_fetch_or(&h, 8) & 8); r = r * 2 + !!(atomic_fetch_xor(&h, 0x8000) & 0x8000);
  r = r * 2 + !!(atomic_fetch_or(&i, 1 << b % 32) & (1 << b % 32));
  return r * 31 + (uint32_t)i + l + h + (uint8_t)c;
}
uint64_t NAME(at_exchange)(uint64_t a, uint64_t b) {
  uint64_t r = 0;
  c = a; h = a; i = a; l = a;
  int8_t c1 = b % 3 ? b : a; uint16_t h1 = b % 5 ? b : a; int32_t i1 = b % 2 ? b : a; uint64_t l1 = b % 4 ? b : a;
  r = r * 31 + atomic_compare_exchange_strong(&c, &c1, 17); r = r * 31 + atomic_compare_exchange_strong(&h, &h1, b >> 20);
  r = r * 31 + atomic_compare_exchange_weak(&i, &i1, b >> 9); r = r * 31 + atomic_compare_exchange_strong(&l, &l1, b >> 1);
  r = r * 31 + (uint8_t)c1 + h1 + (uint32_t)i1 + l1;
  r = r * 31 + (uint8_t)atomic_exchange(&c, b >> 8); r = r * 31 + atomic_exchange(&h, b >> 9);
  r = r * 31 + (uint32_t)atomic_exchange(&i, b >> 10); r = r * 31 + atomic_exchange_explicit(&l, b >> 11, memory_order_relaxed);
  int o = i;   /* the loop of an operation that no instruction has */
  while (!atomic_compare_exchange_weak(&i, &o, o * 3 + 1)) r++;
  uint64_t m = l;
  while (m < b && !atomic_compare_exchange_weak_explicit(&l, &m, b, memory_order_release, memory_order_relaxed)) r++;
  return r * 31 + (uint8_t)c + h + (uint32_t)i + l;
}
uint64_t NAME(at_others)(uint64_t a, uint64_t b) {
  static char text[64];
  uint64_t r = atomic_flag_test_and_set(&flag);
  r = r * 2 + atomic_flag_test_and_set(&flag);
  atomic_flag_clear(&flag);
  atomic_thread_fence(memory_order_seq_cst); atomic_thread_fence(memory_order_acq_rel); atomic_signal_fence(memory_order_seq_cst);
  atomic_store(&yes, a & 1); r = r * 2 + yes; r = r * 2 + atomic_exchange(&yes, b & 1);
  atomic_store(&p, text + a % 64); r = r * 64 + (atomic_fetch_add(&p, 5) - text); r = r * 64 + (p - text);
  __sync_synchronize();
  return r * 2 + yes;
}

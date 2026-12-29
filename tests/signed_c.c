/* Signed division as gcc writes it: compiled into tests/signed_c.s, which is checked in (tests/run.py --compile makes it
   anew). Division by zero and the one quotient that does not fit are faults on x86-64, so they are kept away. */
#include <stdint.h>
typedef int64_t i64; typedef int32_t i32;
#define BAD(a, b, MIN) ((b) == 0 || ((a) == MIN && (b) == -1))

i64 quot64(i64 a, i64 b) { return BAD(a, b, INT64_MIN) ? 0 : a / b; }
i64 rem64(i64 a, i64 b) { return BAD(a, b, INT64_MIN) ? 0 : a % b; }
i64 quot32(i32 a, i32 b) { return BAD(a, b, INT32_MIN) ? 0 : a / b; }
i64 rem32(i32 a, i32 b) { return BAD(a, b, INT32_MIN) ? 0 : a % b; }

/* quotient and remainder of one division, an int as the divisor of a long, a memory operand */
i64 both64(i64 a, i32 b) { return BAD(a, b, INT64_MIN) ? 0 : a / b * 1000003 + a % b; }
i64 both32(i32 a, const i32 *b) { return BAD(a, *b, INT32_MIN) ? 0 : (i64)(a / *b) * 1000003 + a % *b; }

i64 floordiv(i64 a, i64 b) { if (BAD(a, b, INT64_MIN)) return 0; i64 q = a / b; return q * b != a && (a < 0) != (b < 0) ? q - 1 : q; }

i64 gcd_signed(i64 a, i64 b) { while (b != 0 && b != -1) { i64 t = a % b; a = b; b = t; } return a; }

/* by constants gcc divides without idiv */
i64 constants(i32 a, i64 b) { return (i64)(a / 10) * 100 + a % 10 + a / 16 + b / 8 + b % 32 + a / -7; }

i64 decimal(i32 n, i32 base) {
  if (base < 2) base = 10;
  i64 r = 0; do { r = r * 31 + n % base; n /= base; } while (n); return r;
}

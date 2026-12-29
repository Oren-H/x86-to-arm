/* Products of twice the width and division by constants, as gcc writes them: compiled into tests/wide_c.s, which is
   checked in (tests/run.py --compile makes it anew). gcc divides a long by a constant with imul with one operand. */
#include <stdint.h>
typedef int64_t i64; typedef int32_t i32; typedef uint64_t u64; typedef uint32_t u32;
typedef __int128 i128; typedef unsigned __int128 u128;

/* the high and the low half of 128 bits */
u64 high_signed(i64 a, i64 b) { return (u64)((i128)a * b >> 64); }
u64 high_unsigned(u64 a, u64 b) { return (u64)((u128)a * b >> 64); }
u64 halves(i64 a, i64 b, i32 c) { i128 p = (i128)a * b, q = (i128)b * c; return (u64)(p >> 64) * 31 + (u64)p + (u64)(q >> 64) * 7 - (u64)q; }
u64 high_mixed(i64 a, u32 b) { return (u64)((i128)a * b >> 64) ^ (u64)((i128)a * a >> 64); }

/* quotients and remainders of a long */
i64 long7(i64 a) { return a / 7 * 1000003 + a % 7; }
i64 long10(i64 a) { return a / 10 * 1000003 + a % 10; }
i64 long1000(i64 a) { return a / 1000 * 1000003 + a % 1000; }
i64 long_minus3(i64 a) { return a / -3 * 1000003 + a % -3; }
i64 long_powers(i64 a) { return a / 2 + 3 * (a % 2) + 5 * (a / 8) + 7 * (a % 1024) + 9 * (a / -16) + 11 * (a / ((i64)1 << 40)); }
i64 long_big(i64 a, i64 b) { return a / 1000000007 + b % 1234567890123; }

/* the same of an int */
i64 int_constants(i32 a) { return a / 7 + 3 * (i64)(a % 7) + 5 * (i64)(a / 10) + 7 * (i64)(a % 1000) + 11 * (i64)(a / -3) + 13 * (i64)(a % -3); }
i64 int_powers(i32 a) { return a / 2 + 3 * (i64)(a % 2) + 5 * (i64)(a / 8) + 7 * (i64)(a % 1024) + 9 * (i64)(a / -16); }

/* unsigned */
u64 ulong_constants(u64 a) { return a / 7 + 3 * (a % 10) + 5 * (a / 1000) + 7 * (a % 1000000007); }

/* the sum of the decimal digits, and the days of a date */
i64 digits(i64 n) { i64 s = 0; while (n) { s = s * 3 + n % 10; n /= 10; } return s; }
i64 year(i64 days) { i64 e = (days >= 0 ? days : days - 146096) / 146097, d = days - e * 146097; return (d - d / 1460 + d / 36524 - d / 146096) / 365 + e * 400; }

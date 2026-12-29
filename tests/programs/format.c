/* Functions with `...`: called by the program, and written in it, with the arguments in registers, on the stack, or both. */
#include <limits.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define NOT_INLINE __attribute__((noinline))

/* before the `...` come one to eight arguments, so va_list starts at each place */
#define SAY(n, ...) NOT_INLINE static void say##n(__VA_ARGS__, const char *f, ...) { \
  va_list a, b; va_start(a, f); va_copy(b, a); \
  printf("%d[", vprintf(f, a)); va_end(a); \
  char s[300]; int k = vsnprintf(s, sizeof s, f, b); va_end(b); printf("%d %s]\n", k, s); }
SAY(1, long x1) SAY(2, long x1, long x2) SAY(3, long x1, long x2, long x3) SAY(4, long x1, long x2, long x3, long x4)
SAY(5, long x1, long x2, long x3, long x4, long x5) SAY(6, long x1, long x2, long x3, long x4, long x5, long x6)
SAY(7, long x1, long x2, long x3, long x4, long x5, long x6, long x7)

/* takes n numbers out of the list and gives the rest to vprintf */
NOT_INLINE static long after(int n, const char *f, ...) {
  va_list a;
  long sum = 0;
  va_start(a, f);
  for (int i = 0; i < n; i++) sum = sum * 10 + va_arg(a, int);
  vfprintf(stdout, f, a);
  va_end(a);
  return sum;
}

int main(void) {
  printf("no argument\n");
  printf("%d %u %x %ld %lx %c %s %p %%\n", -1, -1u, 255, LONG_MIN, -1l, 'q', "text", (void *)0x1234);
  printf("%d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d\n", 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16);
  printf("%hhd %hd %d %ld %lld %zu %*d %-*d| %.*s %05d %+d %#x %#o\n", (char)200, (short)40000, 1 << 31, 1l << 40, LLONG_MAX,
         sizeof(long), 6, 42, 6, 42, 3, "abcdef", 42, 42, 42, 42);
#define REST "%d %s %ld %c %d %s %lu %d %x\n", 1, "two", 3l, '4', -5, "six", 7ul, 8, 9
  say1(1, REST); say2(1, 2, REST); say3(1, 2, 3, REST); say4(1, 2, 3, 4, REST); say5(1, 2, 3, 4, 5, REST);
  say6(1, 2, 3, 4, 5, 6, REST); say7(1, 2, 3, 4, 5, 6, 7, REST); say1(1, "nothing\n");
  for (int n = 0; n <= 8; n++) printf("%ld\n", after(n, "%d %d %d %d\n", 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12));

  char s[100], t[40], *p;
  int a, b, c, d, e = 8, f, g, n;
  long l;
  printf("%d ", sprintf(s, "%s-%d-%s-%d-%d-%d", "a", 1, "b", 2, 3, 4)); puts(s);
  printf("%d ", snprintf(t, (size_t)e, "%s-%d-%s-%d-%d-%d", "a", 1, "b", 2, 3, 4)); puts(t);
  printf("%d ", asprintf(&p, "%d+%d=%d %d %d %d", 1, 2, 3, 4, 5, 6)); puts(p); free(p);
  n = sscanf("1 22 333 -4 0x55 name 9999999999 6 7 rest", "%d %d %d %d %i %39s %ld %d %d", &a, &b, &c, &d, &e, t, &l, &f, &g);
  printf("%d: %d %d %d %d %d %s %ld %d %d\n", n, a, b, c, d, e, t, l, f, g);
  while ((n = scanf("%d%c", &a, t)) == 2) printf("%d after %d\n", t[0], a);
  printf("%d %d\n", n, fscanf(stdin, "%39s", t)); puts(t);
  fflush(stdout);
  dprintf(1, "%s %d %d %d %d %d\n", "directly", 1, 2, 3, 4, 5);
  return 0;
}

/* The ways in which a program can call a library: directly, at the end of a function, through pointers, with a comparison
   that the library calls back, and what has to be kept over a call. */
#define _GNU_SOURCE
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#define NOT_INLINE __attribute__((noinline))
typedef unsigned long u64;

/* A sum over the registers that a function has to keep, after calls of the library that use many of the others. */
u64 kept(const char *format);
__asm__(".globl kept\nkept:\n"
        "pushq %rbx\npushq %rbp\npushq %r12\npushq %r13\npushq %r14\npushq %r15\nsubq $8, %rsp\n"
        "movq %rsp, %rbx\nmovl $3, %ebp\nmovl $50, %r12d\nmovl $700, %r13d\nmovl $11000, %r14d\nmovl $130000, %r15d\n"
        "movl $5, %esi\nmovl $6, %edx\nxorl %eax, %eax\nmovq %rdi, 0(%rsp)\ncall printf@PLT\n"
        "movq 0(%rsp), %rdi\nsubq $40, %rsp\nmovq $7, 0(%rsp)\nmovq $8, 8(%rsp)\n"   // vprintf with a va_list made by hand
        "movl $0, 16(%rsp)\nmovl $176, 20(%rsp)\nmovq $0, 24(%rsp)\nmovq %rsp, 32(%rsp)\n"
        "leaq 16(%rsp), %rsi\nsubq $8, %rsp\ncall vprintf@PLT\naddq $48, %rsp\n"
        "movq 0(%rsp), %rdi\ncall strlen@PLT\n"
        "subq %rsp, %rbx\naddq %rbx, %rax\nleaq (%rax,%rbp,8), %rax\naddq %r12, %rax\naddq %r13, %rax\n"
        "addq %r14, %rax\naddq %r15, %rax\n"
        "addq $8, %rsp\npopq %r15\npopq %r14\npopq %r13\npopq %r12\npopq %rbp\npopq %rbx\nret\n");

NOT_INLINE static int at_end(const char *s) { return puts(s); }
NOT_INLINE static size_t at_end_if(const char *s, int n) { if (n > 3) return strlen(s); return n; }

static size_t (*const lengths[])(const char *) = {strlen, (size_t (*)(const char *))atol};
static struct { const char *name; int (*f)(int); } kinds[] = {
  {"alpha", isalpha}, {"digit", isdigit}, {"upper", isupper}, {"space", isspace}, {"punct", ispunct}};

/* more values than registers, all needed again after each call */
NOT_INLINE static u64 keep(u64 a, u64 b, u64 c, u64 d, u64 e, u64 f, u64 g, u64 h) {
  u64 i = a * 3 ^ b, j = c + d * 5, k = e ^ f << 3, l = g - h, m = a + h;
  a += strlen("abc"); b ^= (u64)abs((int)c); c += strtoul("77", 0, 8); d -= (u64)labs((long)e);
  i += toupper('a'); j ^= atoi("12"); k += strcmp("a", "b") < 0; l ^= strcspn("hello world", " "); m += random() * 0;
  return a ^ b * 3 ^ c * 5 ^ d * 7 ^ e * 11 ^ f * 13 ^ g * 17 ^ h * 19 ^ i * 23 ^ j * 29 ^ k * 31 ^ l * 37 ^ m * 41;
}

static int compared;
static int ints(const void *a, const void *b) {
  int x = *(const int *)a, y = *(const int *)b;
  compared++;
  return (x > y) - (x < y);
}
struct row { int n; int v[5]; char name[12]; };
/* sorts inside of a comparison */
static int rows(const void *a, const void *b) {
  struct row x = *(const struct row *)a, y = *(const struct row *)b;
  qsort(x.v, 5, sizeof(int), ints); qsort(y.v, 5, sizeof(int), ints);
  for (int i = 0; i < 5; i++) if (x.v[i] != y.v[i]) return x.v[i] < y.v[i] ? -1 : 1;
  return strcmp(x.name, y.name);
}

/* about 6 MB of the stack, with a call of the library in each step */
NOT_INLINE static u64 deep(int n) {
  char s[1000];
  memset(s, n, sizeof s);
  u64 r = n ? deep(n - 1) : 0;
  return r * 3 + (unsigned char)s[n % 1000] + strnlen(s, 1 + n % 7);
}

static void opening(const char *path, int flags) {
  errno = 0;
  int d = open(path, flags, 0600);
  printf("%s %x: %d %s\n", path, flags, d >= 0, strerror(errno));
  if (d >= 0) close(d);
}

static void bye(void) { fputs("bye\n", stderr); fflush(stdout); exit(42); }

int main(int argc, char **argv) {
  printf("%d arguments: %s %s; %s\n", argc, argv[1], argv[2], getenv("X86ARM_TEST"));
  at_end("at the end");
  printf("%zu %zu\n", at_end_if("four or more", argc + 2), at_end_if("less", 2));
  for (int i = 0; i < 2; i++) printf("%zu\n", lengths[i]("123"));
  printf("%d %d\n", lengths[argc - 3] == strlen, kinds[argc - 3].f == isdigit);
  for (unsigned i = 0; i < sizeof kinds / sizeof *kinds; i++) {
    printf("%s:", kinds[i].name);
    for (int c = 1; c < 127; c++) if (kinds[i].f(c)) printf(" %x", c);
    printf("\n");
  }
  printf("%lx\n", keep(1, 2, 3, 4, 5, 6, 7, 8));
  printf("%lx\n", keep(-1, 1ul << 63, 3, -4, 5, 1ul << 40, 7, -8));

  int v[100];
  srand(7);
  for (int i = 0; i < 100; i++) v[i] = rand() % 1000 - 500;
  qsort(v, 100, sizeof *v, ints);
  for (int i = 0; i < 100; i++) printf("%d%c", v[i], i % 20 == 19 ? '\n' : ' ');
  int found = 0;
  for (int k = -510; k < 510; k++) { int *p = bsearch(&k, v, 100, sizeof *v, ints); if (p) found += *p == k ? 1 : 1000; }
  printf("%d found, %d compared\n", found, compared);
  struct row r[40];
  for (int i = 0; i < 40; i++) {
    r[i].n = i;
    for (int j = 0; j < 5; j++) r[i].v[j] = rand() % 3;
    snprintf(r[i].name, sizeof r[i].name, "row%d", rand() % 100);
  }
  qsort(r, 40, sizeof *r, rows);
  for (int i = 0; i < 40; i++) printf("%d:%s%c", r[i].n, r[i].name, i % 10 == 9 ? '\n' : ' ');
  printf("%lx\n", deep(6000));

  div_t q = div(-17, argc + 2);
  ldiv_t lq = ldiv(-1000000000007, argc + 2);
  printf("%d %d %ld %ld\n", q.quot, q.rem, lq.quot, lq.rem);
  __int128 big = (__int128)v[3] << 70 | 12345, by = (__int128)v[90] * 1000000007;
  unsigned __int128 ub = big;
  printf("%lx %lx %lx %lx\n", (u64)(big / by), (u64)(big / by >> 64), (u64)(big % by), (u64)(big % by >> 64));
  printf("%lx %lx %lx %lx\n", (u64)(ub / 1234567), (u64)(ub / 1234567 >> 64), (u64)(ub % by), (u64)(ub % by >> 64));
  printf("%d %d\n", __builtin_popcountl(argc * 0x123456789abul), __builtin_popcount(argc * 77));

  opening("/nonexistent", O_RDONLY); opening("/", O_RDONLY | O_DIRECTORY); opening("/dev/null", O_RDONLY | O_DIRECTORY);
  opening("/dev/null", O_RDWR | O_CLOEXEC);
  opening("/dev/null", O_WRONLY | O_CREAT | O_EXCL); opening("/dev/null", O_RDWR | O_DIRECT);
  close(open("x86arm-mode.tmp", O_WRONLY | O_CREAT, 0700)); printf("%d\n", access("x86arm-mode.tmp", X_OK)); unlink("x86arm-mode.tmp");
  symlink("/dev/null", "x86arm-link.tmp"); opening("x86arm-link.tmp", O_RDONLY | O_NOFOLLOW);
  opening("x86arm-link.tmp", O_RDWR); unlink("x86arm-link.tmp"); opening("x86arm-link.tmp", O_RDONLY);
  char *end;
  errno = 0;
  long big_number = strtol("99999999999999999999 x", &end, 10);
  printf("%ld %s %d\n", big_number, end, errno == ERANGE);
  time_t t = 1000000000;
  struct tm tm;
  char s[80];
  strftime(s, sizeof s, "%Y-%m-%d %H:%M:%S", gmtime_r(&t, &tm));
  printf("%s %d\n", s, tm.tm_yday);
  printf("%lu\n", kept("kept %d %d\n"));
  opterr = 0;
  char *args[] = {"x", "-a", "-b", "value", "rest", 0};
  for (int o; (o = getopt(5, args, "ab:")) != -1;) printf("-%c %s\n", o, o == 'b' ? optarg : "");
  printf("%d\n", optind);
  bye();
}

/* Pointers as static data. Compiled twice, so that two files have strings, functions and data of the same names; START makes
   them differ. No result depends on an address. */
#include <stdint.h>
typedef int64_t i64;
#define TEXT2(x) #x
#define TEXT(x) TEXT2(x)
#define OWN static __attribute__((noinline, noclone))

static const char *const names[] = {"zero", "one" TEXT(START), "", "a longer name", "x\ty", "one" TEXT(START)};
i64 NAME(lengths)(i64 a, i64 b) {
  i64 r = 0;
  for (const char *p = names[(uint64_t)a % 6]; *p; p++) r = r * 131 + *p;
  for (int i = 0; i < 6; i++) if (b % (i + 2)) for (const char *p = names[i]; *p; p++) r += *p ^ i;
  return r;
}

OWN i64 add(i64 a, i64 b) { return a + b + START; }
OWN i64 sub(i64 a, i64 b) { return a - b; }
OWN i64 max(i64 a, i64 b) { return a > b ? a : b; }
i64 NAME(times)(i64 a, i64 b) { return a * b; }
static const struct { const char *name; i64 (*run)(i64, i64); int weight; } ops[] =
  {{"add", add, 3}, {"sub", sub, START}, {"times", NAME(times), 1}, {"max", max, 7}, {"add", add, -1}};
i64 NAME(operate)(i64 a, i64 b) {
  i64 r = 0;
  for (unsigned i = 0; i < 5; i++) if (ops[i].name[0] != "mas"[(uint64_t)b % 3]) r += ops[i].run(a, b) * ops[i].weight;
  return r;
}

static i64 grid[3][4] = {{1, 2, 3, 4}, {5, START, 7, 8}, {9, 10, 11, 12}};
static i64 *rows[] = {grid[2], &grid[0][1], grid[1], &grid[2][3]};
static i64 **chosen = &rows[1];
i64 NAME(cells)(i64 a, i64 b) {
  i64 r = **chosen;
  chosen = &rows[a & 3]; **chosen += b; rows[3] = a & 4 ? &grid[1][1] : &grid[2][3];
  for (int i = 0; i < 12; i++) r = r * 7 + grid[i / 4][i % 4];
  return r + *rows[3];
}

struct node { struct node *left, *right; i64 key; };
static struct node leaf1 = {0, 0, 10}, leaf2 = {0, 0, START}, inner = {&leaf1, &leaf2, 20}, leaf3 = {0, 0, 40};
static struct node root = {&inner, &leaf3, 30}, *tree = &root;
OWN i64 depth(const struct node *n, i64 k) { return !n ? 0 : 1 + 2 * depth(k < n->key ? n->left : n->right, k); }
i64 NAME(search)(i64 a, i64 b) { i64 r = depth(tree, a % 50) * 100 + depth(tree, b); leaf1.key += a & 1; return r; }

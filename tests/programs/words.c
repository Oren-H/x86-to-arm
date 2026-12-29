/* Counts the words of its input: getline, a hash table with malloc and realloc, qsort, printf. */
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct word { char *text; unsigned long count, first; struct word *next; };
static struct word **table;
static size_t size = 4, used;

static unsigned long hash(const char *s) { unsigned long h = 5381; while (*s) h = h * 33 ^ (unsigned char)*s++; return h; }

static void grow(void) {
  struct word **old = table;
  size_t n = size;
  size *= 2;
  table = calloc(size, sizeof *table);
  if (!table) { perror("calloc"); exit(3); }
  for (size_t i = 0; i < n; i++)
    for (struct word *w = old[i], *next; w; w = next) {
      next = w->next;
      w->next = table[hash(w->text) % size];
      table[hash(w->text) % size] = w;
    }
  free(old);
}

static void count(const char *s, unsigned long line) {
  struct word **p = &table[hash(s) % size];
  for (struct word *w = *p; w; w = w->next) if (strcmp(w->text, s) == 0) { w->count++; return; }
  struct word *w = malloc(sizeof *w);
  *w = (struct word){strdup(s), 1, line, *p};
  *p = w;
  if (++used > size) grow();
}

static int by_count(const void *a, const void *b) {
  const struct word *x = *(struct word *const *)a, *y = *(struct word *const *)b;
  if (x->count != y->count) return x->count < y->count ? 1 : -1;
  return strcmp(x->text, y->text);
}

int main(int argc, char **argv) {
  char *line = 0;
  size_t room = 0, n = 0;
  long got;
  unsigned long lines = 0, bytes = 0;
  table = calloc(size, sizeof *table);
  while ((got = getline(&line, &room, stdin)) > 0) {
    lines++; bytes += got;
    for (char *c = line; *c; c++) *c = isalnum((unsigned char)*c) ? tolower((unsigned char)*c) : ' ';
    for (char *w = strtok(line, " "); w; w = strtok(NULL, " ")) count(w, lines);
  }
  free(line);
  struct word **all = 0;
  for (size_t i = 0; i < size; i++)
    for (struct word *w = table[i]; w; w = w->next) {
      all = realloc(all, (n + 1) * sizeof *all);
      all[n++] = w;
    }
  qsort(all, n, sizeof *all, by_count);
  size_t show = argc > 1 ? strtoul(argv[1], 0, 10) : n;
  for (size_t i = 0; i < n && i < show; i++)
    printf("%5lu  %-20s first in line %lu, %zu letters%s\n", all[i]->count, all[i]->text, all[i]->first, strlen(all[i]->text),
           all[i]->count > 9 ? " *" : "");
  fprintf(stderr, "%lu lines, %lu bytes, %zu words\n", lines, bytes, n);
  return n % 200;
}

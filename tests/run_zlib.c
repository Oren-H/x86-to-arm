/* The program of tests/run_zlib.py: compresses and decompresses with zlib in many ways and says what came out. The two
   machines have to agree on every byte, so nothing here may depend on addresses, times or memory that was never set.

     run_zlib round FILE     compress with each setting (the results go to stdout, one after the other), and back again
     run_zlib damage FILE N  decompress N damaged versions of the compressed file in each format
     run_zlib big N          N million bytes, a piece at a time
     run_zlib rest FILE      the functions that neither the others nor zlib's own programs call
     run_zlib sums           checksums, and joined ones for lengths of more than 32 bits */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include "zlib.h"

#define MOST (4u << 20)
static unsigned char in[MOST], packed[MOST + MOST / 4 + 4096], broken[MOST + MOST / 4 + 8192], back[MOST + 1];

static uint64_t state;
static uint32_t rnd(void) { state = state * 6364136223846793005u + 1442695040888963407u; return state >> 33; }
static uint64_t hash(uint64_t h, const void *p, size_t n) {
  for (const unsigned char *c = p; n--; c++) h = (h ^ *c) * 0x100000001b3u;
  return h;
}
#define START 0xcbf29ce484222325u

/* One result a statement: C leaves open in which order the arguments of a call are computed. */
static void num(long r) { printf(" %ld", r); }

static size_t load(const char *name) {
  FILE *f = fopen(name, "rb");
  if (!f) { perror(name); exit(3); }
  size_t n = fread(in, 1, MOST, f);
  if (fgetc(f) != EOF) { fprintf(stderr, "%s is too long\n", name); exit(3); }
  fclose(f);
  return n;
}

static unsigned least(size_t a, size_t b) { return a < b ? a : b; }

/* level, strategy, bits of the window (negative: no header, more than 15: gzip), memory, bytes in and out at a time */
static const struct { int level, strategy, bits, memory, take, give; } settings[] = {
  {0, 0, 15, 8, 50000, 7000}, {1, 0, 15, 8, 50000, 7000}, {2, 0, 31, 8, 4096, 4096}, {3, 0, -15, 8, 1 << 20, 1 << 20},
  {4, 0, 15, 9, 333, 77}, {5, 0, 31, 8, 65536, 65535}, {6, 0, 15, 8, 50000, 7000}, {7, 0, -15, 8, 8191, 100000},
  {8, 0, 15, 7, 32768, 512}, {9, 0, 31, 9, 50000, 7000}, {-1, 0, 15, 8, 1 << 20, 1 << 20},
  {6, Z_FILTERED, 15, 8, 50000, 7000}, {6, Z_HUFFMAN_ONLY, 15, 8, 50000, 7000}, {6, Z_RLE, 31, 8, 50000, 7000},
  {6, Z_FIXED, -15, 8, 50000, 7000}, {1, Z_FILTERED, 15, 8, 1000, 1000}, {9, Z_RLE, 15, 1, 50000, 7000},
  {6, 0, 9, 8, 50000, 7000}, {9, 0, 10, 1, 50000, 7000}, {1, 0, -9, 1, 50000, 7000}, {3, 0, 28, 2, 50000, 7000},
  {0, 0, -12, 1, 777, 50000}, {9, 0, -15, 9, 3, 5}, {6, 0, 47, 8, 1, 1}};   /* 47 is not allowed: an error */
#define SETTINGS (sizeof settings / sizeof *settings)

/* flush: now and then a flush of each kind between the pieces */
static int pack(size_t n, int k, int flush, size_t *size) {
  z_stream s;
  memset(&s, 0, sizeof s);
  int r = deflateInit2(&s, settings[k].level, Z_DEFLATED, settings[k].bits, settings[k].memory, settings[k].strategy);
  *size = 0;
  if (r != Z_OK) return r;
  s.next_in = in; s.next_out = packed;
  static const int kinds[] = {Z_NO_FLUSH, Z_PARTIAL_FLUSH, Z_NO_FLUSH, Z_SYNC_FLUSH, Z_FULL_FLUSH, Z_BLOCK, Z_NO_FLUSH};
  for (unsigned i = 0; r == Z_OK || r == Z_BUF_ERROR; i++) {
    s.avail_in = least(settings[k].take, n - s.total_in);
    s.avail_out = least(settings[k].give, sizeof packed - s.total_out);
    if (!s.avail_out) { r = 99; break; }
    r = deflate(&s, s.total_in + s.avail_in == n ? Z_FINISH : flush ? kinds[i % 7] : Z_NO_FLUSH);
  }
  *size = s.total_out;
  int e = deflateEnd(&s);
  return r == Z_STREAM_END ? e : r;
}

/* Decompresses `size` bytes at `p`, and says how it ended. After an error it looks for the next place to go on, once. */
static int unpack(const unsigned char *p, size_t size, int bits, unsigned take, unsigned give, int loud, size_t *n) {
  z_stream s;
  memset(&s, 0, sizeof s);
  int r = inflateInit2(&s, bits), again = 0;
  if (r != Z_OK) return r;
  s.next_in = (unsigned char *)p; s.next_out = back;
  for (;;) {
    size_t used = s.next_in - p, made = s.next_out - back;
    s.avail_in = least(take, size - used);
    s.avail_out = least(give, sizeof back - made);
    r = inflate(&s, Z_NO_FLUSH);
    if (r == Z_OK && (s.next_in != p + used || s.next_out != back + made)) continue;
    if (loud) printf(" %d %s at %zu, %zu", r, s.msg ? s.msg : "-", (size_t)(s.next_in - p), (size_t)(s.next_out - back));
    if (r != Z_DATA_ERROR || again++) break;
    int q = inflate(&s, Z_NO_FLUSH);   /* the same error again */
    if (loud) printf(" again %d", q);
    s.avail_in = size - (s.next_in - p);
    q = inflateSync(&s);
    if (loud) printf(" sync %d %zu", q, (size_t)(s.next_in - p));
    if (q != Z_OK) break;
  }
  *n = s.next_out - back;
  inflateEnd(&s);
  return r;
}

/* The other way to decompress data without a header: zlib asks for the input and gives the output, both by a callback. */
struct flow { const unsigned char *p; size_t left, made; unsigned take; };

static unsigned pull(void *d, unsigned char **p) {
  struct flow *f = d;
  unsigned n = least(f->left, f->take);
  *p = (unsigned char *)f->p; f->p += n; f->left -= n;
  return n;
}

static int push(void *d, unsigned char *p, unsigned n) {
  struct flow *f = d;
  if (n > sizeof back - f->made) return 1;
  memcpy(back + f->made, p, n); f->made += n;
  return 0;
}

static int called_back(const unsigned char *p, size_t size, unsigned take, int loud, size_t *n) {
  static unsigned char window[32768];
  z_stream s;
  memset(&s, 0, sizeof s);
  struct flow f = {p, size, 0, take};
  int r = inflateBackInit(&s, 15, window);
  if (r == Z_OK) r = inflateBack(&s, pull, &f, push, &f);
  if (loud) printf(" %d %s at %zu, %zu", r, s.msg ? s.msg : "-", (size_t)(f.p - p) - (s.next_in ? s.avail_in : 0), f.made);
  *n = f.made;
  inflateBackEnd(&s);
  return r;
}

static int round_trips(const char *name) {
  size_t n = load(name), size, m;
  int wrong = 0;
  for (unsigned k = 0; k < SETTINGS; k++) for (int flush = 0; flush < 2; flush++) {
    int r = pack(n, k, flush, &size);
    fprintf(stderr, "%d %d %d %zu", r, settings[k].bits, flush, size);
    if (r == Z_OK) {
      fwrite(packed, 1, size, stdout);
      unsigned take = settings[(k + 5) % SETTINGS].take, give = settings[(k + 5) % SETTINGS].give;
      memset(back, 0, n);
      r = unpack(packed, size, settings[k].bits, take, give, 0, &m);
      int same = r == Z_STREAM_END && m == n && !memcmp(in, back, n);
      wrong += !same;
      fprintf(stderr, " back %d %zu %s", r, m, same ? "same" : "WRONG");
      if (settings[k].bits < 0) {
        memset(back, 0, n);
        r = called_back(packed, size, take, 0, &m);
        same = r == Z_STREAM_END && m == n && !memcmp(in, back, n);
        wrong += !same;
        fprintf(stderr, ", called back %d %zu %s", r, m, same ? "same" : "WRONG");
      }
    }
    fputc('\n', stderr);
  }
  uLongf length = sizeof packed, l = sizeof back;
  int r = compress(packed, &length, in, n), q = uncompress(back, &l, packed, length);
  fprintf(stderr, "compress %d %lu of %lu, uncompress %d %lu\n", r, length, compressBound(n), q, l);
  return wrong ? 1 : 0;
}

static void damage(const char *name, int times) {
  static const int which[] = {6, 5, 7, 12, 14, 17};
  size_t n = load(name), size, m;
  for (int w = 0; w < 6; w++) {
    int k = which[w], bits = settings[k].bits;
    if (pack(n, k, w & 1, &size) != Z_OK) exit(4);
    state = 1000 + w;
    for (int i = 0; i < times; i++) {
      memcpy(broken, packed, size);
      size_t z = size, near = i & 1 ? least(size, 200) : size, a = rnd() % near;   /* half of them near the start */
      int kind = rnd() % 6;
      switch (kind) {
        case 0: broken[a] ^= 1 << rnd() % 8; break;
        case 1: broken[a] = rnd(); break;
        case 2: z = a; break;                                                  /* cut off */
        case 3: memmove(broken + a, broken + a + 1, size - a - 1); z--; break; /* a byte lost */
        case 4: memmove(broken + a + 1, broken + a, size - a); broken[a] = rnd(); z++; break;
        case 5: for (size_t j = a; j < size && j < a + 20; j++) broken[j] = rnd(); break;
      }
      memset(back, 0, least(sizeof back, 4 * n + 1000));
      printf("%d.%d %d %zu:", w, i, kind, a);
      int r = unpack(broken, z, bits, i % 3 ? 1 << 20 : 100, i % 5 ? 1 << 20 : 77, 1, &m);
      printf(" = %d %zu %016lx\n", r, m, (unsigned long)hash(START, back, m));
      if (bits < 0) {
        r = called_back(broken, z, i % 3 ? 1 << 20 : 100, 1, &m);
        printf(" = %d %zu %016lx\n", r, m, (unsigned long)hash(START, back, m));
      }
      if (i % 8 == 0) {   /* the same as a file; a file that is not gzip is read as it is */
        FILE *f = fopen("damaged.gz", "wb");
        fwrite(broken, 1, z, f); fclose(f);
        gzFile g = gzopen("damaged.gz", "rb");
        int e, got; size_t all = 0; uint64_t h = START;
        while ((got = gzread(g, back, 10000)) > 0) { h = hash(h, back, got); all += got; }
        const char *text = gzerror(g, &e);
        printf("  file %d %zu %016lx %d %s", got, all, (unsigned long)h, e, text); num(gzeof(g)); num(gzclose(g)); puts("");
      }
    }
  }
  unlink("damaged.gz");
}

/* A piece of text, runs and noise in turn, so that no part of the file is like the one before. */
static void piece(unsigned char *p, size_t n) {
  size_t i = 0;
  while (i < n) {
    uint32_t x = rnd(), length = 1 + rnd() % 300;
    for (uint32_t j = 0; j < length && i < n; j++, i++)
      p[i] = x % 4 == 0 ? rnd() : x % 4 == 1 ? x >> 8 : x % 4 == 2 && i > 5000 ? p[i - 1 - (x >> 8) % 5000] : "etaoin shrdlu\n"[rnd() % 14];
  }
}

static int big(size_t millions) {
  int wrong = 0;
  for (int level = 1; level <= 6; level += 5) {
    z_stream d, i;
    memset(&d, 0, sizeof d); memset(&i, 0, sizeof i);
    deflateInit2(&d, level, Z_DEFLATED, 31, 8, 0); inflateInit2(&i, 31);
    uint64_t h = START;
    uLong before = crc32(0, 0, 0), after = before;
    int r = Z_OK, q = Z_OK;
    state = 42;
    for (size_t k = 1; k <= millions; k++) {
      piece(in, 1000000);
      before = crc32(before, in, 1000000);
      d.next_in = in; d.avail_in = 1000000;
      do {
        d.next_out = packed; d.avail_out = 65536;
        r = deflate(&d, k == millions ? Z_FINISH : Z_NO_FLUSH);
        size_t z = d.next_out - packed;
        h = hash(h, packed, z);
        i.next_in = packed; i.avail_in = z;
        while (z && (i.avail_in || !i.avail_out)) {
          i.next_out = back; i.avail_out = 100000;
          q = inflate(&i, Z_NO_FLUSH);
          after = crc32(after, back, i.next_out - back);
          if (q != Z_OK) break;
        }
      } while (!d.avail_out && r != Z_STREAM_END);
    }
    int same = r == Z_STREAM_END && q == Z_STREAM_END && before == after && i.total_out == d.total_in;
    wrong += !same;
    printf("level %d: %lu -> %lu -> %lu, %016lx, crc %lx %s\n", level, d.total_in, d.total_out, i.total_out, (unsigned long)h,
           after, same ? "same" : "WRONG");
    deflateEnd(&d); inflateEnd(&i);
  }
  return wrong ? 1 : 0;
}

static void sums(void) {
  state = 7;
  for (int i = 0; i < 100000; i++) in[i] = rnd();
  for (int i = 0; i < 3000; i++) {
    unsigned at = rnd() % 64, n = i < 1000 ? i : rnd() % 90000, m = rnd() % (n + 1);
    uLong c = crc32(rnd(), in + at, n), a = adler32(i & 1, in + at, n);
    uLong c1 = crc32(0, in + at, m), c2 = crc32(0, in + at + m, n - m), a1 = adler32(1, in + at, m), a2 = adler32(1, in + at + m, n - m);
    z_off_t far = (z_off_t)rnd() << (rnd() % 30);
    printf("%lx %lx %d %d %lx %lx\n", c, a, crc32_combine(c1, c2, n - m) == crc32(0, in + at, n),
           adler32_combine(a1, a2, n - m) == adler32(1, in + at, n), crc32_combine(c, c2, far), adler32_combine(a, a2, far));
  }
}

static void show(const char *what, int r, const void *p, size_t n) {
  printf("%s: %d %zu %016lx\n", what, r, n, (unsigned long)hash(START, p, n));
}

/* One stream that uses what a stream can do: a header, a dictionary, copies, other parameters, bits of its own. */
static void streams(size_t n) {
  static unsigned char dictionary[32768], other[MOST];
  z_stream s, t;
  unsigned pending, length;
  int bits, r;
  for (int bitsw = 15; bitsw >= -15; bitsw -= 30) for (int level = 1; level < 10; level += 2) {
    memset(&s, 0, sizeof s);
    r = deflateInit2(&s, level, Z_DEFLATED, bitsw, 8, 0);
    printf("tune %d", deflateTune(&s, 5 + level, 20, 40, 60));
    printf(" dictionary %d", deflateSetDictionary(&s, in, least(n, 3000)));
    if (bitsw < 0) printf(" prime %d", deflatePrime(&s, 5, 21));
    printf(" bound %lu\n", deflateBound(&s, n));
    s.next_in = in; s.avail_in = n / 2; s.next_out = packed; s.avail_out = sizeof packed;
    r = deflate(&s, Z_NO_FLUSH);
    int q = deflatePending(&s, &pending, &bits);
    printf("half %d %d %u %d %lu", r, q, pending, bits, s.total_out);
    q = deflateGetDictionary(&s, dictionary, &length);
    show(" dictionary", q, dictionary, length);
    size_t so_far = s.total_out;
    q = deflateCopy(&t, &s);
    memcpy(other, packed, least(so_far, sizeof other));
    r = deflateParams(&s, 10 - level, level % 4);
    s.avail_in = n - n / 2;
    r = deflate(&s, Z_FINISH);
    show("whole", r, packed, s.total_out);
    t.next_out = other + so_far; t.avail_out = sizeof other - so_far; t.avail_in = n - n / 2;
    r = deflate(&t, Z_FINISH);
    printf("copy %d", q); show("", r, other, t.total_out);
    size_t size = t.total_out;
    printf("end %d", deflateReset(&t));
    t.next_in = in; t.avail_in = least(n, 2000); t.next_out = packed; t.avail_out = sizeof packed;
    r = deflate(&t, Z_FINISH);
    show(" again", r, packed, t.total_out);
    num(deflateResetKeep(&t)); num(deflateEnd(&t)); num(deflateEnd(&s)); puts("");

    memset(&s, 0, sizeof s);
    r = inflateInit2(&s, bitsw);
    s.next_in = other; s.avail_in = size; s.next_out = back; s.avail_out = sizeof back;
    if (bitsw < 0) {   /* the five bits in front are not part of the data */
      r = inflatePrime(&s, 3, other[0] >> 5); s.next_in++; s.avail_in--;
      printf("prime %d dictionary %d ", r, inflateSetDictionary(&s, in, least(n, 3000)));
    } else {
      r = inflate(&s, Z_NO_FLUSH);
      printf("needs %d %lx, %d ", r, s.adler, inflateSetDictionary(&s, in, least(n, 3000)));
    }
    s.avail_out = least(n / 3, sizeof back);
    r = inflate(&s, Z_NO_FLUSH);
    q = inflateGetDictionary(&s, dictionary, &length);
    num(inflateCodesUsed(&s)); num(inflateMark(&s));
    show("third", q, dictionary, length);
    q = inflateCopy(&t, &s);
    s.avail_out = sizeof back - s.total_out;
    r = inflate(&s, Z_NO_FLUSH);
    printf("%s ", s.total_out == n && !memcmp(in, back, n) ? "same" : "WRONG");
    show("whole", r, back, s.total_out);
    memset(back + t.total_out, 0, least(n - t.total_out, 100000));
    t.avail_out = sizeof back - t.total_out;
    r = inflate(&t, Z_NO_FLUSH);
    printf("copy %d %s ", q, t.total_out == n && !memcmp(in, back, n) ? "same" : "WRONG");
    show("", r, back, t.total_out);
    q = inflateReset(&t);
    num(q); num(inflateResetKeep(&t)); num(inflateEnd(&t)); num(inflateEnd(&s)); puts("");
  }
}

static void header(size_t n) {
  static unsigned char extra[300], name[100], comment[100];
  z_stream s;
  gz_header h = {.text = 1, .time = 1234567890, .os = 3, .extra = in, .extra_len = least(n, 250), .name = (Bytef *)"a name",
                 .comment = (Bytef *)"what it is about", .hcrc = 1};
  memset(&s, 0, sizeof s);
  deflateInit2(&s, 6, Z_DEFLATED, 31, 8, 0);
  int r = deflateSetHeader(&s, &h);
  s.next_in = in; s.avail_in = n; s.next_out = packed; s.avail_out = sizeof packed;
  printf("header %d", r);
  r = deflate(&s, Z_FINISH);
  size_t size = s.total_out;
  show("", r, packed, size);
  deflateEnd(&s);
  for (int check = 0; check < 2; check++) {
    memset(&s, 0, sizeof s); memset(&h, 0, sizeof h);
    h.extra = extra; h.extra_max = sizeof extra; h.name = name; h.name_max = sizeof name; h.comment = comment; h.comm_max = 9;
    comment[9] = 0;
    inflateInit2(&s, 47);
    num(inflateGetHeader(&s, &h)); num(inflateValidate(&s, check));
    packed[size - 6] ^= 1;   /* wrong the first time, when nobody looks at it */
    s.next_in = packed; s.avail_in = size; s.next_out = back; s.avail_out = sizeof back;
    r = inflate(&s, Z_FINISH);
    printf("%d %lu %d %d %s %s %d %s ", h.text, h.time, h.os, h.hcrc, name, comment, h.done, s.msg ? s.msg : "-");
    show("extra", r, extra, h.extra_len);
    inflateEnd(&s);
  }
}

static void gz_files(size_t n) {
  int e;
  for (int k = 0; k < 4; k++) {
    gzFile g = gzopen("rest.gz", k == 0 ? "wb6" : k == 1 ? "wb1h" : k == 2 ? "wbT" : "ab9R");
    if (!g) { printf("not opened\n"); return; }
    num(gzbuffer(g, 10000 >> k)); num(gzdirect(g)); num(gzfwrite(in, 7, n / 14, g)); num(gzflush(g, Z_SYNC_FLUSH));
    num(gzsetparams(g, 3, Z_FILTERED)); num(gzwrite(g, in, least(n, 5000))); num(gztell(g));
    num(gzseek(g, 3000, SEEK_CUR)); num(gzputc(g, 'q'));
    num(gzprintf(g, "%d %s %c %lx\n", 77, "text", 'z', 0xabcdefl)); num(gzputs(g, "\nand a line\n")); num(gzoffset(g));
    num(gzseek(g, 5, SEEK_SET));   /* not allowed */
    printf(" %s", gzerror(g, &e)); gzclearerr(g);
    num(gzclose_w(g)); puts("");
    FILE *f = fopen("rest.gz", "rb");
    size_t size = fread(packed, 1, sizeof packed, f); fclose(f);
    show("file", k, packed, size);
    g = gzopen("rest.gz", "rb");
    if (!g) { printf("not opened\n"); return; }
    num(gzbuffer(g, 500 << k)); num(gzdirect(g));
    size_t got = gzfread(back, 3, 1000, g);
    show("", gzeof(g), back, 3 * got);
    char line[40];
    for (int i = 0; i < 5; i++) { char *l = gzgets(g, line, sizeof line); show(" line", !!l, line, l ? strlen(line) : 0); }
    num((gzgetc)(g)); num(gzungetc('!', g)); num(gztell(g)); num(gzseek(g, 1234, SEEK_CUR)); num(gzgetc(g));
    num(gzoffset(g)); num(gzrewind(g)); num(gztell(g)); num(gzgetc(g));
    got = gzfread(back, 1, sizeof back, g);
    show("", gzeof(g), back, got);
    printf("%s", gzerror(g, &e)); num(gzclose_r(g)); puts("");
  }
  unlink("rest.gz");
}

static void rest(size_t n) {
  for (int e = 2; e >= -6; e--) printf("%s, ", zError(e));
  const z_crc_t *table = get_crc_table();
  show("table", 0, table, 256 * sizeof *table);
  uLong whole = crc32_z(0, in, n), op = crc32_combine_gen(n - n / 3);
  printf("%lx %lx %lx %d\n", whole, adler32_z(1, in, n), op,
         whole == crc32_combine_op(crc32(0, in, n / 3), crc32(0, in + n / 3, n - n / 3), op));
  for (int level = -2; level <= 10; level++) {
    uLongf size = sizeof packed, l = sizeof back;
    int r = compress2(packed, &size, in, n, level);
    if (r) { printf("level %d: %d\n", level, r); continue; }
    show("compress2", r, packed, size);
    uLong used = size + 100;   /* with something behind the data */
    r = uncompress2(back, &l, packed, &used);
    printf("%lu ", used); show("uncompress2", r, back, l);
    l = n / 2;
    r = uncompress(back, &l, packed, size);
    show("too little room", r, back, l);
    size /= 2;
    printf("too small %d\n", compress2(packed, &size, in, n, level));
  }
  streams(n); header(n); gz_files(n);
}

int main(int argc, char **argv) {
  if (argc == 3 && !strcmp(argv[1], "round")) return round_trips(argv[2]);
  if (argc == 4 && !strcmp(argv[1], "damage")) { damage(argv[2], atoi(argv[3])); return 0; }
  if (argc == 3 && !strcmp(argv[1], "big")) return big(atoi(argv[2]));
  if (argc == 3 && !strcmp(argv[1], "rest")) { rest(load(argv[2])); return 0; }
  if (argc == 2 && !strcmp(argv[1], "sums")) { sums(); return 0; }
  fputs("run_zlib: what to do?\n", stderr);
  return 2;
}

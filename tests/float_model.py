#!/usr/bin/env python3
"""tests/float_model.py [N]: compare the semantics of X86Arm/Float.lean, X86Arm/Machine.lean and X86Arm/Atomic.lean, which is
ours and which the theorems trust, with processors: every instruction between registers and every atomic one, x86-64 and AArch64, on N inputs (default 400), most of
them made of numbers at the edges. tests/FloatModel.lean computes what the semantics says. A test, not a proof; and
the AArch64 processor is qemu unless RUN_ARM (an empty one on an AArch64 machine) says otherwise.

CC_X86, CC_ARM, RUN_X86 and RUN_ARM are as in run.py."""
import concurrent.futures, os, pathlib, random, shutil, struct, subprocess, sys, tempfile

here = pathlib.Path(__file__).resolve().parent
env = os.environ.get
if not shutil.which("lake"):
    os.environ["PATH"] = f"{pathlib.Path.home()}/.elan/bin:{os.environ['PATH']}"
CC = {"x86": env("CC_X86", "x86_64-linux-gnu-gcc"), "arm": env("CC_ARM", "aarch64-linux-gnu-gcc")}
RUN = {"x86": env("RUN_X86", "").split(), "arm": env("RUN_ARM", "qemu-aarch64").split()}
N = int(sys.argv[1]) if len(sys.argv) > 1 else 400
CPUS = max(1, len(os.sched_getaffinity(0)))
random.seed(1)

two = [o + e for o in "add sub mul div min max sqrt".split() for e in "ss sd ps pd".split()]
two += [f"cmp{c}{e}" for c in "eq lt le unord neq nlt nle ord".split() for e in "ss sd ps pd".split()]
two += """andps andpd pand andnps andnpd pandn orps orpd por xorps xorpd pxor ucomiss comiss ucomisd comisd cvtss2sd cvtsd2ss
  unpcklps unpckhps unpcklpd unpckhpd punpckldq punpckhdq punpcklqdq punpckhqdq movss movsd movq movaps movapd movdqa movups
  movupd movdqu movhlps movlhps""".split()
x86 = [f"{o} %xmm1, %xmm0" for o in two] + [f"{o} %xmm0, %xmm0" for o in ("pxor", "ucomisd", "divsd", "subss", "unpcklps")]
x86 += [f"{o} ${k}, %xmm1, %xmm0" for o in ("shufps", "pshufd") for k in (0, 0x1b, 0x4e, 0x55, 0xe4, 0xe5, 0xb1, 0xff)]
x86 += [f"shufpd ${k}, %xmm1, %xmm0" for k in range(4)] + [f"cmpsd ${k}, %xmm1, %xmm0" for k in range(8)]
x86 += [f"cvt{t}{e}2si{q} %xmm1, %{r}" for t in ("", "t") for e in ("ss", "sd") for q, r in (("", "eax"), ("l", "eax"), ("q", "rax"))]
x86 += [f"cvtsi2{e}{q} %{r}, %xmm0" for e in ("ss", "sd") for q, r in (("", "eax"), ("l", "eax"), ("q", "rax"))]
x86 += ["movd %eax, %xmm0", "movq %rax, %xmm0", "movd %xmm1, %eax", "movq %xmm1, %rax", "movmskps %xmm1, %eax", "movmskpd %xmm1, %eax"]

packed = [o + e for o, es in (("padd", "bwdq"), ("psub", "bwdq"), ("padds", "bw"), ("paddus", "bw"), ("psubs", "bw"), ("psubus", "bw"), ("pcmpeq", "bwd"),
                            ("pcmpgt", "bwd"), ("pavg", "bw"), ("psll", "wdq"), ("psrl", "wdq"), ("psra", "wd")) for e in es]
packed += """pmullw pminub pmaxub pminsw pmaxsw pmulhw pmulhuw pmuludq pmaddwd psadbw punpcklbw punpcklwd punpckhbw punpckhwd packsswb packssdw
  packuswb cvtdq2ps cvtdq2pd cvttps2dq cvtps2dq cvttpd2dq cvtpd2dq cvtps2pd cvtpd2ps""".split()
x86 += [f"{o} %xmm1, %xmm0" for o in packed] + [f"{o} %xmm0, %xmm0" for o in ("psubb", "pmuludq", "packuswb", "psrlq", "cvtpd2dq")]
x86 += [f"{o}{e} ${k}, %xmm0" for o, es in (("psll", "wdq"), ("psrl", "wdq"), ("psra", "wd")) for e in es
        for k in (0, 1, 7, 15, 16, 31, 32, 63, 64, 255)]
x86 += [f"{o} ${k}, %xmm0" for o in ("pslldq", "psrldq") for k in (0, 1, 7, 8, 15, 16, 255)]
x86 += [f"{o} ${k}, %xmm1, %xmm0" for o in ("pshuflw", "pshufhw") for k in (0, 0x1b, 0x4e, 0x55, 0xe4, 0xe5, 0xb1, 0xff)]
x86 += [f"pinsrw ${k}, %eax, %xmm0" for k in range(8)] + [f"pextrw ${k}, %xmm1, %eax" for k in range(8)] + ["pmovmskb %xmm1, %eax"]

# the atomic instructions, with the flags that are not open after them, as the bits of `pushfq`
every, logic = 0x8d5, 0x8c5
atomic = {}
for q, rax, rcx in ("b", "al", "cl"), ("w", "ax", "cx"), ("l", "eax", "ecx"), ("q", "rax", "rcx"):
    for o in "add sub and or xor".split():
        for x in f"%{rcx}", "$1", "$-1", "$0":
            atomic[f"lock {o}{q} {x}, (%rdi)"] = every if o in ("add", "sub") else logic
    atomic |= {f"lock {o}{q} (%rdi)": every for o in ("inc", "dec", "not")}
    atomic |= {f"{o}{q} %{r}, (%rdi)": every for o in ("xchg", "lock xadd", "lock cmpxchg") for r in (rcx, rax)}
    if q != "b":
        atomic |= {f"lock {o}{q} ${k}, (%rdi)": 0x41 for o in ("bts", "btr", "btc") for k in (0, 7, 15, 31, 32, 63) if k < {"w": 16, "l": 32, "q": 64}[q]}
atomic |= {"lock xaddb %ah, (%rdi)": every, "xchgb %ch, (%rdi)": every, "lock cmpxchgb %ch, (%rdi)": every, "lock addb %ch, (%rdi)": every,
           "mfence": every}


def lean(*args, text=""):
    return subprocess.run(["lake", "-d", here.parent, "env", here.parent / ".lake/build/bin/float_model", *args], input=text, capture_output=True, text=True,
                          check=True).stdout.splitlines()


D = lambda x: struct.unpack("<Q", struct.pack("<d", x))[0]
F = lambda x: struct.unpack("<I", struct.pack("<f", x))[0]
whole = [2.0**k + e for k in (31, 32, 63, 64) for e in (-1, -0.5, 0, 0.5, 1)] + [0, 0.5, 1, 1.5, 2.5, 3, 0.1, 0.49999999999999994, 7e9]
doubles = [D(x) for x in whole] + [1, 2, 0xfffffffffffff, 0x10000000000000, 0x10000000000001, 0x7fefffffffffffff, 0x7ff << 52,
  0x7ff8 << 48, 0x7ff8000000000123, 0x7ff0000000000001, 0x7ff4000000000000, 0x7ff7ffffffffffff, 0x3ca << 52, 0x3cb << 52,
  D(2.0**1023), D(2.0**-1022), D(1 + 2.0**-52), D(3.4028235677973366e38), D(3.402823e38), D(2.0**-126), D(2.0**-149), D(2.0**-150),
  D(2.0**-150 * 1.0000001), D(2.0**-1000), D(1 + 2.0**-24), D(1 + 3 * 2.0**-24), D(1.9999999999), 0x7fffffffffffffff]
floats = [F(x) for x in whole] + [1, 2, 0x7fffff, 0x800000, 0x800001, 0x7f7fffff, 0x7f800000, 0x7fc00000, 0x7fc00123, 0x7f800001,
  0x7fa00000, 0x7fbfffff, F(2.0**-24), F(2.0**-75), F(2.0**-63), F(2.0**63), F(1 + 2.0**-23), 0x7fffffff, 0x4effffff, 0x5effffff]
ints = [0, 1, 2, 3, 2**24 + 1, 2**25 + 3, 2**31 - 1, 2**31, 2**32 - 1, 2**32, 2**53 + 1, 2**54 + 3, 2**63 - 1, 2**63, 2**64 - 1, 2**63 - 513]


def number(edges, bits):
    r = random.random()
    x = random.choice(edges) if r < 0.75 else random.getrandbits(bits)
    if r > 0.9:   # of a size where rounding and overflow of integers matter
        e, m, bias = (11, 52, 1023) if bits == 64 else (8, 23, 127)
        x = (bias + random.randrange(-3, 66)) << m | random.getrandbits(m)
    return x ^ (random.getrandbits(1) << (bits - 1))


def vector():
    if random.getrandbits(1):
        return sum(number(doubles, 64) << 64 * i for i in range(2))
    return sum(number(floats, 32) << 32 * i for i in range(4))


def elements():
    """Integers of one size, most of them near the ends of their ranges."""
    bits = random.choice((8, 16, 32, 64))
    top = 1 << (bits - 1)
    one = lambda: random.choice((0, 1, 2, top - 1, top, top + 1, 2 * top - 1, 2 * top - 2, top >> 1, random.getrandbits(bits), random.getrandbits(bits)))
    return sum(one() << i for i in range(0, 128, bits))


def pair():
    """Two operands: often close, equal, or equal but for a sign, so that comparisons and differences have work."""
    if random.getrandbits(1):   # for integers; the second is often a count of a shift
        a, b, r = elements(), elements(), random.randrange(8)
        return a, a if r == 0 else a ^ random.getrandbits(128) & random.getrandbits(128) & random.getrandbits(128) if r == 1 else \
            random.getrandbits(64) << 64 | random.randrange(70) if r < 4 else random.getrandbits(64) << 64 | 1 << random.randrange(64) if r == 4 else b
    a, b, r = vector(), vector(), random.randrange(8)
    return a, a if r == 0 else a ^ (1 << 63 | 1 << 31) if r == 1 else a ^ 1 if r == 2 else b


def integer():
    return random.choice([random.choice(ints), -random.choice(ints), random.getrandbits(64), random.getrandbits(40)]) & 2**64 - 1


PROGRAM = """#include <stdint.h>
#include <stdio.h>
#include <string.h>
typedef unsigned __int128 v;
static v get(void) { char s[40]; if (scanf(" %%39[0-9a-f]|", s) != 1) return 0; v x = 0;
  for (char *c = s; *c; c++) x = x << 4 | (*c <= '9' ? *c - '0' : *c - 'a' + 10); return x; }
static void put(v x) { if (x >> 64) printf("%%llx%%016llx ", (long long)(x >> 64), (long long)x); else printf("%%llx ", (long long)x); }
%s
int main(void) { int i; while (scanf("%%d|", &i) == 1) { %s } }
"""


def program(kind, instructions):
    if kind == "x86-atomic":
        one = lambda k, i: (f'static uint64_t f{k}(uint64_t *g) {{ uint64_t f = g[3]; __asm__("movq 8(%1), %%rax; movq 16(%1), %%rcx; '
                            f'pushq %0; popfq; {i.replace("%", "%%")}; pushfq; popq %0; movq %%rax, 8(%1); movq %%rcx, 16(%1)" : "+r"(f) : "D"(g) : '
                            f'"rax", "rcx", "cc", "memory"); return f; }}')
        body = ("_Alignas(16) uint64_t g[4]; for (int k = 0; k < 4; k++) g[k] = get(); uint64_t f = fs[i](g); "
                "for (int k = 0; k < 3; k++) put(g[k]); put(f & 0x8d5); puts(\"\");")
        types = "uint64_t *"
    elif kind == "arm-atomic":
        # the address in x2 is printed as that of the model
        one = lambda k, i: (f'static uint64_t f{k}(uint64_t *g) {{ uint64_t f = g[3] << 28; __asm__(".arch_extension lse; ldp x0, x1, [%1, #8]; '
                            f'mov x2, %1; msr nzcv, %0; {i}; stp x0, x1, [%1, #8]; str x2, [%1, #24]; mrs %0, nzcv" : "+r"(f) : "r"(g) : '
                            f'"x0", "x1", "x2", "cc", "memory"); return f >> 28; }}')
        body = ("_Alignas(16) uint64_t g[4]; for (int k = 0; k < 4; k++) g[k] = get(); uint64_t f = fs[i](g); "
                "if (g[3] == (uint64_t)g) g[3] = 0x1000; for (int k = 0; k < 4; k++) put(g[k]); put(f); puts(\"\");")
        types = "uint64_t *"
    elif kind == "x86":
        one = lambda k, i: (f'static uint64_t f{k}(v *x, uint64_t *g) {{ uint64_t f; __asm__("movdqu (%1), %%xmm0; movdqu 16(%1), %%xmm1; '
                            f'movq (%2), %%rax; {i.replace("%", "%%")}; movdqu %%xmm0, (%1); movq %%rax, (%2); pushfq; popq %0" : "=r"(f) : "r"(x), "r"(g) : '
                            f'"rax", "xmm0", "xmm1", "cc", "memory"); return f; }}')
        body = "v x[2]; uint64_t g; x[0] = get(); x[1] = get(); g = get(); uint64_t f = fs[i](x, &g); put(x[0]); put(g); if (cmp[i]) put(f & 0x8d5); puts(\"\");"
        types = "v *, uint64_t *"
    else:
        one = lambda k, i: (f'static uint64_t f{k}(v *x, uint64_t *g) {{ uint64_t f = g[2] << 28; __asm__("ldp q0, q1, [%1]; ldr q2, [%1, #32]; '
                            f'ldp x0, x1, [%2]; msr nzcv, %0; {i}; str q0, [%1]; str x0, [%2]; mrs %0, nzcv" : "+r"(f) : "r"(x), "r"(g) : '
                            f'"x0", "x1", "v0", "v1", "v2", "cc", "memory"); return f >> 28; }}')
        body = "v x[3]; uint64_t g[3]; for (int k = 0; k < 3; k++) x[k] = get(); for (int k = 0; k < 3; k++) g[k] = get(); uint64_t f = fs[i](x, g); put(x[0]); put(g[0]); put(f); puts(\"\");"
        types = "v *, uint64_t *"
    fs = "\n".join(one(k, i) for k, i in enumerate(instructions))
    fs += f"\nstatic uint64_t (*const fs[])({types}) = {{{', '.join(f'f{k}' for k in range(len(instructions)))}}};"
    fs += f"\nstatic const char cmp[] = {{{', '.join(str(int('comis' in i)) for i in instructions)}}};"
    return PROGRAM % (fs, body)


def cell(kind):
    """Memory, two registers and the flags. The first register often has the value in memory, with other bits above it."""
    m, a, c = (elements() & 2**64 - 1 for _ in range(3))
    low = 2 ** random.choice((8, 16, 32, 64)) - 1
    if random.getrandbits(1):
        a = a & ~low | m & low
    return f"{m:x}|{a:x}|{c:x}|{random.getrandbits(12) & every | 2 if kind == 'x86-atomic' else random.randrange(16):x}"


def cases(kind, count):
    for k in range(count):
        for _ in range(N):
            if "atomic" in kind:
                yield k, cell(kind)
                continue
            a, b = pair()
            yield (k, f"{a:x}|{b:x}|{integer():x}" if kind == "x86" else
                   f"{vector():x}|{a:x}|{b:x}|{integer():x}|{integer():x}|{random.randrange(16):x}")


def compare(kind, instructions, d, pool):
    (pathlib.Path(d) / f"{kind}.c").write_text(program(kind, instructions))
    subprocess.run([CC[kind.split('-')[0]], "-O1", *(["-mno-red-zone"] if kind.startswith("x86") else ["-static"]), "-w", "-o", f"{d}/{kind}", f"{d}/{kind}.c"], check=True)
    tests = list(cases(kind, len(instructions)))
    text = "".join(f"{k}|{x}\n" for k, x in tests)
    real = [l.strip() for l in subprocess.run([*RUN[kind.split('-')[0]], f"{d}/{kind}"], input=text, capture_output=True, text=True, check=True).stdout.splitlines()]
    lines = [f"{instructions[k] if kind.startswith('x86') else k}|{x}" for k, x in tests]
    size = -(-len(lines) // CPUS)
    parts = pool.map(lambda i: lean(kind, text="\n".join(lines[i:i + size]) + "\n"), range(0, len(lines), size))
    model = [l.strip() for p in parts for l in p]
    assert len(real) == len(model) == len(tests), (len(real), len(model), len(tests))
    wrong = {}
    for (k, x), r, m in zip(tests, real, model):
        if kind == "x86-atomic":   # without the open flags
            r, m = (" ".join([*l.split()[:-1], f"{int(l.split()[-1], 16) & atomic[instructions[k]]:x}"]) for l in (r, m))
        if r != m:
            wrong.setdefault(instructions[k], []).append((x, r, m))
    for i, w in wrong.items():
        print(f"DIFFERENT {i}: {len(w)} of {N}, such as {w[0][0]}: the processor {w[0][1]}, the model {w[0][2]}")
    print(f"{kind}: {len(instructions)} instructions, {len(tests)} inputs: {len(wrong)} instructions differ")
    return not wrong


subprocess.run(["lake", "build", "--quiet", "--log-level=error", "float_model"], cwd=here.parent, check=True)
with tempfile.TemporaryDirectory() as d, concurrent.futures.ThreadPoolExecutor(CPUS) as pool:
    good = [compare("x86", x86, d, pool), compare("arm", lean("arm-list"), d, pool),
            compare("x86-atomic", list(atomic), d, pool), compare("arm-atomic", lean("arm-atomic-list"), d, pool)]
sys.exit(0 if all(good) else 1)

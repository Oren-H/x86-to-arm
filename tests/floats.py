#!/usr/bin/env python3
"""tests/floats.py: makes tests/floats.s, which has a function for each instruction for floating point and on vectors of
integers, with its operand in a register and in memory, on changing registers and addresses. Each also shows that the instruction leaves the flags alone, or
uses the flags it writes. The driver calls them with the arguments rdi, rsi, rdx, rcx and prints rax."""
import pathlib, random, re

random.seed(3)
out, names = [], []


def function(name, lines):
    names.append(name)
    out.append(f".globl {name}\n{name}:\n    subq $88, %rsp\n    movq %rdi, (%rsp)\n    movq %rsi, 8(%rsp)\n    movq %rdx, 16(%rsp)\n"
               "    movq %rcx, 24(%rsp)\n    movq $5, %r10\n    leaq 160(%rsp), %r11\n" + "".join(f"    {l}\n" for l in lines) + "    addq $88, %rsp\n    ret\n")


def place(k):
    """An address of k(%rsp), in one of several ways. r10 is 5, r11 is rsp + 160."""
    return random.choice([f"{k}(%rsp)", f"{k - 160}(%r11)", f"{k - 40}(%rsp,%r10,8)", f"{k - 5}(%rsp,%r10)", f"{k - 180}(%r11,%r10,4)"])


mix = ["movq 32(%rsp), %rax"] + [l for k in (40, 48, 56, 64, 72) for l in ("rolq $11, %rax", f"xorq {k}(%rsp), %rax")]
flags = [f"set{c} {64 + i}(%rsp)" for i, c in enumerate("l b e o s a g ne".split())]
parity = [f"set{c} {64 + i}(%rsp)" for i, c in enumerate("p np e ne b ae a be".split())]


def two(name, op):
    a, b, c = random.sample(range(16), 3)
    load = [f"movups {place(0)}, %xmm{a}", f"movups {place(16)}, %xmm{b}", f"movapd %xmm{a}, %xmm{c}", "movq $0, 72(%rsp)"]
    # the flags of an integer comparison live over the instruction; then those of a comparison of numbers
    function("fl_" + name, load + ["cmpq %rsi, %rdi", f"{op} %xmm{b}, %xmm{a}", f"{op} {place(16)}, %xmm{c}"] + flags +
             [f"movups %xmm{a}, {place(32)}", f"movups %xmm{c}, {place(48)}"] + mix)
    function("fs_" + name, load + [f"ucomisd %xmm{b}, %xmm{a}", f"{op} %xmm{a}, %xmm{a}", f"{op} %xmm{c}, %xmm{b}"] + parity +
             [f"movaps %xmm{a}, 32(%rsp)", f"movaps %xmm{b}, 48(%rsp)"] + mix)


simple = [o + e for o in "add sub mul div min max sqrt".split() for e in "ss sd ps pd".split()]
simple += [f"cmp{c}{e}" for c in "eq lt le unord neq nlt nle ord".split() for e in "ss sd ps pd".split()]
simple += """andps andpd pand andnps andnpd pandn orps orpd por xorps xorpd pxor cvtss2sd cvtsd2ss unpcklps unpckhps unpcklpd
  unpckhpd punpckldq punpckhdq punpcklqdq punpckhqdq movss movsd movq movaps movapd movdqa movups movupd movdqu""".split()
for o in simple:
    two(o, o)
for o, ks in ("shufps", (0, 0x1b, 0x4e, 0xe5, 0xd8)), ("pshufd", (0, 0x1b, 0x4e, 0xe0, 0xe5, 0xf5)), ("shufpd", range(4)), ("cmpsd", range(8)), ("cmpps", (1, 6)):
    for k in ks:
        two(f"{o}_{k}", f"{o} ${random.choice((k, hex(k)))},")

# on vectors of integers; the driver has other arguments for them
floating, names = names, []
packed = [o + e for o, es in (("padd", "bwdq"), ("psub", "bwdq"), ("padds", "bw"), ("paddus", "bw"), ("psubs", "bw"), ("psubus", "bw"), ("pcmpeq", "bwd"),
                              ("pcmpgt", "bwd"), ("pavg", "bw"), ("psll", "wdq"), ("psrl", "wdq"), ("psra", "wd")) for e in es]
packed += """pmullw pminub pmaxub pminsw pmaxsw pmulhw pmulhuw pmuludq pmaddwd psadbw punpcklbw punpcklwd punpckhbw punpckhwd packsswb packssdw
  packuswb cvtdq2ps cvtdq2pd cvttps2dq cvtps2dq cvttpd2dq cvtpd2dq cvtps2pd cvtpd2ps""".split()
for o in packed:
    two(o, o)
for o in "pshuflw", "pshufhw":
    for k in 0, 0x1b, 0x4e, 0xe5, 0xd8:
        two(f"{o}_{k}", f"{o} ${random.choice((k, hex(k)))},")
for o, ks in ("psllw", (0, 3, 15, 16)), ("pslld", (1, 31, 32)), ("psllq", (9, 63, 64)), ("psrlw", (0, 3, 15, 16)), ("psrld", (1, 31, 32)), \
        ("psrlq", (9, 63, 64)), ("psraw", (0, 3, 15, 16)), ("psrad", (1, 31, 255)), ("pslldq", (0, 1, 8, 15, 16)), ("psrldq", (0, 1, 8, 15, 16)):
    lines, regs = ["movq $0, 72(%rsp)", "cmpq %rsi, %rdi"], random.sample(range(16), len(ks))
    for k, x in zip(ks, regs):
        lines += [f"movups {place(k % 9)}, %xmm{x}", f"{o} ${k}, %xmm{x}"]
    function(o + "_all", lines + flags + [f"movups %xmm{x}, 32(%rsp)" if i == 0 else f"paddq %xmm{x}, %xmm{regs[0]}" for i, x in enumerate(regs)] +
             [f"movups %xmm{regs[0]}, {place(48)}"] + mix)
for k in range(8):
    x, y = random.sample(range(16), 2)
    function(f"pinsrw_{k}", [f"movups (%rsp), %xmm{x}", f"movaps %xmm{x}, %xmm{y}", "movq $0, 72(%rsp)", "cmpq %rsi, %rdi", f"pinsrw ${k}, %edx, %xmm{x}", f"pinsrw ${k}, {place(27)}, %xmm{y}",
             f"pextrw ${7 - k}, %xmm{x}, %r8d", f"pextrw ${k}, %xmm{y}, %ecx", *flags, f"movups %xmm{x}, 32(%rsp)", f"movups %xmm{y}, 48(%rsp)", *mix,
             "leaq (%rax,%r8,8), %rax", "addq %rcx, %rax"])
function("pmovmskb_all", ["movups (%rsp), %xmm3", "movups 13(%rsp), %xmm11", "cmpq %rsi, %rdi", "pmovmskb %xmm3, %eax", "pmovmskb %xmm11, %r8d", *flags, "shlq $16, %r8",
         "orq %r8, %rax", "xorq 64(%rsp), %rax"])
# labels of several files, and alignment: operands in the data
function("pconstants", """movq $0, 64(%rsp); movq $0, 72(%rsp); movups (%rsp), %xmm0; movups 16(%rsp), %xmm1; pand mask+16(%rip), %xmm0; paddw words(%rip), %xmm0; pmullw words(%rip), %xmm1; psraw words+16(%rip), %xmm1
  pinsrw $2, words+6(%rip), %xmm1; pxor %xmm1, %xmm0; movups %xmm0, 32(%rsp); movups %xmm1, 48(%rsp)""".replace("\n", ";").split(";") + mix)
integer, names = names, floating

for o in "ucomisd comisd ucomiss comiss".split():
    x, y = random.sample(range(16), 2)
    get = [f"movq %rdi, %xmm{x}", f"movq %rdx, %xmm{y}"]
    function(o + "_set", get + [f"{o} %xmm{y}, %xmm{x}"] + [f"set{c} {i}(%rsp)" for i, c in enumerate("p np e ne b ae a be".split())] + ["movq (%rsp), %rax"])
    function(o + "_mem", get + [f"{o} {place(16)}, %xmm{x}"] + [f"set{c} {i}(%rsp)" for i, c in enumerate("p np e ne b ae a be".split())] + ["movq (%rsp), %rax"])
    lines = get + ["xorl %eax, %eax"]
    for i, c in enumerate("p np e ne b ae a be".split()):   # each condition in a jump and a conditional move
        lines += [f"{o} %xmm{y}, %xmm{x}", f"j{c} {o}_{c}", f"orq ${1 << i}, %rax", f"{o}_{c}:", f"movq ${1 << (8 + i)}, %r8", "movl $0, %r9d",
                  f"{o} %xmm{x}, %xmm{y}", f"cmov{c} %r8, %r9", "orq %r9, %rax"]
    function(o + "_jump", lines)
    # how gcc writes a == b, a != b and a >= b
    function(o + "_equal", get + [f"{o} %xmm{y}, %xmm{x}", "setnp %al", "movl $0, %edx", "cmovne %edx, %eax", "movzbl %al, %r8d", f"{o} %xmm{y}, %xmm{x}",
             "setp %al", "movl $1, %edx", "cmovne %edx, %eax", "movzbl %al, %eax", "leaq (%r8,%rax,2), %rax", f"{o} %xmm{x}, %xmm{y}", "sbbq $0, %rax"])

for e in "ss", "sd":
    x, y = random.sample(range(16), 2)
    for t in "", "t":
        function(f"cvt{t}{e}2si_all", [f"movq %rdi, %xmm{x}", "cmpq %rsi, %rdi", f"cvt{t}{e}2sil %xmm{x}, %eax", f"cvt{t}{e}2siq %xmm{x}, %r8",
                 f"cvt{t}{e}2sil {place(16)}, %r9d", f"cvt{t}{e}2siq {place(16)}, %rdx", *flags, "rolq $9, %rax", "xorq %r8, %rax", "rolq $9, %rax", "xorq %r9, %rax",
                 "rolq $9, %rax", "xorq %rdx, %rax", "xorq 64(%rsp), %rax"])
    function(f"cvtsi2{e}_all", [f"movups 8(%rsp), %xmm{x}", f"movups 8(%rsp), %xmm{y}", "cmpq %rsi, %rdi", f"cvtsi2{e}l %edi, %xmm{x}", f"movups %xmm{x}, 32(%rsp)", f"cvtsi2{e}q %rdi, %xmm{y}",
             f"cvtsi2{e}q %rsi, %xmm{x}", f"movlps %xmm{x}, 48(%rsp)", f"cvtsi2{e}l {place(16)}, %xmm{x}", f"movlps %xmm{x}, 56(%rsp)", f"cvtsi2{e}q {place(24)}, %xmm{x}",
             f"cvtsi2{e} %edi, %xmm{y}", *flags, f"movq %xmm{x}, 72(%rsp)", f"movq %xmm{y}, %r8", *mix, "xorq %r8, %rax"])

function("fmoves", """movups (%rsp), %xmm0; movups 16(%rsp), %xmm9; movd %edi, %xmm1; movq %rsi, %xmm10; movd %xmm9, %eax; movq %xmm9, %r8; movups %xmm1, 32(%rsp)
  movups %xmm10, 48(%rsp); addq %r8, %rax; xorq 32(%rsp), %rax; addq 48(%rsp), %rax; xorq 40(%rsp), %rax; xorq 56(%rsp), %rax; movhlps %xmm9, %xmm0
  movlhps %xmm0, %xmm9; movups %xmm0, 32(%rsp); movups %xmm9, 48(%rsp); rolq $7, %rax; xorq 32(%rsp), %rax; rolq $7, %rax; xorq 40(%rsp), %rax; rolq $7, %rax
  xorq 48(%rsp), %rax; rolq $7, %rax; xorq 56(%rsp), %rax; movmskpd %xmm0, %r8d; movmskps %xmm9, %r9d; leaq (%rax,%r8,8), %rax; addq %r9, %rax""".replace("\n", ";").split(";"))
function("fstores", """movups (%rsp), %xmm3; movups 16(%rsp), %xmm12; movups %xmm3, 32(%rsp); movups %xmm3, 48(%rsp); movups %xmm3, 64(%rsp); movss %xmm12, 33(%rsp); movsd %xmm12, 41(%rsp)
  movhpd %xmm12, 49(%rsp); movlpd %xmm12, 57(%rsp); movd %xmm12, 65(%rsp); movq %xmm12, 70(%rsp); movhps %xmm3, 2(%rsp); movlps %xmm12, 12(%rsp)
  movlpd 3(%rsp), %xmm3; movhpd 5(%rsp), %xmm12; movlps 7(%rsp), %xmm12; movhps 1(%rsp), %xmm3; movss 9(%rsp), %xmm4; movsd 1(%rsp), %xmm5; movd 6(%rsp), %xmm6
  movq 3(%rsp), %xmm7; movups %xmm4, 16(%rsp); xorpd %xmm5, %xmm3; subpd %xmm6, %xmm3; xorps %xmm7, %xmm12""".replace("\n", ";").split(";") + mix +
  "xorq 16(%rsp), %rax; xorq 24(%rsp), %rax; movups %xmm3, 32(%rsp); movups %xmm12, 48(%rsp); rolq $5, %rax".split(";") + [l.replace("movq 32(%rsp), %rax", "xorq 32(%rsp), %rax") for l in mix])
# writes all registers, for the driver
function("fclobber", [f"movq %rdi, %xmm{i}" for i in range(16)] + ["movq %xmm15, %rax"])
# a comparison lives over `rep`, also with a count of 0
for o in "stosl", "stosq", "movsl", "movsq":
    function("frep_" + o, ["movq %rdi, %xmm3", "movq %rsi, %xmm4", "movq $0, 32(%rsp)", "movups 8(%rsp), %xmm5", "movups %xmm5, 40(%rsp)", "movups %xmm5, 56(%rsp)",
             "movl %edx, %ecx", "andl $3, %ecx", "movq %rsi, %rax", "movq %rsp, %rsi", "leaq 40(%rsp), %rdi", "ucomisd %xmm4, %xmm3", "rep " + o] +
             [f"set{c} {72 + i}(%rsp)" for i, c in enumerate("p np e ne b ae a be".split())] + ["movq 32(%rsp), %rax"] + mix[1:] + ["subq %rsp, %rdi", "leaq (%rax,%rdi,4), %rax", "addq %rcx, %rax"])
function("fconstants", """movq %rdi, %xmm0; mulsd three(%rip), %xmm0; addsd table+8(%rip), %xmm0; leaq table(%rip), %r8; andl $3, %esi; divsd (%r8,%rsi,8), %xmm0
  movq %rdx, %xmm1; andpd mask(%rip), %xmm1; xorpd sign(%rip), %xmm1; ucomisd table(%rip), %xmm1; ja fconstants_1; subsd %xmm1, %xmm0; fconstants_1:; movsd %xmm0, cell(%rip); cvtsd2ss cell(%rip), %xmm2
  movss %xmm2, cell+8(%rip); movq cell(%rip), %rax; xorq cell+8(%rip), %rax""".replace("\n", ";").split(";"))

text = "# Made by tests/floats.py\n.text\n" + re.sub(r"(?m)^ *(.*:)$", r"\1", re.sub("(?m)^ +", "    ", "\n".join(out)))
text += """
.section .rodata
.balign 16
mask: .quad 0x7fffffffffffffff, 0, 0xff00ff00ff00ff00, 0x0ff00ff00ff00ff0
words: .quad 0x0001000200030004, 0x7fff8000ffff0101, 3, 0
sign: .quad 0x8000000000000000, 0
three: .quad 0x4008000000000000
table: .quad 0xbff8000000000000, 0x3fb999999999999a, 0x7e37e43c8800759c, 1   # -1.5, 0.1, 1e300, the smallest one
.bss
.balign 8
cell: .zero 16
"""
here = pathlib.Path(__file__).resolve().parent
(here / "floats.s").write_text(text)
(here / "floats.h").write_text("/* Made by tests/floats.py */\n#define FLOATS(X) " + " \\\n  ".join(f"X({n})" for n in names) + "\n" +
                                "#define INTEGERS(X) " + " \\\n  ".join(f"X({n})" for n in integer) + "\n")

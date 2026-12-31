"""Makes tests/parity.s and tests/parity.h."""
import itertools, pathlib
out = []
p = out.append
p("""# Made by tests/parity.py: the parity flag of integer results, for every operation, width and condition that is translated.
# Each function returns a mixture of the results and of the flags. In r10 is the value so far, in r11 the last result.
.text""")
regs = {"b": ("%al", "%cl", "%dl"), "w": ("%ax", "%cx", "%dx"), "l": ("%eax", "%ecx", "%edx"), "q": ("%rax", "%rcx", "%rdx")}
label = itertools.count()
mix = lambda r: p(f"    imulq $0x5bd1e995, %r10, %r10\n    addq {r}, %r10")


def read(how, over):
    """The flag in r9, in one of seven ways. Where `over` is true, the registers with the results change before that."""
    if over:
        p("    leaq 3(%rsi,%rdi,2), %rax\n    movl $77, %ecx\n    movzbl %sil, %edx")
    if how < 2:
        p(f"    set{('np', 'p')[how]} %r9b\n    movzbl %r9b, %r9d")
    elif how < 4:
        n = next(label)
        p(f"    movl $5, %r9d\n    j{('np', 'p')[how - 2]} .L{n}\n    movl $9, %r9d\n.L{n}:")
    elif how < 6:
        p(f"    movq %rsi, %r9\n    cmov{('np', 'p')[how - 4]}q %rdi, %r9")
    else:   # twice, and to memory
        p("    setnp -24(%rsp)\n    setp %r9b\n    movzbl %r9b, %r9d\n    addb -24(%rsp), %r9b\n    cmovnpl %edi, %r9d")
    mix("%r9")


hows = itertools.count()


def one(before, text, memory=False):
    """An operation, its results, and its flag in the next way; `mov` and `lea` leave the flags alone."""
    for over in False, True:
        p(before + "    " + text)
        p("    movq %rax, %r11\n    leaq (%r11,%rcx,8), %r11\n    leaq (%r11,%rdx,2), %r11")
        read(next(hows) % 7, over)
        mix("%r11")


names = []
for w, (a, c, d) in regs.items():
    bits = {"b": 8, "w": 16, "l": 32, "q": 64}[w]
    for op in "add sub adc sbb and or xor cmp test inc dec neg shl shr sar".split():
        name = f"parity_{op}{w}"
        names.append(name)
        p(f".globl {name}\n{name}:\n    movl $1, %r10d")
        fresh = "    movq %rdi, %rax\n    movq %rsi, %rcx\n    movq %rsi, -16(%rsp)\n"
        if op in ("adc", "sbb"):
            fresh += "    cmpq %rsi, %rdi\n"
        if op in ("inc", "dec", "neg"):
            shapes = [a, d] + (["%ah", "%ch"] if w == "b" else [])
        elif op in ("shl", "shr", "sar"):
            shapes = [f"${k}, {r}" for k, r in ((1, a), (4, c), (7, a), (bits - 1, d), (33 if w == "q" else 31, a))]
            shapes += ["$3, %ah", "$1, %dh"] if w == "b" else []
        else:
            shapes = [f"{c}, {a}", f"{a}, {d}", f"$-75, {a}", f"$0, {c}", f"-16(%rsp), {a}", f"{a}, {a}"]
            if op == "test":
                shapes[4] = f"{a}, -16(%rsp)"
            if op == "cmp":
                shapes.append(f"{a}, -16(%rsp)")
            if op in ("cmp", "test"):
                shapes.append("$0x47, -16(%rsp)")
            if w == "b":
                shapes += ["%ah, %al", "%al, %ah", "%ch, %dl", "%dh, %ch", "$0x35, %dh"]
                shapes.append("%ah, -16(%rsp)" if op == "test" else "-16(%rsp), %ah")
        for s in shapes:
            one(fresh, f"{op}{w} {s}")
        p("    movq %r10, %rax\n    ret")
# the flag lives over two branches and at the head of a loop
p(""".globl parity_flow
parity_flow:
    xorl %eax, %eax
    movl $9, %ecx
    testb %dil, %dil
.Lloop:
    movl $3, %r8d
    jnp .Lodd
    leaq 1(%rax,%rax,4), %rax
    jp .Lnext
    ud2
.Lodd:
    leaq 2(%rax,%rax,2), %rax
    movl $4, %r8d
    jp .Lnext
    leaq 7(%rax), %rax
.Lnext:
    addq %r8, %rax
    subl $1, %ecx
    je .Lend
    shrq $1, %rdi
    xorb %sil, %dil
    jmp .Lloop
.Lend:
    ret""")
names.append("parity_flow")
pathlib.Path(__file__).with_name("parity.s").write_text("\n".join(out) + "\n")
pathlib.Path(__file__).with_name("parity.h").write_text(
    "/* Made by tests/parity.py: the functions of parity.s. */\n#define PARITY(X) " +
    " \\\n  ".join(" ".join(f"X({n})" for n in names[i:i + 6]) for i in range(0, len(names), 6)) + "\n")

#!/usr/bin/env python3
"""tests/atomics.py: makes tests/atomics.s and tests/atomics.h, with a function for each `lock` instruction and each width.
Each writes rdi to memory, changes that with rsi, rdx and rcx, and mixes the memory, the registers and one flag after the
other into rax. The driver calls them and prints rax."""
import pathlib

out, names = [], []
p = out.append
W = {"b": ("%sil", "%al", "%r10b"), "w": ("%si", "%ax", "%r10w"), "l": ("%esi", "%eax", "%r10d"), "q": ("%rsi", "%rax", "%r10")}
# the address of `cell`, in the forms that have code of their own; r9 is its address and r8 is 2
places = ["cell(%rip)", "(%r9)", "-16(%r9,%r8,8)", "-40000(%r11)", "8(%rsp)"]
count = 0


def mix(r):
    p(f"    imulq $0x5bd1e995, %rdi, %rdi\n    addq {r}, %rdi")


def start(name):
    names.append(name)
    p(f".globl {name}\n{name}:\n    pushq %rbx\n    subq $24, %rsp\n    leaq cell(%rip), %r9\n    movl $2, %r8d\n    leaq 40000(%r9), %r11\n"
      "    movq %rdi, %rbx\n    xorl %edi, %edi")


def case(lines, cc, regs=(), places=places):
    """`lines` once, with `cc` as the flag that is used after them."""
    global count
    a = places[count % len(places)]
    count += 1
    p(f"    movq %rbx, {a}")   # the whole cell, so that the bytes around the operand are seen too
    p("\n".join("    " + l.replace("CELL", a) for l in lines))
    if cc:
        p(f"    set{cc} %r10b\n    movzbl %r10b, %r10d")
        mix("%r10")
    p(f"    movq {a}, %r10")
    mix("%r10")
    for r in regs:
        mix(r)


def end():
    p("    movq %rdi, %rax\n    addq $24, %rsp\n    popq %rbx\n    ret")


signs = ["o", "no", "z", "nz", "s", "ns", "l", "ge", "le", "g"]
carry = ["c", "nc"]
both = ["be", "a"]   # not after an addition: see `Live.addOk`
p("# Made by tests/atomics.py: every atomic instruction, with each flag that may be used after it.\n.text")
for w, (rsi, rax, r10) in W.items():
    for op in "add", "sub", "and", "or", "xor":
        start(f"a_{op}{w}")
        for cc in [None, *signs, *carry, *(both if op != "add" else [])]:
            case([f"lock {op}{w} {rsi}, CELL"], cc)
        for k in ("$0", "$1", "$-1", "$100") + (("$0x12345678",) if w in "lq" else ()):
            case([f"lock {op}{w} {k}, CELL"], "z")
            case([f"lock {op}{w} {k}, CELL"], None)
        end()
    for op in "inc", "dec":
        start(f"a_{op}{w}")
        for cc in [None, *signs]:
            case([f"lock {op}{w} CELL"], cc)
        end()
    start(f"a_not{w}")   # it leaves the flags alone
    for cc in [None, "z", "c", "be", "l"]:
        case(["cmpq %rdx, %rsi", f"lock not{w} CELL"], cc)
    end()
    start(f"a_xchg{w}")
    for cc in [None, "z", "c", "be", "l"]:
        case(["movq %rdx, %rax", "cmpq %rdx, %rsi", f"xchg{w} {rax}, CELL"], cc, ["%rax"])
    case(["movq %rdx, %rax", f"lock xchg{w} CELL, {rax}"], None, ["%rax"])
    end()
    start(f"a_xadd{w}")
    for cc in [None, *signs, *carry]:
        case(["movq %rdx, %rax", f"lock xadd{w} {rax}, CELL"], cc, ["%rax"])
    end()
    start(f"a_cmpxchg{w}")
    # rax with the value that is in memory and with other bits above it, and with another value
    same = {"b": ["movb %bl, %al"], "w": ["movw %bx, %ax"], "q": ["movq %rbx, %rax"],
            "l": ["shrq $32, %rax", "shlq $32, %rax", "movl %ebx, %r10d", "orq %r10, %rax"]}[w]
    for cc in [None, *signs, *carry, *both]:
        case(["movq %rdx, %rax", *same, f"lock cmpxchg{w} {rsi}, CELL"], cc, ["%rax"])
        case(["movq %rdx, %rax", f"lock cmpxchg{w} {rsi}, CELL"], cc, ["%rax"])
    case(["movq %rdx, %rax", *same, f"lock cmpxchg{w} {rax}, CELL"], None, ["%rax"])
    case(["movq %rdx, %rax", f"lock cmpxchg{w} {rax}, CELL"], None, ["%rax"])
    end()
    if w != "b":
        start(f"a_bit{w}")
        for op in "bts", "btr", "btc":
            for k in (0, 1, 7, 8, 14, 15) + ((30, 31) if w != "w" else ()) + ((32, 40, 63) if w == "q" else ()):
                case([f"lock {op}{w} ${k}, CELL"], "c" if k % 2 else "nc")
        end()
# the registers ah to dh
start("a_high")
low = ["cell(%rip)", "8(%rsp)"]   # no register from r8 on goes with them
for op in "add", "sub", "and", "or", "xor":
    case(["movq %rdx, %rax", f"lock {op}b %ah, CELL"], "z", (), low)
for op in "lock xaddb %ah, CELL", "xchgb %ah, CELL", "lock cmpxchgb %ah, CELL", "movb %bl, %al\n    lock cmpxchgb %ah, CELL":
    case(["movq %rdx, %rax", op], None, ["%rax"], low)
case(["movq %rcx, %rax", "lock cmpxchgb %dh, CELL"], "z", ["%rax", "%rdx"], low)
end()
# the operand and the address in one register, and the stack pointer
start("a_same")
for w, r in ("l", "%eax"), ("q", "%rax"), ("w", "%ax"), ("b", "%al"):
    for op in f"lock add{w} {r}, (%rax)", f"xchg{w} {r}, (%rax)", f"lock xadd{w} {r}, (%rax)":
        p(f"    movq %rbx, (%r9)\n    movq %r9, %rax\n    {op}\n    movq (%r9), %r10")
        # an address is another number in each program: only the old value and what was added to it go into the result
        if "lock add" not in op:
            p({"l": "    movl %eax, %eax", "q": "    nop", "w": "    movzwl %ax, %eax", "b": "    movzbl %al, %eax"}[w])
            mix("%rax")
        if "xchg" not in op:
            p(f"    sub{w} {W[w][2].replace('10', '9')}, {W[w][2]}")
            mix("%r10")
p("    movq %rbx, (%rsp)\n    lock orq $0, (%rsp)\n    movq (%rsp), %r10")
mix("%r10")
p("    cmpq %rsi, %rdx\n    mfence\n    setl %r10b\n    movzbl %r10b, %r10d")
mix("%r10")
end()
p('.bss\n.balign 16\ncell:\n    .zero 16\n.section .note.GNU-stack,"",@progbits')
here = pathlib.Path(__file__).parent
(here / "atomics.s").write_text("\n".join(out) + "\n")
(here / "atomics.h").write_text("/* Made by tests/atomics.py. */\n#define ATOMICS(X) \\\n" +
                                " \\\n".join("  " + " ".join(f"X({n}, 64)" for n in names[i:i + 8]) for i in range(0, len(names), 8)) + "\n")

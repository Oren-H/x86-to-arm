"""Makes tests/small.s."""
import pathlib
out=[]
p=out.append
def mix(r="%rax"):
    p("    imulq $0x5bd1e995, %rsi, %rsi"); p(f"    addq {r}, %rsi")
p("""# Made by tests/small.py: division of 8 and of 16 bits, `cwtd`, and the registers ah, bh, ch and dh.
# In rsi is the value so far of what each function returns.
.text""")
# divisions. rdi quotient, rsi divisor, rdx remainder, rcx the bits around
for signed in (0,1):
  for w in ("b","w"):
    n=("i" if signed else "")+"div"+w; full=n+"_all"
    bits=8 if w=="b" else 16
    ext=("movs" if signed else "movz")+w+"l"
    lo={"b":{"q":"%dil","d":"%sil","r":"%dl"},"w":{"q":"%di","d":"%si","r":"%dx"}}[w]
    p(f".globl {full}\n{full}:\n    pushq %rbx\n    pushq %rbp")
    p(f"    {ext} {lo['q']}, %eax\n    {ext} {lo['d']}, %r8d\n    {ext} {lo['r']}, %r9d\n    movq %rcx, %rbp\n    xorl %esi, %esi")
    p(f"    testl %r8d, %r8d\n    jne .L{n}_1\n    movl ${-3 if signed else 7}, %r8d\n.L{n}_1:")
    p(f"    imull %r8d, %eax\n    movl %r9d, %r10d\n    {'sarl' if signed else 'shrl'} $3, %r10d\n    addl %r10d, %eax")
    if w=="b": p(f"    {'movswl' if signed else 'movzwl'} %ax, %eax")
    p("    movl %eax, %r11d")
    if signed:
        p(f"    cltd\n    cmpl $-1, %r8d\n    je .L{n}_2\n    idivl %r8d\n    {ext} {'%al' if w=='b' else '%ax'}, %r10d\n    cmpl %r10d, %eax\n    je .L{n}_3")
        p(f".L{n}_2:\n    movl %r9d, %r11d\n    cmpl ${-(1<<(bits-1))}, %r11d\n    jne .L{n}_3\n    movl $5, %r11d\n.L{n}_3:")
    else:
        p(f"    xorl %edx, %edx\n    divl %r8d\n    {ext} {'%al' if w=='b' else '%ax'}, %r10d\n    cmpl %r10d, %eax\n    je .L{n}_3\n    movl %r9d, %r11d\n.L{n}_3:")
    def load():
        p("    movq %rbp, %rax\n    movq %rbp, %rdx\n    movw %r11w, %ax")
        if w=="w": p("    movl %r11d, %r10d\n    shrl $16, %r10d\n    movw %r10w, %dx")
    def done(): mix(); mix("%rdx")
    r8={"b":"%r8b","w":"%r8w"}[w]
    load(); p(f"    {n} {r8}"); done()
    load(); p(f"    pushq %r8\n    {n} (%rsp)\n    popq %r8"); done()
    if w=="b":
        for h,l in ("%bh","%rbx"),("%ch","%rcx"),("%dh","%rdx"):
            load(); p(f"    movq %r8, {l}\n    shlq $8, {l}\n    movb $0x5a, {l.replace('r','').replace('x','l')}\n    {n} {h}"); done(); mix(l)
        # the number divided by its own low half
        p("    movl $0x103, %eax"); p(f"    {n} %al"); done()
    else:
        for l in "cx","bx":
            load(); p(f"    movl %r8d, %e{l}\n    {n} %{l}"); done()
        p("    movl $1234, %eax\n    xorl %edx, %edx"); p(f"    {n} %ax"); done()
    if signed:   # with the sign as gcc makes it
        if w=="w":
            p(f"    movq %rbp, %rax\n    movw %r9w, %ax\n    movq %rdi, %rdx\n    movl $11, %ecx\n    cwtd\n    idivw %cx"); done()
        else:
            p(f"    movq %rbp, %rax\n    movsbw %r9b, %ax\n    movl $11, %ecx\n    idivb %cl"); done()
    p("    movq %rsi, %rax\n    popq %rbp\n    popq %rbx\n    ret")
p(""".globl cwtd_all
cwtd_all:
    movq %rdi, %rax
    movq %rdx, %r8
    movq %rsi, %rdx
    cwtd
    movq %rdx, %rsi
    movq %r8, %rax
    cwtd""")
mix("%rdx"); p("    cmpq %rcx, %rdi\n    cwtd\n    adcq $0, %rsi"); mix("%rdx"); p("    movq %rsi, %rax\n    ret")
# high bytes
regs=[("ah","rax"),("bh","rbx"),("ch","rcx"),("dh","rdx")]
def low(r): return r[1]+"l"
def head(name): p(f".globl {name}\n{name}:\n    pushq %rbx\n    movq %rdi, %rax\n    movq %rsi, %rbx\n    movq %rdi, %r8\n    movq %rcx, %r9\n    movq %rdx, %r10\n    movq $1, %rsi")
def tail(): p("    movq %rsi, %rax\n    popq %rbx\n    ret")
head("high_moves")
for h,r in regs:
    o=[x for x in regs if x[0]!=h]
    p(f"    movb %{h}, %{o[0][0]}"); mix("%"+o[0][1])
    p(f"    movb %{h}, %{low(o[1][1])}"); mix("%"+o[1][1])
    p(f"    movb %{h}, %{low(r)}"); mix("%"+r)
    p(f"    movb %{low(o[2][1])}, %{h}"); mix("%"+r)
    p(f"    movb %{low(r)}, %{h}"); mix("%"+r)
    p(f"    movb $-7, %{h}"); mix("%"+r)
    p(f"    pushq %r8\n    movb %{h}, 3(%rsp)\n    movb (%rsp), %{h}\n    popq %r8"); mix("%"+r); mix("%r8")
    for m in "movzbl","movsbl": p(f"    {m} %{h}, %e{o[1][0][0]}x"); mix("%"+o[1][1]); p(f"    movq %r10, %{o[1][1]}")
    for m in "movzbw","movsbw": p(f"    {m} %{h}, %{r[1:]}"); mix("%"+r); p(f"    movq %r9, %{r}")
    p(f"    movzbl %{h}, %e{h[0]}x"); mix("%"+r); p(f"    movq %r8, %{r}")
tail()
for name,ops in ("high_adds",["add","sub","adc","sbb"]),("high_logic",["and","or","xor"]):
    head(name)
    for h,r in regs:
        o=[x for x in regs if x[0]!=h]
        for op in ops:
            fresh = "".join(f"    movq %{x}, %{y}\n" for x,y in zip(("r8","r9","r10","rdi"),("rax","rbx","rcx","rdx")))
            pre = fresh + ("    cmpq %r9, %r8\n" if op in("adc","sbb") else "")
            for a,b in (h,o[0][0]),(low(o[1][1]),h),(h,low(o[2][1])),("$0x47",h),("m",h),(h,"m"),(h,h),(low(r),h),(h,low(r)):
                if op=="sbb" and a==b: pass
                fa=lambda x: x if x[0]=="$" else ("5(%rsp)" if x=="m" else "%"+x)
                q="b"
                if "m" in (a,b): p("    pushq %r10")
                p(f"{pre}    {op}{q} {fa(a)}, {fa(b)}")
                fl="setc" if op in ("add","sub","adc","sbb") else "sets"
                p(f"    {fl} %r11b\n    movzbl %r11b, %r11d")
                if "m" in (a,b): p("    popq %r10")
                mix("%r11"); mix("%"+(r if b in(h,low(r)) else o[0][1] if b==o[0][0] else o[2][1] if b!="m" else "r10"[0:]))
    tail()
head("high_compare")
for h,r in regs:
    o=[x for x in regs if x[0]!=h]
    for a in "%"+o[0][0],"%"+low(o[1][1]),"$-90","%"+h:
        for op in "cmp","test":
            for cc in ("a","e","g","l","s") if op=="cmp" else ("e","s","g"):
                p(f"    {op}b {a}, %{h}\n    set{cc} %r11b\n    movzbl %r11b, %r11d"); mix("%r11")
    p(f"    cmpb %{h}, %r8b" if 0 else f"    cmpb %{h}, %{low(o[2][1])}\n    setb %{h}"); mix("%"+r)
    p(f"    cmpq %r9, %r10\n    setg %{h}"); mix("%"+r)
    p(f"    pushq %r8\n    movl $2, %e{h[0]}x\n    cmpq %r9, %r10\n    setb 1(%rsp)\n    setle 3(%rsp,%{r})\n    popq %{r}"); mix("%"+r)
    p(f"    movq %r8, %{r}")
tail()
head("high_one")
for h,r in regs:
    for op in "neg","not","inc","dec": p(f"    {op}b %{h}"); mix("%"+r)
    for op in "shl","shr","sar","rol","ror":
        p(f"    movq %r9, %{r}\n    {op}b $3, %{h}"); mix("%"+r)
    if h!="ch":
        for op in "shl","shr","sar","rol","ror": p(f"    movq %r10, %rcx\n    movq %r8, %{r}\n    {op}b %cl, %{h}"); mix("%"+r)
    if h != "ah": p(f"    movq %r9, %{r}\n    movq %r10, %rax\n    xchgb %{h}, %al"); mix("%"+r); mix()
    p(f"    movq %r9, %{r}\n    xchgb %{h}, %{low(r)}"); mix("%"+r)
    p(f"    movq %r9, %{r}")
    p(f"    imulb %{h}"); mix(); p(f"    mulb %{h}"); mix()
tail()
# adc, sbb, inc, dec, neg and xchg of 8 and of 16 bits, on registers and in memory, with the flags after them
flags={"adc":"cso","sbb":"csob","inc":"esogl","dec":"esogl","neg":"cesogal"}
flags["sbb"]=("c","s","o","l"); flags["adc"]=("c","s","o","l")
for q,a,b in ("b","%dil","%bl"),("w","%di","%bx"):
    head("carry_"+q)
    for op,cs in flags.items():
        two = op in ("adc","sbb")
        for c in cs:
            pre="    movq %r10, %rbx\n"+("    cmpq %r9, %r8\n" if two else "")
            p(f"{pre}    {op}{q} {a+', ' if two else ''}{b}\n    set{c} %r11b\n    movzbl %r11b, %r11d"); mix("%rbx"); mix("%r11")
            p(f"    pushq %r10\n{pre}    {op}{q} {a+', ' if two else ''}2(%rsp)\n    set{c} %r11b\n    movzbl %r11b, %r11d\n    popq %rbx"); mix("%rbx"); mix("%r11")
        if two:
            for x in "$0","$-1","$100",b:
                p(f"{pre}    {op}{q} {x}, {b}\n    setc %r11b\n    movzbl %r11b, %r11d"); mix("%rbx"); mix("%r11")
            p(f"    pushq %r10\n{pre}    {op}{q} 3(%rsp), {b}\n    popq %r11\n    {op}{q} $5, {b}"); mix("%rbx")   # a chain
        else: p(f"{pre}    {op}{q} {b}"); mix("%rbx")
    r = {"b":("%al","%bl","%r10b"),"w":("%ax","%bx","%r10w")}[q]
    p(f"    movq %r8, %rax\n    movq %r9, %rbx\n    xchg{q} {r[0]}, {r[1]}"); mix(); mix("%rbx")
    p(f"    xchg{q} {r[1]}, {r[2]}\n    xchg{q} {r[0]}, {r[0]}"); mix("%r10"); mix("%rbx"); mix()
    tail()
# a product and whether its upper half is 0
# xchg of 32 bits: the upper halves become zeros, also of one register with itself
head("swap_32")
p("    movq %r8, %rax\n    movq %r9, %rbx\n    cmpq %r8, %r9\n    xchgl %ebx, %eax\n    setg %r11b\n    movzbl %r11b, %r11d")
mix(); mix("%rbx"); mix("%r11")
p("    xchgl %r10d, %ebx\n    movq %r8, %rcx\n    movl $1, %edx\n    xchgl %edx, %edx"); mix("%r10"); mix("%rbx"); mix("%rdx")
p("    xchgl %ecx, %ecx"); mix("%rcx"); tail()
p(".globl mul_flags\nmul_flags:\n    movq $1, %r8\n    movq %rdx, %r9\n    xchgq %rsi, %r8")
for q,a,b in ("q","%rdi","%r8"),("l","%edi","%r8d"),("q","%r9","%rcx"),("l","%r9d","%ecx"):
    for c in "o","no","c","nc":
        p(f"    mov{q} {a}, %{'r' if q=='q' else 'e'}ax\n    mul{q} {b}\n    set{c} %r11b\n    movzbl %r11b, %r11d"); mix("%r11"); mix(); mix("%rdx")
    for c in "jo","jnc":
        l=f".Lm_{q}{c}{b[1:]}"
        p(f"    movq %r9, %rdx\n    mov{q} {a}, %{'r' if q=='q' else 'e'}ax\n    shr{q} $20, %{'r' if q=='q' else 'e'}ax\n    pushq {'%r8' if '8' in b else '%rcx'}\n    mul{q} (%rsp)\n    popq %r10\n    {c} {l}\n    addq $77, %rsi\n{l}:"); mix(); mix("%rdx")
p("    movq %rsi, %rax\n    ret")
p('.section .note.GNU-stack,"",@progbits')
(pathlib.Path(__file__).parent / "small.s").write_text("\n".join(out) + "\n")

# Signed division by hand: what gcc's code in signed_c.s does not use. The driver keeps faults away: no division by 0, and
# every quotient fits. All take their arguments as in C.
.text

# idivq_all(high, low, b, out): the division of high:low, 128 bits, by b in every register that can hold it, and in memory.
# For each: the quotient, the remainder, and the divisor after it.
.globl idivq_all
idivq_all:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r10
    movq %rsi, %r11
    movq %rdx, %r8
    movq %rcx, %r9
    movq %r8, %rcx
    movq %r11, %rax
    movq %r10, %rdx
    idivq %rcx
    movq %rax, 0(%r9)
    movq %rdx, 8(%r9)
    movq %rcx, 16(%r9)
    movq %r8, %rbx
    movq %r11, %rax
    movq %r10, %rdx
    idivq %rbx
    movq %rax, 24(%r9)
    movq %rdx, 32(%r9)
    movq %rbx, 40(%r9)
    movq %r8, %rsi
    movq %r11, %rax
    movq %r10, %rdx
    idivq %rsi
    movq %rax, 48(%r9)
    movq %rdx, 56(%r9)
    movq %rsi, 64(%r9)
    movq %r8, %rdi
    movq %r11, %rax
    movq %r10, %rdx
    idivq %rdi
    movq %rax, 72(%r9)
    movq %rdx, 80(%r9)
    movq %rdi, 88(%r9)
    movq %r8, %rbp
    movq %r11, %rax
    movq %r10, %rdx
    idivq %rbp
    movq %rax, 96(%r9)
    movq %rdx, 104(%r9)
    movq %rbp, 112(%r9)
    movq %r11, %rax
    movq %r10, %rdx
    idivq %r8
    movq %rax, 120(%r9)
    movq %rdx, 128(%r9)
    movq %r8, 136(%r9)
    movq %r8, %r12
    movq %r11, %rax
    movq %r10, %rdx
    idivq %r12
    movq %rax, 144(%r9)
    movq %rdx, 152(%r9)
    movq %r12, 160(%r9)
    movq %r8, %r13
    movq %r11, %rax
    movq %r10, %rdx
    idivq %r13
    movq %rax, 168(%r9)
    movq %rdx, 176(%r9)
    movq %r13, 184(%r9)
    movq %r8, %r14
    movq %r11, %rax
    movq %r10, %rdx
    idivq %r14
    movq %rax, 192(%r9)
    movq %rdx, 200(%r9)
    movq %r14, 208(%r9)
    movq %r8, %r15
    movq %r11, %rax
    movq %r10, %rdx
    idivq %r15
    movq %rax, 216(%r9)
    movq %rdx, 224(%r9)
    movq %r15, 232(%r9)
    # memory: at the stack pointer, and with an index
    pushq %r8
    movq %r11, %rax
    movq %r10, %rdx
    idivq (%rsp)
    movq %rax, 240(%r9)
    movq %rdx, 248(%r9)
    popq %rcx
    movq %rcx, 256(%r9)
    movq %r8, 280(%r9)
    movl $5, %ecx
    movq %r11, %rax
    movq %r10, %rdx
    idivq 240(%r9,%rcx,8)
    movq %rax, 264(%r9)
    movq %rdx, 272(%r9)
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret

# idivl_all: the same for 64 bits by 32. The upper halves of the arguments are not used.
.globl idivl_all
idivl_all:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r10
    movq %rsi, %r11
    movq %rdx, %r8
    movq %rcx, %r9
    movq %r8, %rcx
    movq %r11, %rax
    movq %r10, %rdx
    idivl %ecx
    movq %rax, 0(%r9)
    movq %rdx, 8(%r9)
    movq %rcx, 16(%r9)
    movq %r8, %rbx
    movq %r11, %rax
    movq %r10, %rdx
    idivl %ebx
    movq %rax, 24(%r9)
    movq %rdx, 32(%r9)
    movq %rbx, 40(%r9)
    movq %r8, %rsi
    movq %r11, %rax
    movq %r10, %rdx
    idivl %esi
    movq %rax, 48(%r9)
    movq %rdx, 56(%r9)
    movq %rsi, 64(%r9)
    movq %r8, %rdi
    movq %r11, %rax
    movq %r10, %rdx
    idivl %edi
    movq %rax, 72(%r9)
    movq %rdx, 80(%r9)
    movq %rdi, 88(%r9)
    movq %r8, %rbp
    movq %r11, %rax
    movq %r10, %rdx
    idivl %ebp
    movq %rax, 96(%r9)
    movq %rdx, 104(%r9)
    movq %rbp, 112(%r9)
    movq %r11, %rax
    movq %r10, %rdx
    idivl %r8d
    movq %rax, 120(%r9)
    movq %rdx, 128(%r9)
    movq %r8, 136(%r9)
    movq %r8, %r12
    movq %r11, %rax
    movq %r10, %rdx
    idivl %r12d
    movq %rax, 144(%r9)
    movq %rdx, 152(%r9)
    movq %r12, 160(%r9)
    movq %r8, %r13
    movq %r11, %rax
    movq %r10, %rdx
    idivl %r13d
    movq %rax, 168(%r9)
    movq %rdx, 176(%r9)
    movq %r13, 184(%r9)
    movq %r8, %r14
    movq %r11, %rax
    movq %r10, %rdx
    idivl %r14d
    movq %rax, 192(%r9)
    movq %rdx, 200(%r9)
    movq %r14, 208(%r9)
    movq %r8, %r15
    movq %r11, %rax
    movq %r10, %rdx
    idivl %r15d
    movq %rax, 216(%r9)
    movq %rdx, 224(%r9)
    movq %r15, 232(%r9)
    # memory: at the stack pointer, and with an index
    pushq %r8
    movq %r11, %rax
    movq %r10, %rdx
    idivl (%rsp)
    movq %rax, 240(%r9)
    movq %rdx, 248(%r9)
    popq %rcx
    movq %rcx, 256(%r9)
    movq %r8, 280(%r9)
    movl $5, %ecx
    movq %r11, %rax
    movq %r10, %rdx
    idivl 240(%r9,%rcx,8)
    movq %rax, 264(%r9)
    movq %rdx, 272(%r9)
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret

# idivq_self(high, low, 0, out), idivl_self: by rax itself
.globl idivq_self
idivq_self:
    movq %rdi, %rdx
    movq %rsi, %rax
    idivq %rax
    movq %rax, (%rcx)
    movq %rdx, 8(%rcx)
    ret

.globl idivl_self
idivl_self:
    movq %rdi, %rdx
    movq %rsi, %rax
    idivl %eax
    movq %rax, (%rcx)
    movq %rdx, 8(%rcx)
    ret

# idiv_rdx(a): by rdx itself. The quotient fits only for a negative dividend and rdx = -1.
.globl idiv_rdx
idiv_rdx:
    movq %rdi, %rax
    shrq $1, %rax
    notq %rax
    orq $1, %rax
    cqto
    idivq %rdx
    movq %rax, %rcx
    subq %rdx, %rcx
    movl %edi, %eax
    shrl $1, %eax
    notl %eax
    orl $1, %eax
    cltd
    idivl %edx
    imulq $1000003, %rcx, %rcx
    addq %rcx, %rax
    subq %rdx, %rax
    ret

# extend(a, b): cltd and cqto write rdx alone, and leave every flag as it was
.globl extend
extend:
    movq $-6148914691236517206, %rdx
    movq %rdi, %rax
    cmpq %rsi, %rdi
    cltd
    setl %cl
    seta %r8b
    movq %rdx, %r9
    sete %r10b
    cqto
    seto %r11b
    jb extend_below
    addq $77, %rdx
extend_below:
    movzbl %cl, %ecx
    movzbl %r8b, %r8d
    movzbl %r10b, %r10d
    movzbl %r11b, %r11d
    leaq (%rcx,%r8,2), %rcx
    leaq (%rcx,%r10,4), %rcx
    leaq (%rcx,%r11,8), %rcx
    imulq $1000003, %rdx, %rdx
    addq %r9, %rdx
    imulq $1000003, %rdx, %rdx
    addq %rcx, %rdx
    addq %rdx, %rax
    # an addition leaves the other carry
    addq %rsi, %rdi
    cqto
    adcq %rdx, %rax
    cltd
    ret

# divide_const(a, b): by numbers in .rodata, signed and unsigned
.globl divide_const
divide_const:
    movq %rdi, %rax
    cqto
    idivq minus_seven(%rip)
    movq %rax, %r8
    subq %rdx, %r8
    movl %esi, %eax
    cltd
    idivl int_max(%rip)
    imulq $31, %r8, %r8
    addq %rax, %r8
    subq %rdx, %r8
    movq %rdi, %rdx
    andl $7, %edx
    movq %rsi, %rax
    divq minus_seven(%rip)
    imulq $31, %r8, %r8
    addq %rax, %r8
    subq %rdx, %r8
    movq %rdi, %rdx
    andl $0x3fffffff, %edx
    movq %rsi, %rax
    divl int_max(%rip)
    imulq $31, %r8, %r8
    addq %r8, %rax
    subq %rdx, %rax
    ret

.section .rodata
.balign 8
minus_seven: .quad -7
int_max: .long 0x7fffffff

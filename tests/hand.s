# Hand-written cases for what gcc's code in compiled.s does not use. All take their arguments as in C.
.text

# rdi:rsi + rdx:rcx, the low half; the high half comes out xored with the carries
.globl add128
add128:
    addq %rcx, %rsi
    adcq %rdx, %rdi
    setc %al
    movzbl %al, %eax
    xorq %rsi, %rax
    addq %rdi, %rax
    ret

.globl sub128
sub128:
    subq %rcx, %rsi
    sbbq %rdx, %rdi
    movq %rdi, %rax
    jb sub128_borrow
    xorq %rsi, %rax
    ret
sub128_borrow:
    subq %rsi, %rax
    ret

# the low part of rdi * rsi / rdx xored with the remainder, with a product of 128 bits
.globl mulmod
mulmod:
    movq %rdx, %r8
    orq $1, %r8
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r8
    movq %rdx, %rax
    mulq %rsi
    movq %rax, %r9
    movq %rdx, %rax
    xorl %edx, %edx
    divq %r8
    movq %r9, %rax
    divq %r8
    xorq %rdx, %rax
    ret

# inc and dec leave the carry alone, and other flags of them are used
.globl keepcarry
keepcarry:
    xorl %eax, %eax
    movq $4, %rcx
keepcarry_loop:
    addq %rsi, %rdi
    decq %rcx
    adcq %rdi, %rax
    testq %rcx, %rcx
    jne keepcarry_loop
    incl %esi
    js keepcarry_neg
    subq %rsi, %rax
keepcarry_neg:
    ret

# bits: bsr, bswap, neg, not, shifts by cl, xchg
.globl bits
bits:
    pushq %rbx
    pushq %rbp
    movq %rdi, %rbx
    bswap %rbx
    movl %esi, %ecx
    movq $-1, %rbp
    bsrq %rdi, %rbp
    shlq %cl, %rbx
    xchgq %rbx, %rbp
    sarq %cl, %rdi
    negq %rdi
    notq %rbx
    leaq 5(%rbx,%rdi,8), %rax
    movl %esi, %edx
    bswap %edx
    shrl $3, %edx
    addq %rdx, %rax
    xorq %rbp, %rax
    popq %rbp
    popq %rbx
    ret

# 8 and 16 bits: only the low part of the register changes; every comparison
.globl narrow
narrow:
    movq %rdi, %rax
    addb %sil, %al
    movw %si, %dx
    subw %di, %dx
    xorw %dx, %ax
    cmpb %sil, %dil
    seto %cl
    setg %r8b
    cmpw %si, %di
    setbe %r9b
    setl %r10b
    addb %dil, %sil
    setc %r11b
    andb $15, %cl
    movzbl %r8b, %r8d
    movzbl %r9b, %r9d
    movzbl %r10b, %r10d
    movzbl %r11b, %r11d
    movzbl %cl, %ecx
    leaq (%rcx,%r8,2), %rcx
    leaq (%rcx,%r9,4), %rcx
    leaq (%rcx,%r10,8), %rcx
    shlq $4, %r11
    orq %r11, %rcx
    addq %rcx, %rax
    ret

# memory operands on both sides of an operation, data words of each size, a string
.globl memory
memory:
    leaq table(%rip), %r8
    andl $7, %edi
    movq (%r8,%rdi,8), %rax
    leaq count(%rip), %r9
    addq %rsi, (%r9)
    subl $1, 8(%r9)
    notb 13(%r9)
    incq 16(%r9)
    adcq $0, %rax
    addq (%r9), %rax
    xorq 8(%r9), %rax
    addq 16(%r9), %rax
    leaq text(%rip), %r10
    movzbl (%r10,%rdi), %ecx
    movzwl 2(%r9), %edx
    imulq $-77, %rcx, %rcx
    imulq %rdx, %rcx
    addq %rcx, %rax
    ret

.section .rodata
.balign 8
table: .quad 1, -2, 0x7fffffffffffffff, 0xffffffffffffffff, 5, 0x123456789abcdef0, 7, -9223372036854775808
text: .ascii "a#\"b\\\n\101\0"
.data
.p2align 3
count:
    .quad 40
    .long 0xffffffff
    .short -2
    .byte 1, 255
    .quad 0

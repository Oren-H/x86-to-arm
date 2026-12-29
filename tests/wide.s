# Products of twice the width: imul and mul with one operand, 64 and 32 bits, in registers and memory. Each function takes
# (a, b, junk, junk) as in C, multiplies in many ways and returns a mix of every rdx:rax that comes out. No flag that x86-64
# leaves open is used.
.text

# signed, 64 bits
.globl imul64
imul64:
    pushq %rbp
    pushq %r15
    movq %rdx, %r11
    xorl %r10d, %r10d
    # a register; it stays as it is
    movq %rdi, %rax
    movq %r11, %rdx
    imulq %rsi
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %rsi, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    imulq %rcx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r8
    imulq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rbp
    imulq %rbp
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r15
    imulq %r15
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %r15, %r10
    # rax by itself
    movq %rdi, %rax
    movq %r11, %rdx
    imulq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # by rdx, which gets the upper half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rdx
    imulq %rdx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    imulq %rdx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # memory: at the stack pointer, with an index, and with an index in a register that changes
    pushq %rsi
    movq %rdi, %rax
    movq %r11, %rdx
    imulq (%rsp)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $2, %ecx
    imulq -16(%rsp,%rcx,8)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $3, %edx
    imulq -24(%rsp,%rdx,8)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    popq %rcx
    addq %rcx, %r10
    # small and negative factors, so that the product fits in the lower half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    sarq $56, %rcx
    imulq %rcx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # the carry and the overflow flag of a comparison after it are those of the comparison
    imulq %rsi
    cmpq %rax, %rdx
    setc %al
    seto %cl
    movzbl %al, %eax
    movzbl %cl, %ecx
    leaq (%r10,%rax,2), %rax
    addq %rcx, %rax
    popq %r15
    popq %rbp
    ret

# signed, 32 bits: the upper halves of rax and rdx become 0
.globl imul32
imul32:
    pushq %rbp
    pushq %r15
    movq %rdx, %r11
    xorl %r10d, %r10d
    # a register; it stays as it is
    movq %rdi, %rax
    movq %r11, %rdx
    imull %esi
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %rsi, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    imull %ecx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r8
    imull %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rbp
    imull %ebp
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r15
    imull %r15d
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %r15, %r10
    # rax by itself
    movq %rdi, %rax
    movq %r11, %rdx
    imull %eax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # by rdx, which gets the upper half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rdx
    imull %edx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    imull %edx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # memory: at the stack pointer, with an index, and with an index in a register that changes
    pushq %rsi
    movq %rdi, %rax
    movq %r11, %rdx
    imull (%rsp)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $2, %ecx
    imull -8(%rsp,%rcx,4)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $3, %edx
    imull -12(%rsp,%rdx,4)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    popq %rcx
    addq %rcx, %r10
    # small and negative factors, so that the product fits in the lower half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    sarl $24, %ecx
    imull %ecx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # the carry and the overflow flag of a comparison after it are those of the comparison
    imull %esi
    cmpl %eax, %edx
    setc %al
    seto %cl
    movzbl %al, %eax
    movzbl %cl, %ecx
    leaq (%r10,%rax,2), %rax
    addq %rcx, %rax
    popq %r15
    popq %rbp
    ret

# unsigned, 64 bits
.globl mul64
mul64:
    pushq %rbp
    pushq %r15
    movq %rdx, %r11
    xorl %r10d, %r10d
    # a register; it stays as it is
    movq %rdi, %rax
    movq %r11, %rdx
    mulq %rsi
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %rsi, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    mulq %rcx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r8
    mulq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rbp
    mulq %rbp
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r15
    mulq %r15
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %r15, %r10
    # rax by itself
    movq %rdi, %rax
    movq %r11, %rdx
    mulq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # by rdx, which gets the upper half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rdx
    mulq %rdx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    mulq %rdx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # memory: at the stack pointer, with an index, and with an index in a register that changes
    pushq %rsi
    movq %rdi, %rax
    movq %r11, %rdx
    mulq (%rsp)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $2, %ecx
    mulq -16(%rsp,%rcx,8)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $3, %edx
    mulq -24(%rsp,%rdx,8)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    popq %rcx
    addq %rcx, %r10
    # small and negative factors, so that the product fits in the lower half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    sarq $56, %rcx
    mulq %rcx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # the carry and the overflow flag of a comparison after it are those of the comparison
    mulq %rsi
    cmpq %rax, %rdx
    setc %al
    seto %cl
    movzbl %al, %eax
    movzbl %cl, %ecx
    leaq (%r10,%rax,2), %rax
    addq %rcx, %rax
    popq %r15
    popq %rbp
    ret

# unsigned, 32 bits
.globl mul32
mul32:
    pushq %rbp
    pushq %r15
    movq %rdx, %r11
    xorl %r10d, %r10d
    # a register; it stays as it is
    movq %rdi, %rax
    movq %r11, %rdx
    mull %esi
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %rsi, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    mull %ecx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r8
    mull %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rbp
    mull %ebp
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %r15
    mull %r15d
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    addq %r15, %r10
    # rax by itself
    movq %rdi, %rax
    movq %r11, %rdx
    mull %eax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # by rdx, which gets the upper half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rdx
    mull %edx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    mull %edx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # memory: at the stack pointer, with an index, and with an index in a register that changes
    pushq %rsi
    movq %rdi, %rax
    movq %r11, %rdx
    mull (%rsp)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $2, %ecx
    mull -8(%rsp,%rcx,4)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    movq %rdi, %rax
    movq %r11, %rdx
    movl $3, %edx
    mull -12(%rsp,%rdx,4)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    popq %rcx
    addq %rcx, %r10
    # small and negative factors, so that the product fits in the lower half
    movq %rdi, %rax
    movq %r11, %rdx
    movq %rsi, %rcx
    sarl $24, %ecx
    mull %ecx
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    # the carry and the overflow flag of a comparison after it are those of the comparison
    mull %esi
    cmpl %eax, %edx
    setc %al
    seto %cl
    movzbl %al, %eax
    movzbl %cl, %ecx
    leaq (%r10,%rax,2), %rax
    addq %rcx, %rax
    popq %r15
    popq %rbp
    ret

# a branch on a flag that was set before a mov, with a product after it
.globl mulbranch
mulbranch:
    movq %rdi, %rax
    cmpq %rsi, %rdi
    jl .Lmulbranch_less
    imulq %rsi
    leaq 1(%rax,%rdx), %rax
    ret
.Lmulbranch_less:
    imull %esi
    subq %rdx, %rax
    ret

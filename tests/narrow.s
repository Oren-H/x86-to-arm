# 8 and 16 bits: sign extension, shifts and products, in registers and memory. Each function takes (a, b, c, count) as in
# C and returns a mix of whole 64-bit registers, so the bits that an instruction leaves alone count too. No flag that x86-64
# leaves open is used.
.text

# movs from 8 and 16 bits to 16, 32 and 64
.globl signext
signext:
    pushq %rbx
    pushq %rbp
    xorl %r10d, %r10d
    # movsbl: another register, the same register, memory with an offset and with an index
    movq %rsi, %rax
    movsbl %dil, %eax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %r8
    movsbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rdx, %rbp
    movsbl %bpl, %ebx
    imulq $0x5bd1e995, %r10, %r10
    addq %rbx, %r10
    pushq %rdi
    movq %rsi, %rax
    movsbl 3(%rsp), %eax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movl $1, %eax
    movsbl (%rsp,%rax,2), %eax
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # movswl: another register, the same register, memory with an offset and with an index
    movq %rsi, %rax
    movswl %di, %eax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %r8
    movswl %r8w, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rdx, %rbp
    movswl %bp, %ebx
    imulq $0x5bd1e995, %r10, %r10
    addq %rbx, %r10
    pushq %rdi
    movq %rsi, %rax
    movswl 3(%rsp), %eax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movl $1, %eax
    movswl (%rsp,%rax,2), %eax
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # movsbq: another register, the same register, memory with an offset and with an index
    movq %rsi, %rax
    movsbq %dil, %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %r8
    movsbq %r8b, %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rdx, %rbp
    movsbq %bpl, %rbx
    imulq $0x5bd1e995, %r10, %r10
    addq %rbx, %r10
    pushq %rdi
    movq %rsi, %rax
    movsbq 3(%rsp), %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movl $1, %eax
    movsbq (%rsp,%rax,2), %rax
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # movswq: another register, the same register, memory with an offset and with an index
    movq %rsi, %rax
    movswq %di, %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %r8
    movswq %r8w, %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rdx, %rbp
    movswq %bp, %rbx
    imulq $0x5bd1e995, %r10, %r10
    addq %rbx, %r10
    pushq %rdi
    movq %rsi, %rax
    movswq 3(%rsp), %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movl $1, %eax
    movswq (%rsp,%rax,2), %rax
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # movsbw: another register, the same register, memory with an offset and with an index
    movq %rsi, %rax
    movsbw %dil, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %r8
    movsbw %r8b, %r8w
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rdx, %rbp
    movsbw %bpl, %bx
    imulq $0x5bd1e995, %r10, %r10
    addq %rbx, %r10
    pushq %rdi
    movq %rsi, %rax
    movsbw 3(%rsp), %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movl $1, %eax
    movsbw (%rsp,%rax,2), %ax
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # the short names
    movq %rdx, %rax
    cbtw
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    cwtl
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    cltq
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # the flags go through
    cmpq %rsi, %rdi
    movswl %dx, %eax
    movsbw %dl, %dx
    setl %cl
    seta %r8b
    movzbl %cl, %ecx
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rcx, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %r10, %rax
    popq %rbp
    popq %rbx
    ret

# shifts of 8 bits by constants, with the zero and the sign flag, and by cl
.globl shift8
shift8:
    pushq %rbx
    pushq %rbp
    xorl %r10d, %r10d
    movq %rdi, %rax
    sarb $1, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarb $1, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarb $3, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarb $7, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarb $7, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    sarb $8, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarb $8, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarb $15, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarb $15, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    sarb $16, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    sarb $24, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarb $31, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarb $31, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # by one, and by cl
    sarb %dl
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    sarb %cl, %dil
    imulq $0x5bd1e995, %r10, %r10
    addq %rdi, %r10
    sarb %cl, %sil
    imulq $0x5bd1e995, %r10, %r10
    addq %rsi, %r10
    # the count itself, and memory
    movq %rcx, %rbx
    sarb %cl, %cl
    imulq $0x5bd1e995, %r10, %r10
    addq %rcx, %r10
    movq %rbx, %rcx
    pushq %rdi
    sarb %cl, 2(%rsp)
    sarb $2, (%rsp)
    sets %r8b
    sarb 5(%rsp)
    movzbl %r8b, %r8d
    popq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    leaq (%rsi,%r10), %rsi
    movq %rdi, %rax
    shrb $1, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrb $1, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrb $3, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrb $7, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrb $7, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shrb $8, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrb $8, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrb $15, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrb $15, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shrb $16, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shrb $24, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrb $31, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrb $31, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # by one, and by cl
    shrb %dl
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    shrb %cl, %dil
    imulq $0x5bd1e995, %r10, %r10
    addq %rdi, %r10
    shrb %cl, %sil
    imulq $0x5bd1e995, %r10, %r10
    addq %rsi, %r10
    # the count itself, and memory
    movq %rcx, %rbx
    shrb %cl, %cl
    imulq $0x5bd1e995, %r10, %r10
    addq %rcx, %r10
    movq %rbx, %rcx
    pushq %rdi
    shrb %cl, 2(%rsp)
    shrb $2, (%rsp)
    sets %r8b
    shrb 5(%rsp)
    movzbl %r8b, %r8d
    popq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    leaq (%rsi,%r10), %rsi
    movq %rdi, %rax
    shlb $1, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlb $1, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlb $3, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlb $7, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlb $7, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shlb $8, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlb $8, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlb $15, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlb $15, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shlb $16, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shlb $24, %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlb $31, %al
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlb $31, %r9b
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # by one, and by cl
    shlb %dl
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    shlb %cl, %dil
    imulq $0x5bd1e995, %r10, %r10
    addq %rdi, %r10
    shlb %cl, %sil
    imulq $0x5bd1e995, %r10, %r10
    addq %rsi, %r10
    # the count itself, and memory
    movq %rcx, %rbx
    shlb %cl, %cl
    imulq $0x5bd1e995, %r10, %r10
    addq %rcx, %r10
    movq %rbx, %rcx
    pushq %rdi
    shlb %cl, 2(%rsp)
    shlb $2, (%rsp)
    sets %r8b
    shlb 5(%rsp)
    movzbl %r8b, %r8d
    popq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    leaq (%rsi,%r10), %rsi
    movq %r10, %rax
    popq %rbp
    popq %rbx
    ret

# shifts of 16 bits by constants, with the zero and the sign flag, and by cl
.globl shift16
shift16:
    pushq %rbx
    pushq %rbp
    xorl %r10d, %r10d
    movq %rdi, %rax
    sarw $1, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarw $1, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarw $3, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarw $7, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarw $7, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    sarw $8, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarw $8, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarw $15, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarw $15, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    sarw $16, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    sarw $24, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    sarw $31, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    sarw $31, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # by one, and by cl
    sarw %dx
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    sarw %cl, %di
    imulq $0x5bd1e995, %r10, %r10
    addq %rdi, %r10
    sarw %cl, %si
    imulq $0x5bd1e995, %r10, %r10
    addq %rsi, %r10
    # the count itself, and memory
    movq %rcx, %rbx
    sarw %cl, %cx
    imulq $0x5bd1e995, %r10, %r10
    addq %rcx, %r10
    movq %rbx, %rcx
    pushq %rdi
    sarw %cl, 2(%rsp)
    sarw $2, (%rsp)
    sets %r8b
    sarw 5(%rsp)
    movzbl %r8b, %r8d
    popq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    leaq (%rsi,%r10), %rsi
    movq %rdi, %rax
    shrw $1, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrw $1, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrw $3, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrw $7, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrw $7, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shrw $8, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrw $8, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrw $15, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrw $15, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shrw $16, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shrw $24, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shrw $31, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shrw $31, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # by one, and by cl
    shrw %dx
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    shrw %cl, %di
    imulq $0x5bd1e995, %r10, %r10
    addq %rdi, %r10
    shrw %cl, %si
    imulq $0x5bd1e995, %r10, %r10
    addq %rsi, %r10
    # the count itself, and memory
    movq %rcx, %rbx
    shrw %cl, %cx
    imulq $0x5bd1e995, %r10, %r10
    addq %rcx, %r10
    movq %rbx, %rcx
    pushq %rdi
    shrw %cl, 2(%rsp)
    shrw $2, (%rsp)
    sets %r8b
    shrw 5(%rsp)
    movzbl %r8b, %r8d
    popq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    leaq (%rsi,%r10), %rsi
    movq %rdi, %rax
    shlw $1, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlw $1, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlw $3, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlw $7, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlw $7, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shlw $8, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlw $8, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlw $15, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlw $15, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shlw $16, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    shlw $24, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdi, %rax
    shlw $31, %ax
    sete %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    movq %rsi, %r9
    shlw $31, %r9w
    sets %r8b
    movzbl %r8b, %r8d
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # by one, and by cl
    shlw %dx
    imulq $0x5bd1e995, %r10, %r10
    addq %rdx, %r10
    shlw %cl, %di
    imulq $0x5bd1e995, %r10, %r10
    addq %rdi, %r10
    shlw %cl, %si
    imulq $0x5bd1e995, %r10, %r10
    addq %rsi, %r10
    # the count itself, and memory
    movq %rcx, %rbx
    shlw %cl, %cx
    imulq $0x5bd1e995, %r10, %r10
    addq %rcx, %r10
    movq %rbx, %rcx
    pushq %rdi
    shlw %cl, 2(%rsp)
    shlw $2, (%rsp)
    sets %r8b
    shlw 5(%rsp)
    movzbl %r8b, %r8d
    popq %rax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    leaq (%rsi,%r10), %rsi
    movq %r10, %rax
    popq %rbp
    popq %rbx
    ret

# products of 16 and 8 bits
.globl mulnarrow
mulnarrow:
    pushq %rbx
    pushq %rbp
    xorl %r10d, %r10d
    # 16 bits: two operands, a constant, memory
    movq %rdi, %rax
    imulw %si, %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rdx, %rbx
    imulw $1000, %di, %bx
    imulq $0x5bd1e995, %r10, %r10
    addq %rbx, %r10
    movq %rdi, %rbp
    imulw $-3, %bp, %bp
    imulq $0x5bd1e995, %r10, %r10
    addq %rbp, %r10
    movq %rsi, %r8
    imulw %r8w, %r8w
    imulq $0x5bd1e995, %r10, %r10
    addq %r8, %r10
    pushq %rdi
    movq %rsi, %rax
    imulw 2(%rsp), %ax
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulw $-32768, 4(%rsp), %ax
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # imulb: the product in ax; the bits above it stay
    movq %rdi, %rax
    imulb %sil
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    imulb %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    imulb %dl
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    pushq %rdi
    movq %rdx, %rax
    imulb 7(%rsp)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movl $1, %ebx
    movq %rsi, %rax
    imulb 2(%rsp,%rbx)
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    # mulb: the product in ax; the bits above it stay
    movq %rdi, %rax
    mulb %sil
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %rsi, %rax
    mulb %al
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    mulb %dl
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    pushq %rdi
    movq %rdx, %rax
    mulb 7(%rsp)
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movl $1, %ebx
    movq %rsi, %rax
    mulb 2(%rsp,%rbx)
    popq %r8
    imulq $0x5bd1e995, %r10, %r10
    addq %rax, %r10
    movq %r10, %rax
    popq %rbp
    popq %rbx
    ret

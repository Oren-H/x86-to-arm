# Rotations: rol and ror of every width by constants and by cl, rorx. Nothing here uses the carry or the overflow flag
# after a rotation. All functions take their arguments as in C; the count is the fourth one, in cl.
.text
# 64 bits, in registers
.globl rot64
rot64:
    xorl %eax, %eax
    movq %rdi, %r8
    rolq %cl, %r8
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorq %cl, %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolq %r8
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorq %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    rolq $1, %r8
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorq $1, %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolq $3, %r8
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorq $3, %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    rolq $32, %r8
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorq $32, %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolq $63, %r8
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorq $63, %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    # the count itself
    movq %rcx, %rdx
    rolq %cl, %rcx
    imulq $0x5bd1e995, %rax, %rax
    addq %rcx, %rax
    movq %rdx, %rcx
    rorl %cl, %ecx
    imulq $0x5bd1e995, %rax, %rax
    addq %rcx, %rax
    ret

# 32 bits, in registers
.globl rot32
rot32:
    xorl %eax, %eax
    movq %rdi, %r8
    roll %cl, %r8d
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorl %cl, %r9d
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    roll %r8d
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorl %r9d
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    roll $1, %r8d
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorl $1, %r9d
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    roll $3, %r8d
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorl $3, %r9d
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    roll $16, %r8d
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorl $16, %r9d
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    roll $31, %r8d
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorl $31, %r9d
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    ret

# 16 bits, in registers; the other bits of the register stay
.globl rot16
rot16:
    xorl %eax, %eax
    movq %rdi, %r8
    rolw %cl, %r8w
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorw %cl, %r9w
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolw %r8w
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorw %r9w
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    rolw $1, %r8w
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorw $1, %r9w
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolw $3, %r8w
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorw $3, %r9w
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    rolw $8, %r8w
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorw $8, %r9w
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolw $15, %r8w
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorw $15, %r9w
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    rorw %cl, %cx
    imulq $0x5bd1e995, %rax, %rax
    addq %rcx, %rax
    ret

# 8 bits, in registers; the other bits of the register stay
.globl rot8
rot8:
    xorl %eax, %eax
    movq %rdi, %r8
    rolb %cl, %r8b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorb %cl, %r9b
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolb %r8b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorb %r9b
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    rolb $1, %r8b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorb $1, %r9b
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolb $3, %r8b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorb $3, %r9b
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rdi, %r8
    rolb $4, %r8b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rdi, %r9
    rorb $4, %r9b
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq %rsi, %r8
    rolb $7, %r8b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    movq %rsi, %r9
    rorb $7, %r9b
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    rolb %cl, %cl
    imulq $0x5bd1e995, %rax, %rax
    addq %rcx, %rax
    ret

# every width by cl, with each count of a table
.globl rotedge
rotedge:
    xorl %eax, %eax
    movq %rdi, %r8
    movq %rsi, %r9
    movq %rdx, %r10
    movq %rdi, %r11
    leaq rotcounts(%rip), %rdi
    movl $14, %esi
rotedge_next:
    movzbl -1(%rdi,%rsi), %ecx
    rolq %cl, %r8
    roll %cl, %r9d
    rolw %cl, %r10w
    rolb %cl, %r11b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r10, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r11, %rax
    addq %rdx, %r9
    addq %rdx, %r8
    rorq %cl, %r9
    rorl %cl, %r8d
    rorw %cl, %r11w
    rorb %cl, %r10b
    imulq $0x5bd1e995, %rax, %rax
    addq %r8, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r10, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r11, %rax
    addq %rax, %r8
    decl %esi
    jne rotedge_next
    ret

# in memory
.globl rotmem
rotmem:
    leaq rotdata(%rip), %r8
    movq %rdi, (%r8)
    movq %rsi, 8(%r8)
    movq %rdx, 16(%r8)
    xorl %eax, %eax
    rolq %cl, (%r8)
    roll %cl, 8(%r8)
    rolw %cl, 13(%r8)
    rolb %cl, 17(%r8)
    movq (%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 8(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 16(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    rorq %cl, (%r8)
    rorl %cl, 9(%r8)
    rorw %cl, 14(%r8)
    rorb %cl, 18(%r8)
    movq (%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 8(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 16(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    rolq $5, (%r8)
    roll $5, 8(%r8)
    rolw $5, 13(%r8)
    rolb $5, 19(%r8)
    movq (%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 8(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 16(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    rorq $7, (%r8)
    rorl $7, 9(%r8)
    rorw $7, 14(%r8)
    rorb $7, 20(%r8)
    movq (%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 8(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 16(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    rolq (%r8)
    roll 8(%r8)
    rolw 13(%r8)
    rolb 21(%r8)
    movq (%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 8(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 16(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    rorq $1, (%r8)
    rorl $1, 9(%r8)
    rorw $1, 14(%r8)
    rorb $1, 22(%r8)
    movq (%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 8(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    movq 16(%r8), %r9
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    ret

# the zero and the sign flag of a comparison go through rotations, also through one by 0
.globl rotflags
rotflags:
    movq %rdi, %rax
    movq %rdx, %r8
    cmpq %rsi, %rdi
    rolq %cl, %rax
    rorw %cl, %r8w
    rorl $9, %r8d
    sete %r9b
    sets %r10b
    movzbl %r9b, %r9d
    movzbl %r10b, %r10d
    leaq (%r9,%r10,2), %r9
    addq %r8, %rax
    testl %edx, %esi
    rorb %cl, %r9b
    js rotflags_neg
    roll $1, %eax
    je rotflags_zero
    addq %r9, %rax
    ret
rotflags_neg:
    rolb $3, %al
    subq %r9, %rax
    ret
rotflags_zero:
    notq %rax
    xorq %r9, %rax
    ret

# the zero flag of the loop count, set before the rotations of the loop
.globl rotloop
rotloop:
    movq %rdi, %rax
    movl $5, %edx
rotloop_next:
    addq %rsi, %rax
    decl %edx
    rolq $13, %rax
    rorl %cl, %esi
    jne rotloop_next
    ret

# rorx changes no flag at all, and takes its source from memory too
.globl rotx
rotx:
    leaq rotdata(%rip), %r8
    movq %rsi, 24(%r8)
    xorl %eax, %eax
    cmpq %rdx, %rcx
    rorx $1, %rdi, %r9
    rorx $31, %edi, %r10d
    rorx $63, 24(%r8), %r11
    rorx $6, 25(%r8), %esi
    rorx $0, %edi, %edi
    seta %al
    setg %cl
    movzbl %cl, %ecx
    leaq (%rax,%rcx,2), %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r9, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r10, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %r11, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %rsi, %rax
    imulq $0x5bd1e995, %rax, %rax
    addq %rdi, %rax
    ret

.section .rodata
rotcounts: .byte 0, 1, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 255
.data
.p2align 3
rotdata: .quad 0, 0, 0, 0

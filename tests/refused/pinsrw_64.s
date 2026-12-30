    .text
    .globl f
f:
    pinsrw $1, %rax, %xmm0
    ret

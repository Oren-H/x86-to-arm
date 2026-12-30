    .text
    .globl f
f:
    pinsrw $8, %eax, %xmm0
    ret

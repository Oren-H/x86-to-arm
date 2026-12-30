    .text
    .globl f
f:
    psllw $256, %xmm0
    ret

    .text
    .globl f
f:
    cvtsi2sd %ax, %xmm0
    ret

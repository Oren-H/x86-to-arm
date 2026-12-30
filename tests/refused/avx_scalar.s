    .text
    .globl f
f:
    vaddsd %xmm2, %xmm1, %xmm0
    ret

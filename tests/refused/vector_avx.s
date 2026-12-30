    .text
    .globl f
f:
    vpaddd %xmm2, %xmm1, %xmm0
    ret

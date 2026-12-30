    .text
    .globl f
f:
    pslldq %xmm1, %xmm0
    ret

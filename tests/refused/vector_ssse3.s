    .text
    .globl f
f:
    pshufb %xmm1, %xmm0
    ret

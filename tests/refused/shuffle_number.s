    .text
    .globl f
f:
    shufpd $4, %xmm1, %xmm0
    ret

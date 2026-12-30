    .text
    .globl f
f:
    pshufd $010, %xmm1, %xmm0
    ret

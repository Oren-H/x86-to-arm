    .text
    .globl f
f:
    cvtsi2sd (%rdi), %xmm0
    ret

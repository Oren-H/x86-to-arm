    .text
    .globl f
f:
    comisd %xmm1, %xmm0
    jl f
    ret

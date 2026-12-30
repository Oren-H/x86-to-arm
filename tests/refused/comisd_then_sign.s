    .text
    .globl f
f:
    comisd %xmm1, %xmm0
    sets %al
    ret

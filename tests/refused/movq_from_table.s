    .text
    .globl f
f:
    movq x@GOTPCREL(%rip), %xmm0
    ret

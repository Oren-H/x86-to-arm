    .text
    .globl f
f:
    movsd .LC1(%rip), %xmm0
    ret
    .set .LC1,f-4

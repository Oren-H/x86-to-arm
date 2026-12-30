    .text
    .globl f
f:
    movsd .LC1(%rip), %xmm0
    ret
    .data
.LC0: .quad 0, 1
    .set .LC1,.LC0
    .set .LC1,.LC0+8

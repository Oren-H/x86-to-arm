    .text
    .globl f
f:
    ret
    .data
.LC0: .quad 0, 1
    .set .LC1,.LC0+8
    .quad .LC1

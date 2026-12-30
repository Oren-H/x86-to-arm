    .text
    .globl f
f:
    movsd g, %xmm0
    ret
    .data
g:  .quad 0

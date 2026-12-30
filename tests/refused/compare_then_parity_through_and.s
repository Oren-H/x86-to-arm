    .text
    .globl f
f:
    ucomisd %xmm1, %xmm0
    andl $1, %eax
    setp %al
    ret

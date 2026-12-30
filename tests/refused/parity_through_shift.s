    .text
    .globl f
f:
    ucomisd %xmm1, %xmm0
    shll %cl, %eax
    setp %al
    ret

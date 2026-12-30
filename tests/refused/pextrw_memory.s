    .text
    .globl f
f:
    pextrw $1, %xmm0, (%rdi)
    ret

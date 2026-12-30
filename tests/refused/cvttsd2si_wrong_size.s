    .text
    .globl f
f:
    cvttsd2sil %xmm0, %rax
    ret

    .text
    .globl f
f:
    fldl (%rdi)
    fstpl (%rsi)
    ret

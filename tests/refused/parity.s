.text
.globl f
f:
    cmpq %rsi, %rdi
    jp f
    ret

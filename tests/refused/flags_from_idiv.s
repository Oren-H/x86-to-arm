.text
.globl f
f:
    movq %rdi, %rax
    cqto
    idivq %rsi
    je f
    ret

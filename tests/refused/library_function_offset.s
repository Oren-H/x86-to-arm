.text
.globl f
f:
    leaq    strlen+4(%rip), %rax
    ret

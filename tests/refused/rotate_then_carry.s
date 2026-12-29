.globl f
f:
    rolq $1, %rax
    setc %al
    ret

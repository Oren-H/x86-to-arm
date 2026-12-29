.text
.globl f
f:
    lock addq $1, (%rdi)
    ret

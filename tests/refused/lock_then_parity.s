.text
.globl f
f:
    lock addl $1, (%rdi)
    setp %al
    ret

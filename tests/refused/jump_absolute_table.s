.text
.globl f
f:
    jmp *t(,%rax,8)
.data
t:
    .quad 0

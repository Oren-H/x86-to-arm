.text
.globl f
f:
    movq g(,%rax,8), %rax
    ret
.data
g: .quad 1

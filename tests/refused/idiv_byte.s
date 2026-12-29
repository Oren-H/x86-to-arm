.text
.globl f
f:
    movl %edi, %eax
    idivb %cl
    ret

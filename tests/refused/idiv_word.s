.text
.globl f
f:
    movl %edi, %eax
    movl %esi, %edx
    idivw %cx
    ret

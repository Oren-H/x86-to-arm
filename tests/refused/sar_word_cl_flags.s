.globl f
f:
    movl %esi, %ecx
    cmpl %esi, %edi
    sarw %cl, %di
    sete %al
    ret

.globl f
f:
    movw %di, %ax
    sarw $3, %ax
    setc %al
    ret

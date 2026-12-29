.globl f
f:
    imulw $1000, %di, %ax
    jo g
    ret
g:
    ret

.globl f
f:
    movw %di, %ax
    cwtd
    idivw %si
    setc %al
    ret

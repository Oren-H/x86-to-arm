.globl f
f:
    movb %dil, %al
    mulb %sil
    jo g
    ret
g:
    ret

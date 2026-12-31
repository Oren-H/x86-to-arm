    .text
    .globl f
f:
    imull %esi, %edi
    setnp %al
    ret

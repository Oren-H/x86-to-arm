    .text
    .globl f
f:
    testb %dil, %dil
    rolb $1, %dil
    setnp %al
    ret

    .text
    .globl f
f:
    testb %dil, %dil
    setnp %al
    sete %dl
    ret

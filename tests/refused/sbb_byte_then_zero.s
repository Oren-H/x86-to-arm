.globl f
f:
    cmpq %rsi, %rdi
    sbbb %dl, %cl
    sete %al
    ret

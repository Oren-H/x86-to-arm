.globl f
f:
    cmpq %rdi, %rsi
    rorq %cl, %rax
    jg g
    ret
g:
    ret

.globl f
f:
    movq %rdi, %rax
    imulq %rsi
    jo g
    ret
g:
    ret

# the address of a label where a flag is live
.globl f
f:
    leaq    4+g(%rip), %rax
    cmpq    %rdi, %rsi
g:
    jb      g
    ret

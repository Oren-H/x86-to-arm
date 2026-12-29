# the address of a label where a flag is live
.globl f
f:
    cmpq    %rdi, %rsi
g:
    jb      g
    ret
.data
    .quad   g

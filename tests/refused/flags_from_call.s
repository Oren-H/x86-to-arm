.text
.globl f
f:
    call g
    jc f
    ret
g:
    cmpq %rsi, %rdi
    ret

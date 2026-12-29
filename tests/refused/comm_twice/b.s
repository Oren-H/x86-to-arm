.globl g
g:
    movl    x(%rip), %eax
    ret
    .comm   x,8,8

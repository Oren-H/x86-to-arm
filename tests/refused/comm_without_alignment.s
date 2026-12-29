.globl f
f:
    movl    x(%rip), %eax
    ret
    .local  x
    .comm   x,4

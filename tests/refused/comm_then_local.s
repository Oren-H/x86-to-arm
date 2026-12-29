# is x a label of this file or of all? gcc puts the .local first
.globl f
f:
    movl    x(%rip), %eax
    ret
    .comm   x,4,4
    .local  x

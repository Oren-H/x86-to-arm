# a .comm without a .local is seen by all files, so this name is there twice
.globl f
f:
    movl    x(%rip), %eax
    ret
    .comm   x,4,4

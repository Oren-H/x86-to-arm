# an absolute address
.globl f
f:
    movl    t+4(%rdi), %eax
    ret
    .data
t:
    .long   1, 2

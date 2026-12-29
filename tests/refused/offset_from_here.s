# an offset from the instruction itself: the AArch64 code has other sizes
.globl f
f:
    movl    8(%rip), %eax
    ret

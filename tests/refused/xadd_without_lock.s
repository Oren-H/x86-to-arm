.text
.globl f
f:
    # it may have an address that is not aligned
    xaddl %eax, (%rdi)
    ret

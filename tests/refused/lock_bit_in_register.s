.text
.globl f
f:
    # the number of the bit may lead to another address
    lock btsl %eax, (%rdi)
    ret

.text
.globl f
f:
    lock negl (%rdi)
    ret

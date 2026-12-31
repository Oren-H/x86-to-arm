.text
.globl f
f:
    # the carry of the addition, which inc leaves alone
    addl %esi, %edx
    lock incl (%rdi)
    setc %al
    ret

.text
.globl f
f:
    # the first bytes of its code
    movq    strlen(%rip), %rax
    ret

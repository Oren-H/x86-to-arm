.text
.globl f
f:
    movq %rdi, %rax
    addq %rsi, %rax
    cwtd
    ret

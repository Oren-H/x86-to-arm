    .text
    .globl f
f:
    ldmxcsr (%rdi)
    ret

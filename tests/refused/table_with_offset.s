.text
.globl f
f:
    ret
.section .rodata
t:
    .long f-t+4

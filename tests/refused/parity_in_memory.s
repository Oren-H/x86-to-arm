    .text
    .globl f
f:
    xorb %sil, (%rdi)
    setnp %al
    ret

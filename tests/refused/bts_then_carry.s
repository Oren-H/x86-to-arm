.text
.globl f
f:
    btsq    %rsi, %rdi
    setc    %al
    ret

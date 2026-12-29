.text
.globl f
f:
    # the bit may lie outside the operand
    btq     %rsi, (%rdi)
    setc    %al
    ret

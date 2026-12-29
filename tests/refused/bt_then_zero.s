.text
.globl f
f:
    # bt leaves zf as it was
    cmpq    %rsi, %rdi
    btq     %rdx, %rdi
    sete    %al
    ret

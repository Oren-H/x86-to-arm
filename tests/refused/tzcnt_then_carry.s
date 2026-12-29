.text
.globl f
f:
    tzcntq  %rdi, %rax
    setc    %al
    ret

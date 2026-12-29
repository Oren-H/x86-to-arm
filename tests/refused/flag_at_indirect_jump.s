.text
.globl f
f:
    leaq g(%rip), %rax
    cmpq %rsi, %rdi
    jmp *%rax
g:
    setb %al
    ret

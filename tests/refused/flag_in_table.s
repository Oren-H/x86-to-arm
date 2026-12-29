.text
.globl f
f:
    cmpq %rsi, %rdi
    leaq t(%rip), %rdx
    movslq (%rdx,%rax,4), %rax
    leaq (%rdx,%rax), %rax
    jmp *%rax
g:
    setb %al
    ret
.section .rodata
t:
    .long g-t

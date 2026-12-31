.text
.globl f
f:
    # would call the function as AArch64 code
    leaq    t(%rip), %rdi
    xorl    %esi, %esi
    leaq    g(%rip), %rdx
    xorl    %ecx, %ecx
    call    pthread_create@PLT
    ret
g:
    xorl    %eax, %eax
    ret
.bss
t:
    .zero   8

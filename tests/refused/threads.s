.text
.globl f
f:
    # x86-64 keeps the order of plain loads and stores, their translation does not: see ATOMICS.md
    subq    $24, %rsp
    leaq    8(%rsp), %rdi
    xorl    %esi, %esi
    leaq    g(%rip), %rdx
    xorl    %ecx, %ecx
    call    pthread_create@PLT
    addq    $24, %rsp
    ret
g:
    xorl    %eax, %eax
    ret

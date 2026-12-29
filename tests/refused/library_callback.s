.text
.globl f
f:
    # would call the function as AArch64 code
    leaq    g(%rip), %rdi
    call    atexit@PLT
    ret
g:
    ret

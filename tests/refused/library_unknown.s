.text
.globl f
f:
    # not in the list: the buffer has another layout on AArch64
    call    stat@PLT
    ret

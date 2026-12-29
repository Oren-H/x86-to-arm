.text
.globl f
f:
    call *%rax
    setb %al
    ret

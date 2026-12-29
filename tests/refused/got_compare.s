.text
.globl f
f:
    # is there a g?
    cmpq    $0, g@GOTPCREL(%rip)
    sete    %al
    ret
.globl g
g:
    ret

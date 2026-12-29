.text
# the C library would call this one
.globl malloc
malloc:
    xorl    %eax, %eax
    ret

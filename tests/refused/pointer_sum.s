# twice an address is none
.globl f
f:
    ret
.data
    .quad   f+f

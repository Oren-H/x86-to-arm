.text
.globl f
f:
    # the address size makes ecx, esi and edi the registers
    addr32 rep movsb
    ret

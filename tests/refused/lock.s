.text
.globl f
f:
    # two registers for the address of 16 bytes: not among the locked instructions that are translated
    lock cmpxchg16b (%rdi)
    ret

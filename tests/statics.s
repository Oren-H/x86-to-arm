# statics.s: addresses with an offset from a label, and data made by .comm. Each function takes (a, b) as in C.
.text
.globl offsets                  # both orders, both signs, every width, and operands that are read and written
offsets:
    movq    8+numbers(%rip), %rax
    addq    numbers+16(%rip), %rax
    addq    -8+numbers_end(%rip), %rax
    addq    numbers_end-32(%rip), %rax
    addq    0+numbers(%rip), %rax
    movzbl  numbers+3(%rip), %ecx            # not a multiple of the width
    addq    %rcx, %rax
    movslq  1+numbers(%rip), %rcx
    addq    %rcx, %rax
    movswl  0x6+numbers(%rip), %ecx
    addl    %ecx, %eax
    addq    %rdi, 8+cells(%rip)
    xorl    %esi, 20+cells(%rip)
    movb    $77, cells+1(%rip)
    movw    %si, 2+cells(%rip)
    movl    $-5, 24+cells(%rip)
    incq    cells+24(%rip)
    addq    cells(%rip), %rax
    addq    8+cells(%rip), %rax
    addq    cells+16(%rip), %rax
    addq    24+cells(%rip), %rax
    ret

.globl far                      # offsets that no load holds: over 4096 * 8, over 2^12, 2^24, and negative ones
far:
    leaq    huge+17000000(%rip), %rcx
    movq    %rdi, (%rcx)
    movq    %rsi, 32768+huge(%rip)
    movb    %dil, huge+4097(%rip)
    movw    %si, huge+16777218(%rip)
    movq    huge+17000000(%rip), %rax
    addq    32768+huge(%rip), %rax
    movzbl  4097+huge(%rip), %edx
    addq    %rdx, %rax
    movzwl  16777218+huge(%rip), %edx
    addq    %rdx, %rax
    leaq    huge_middle(%rip), %rcx
    movq    %rdi, -8(%rcx)
    addq    -8+huge_middle(%rip), %rax       # back into the zeros before the label
    movq    %rsi, huge_middle-300(%rip)
    addq    -300(%rcx), %rax
    movq    %rdi, -5000+huge_middle(%rip)
    subq    huge_middle-5000(%rip), %rax
    leaq    huge-300(%rip), %rdx
    leaq    huge(%rip), %rcx
    subq    %rdx, %rcx
    addq    %rcx, %rax
    ret

.globl commons                  # `split` keeps its two words although .comm stands between them
commons:
    movq    %rdi, split(%rip)
    movq    %rsi, 8+split(%rip)
    leaq    split(%rip), %rcx
    movq    (%rcx), %rax
    subq    8(%rcx), %rax
    addq    %rax, own_zeros(%rip)
    addq    own_zeros(%rip), %rax
    addq    $3, 8+shared_zeros(%rip)
    addq    shared_zeros(%rip), %rax         # static_c.c writes it
    leaq    own_zeros(%rip), %rdx            # the alignment
    andl    $63, %edx
    addq    %rdx, %rax
    ret

.globl by_table                 # a jump through a word at an offset
by_table:
    leaq    targets(%rip), %rcx
    movslq  4+targets(%rip), %rax
    addq    %rcx, %rax
    movq    %rax, target+8(%rip)
    jmp     *8+target(%rip)
by_table_0:
    leaq    1(%rdi), %rax
    ret
by_table_1:
    leaq    (%rdi,%rsi,2), %rax
    ret

.section .rodata
targets:
    .long   by_table_0-targets, by_table_1-targets
.data
    .align 8
numbers:
    .quad   0x1122334455667788, -5, 1000000007, 0x7fffffffffffffff
numbers_end:
    .quad   99
.bss
    .align 8
cells:
    .zero   32
target:
    .zero   16
split:
    .zero   8
    .local  own_zeros
    .comm   own_zeros,24,64
    .comm   shared_zeros,16,16
    .zero   8
huge:
    .zero   8400000
huge_middle:
    .zero   8700000

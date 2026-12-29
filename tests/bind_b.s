# See bind_a.s.
.text
here:
    leaq    -3(%rdi,%rdi), %rax
    ret
.globl bind_b
bind_b:
    call    here
    call    turn
    cmpq    %rsi, %rdi
    jg      .L1
    addq    $2, %rax
.L1:
    addq    word(%rip), %rax
    call    swap
    ret
swap:                           # bind_a.s has another one, with a .globl
    subq    word2(%rip), %rax
    ret
turn:
    notq    %rax
    ret

.globl uses_b
uses_b:
    movl    %edi, narrow(%rip)
    movzwl  narrow1(%rip), %eax
    imulq   word(%rip), %rax
    addq    %rsi, word2(%rip)
    addq    word2(%rip), %rax
    ret

.globl jumps_b
jumps_b:
    movl    %edi, %eax
    andl    $3, %eax
    leaq    table(%rip), %rdx
    movslq  (%rdx,%rax,4), %rax
    addq    %rdx, %rax
    jmp     *%rax
.L6:
    leaq    50(%rsi), %rax
    ret
.L5:
    leaq    (%rsi,%rsi,8), %rax
    ret
.L4:
    movq    $12345, %rax
    ret

.section .rodata
.balign 4
table:
    .long   .L5-table, .L4-table, .L5-table, .L6-table
.data
.balign 8
narrow:
    .byte   -1
narrow1:
    .byte   -1, -1, -1, -1, -1, -1, -1
word:
    .quad   31
word2:
    .quad   -5000
.globl turn

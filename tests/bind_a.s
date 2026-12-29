# bind_a.s and bind_b.s: which label does a name mean? Both have the labels `here`, `word`, `narrow`, `table` and `.L1` of
# their own. `swap` has a .globl in bind_a.s and is a label of its own in bind_b.s; for `turn` it is the other way round.
# bind_a.s also has names that a new `.L1` and a new `here` could get. Each function takes (a, b) as in C.
.text
bind_a:                         # the .globl comes at the end
    call    here
    call    turn
    call    here.1
    cmpq    %rsi, %rdi
    jl      .L1
    addq    $1, %rax
.L1:
    addq    word(%rip), %rax
    call    swap
    jmp     .L1.1
    addq    $100, %rax
.L1.1:
    ret
here:
    leaq    5(%rdi), %rax
    ret
here.1:
    imulq   $7, %rax, %rax
    ret
turn:                           # bind_b.s has another one, with a .globl
    xorq    word2(%rip), %rax
    ret
swap:
    addq    %rsi, %rax
    ret

# a label in every kind of operand
.globl uses_a
uses_a:
    pushq   %rbx
    leaq    word(%rip), %rcx
    movq    word2(%rip), %rax
    movl    %edi, narrow(%rip)
    movzwl  narrow(%rip), %edx
    addq    %rdx, %rax
    movswq  narrow2(%rip), %rdx
    subq    %rdx, %rax
    movsbl  narrow1(%rip), %edx
    xorl    %edx, %eax
    pushq   word(%rip)
    popq    %rdx
    leaq    (%rax,%rdx,2), %rax
    cmpq    %rsi, word(%rip)
    cmovlq  8(%rcx), %rdx
    adcq    %rdx, %rax
    testb   $1, narrow(%rip)
    setne   %dl
    movb    %dl, narrow3(%rip)
    movl    $-7, narrow4(%rip)
    addl    $9, narrow4(%rip)
    sbbq    word(%rip), %rax
    notl    narrow4(%rip)
    negl    narrow4(%rip)
    incl    narrow4(%rip)
    decq    word2(%rip)
    shll    $3, narrow4(%rip)
    shrl    narrow4(%rip)
    sarl    $1, narrow4(%rip)
    roll    $5, narrow4(%rip)
    rorl    $6, narrow4(%rip)
    imulq   word(%rip), %rax
    imull   $3, narrow4(%rip), %edx
    addq    %rdx, %rax
    andq    $-2, word2(%rip)
    orq     $1, word2(%rip)
    movl    narrow(%rip), %ebx
    orl     $1, %ebx
    mull    narrow4(%rip)
    addq    %rdx, %rax
    imulq   word2(%rip)
    xorl    %edx, %edx
    divq    word(%rip)
    subq    %rdx, %rax
    cqto
    idivq   word2(%rip)
    addq    %rdx, %rax
    bsrl    narrow(%rip), %edx
    cmovel  %ebx, %edx
    addq    %rdx, %rax
    cmpq    %rsi, %rdi
    cmovgq  word(%rip), %rdx
    addq    %rdx, %rax
    rorxq   $9, word2(%rip), %rdx
    addq    %rdx, %rax
    pushq   word(%rip)              # a call through a pointer in memory, and a jump
    movq    %rax, %rbx
    leaq    here(%rip), %rax
    movq    %rax, word(%rip)
    call    *word(%rip)
    addq    %rax, %rbx
    leaq    .L2(%rip), %rax
    movq    %rax, word(%rip)
    jmp     *word(%rip)
    ret
.L2:
    popq    %rcx
    movq    %rcx, word(%rip)
    movq    %rbx, %rax
    popq    %rbx
    ret

# jump tables
.globl jumps_a
jumps_a:
    movl    %edi, %eax
    andl    $3, %eax
    leaq    table(%rip), %rdx
    movslq  (%rdx,%rax,4), %rax
    addq    %rdx, %rax
    jmp     *%rax
.L4:
    leaq    1(%rsi), %rax
    ret
.L5:
    leaq    2(%rsi,%rsi), %rax
    ret
.L6:
    movq    $-3, %rax
    ret

.section .rodata
.balign 4
table:
    .long   .L4-table, .L5-table, .L6-table, .L5-table
.data
.balign 8
word:
    .quad   1000003
word2:
    .quad   77
narrow:
    .byte   0
narrow1:
    .byte   0
narrow2:
    .byte   0
narrow3:
    .byte   0
narrow4:
    .long   0
.globl bind_a, swap

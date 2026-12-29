# strings.s: movs and stos, once and with rep, and the instructions for one bit. Each function takes (a, b, c, d) as in C.
.text
.globl copy_b           # rep movs from the first half of the room to the second; the count may be 0
copy_b:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    64(%r8), %rdi
    movq    %r9, %rcx
    andl    $31, %ecx
    rep movsb
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_copy_b:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_copy_b
    ret

.globl over_b           # rep movs onto itself, one element further: it repeats the first element; the count may be 0
over_b:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    1(%r8), %rdi
    movq    %r9, %rcx
    andl    $31, %ecx
    rep movsb
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_over_b:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_over_b
    ret

.globl back_b           # rep movs onto itself, one element back; the count may be 0
back_b:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    1(%r8), %rsi
    leaq    0(%r8), %rdi
    movq    %r9, %rcx
    andl    $31, %ecx
    rep movsb
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_back_b:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_back_b
    ret

.globl fill_b           # rep stos at an odd address; the flags of the cmp go through it
fill_b:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    3(%r8), %rdi
    movq    %r9, %rcx
    andl    $31, %ecx
    cmpq    %rsi, %rax
    rep stosb
    leaq    (%r8), %rsi
    jbe     low_b
    incq    %rsi
    low_b:
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_fill_b:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_fill_b
    ret

.globl once_b           # without rep
once_b:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    5(%r8), %rsi
    leaq    70(%r8), %rdi
    cld
    movsb
    stosb
    movsb
    stosb
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_once_b:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_once_b
    ret

.globl copy_w           # rep movs from the first half of the room to the second; the count may be 0
copy_w:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    64(%r8), %rdi
    movq    %r9, %rcx
    andl    $15, %ecx
    rep movsw
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_copy_w:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_copy_w
    ret

.globl over_w           # rep movs onto itself, one element further: it repeats the first element; the count may be 0
over_w:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    2(%r8), %rdi
    movq    %r9, %rcx
    andl    $15, %ecx
    rep movsw
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_over_w:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_over_w
    ret

.globl back_w           # rep movs onto itself, one element back; the count may be 0
back_w:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    2(%r8), %rsi
    leaq    0(%r8), %rdi
    movq    %r9, %rcx
    andl    $15, %ecx
    rep movsw
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_back_w:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_back_w
    ret

.globl fill_w           # rep stos at an odd address; the flags of the cmp go through it
fill_w:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    3(%r8), %rdi
    movq    %r9, %rcx
    andl    $15, %ecx
    cmpq    %rsi, %rax
    rep stosw
    leaq    (%r8), %rsi
    jbe     low_w
    incq    %rsi
    low_w:
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_fill_w:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_fill_w
    ret

.globl once_w           # without rep
once_w:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    5(%r8), %rsi
    leaq    70(%r8), %rdi
    cld
    movsw
    stosw
    movsw
    stosw
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_once_w:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_once_w
    ret

.globl copy_l           # rep movs from the first half of the room to the second; the count may be 0
copy_l:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    64(%r8), %rdi
    movq    %r9, %rcx
    andl    $7, %ecx
    rep movsl
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_copy_l:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_copy_l
    ret

.globl over_l           # rep movs onto itself, one element further: it repeats the first element; the count may be 0
over_l:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    4(%r8), %rdi
    movq    %r9, %rcx
    andl    $7, %ecx
    rep movsl
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_over_l:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_over_l
    ret

.globl back_l           # rep movs onto itself, one element back; the count may be 0
back_l:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    4(%r8), %rsi
    leaq    0(%r8), %rdi
    movq    %r9, %rcx
    andl    $7, %ecx
    rep movsl
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_back_l:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_back_l
    ret

.globl fill_l           # rep stos at an odd address; the flags of the cmp go through it
fill_l:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    3(%r8), %rdi
    movq    %r9, %rcx
    andl    $7, %ecx
    cmpq    %rsi, %rax
    rep stosl
    leaq    (%r8), %rsi
    jbe     low_l
    incq    %rsi
    low_l:
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_fill_l:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_fill_l
    ret

.globl once_l           # without rep
once_l:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    5(%r8), %rsi
    leaq    70(%r8), %rdi
    cld
    movsl
    stosl
    movsl
    stosl
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_once_l:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_once_l
    ret

.globl copy_q           # rep movs from the first half of the room to the second; the count may be 0
copy_q:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    64(%r8), %rdi
    movq    %r9, %rcx
    andl    $3, %ecx
    rep movsq
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_copy_q:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_copy_q
    ret

.globl over_q           # rep movs onto itself, one element further: it repeats the first element; the count may be 0
over_q:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    0(%r8), %rsi
    leaq    8(%r8), %rdi
    movq    %r9, %rcx
    andl    $3, %ecx
    rep movsq
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_over_q:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_over_q
    ret

.globl back_q           # rep movs onto itself, one element back; the count may be 0
back_q:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    leaq    8(%r8), %rsi
    leaq    0(%r8), %rdi
    movq    %r9, %rcx
    andl    $3, %ecx
    rep movsq
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_back_q:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_back_q
    ret

.globl fill_q           # rep stos at an odd address; the flags of the cmp go through it
fill_q:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    3(%r8), %rdi
    movq    %r9, %rcx
    andl    $3, %ecx
    cmpq    %rsi, %rax
    rep stosq
    leaq    (%r8), %rsi
    jbe     low_q
    incq    %rsi
    low_q:
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_fill_q:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_fill_q
    ret

.globl once_q           # without rep
once_q:
    leaq    room(%rip), %r8
    movq    %rdi, (%r8)
    movq    %rsi, 8(%r8)
    movq    %rdx, 16(%r8)
    movq    %rcx, 24(%r8)
    movq    %rdx, %r9
    movq    %rdi, 32(%r8)
    notq    %rsi
    movq    %rsi, 40(%r8)
    movq    %rdx, 48(%r8)
    movq    %rdi, 56(%r8)
    movq    %rcx, %rax
    leaq    5(%r8), %rsi
    leaq    70(%r8), %rdi
    cld
    movsq
    stosq
    movsq
    stosq
    subq    %r8, %rdi
    subq    %r8, %rsi
    imulq   $31, %rdi, %rax
    addq    %rsi, %rax
    imulq   $31, %rax
    addq    %rcx, %rax
    xorl    %edx, %edx
    sum_once_q:
    imulq   $1000003, %rax
    addq    (%r8,%rdx,8), %rax
    rorq    $7, %rax
    incq    %rdx
    cmpq    $16, %rdx
    jne     sum_once_q
    ret

.globl first_q          # bsf; a source of 0 leaves the destination and sets zf
first_q:
    movq    %rsi, %rax
    bsfq    %rdi, %rax
    jne     some_q
    addq    $1000, %rax
    some_q:
    movq    %rdx, %r8
    bsfq    %rdx, %rdx
    sete    %cl
    movzbl  %cl, %ecx
    imulq   $77, %rdx
    addq    %rdx, %rax
    leaq    (%rax,%rcx,4), %rax
    ret

.globl trail_q          # tzcnt gives the width for 0; rep bsf is the same instruction
trail_q:
    movq    %rsi, %rax
    tzcntq  %rdi, %rax
    shlq    $8, %rax
    rep bsfq %rsi, %rsi
    addq    %rsi, %rax
    orq     $256, %rdx
    pushq   %rdx
    rep bsfq (%rsp), %rcx
    addq    $8, %rsp
    shlq    $8, %rax
    addq    %rcx, %rax
    ret

.globl test_q           # bt, and cf as every kind of instruction reads it
test_q:
    xorl    %eax, %eax
    btq     %rsi, %rdi
    jnc     clear_q
    addq    $1, %rax
    clear_q:
    btq     %rdx, %rdx
    adcq    $10, %rax
    btq     $63, %rdi
    setc    %r8b
    movzbl  %r8b, %r8d
    leaq    (%rax,%r8,4), %rax
    btq     $0, %rcx
    sbbq    $100, %rax
    btq     $9, %rcx
    cmovcq  %rcx, %rax
    ret

.globl write_q          # bts, btr, btc, also with one register as both
write_q:
    movq    %rdi, %rax
    movq    %rdx, %r8
    btsq    %rsi, %rax
    btrq    %rdx, %rax
    btcq    %rcx, %rax
    btsq    %rdx, %rdx
    btrq    %rsi, %rsi
    btcq    %rcx, %rcx
    btsq    $3, %rdi
    btrq    $63, %rdi
    btcq    $17, %rdi
    xorq    %rdx, %rax
    rolq    $9, %rax
    xorq    %rsi, %rax
    rolq    $9, %rax
    xorq    %rcx, %rax
    rolq    $9, %rax
    xorq    %rdi, %rax
    ret

.globl first_l          # bsf; a source of 0 leaves the destination and sets zf
first_l:
    movq    %rsi, %rax
    bsfl    %edi, %eax
    jne     some_l
    addq    $1000, %rax
    some_l:
    movq    %rdx, %r8
    bsfl    %edx, %edx
    sete    %cl
    movzbl  %cl, %ecx
    imulq   $77, %rdx
    addq    %rdx, %rax
    leaq    (%rax,%rcx,4), %rax
    ret

.globl trail_l          # tzcnt gives the width for 0; rep bsf is the same instruction
trail_l:
    movq    %rsi, %rax
    tzcntl  %edi, %eax
    shlq    $8, %rax
    rep bsfl %esi, %esi
    addq    %rsi, %rax
    orq     $256, %rdx
    pushq   %rdx
    rep bsfl (%rsp), %ecx
    addq    $8, %rsp
    shlq    $8, %rax
    addq    %rcx, %rax
    ret

.globl test_l           # bt, and cf as every kind of instruction reads it
test_l:
    xorl    %eax, %eax
    btl     %esi, %edi
    jnc     clear_l
    addq    $1, %rax
    clear_l:
    btl     %edx, %edx
    adcq    $10, %rax
    btl     $31, %edi
    setc    %r8b
    movzbl  %r8b, %r8d
    leaq    (%rax,%r8,4), %rax
    btl     $0, %ecx
    sbbq    $100, %rax
    btl     $9, %ecx
    cmovcq  %rcx, %rax
    ret

.globl write_l          # bts, btr, btc, also with one register as both
write_l:
    movq    %rdi, %rax
    movq    %rdx, %r8
    btsl    %esi, %eax
    btrl    %edx, %eax
    btcl    %ecx, %eax
    btsl    %edx, %edx
    btrl    %esi, %esi
    btcl    %ecx, %ecx
    btsl    $3, %edi
    btrl    $31, %edi
    btcl    $17, %edi
    xorq    %rdx, %rax
    rolq    $9, %rax
    xorq    %rsi, %rax
    rolq    $9, %rax
    xorq    %rcx, %rax
    rolq    $9, %rax
    xorq    %rdi, %rax
    ret

.globl frame            # leave, after a frame of any size
frame:
    pushq   %rbp
    movq    %rsp, %rbp
    pushq   %rdi
    pushq   %rsi
    andl    $1023, %edx
    subq    %rdx, %rsp
    andq    $-16, %rsp
    movq    %rcx, (%rsp)
    movq    (%rsp), %rax
    addq    -8(%rbp), %rax
    subq    -16(%rbp), %rax
    leave
    ret

.bss
.align 16
room:
.zero 256

# pointers.s: addresses of labels as data. Each function takes (a, b) as in C. No result depends on where the program lies.
.text
.globl pointed                  # every form of a pointer, read through memory
pointed:
    leaq    places(%rip), %rcx
    movq    (%rcx), %rax
    movq    (%rax), %rax
    movq    8(%rcx), %rdx
    addq    (%rdx), %rax
    movq    16(%rcx), %rdx
    subq    (%rdx), %rax
    movq    24+places(%rip), %rdx
    xorq    8(%rdx), %rax                   # over the pointer 8 bytes before the array
    movq    places+32(%rip), %rdx
    addq    -16777216(%rdx), %rax           # over one far behind it
    movq    40(%rcx), %rdx
    movq    (%rdx), %rdx                    # a pointer to a pointer
    addq    (%rdx), %rax
    movq    48(%rcx), %rdx                  # a cell that is written
    addq    %rdi, (%rdx)
    addq    cell(%rip), %rax
    leaq    values+8(%rip), %rdx            # a stored address is the computed one
    cmpq    8(%rcx), %rdx
    sete    %dl
    movzbl  %dl, %edx
    addq    %rdx, %rax
    leaq    values(%rip), %rdx              # and the distance of two stored ones
    movq    16(%rcx), %rsi
    subq    %rdx, %rsi
    leaq    (%rax,%rsi,4), %rax
    ret

.globl called                   # functions, one with a .globl and two without, one of them also in bind_a.s and bind_b.s
called:
    pushq   %rbx
    movq    %rdi, %rbx
    andl    $3, %ebx
    leaq    actions(%rip), %rcx
    call    *(%rcx,%rbx,8)
    movq    %rax, %rdi
    movq    actions+8(%rip), %rax
    call    *%rax
    movq    %rax, %rdi
    call    *16+actions(%rip)
    popq    %rbx
    ret
.globl plus
plus:
    leaq    (%rdi,%rsi), %rax
    ret
here:
    leaq    -3(%rdi,%rsi,2), %rax
    ret
flip:
    movq    %rdi, %rax
    notq    %rax
    ret

.globl jumped                   # a jump table of addresses, as gcc makes it without -fpie
jumped:
    movq    %rdi, %rax
    andl    $3, %edi
    leaq    cases(%rip), %rdx
    jmp     *(%rdx,%rdi,8)
.L1:
    addq    %rsi, %rax
.L2:
    addq    $10, %rax
    ret
.L3:
    subq    %rsi, %rax
    ret

.globl walk                     # a list that is linked in the data, and that turns around at each call
walk:
    movq    head(%rip), %rcx
    xorl    %eax, %eax
    xorl    %edx, %edx
    testq   %rcx, %rcx
    je      .L5
.L4:
    imulq   $31, %rax, %rax
    addq    8(%rcx), %rax
    addq    %rdi, 8(%rcx)
    movq    (%rcx), %r8
    movq    %rdx, (%rcx)
    movq    %rcx, %rdx
    movq    %r8, %rcx
    testq   %rcx, %rcx
    jne     .L4
.L5:
    movq    %rdx, head(%rip)
    ret

.section .rodata
.balign 8
values:
    .quad   1000, 3000, 2000, 77
.data
.balign 8
places:
    .quad   values, values+8, 16+values, values-8, values + 0x1000000, .L9, cell
.L9:
    .quad   values + 24
actions:
    .quad   plus, here, flip, plus
cases:
    .quad   .L1, .L2, .L3, .L1
head:
    .quad   first
first:
    .quad   second, 5
second:
    .quad   third, -6
third:
    .quad   0, 7000000000
.bss
.balign 8
cell:
    .zero   8

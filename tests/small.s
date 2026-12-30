# Made by tests/small.py: division of 8 and of 16 bits, `cwtd`, and the registers ah, bh, ch and dh.
# In rsi is the value so far of what each function returns.
.text
.globl divb_all
divb_all:
    pushq %rbx
    pushq %rbp
    movzbl %dil, %eax
    movzbl %sil, %r8d
    movzbl %dl, %r9d
    movq %rcx, %rbp
    xorl %esi, %esi
    testl %r8d, %r8d
    jne .Ldivb_1
    movl $7, %r8d
.Ldivb_1:
    imull %r8d, %eax
    movl %r9d, %r10d
    shrl $3, %r10d
    addl %r10d, %eax
    movzwl %ax, %eax
    movl %eax, %r11d
    xorl %edx, %edx
    divl %r8d
    movzbl %al, %r10d
    cmpl %r10d, %eax
    je .Ldivb_3
    movl %r9d, %r11d
.Ldivb_3:
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    divb %r8b
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    pushq %r8
    divb (%rsp)
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movq %r8, %rbx
    shlq $8, %rbx
    movb $0x5a, %bl
    divb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movq %r8, %rcx
    shlq $8, %rcx
    movb $0x5a, %cl
    divb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movq %r8, %rdx
    shlq $8, %rdx
    movb $0x5a, %dl
    divb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl $0x103, %eax
    divb %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    popq %rbp
    popq %rbx
    ret
.globl divw_all
divw_all:
    pushq %rbx
    pushq %rbp
    movzwl %di, %eax
    movzwl %si, %r8d
    movzwl %dx, %r9d
    movq %rcx, %rbp
    xorl %esi, %esi
    testl %r8d, %r8d
    jne .Ldivw_1
    movl $7, %r8d
.Ldivw_1:
    imull %r8d, %eax
    movl %r9d, %r10d
    shrl $3, %r10d
    addl %r10d, %eax
    movl %eax, %r11d
    xorl %edx, %edx
    divl %r8d
    movzwl %ax, %r10d
    cmpl %r10d, %eax
    je .Ldivw_3
    movl %r9d, %r11d
.Ldivw_3:
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    divw %r8w
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    pushq %r8
    divw (%rsp)
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    movl %r8d, %ecx
    divw %cx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    movl %r8d, %ebx
    divw %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl $1234, %eax
    xorl %edx, %edx
    divw %ax
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    popq %rbp
    popq %rbx
    ret
.globl idivb_all
idivb_all:
    pushq %rbx
    pushq %rbp
    movsbl %dil, %eax
    movsbl %sil, %r8d
    movsbl %dl, %r9d
    movq %rcx, %rbp
    xorl %esi, %esi
    testl %r8d, %r8d
    jne .Lidivb_1
    movl $-3, %r8d
.Lidivb_1:
    imull %r8d, %eax
    movl %r9d, %r10d
    sarl $3, %r10d
    addl %r10d, %eax
    movswl %ax, %eax
    movl %eax, %r11d
    cltd
    cmpl $-1, %r8d
    je .Lidivb_2
    idivl %r8d
    movsbl %al, %r10d
    cmpl %r10d, %eax
    je .Lidivb_3
.Lidivb_2:
    movl %r9d, %r11d
    cmpl $-128, %r11d
    jne .Lidivb_3
    movl $5, %r11d
.Lidivb_3:
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    idivb %r8b
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    pushq %r8
    idivb (%rsp)
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movq %r8, %rbx
    shlq $8, %rbx
    movb $0x5a, %bl
    idivb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movq %r8, %rcx
    shlq $8, %rcx
    movb $0x5a, %cl
    idivb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movq %r8, %rdx
    shlq $8, %rdx
    movb $0x5a, %dl
    idivb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl $0x103, %eax
    idivb %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movsbw %r9b, %ax
    movl $11, %ecx
    idivb %cl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    popq %rbp
    popq %rbx
    ret
.globl idivw_all
idivw_all:
    pushq %rbx
    pushq %rbp
    movswl %di, %eax
    movswl %si, %r8d
    movswl %dx, %r9d
    movq %rcx, %rbp
    xorl %esi, %esi
    testl %r8d, %r8d
    jne .Lidivw_1
    movl $-3, %r8d
.Lidivw_1:
    imull %r8d, %eax
    movl %r9d, %r10d
    sarl $3, %r10d
    addl %r10d, %eax
    movl %eax, %r11d
    cltd
    cmpl $-1, %r8d
    je .Lidivw_2
    idivl %r8d
    movswl %ax, %r10d
    cmpl %r10d, %eax
    je .Lidivw_3
.Lidivw_2:
    movl %r9d, %r11d
    cmpl $-32768, %r11d
    jne .Lidivw_3
    movl $5, %r11d
.Lidivw_3:
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    idivw %r8w
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    pushq %r8
    idivw (%rsp)
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    movl %r8d, %ecx
    idivw %cx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movq %rbp, %rdx
    movw %r11w, %ax
    movl %r11d, %r10d
    shrl $16, %r10d
    movw %r10w, %dx
    movl %r8d, %ebx
    idivw %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl $1234, %eax
    xorl %edx, %edx
    idivw %ax
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rbp, %rax
    movw %r9w, %ax
    movq %rdi, %rdx
    movl $11, %ecx
    cwtd
    idivw %cx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    popq %rbp
    popq %rbx
    ret
.globl cwtd_all
cwtd_all:
    movq %rdi, %rax
    movq %rdx, %r8
    movq %rsi, %rdx
    cwtd
    movq %rdx, %rsi
    movq %r8, %rax
    cwtd
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    cmpq %rcx, %rdi
    cwtd
    adcq $0, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    ret
.globl high_moves
high_moves:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    movb %ah, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movb %ah, %cl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movb %ah, %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movb %dl, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movb %al, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movb $-7, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r8
    movb %ah, 3(%rsp)
    movb (%rsp), %ah
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r8, %rsi
    movzbl %ah, %ecx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r10, %rcx
    movsbl %ah, %ecx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r10, %rcx
    movzbw %ah, %ax
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    movsbw %ah, %ax
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    movzbl %ah, %eax
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movb %bh, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movb %bh, %cl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movb %bh, %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movb %dl, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movb %bl, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movb $-7, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r8
    movb %bh, 3(%rsp)
    movb (%rsp), %bh
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r8, %rsi
    movzbl %bh, %ecx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r10, %rcx
    movsbl %bh, %ecx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r10, %rcx
    movzbw %bh, %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    movsbw %bh, %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    movzbl %bh, %ebx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rbx
    movb %ch, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movb %ch, %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movb %ch, %cl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movb %dl, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movb %cl, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movb $-7, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r8
    movb %ch, 3(%rsp)
    movb (%rsp), %ch
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r8, %rsi
    movzbl %ch, %ebx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    movsbl %ch, %ebx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    movzbw %ch, %cx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    movsbw %ch, %cx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    movzbl %ch, %ecx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rcx
    movb %dh, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movb %dh, %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movb %dh, %dl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movb %cl, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movb %dl, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movb $-7, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r8
    movb %dh, 3(%rsp)
    movb (%rsp), %dh
    popq %r8
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r8, %rsi
    movzbl %dh, %ebx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    movsbl %dh, %ebx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    movzbw %dh, %dx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movsbw %dh, %dx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movzbl %dh, %edx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rdx
    movq %rsi, %rax
    popq %rbx
    ret
.globl high_adds
high_adds:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ah, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %cl, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ah, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb $0x47, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb 5(%rsp), %ah
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ah, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ah, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %al, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ah, %al
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ah, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %cl, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ah, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb $0x47, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb 5(%rsp), %ah
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ah, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ah, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %al, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ah, %al
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ah, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %cl, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ah, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb $0x47, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb 5(%rsp), %ah
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ah, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ah, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %al, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ah, %al
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ah, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %cl, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ah, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb $0x47, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb 5(%rsp), %ah
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ah, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ah, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %al, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ah, %al
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %cl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb $0x47, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb 5(%rsp), %bh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bh, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bh, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %cl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb $0x47, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb 5(%rsp), %bh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bh, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bh, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %cl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb $0x47, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb 5(%rsp), %bh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bh, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bh, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %cl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb $0x47, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb 5(%rsp), %bh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bh, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bl, %bh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bh, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ch, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ch, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb $0x47, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb 5(%rsp), %ch
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ch, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ch, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %cl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %ch, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ch, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ch, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb $0x47, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb 5(%rsp), %ch
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ch, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ch, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %cl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %ch, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ch, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ch, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb $0x47, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb 5(%rsp), %ch
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ch, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ch, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %cl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %ch, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ch, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ch, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb $0x47, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb 5(%rsp), %ch
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ch, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ch, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %cl, %ch
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %ch, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %dh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %bl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %dh, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb $0x47, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb 5(%rsp), %dh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %dh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %dh, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %dl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    addb %dh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %dh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %bl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %dh, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb $0x47, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb 5(%rsp), %dh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %dh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %dh, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %dl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    subb %dh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %dh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %bl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %dh, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb $0x47, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb 5(%rsp), %dh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %dh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %dh, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %dl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    adcb %dh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %dh, %ah
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %bl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %dh, %cl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb $0x47, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb 5(%rsp), %dh
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %dh, 5(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %dh, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %dl, %dh
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    cmpq %r9, %r8
    sbbb %dh, %dl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    popq %rbx
    ret
.globl high_logic
high_logic:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ah, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %cl, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ah, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb $0x47, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb 5(%rsp), %ah
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ah, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ah, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %al, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ah, %al
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ah, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %cl, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ah, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb $0x47, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb 5(%rsp), %ah
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ah, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ah, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %al, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ah, %al
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ah, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %cl, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ah, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb $0x47, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb 5(%rsp), %ah
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ah, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ah, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %al, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ah, %al
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %cl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bh, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb $0x47, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb 5(%rsp), %bh
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bh, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bh, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bh, %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %cl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bh, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb $0x47, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb 5(%rsp), %bh
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bh, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bh, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bh, %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %cl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bh, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb $0x47, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb 5(%rsp), %bh
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bh, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bh, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bh, %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ch, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ch, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb $0x47, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb 5(%rsp), %ch
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ch, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ch, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %cl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %ch, %cl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ch, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ch, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb $0x47, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb 5(%rsp), %ch
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ch, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ch, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %cl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %ch, %cl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ch, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ch, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb $0x47, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb 5(%rsp), %ch
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ch, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ch, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %cl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %ch, %cl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %dh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %bl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %dh, %cl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb $0x47, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb 5(%rsp), %dh
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %dh, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %dh, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %dl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    andb %dh, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %dh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %bl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %dh, %cl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb $0x47, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb 5(%rsp), %dh
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %dh, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %dh, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %dl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    orb %dh, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %dh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %bl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %dh, %cl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb $0x47, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb 5(%rsp), %dh
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r10
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %dh, 5(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %r10
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %dh, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %dl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    movq %r10, %rcx
    movq %rdi, %rdx
    xorb %dh, %dl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    popq %rbx
    ret
.globl high_compare
high_compare:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    cmpb %bh, %ah
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %ah
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bh, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bh, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bh, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %ah
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %ah
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %cl, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %cl, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %cl, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ah
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ah
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ah
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ah
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %ah
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %ah
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %ah
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %dl
    setb %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    cmpq %r9, %r10
    setg %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    pushq %r8
    movl $2, %eax
    cmpq %r9, %r10
    setb 1(%rsp)
    setle 3(%rsp,%rax)
    popq %rax
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r8, %rax
    cmpb %ah, %bh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %bh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %bh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %bh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %cl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %cl, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %cl, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %cl, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %bh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %bh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %bh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %bh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bh, %bh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bh, %bh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bh, %bh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bh, %dl
    setb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    cmpq %r9, %r10
    setg %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    pushq %r8
    movl $2, %ebx
    cmpq %r9, %r10
    setb 1(%rsp)
    setle 3(%rsp,%rbx)
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rbx
    cmpb %ah, %ch
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ch
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %ch
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %ch
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bl, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bl, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bl, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ch
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ch
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ch, %ch
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ch, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ch, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ch, %ch
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ch, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ch, %ch
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ch, %ch
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ch, %ch
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ch, %dl
    setb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    cmpq %r9, %r10
    setg %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    pushq %r8
    movl $2, %ecx
    cmpq %r9, %r10
    setb 1(%rsp)
    setle 3(%rsp,%rcx)
    popq %rcx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r8, %rcx
    cmpb %ah, %dh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %dh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %ah, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %ah, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %dh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %dh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %bl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bl, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bl, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %bl, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %dh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %dh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb $-90, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb $-90, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %dh, %dh
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %dh, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %dh, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %dh, %dh
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %dh, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %dh, %dh
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %dh, %dh
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    testb %dh, %dh
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    cmpb %dh, %cl
    setb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    cmpq %r9, %r10
    setg %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    pushq %r8
    movl $2, %edx
    cmpq %r9, %r10
    setb 1(%rsp)
    setle 3(%rsp,%rdx)
    popq %rdx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r8, %rdx
    movq %rsi, %rax
    popq %rbx
    ret
.globl high_one
high_one:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    negb %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    notb %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    incb %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    decb %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    shlb $3, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    shrb $3, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    sarb $3, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    rolb $3, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    rorb $3, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r10, %rcx
    movq %r8, %rax
    shlb %cl, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r10, %rcx
    movq %r8, %rax
    shrb %cl, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r10, %rcx
    movq %r8, %rax
    sarb %cl, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r10, %rcx
    movq %r8, %rax
    rolb %cl, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r10, %rcx
    movq %r8, %rax
    rorb %cl, %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    xchgb %ah, %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rax
    imulb %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    mulb %ah
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    negb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    notb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    incb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    decb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    shlb $3, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    shrb $3, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    sarb $3, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    rolb $3, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    rorb $3, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rcx
    movq %r8, %rbx
    shlb %cl, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rcx
    movq %r8, %rbx
    shrb %cl, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rcx
    movq %r8, %rbx
    sarb %cl, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rcx
    movq %r8, %rbx
    rolb %cl, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rcx
    movq %r8, %rbx
    rorb %cl, %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    movq %r10, %rax
    xchgb %bh, %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rbx
    xchgb %bh, %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r9, %rbx
    imulb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    mulb %bh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    negb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    notb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    incb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    decb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    shlb $3, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    shrb $3, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    sarb $3, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    rolb $3, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    rorb $3, %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    movq %r10, %rax
    xchgb %ch, %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rcx
    xchgb %ch, %cl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %r9, %rcx
    imulb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    mulb %ch
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    negb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    notb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    incb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    decb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    shlb $3, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    shrb $3, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    sarb $3, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    rolb $3, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    rorb $3, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r10, %rcx
    movq %r8, %rdx
    shlb %cl, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r10, %rcx
    movq %r8, %rdx
    shrb %cl, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r10, %rcx
    movq %r8, %rdx
    sarb %cl, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r10, %rcx
    movq %r8, %rdx
    rolb %cl, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r10, %rcx
    movq %r8, %rdx
    rorb %cl, %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movq %r10, %rax
    xchgb %dh, %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %r9, %rdx
    xchgb %dh, %dl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    imulb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    mulb %dh
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %rsi, %rax
    popq %rbx
    ret
.globl carry_b
carry_b:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, 2(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, %bl
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, %bl
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %dil, 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb $0, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb $-1, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb $100, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb %bl, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcb 3(%rsp), %bl
    popq %r11
    adcb $5, %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, 2(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, %bl
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, %bl
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %dil, 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb $0, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb $-1, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb $100, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb %bl, %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbb 3(%rsp), %bl
    popq %r11
    sbbb $5, %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    incb %bl
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incb 2(%rsp)
    sete %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incb %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incb 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incb %bl
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incb 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incb %bl
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incb 2(%rsp)
    setg %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incb %bl
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incb 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incb %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    decb %bl
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decb 2(%rsp)
    sete %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decb %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decb 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decb %bl
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decb 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decb %bl
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decb 2(%rsp)
    setg %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decb %bl
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decb 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decb %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    negb %bl
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negb 2(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negb %bl
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negb 2(%rsp)
    sete %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negb %bl
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negb 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negb %bl
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negb 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negb %bl
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negb 2(%rsp)
    setg %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negb %bl
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negb 2(%rsp)
    seta %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negb %bl
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negb 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negb %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    xchgb %al, %bl
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    xchgb %bl, %r10b
    xchgb %al, %al
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %rsi, %rax
    popq %rbx
    ret
.globl carry_w
carry_w:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, 2(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, %bx
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, %bx
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, %bx
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %di, 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw $0, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw $-1, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw $100, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw %bx, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    adcw 3(%rsp), %bx
    popq %r11
    adcw $5, %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, 2(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, %bx
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, %bx
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, %bx
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %di, 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw $0, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw $-1, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw $100, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw %bx, %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    cmpq %r9, %r8
    sbbw 3(%rsp), %bx
    popq %r11
    sbbw $5, %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    incw %bx
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incw 2(%rsp)
    sete %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incw %bx
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incw 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incw %bx
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incw 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incw %bx
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incw 2(%rsp)
    setg %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incw %bx
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    incw 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    incw %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    decw %bx
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decw 2(%rsp)
    sete %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decw %bx
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decw 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decw %bx
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decw 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decw %bx
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decw 2(%rsp)
    setg %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decw %bx
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    decw 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    decw %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r10, %rbx
    negw %bx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negw 2(%rsp)
    setc %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negw %bx
    sete %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negw 2(%rsp)
    sete %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negw %bx
    sets %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negw 2(%rsp)
    sets %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negw %bx
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negw 2(%rsp)
    seto %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negw %bx
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negw 2(%rsp)
    setg %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negw %bx
    seta %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negw 2(%rsp)
    seta %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negw %bx
    setl %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    pushq %r10
    movq %r10, %rbx
    negw 2(%rsp)
    setl %r11b
    movzbl %r11b, %r11d
    popq %rbx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    movq %r10, %rbx
    negw %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    xchgw %ax, %bx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    xchgw %bx, %r10w
    xchgw %ax, %ax
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    movq %rsi, %rax
    popq %rbx
    ret
.globl swap_32
swap_32:
    pushq %rbx
    movq %rdi, %rax
    movq %rsi, %rbx
    movq %rdi, %r8
    movq %rcx, %r9
    movq %rdx, %r10
    movq $1, %rsi
    movq %r8, %rax
    movq %r9, %rbx
    cmpq %r8, %r9
    xchgl %ebx, %eax
    setg %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    xchgl %r10d, %ebx
    movq %r8, %rcx
    movl $1, %edx
    xchgl %edx, %edx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r10, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rbx, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    xchgl %ecx, %ecx
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rcx, %rsi
    movq %rsi, %rax
    popq %rbx
    ret
.globl mul_flags
mul_flags:
    movq $1, %r8
    movq %rdx, %r9
    xchgq %rsi, %r8
    movq %rdi, %rax
    mulq %r8
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rdi, %rax
    mulq %r8
    setno %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rdi, %rax
    mulq %r8
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rdi, %rax
    mulq %r8
    setnc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movq %rdi, %rax
    shrq $20, %rax
    pushq %r8
    mulq (%rsp)
    popq %r10
    jo .Lm_qjor8
    addq $77, %rsi
.Lm_qjor8:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movq %rdi, %rax
    shrq $20, %rax
    pushq %r8
    mulq (%rsp)
    popq %r10
    jnc .Lm_qjncr8
    addq $77, %rsi
.Lm_qjncr8:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %edi, %eax
    mull %r8d
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %edi, %eax
    mull %r8d
    setno %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %edi, %eax
    mull %r8d
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %edi, %eax
    mull %r8d
    setnc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movl %edi, %eax
    shrl $20, %eax
    pushq %r8
    mull (%rsp)
    popq %r10
    jo .Lm_ljor8d
    addq $77, %rsi
.Lm_ljor8d:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movl %edi, %eax
    shrl $20, %eax
    pushq %r8
    mull (%rsp)
    popq %r10
    jnc .Lm_ljncr8d
    addq $77, %rsi
.Lm_ljncr8d:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rax
    mulq %rcx
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rax
    mulq %rcx
    setno %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rax
    mulq %rcx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rax
    mulq %rcx
    setnc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movq %r9, %rax
    shrq $20, %rax
    pushq %rcx
    mulq (%rsp)
    popq %r10
    jo .Lm_qjorcx
    addq $77, %rsi
.Lm_qjorcx:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movq %r9, %rax
    shrq $20, %rax
    pushq %rcx
    mulq (%rsp)
    popq %r10
    jnc .Lm_qjncrcx
    addq $77, %rsi
.Lm_qjncrcx:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %r9d, %eax
    mull %ecx
    seto %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %r9d, %eax
    mull %ecx
    setno %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %r9d, %eax
    mull %ecx
    setc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movl %r9d, %eax
    mull %ecx
    setnc %r11b
    movzbl %r11b, %r11d
    imulq $0x5bd1e995, %rsi, %rsi
    addq %r11, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movl %r9d, %eax
    shrl $20, %eax
    pushq %rcx
    mull (%rsp)
    popq %r10
    jo .Lm_ljoecx
    addq $77, %rsi
.Lm_ljoecx:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %r9, %rdx
    movl %r9d, %eax
    shrl $20, %eax
    pushq %rcx
    mull (%rsp)
    popq %r10
    jnc .Lm_ljncecx
    addq $77, %rsi
.Lm_ljncecx:
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rax, %rsi
    imulq $0x5bd1e995, %rsi, %rsi
    addq %rdx, %rsi
    movq %rsi, %rax
    ret
.section .note.GNU-stack,"",@progbits

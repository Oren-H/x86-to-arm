# Jumps and calls through registers, memory and tables. All take their arguments as in C.
.text

# a dense switch on rdi & 15 with a default (7 and above 9) and cases that fall through
.globl dense
dense:
    movl %edi, %ecx
    andl $15, %ecx
    movq %rsi, %rax
    cmpl $9, %ecx
    ja dense_default
    leaq dense_table(%rip), %r8
    movslq (%r8,%rcx,4), %r9
    addq %r8, %r9
    jmp *%r9
dense_0:
    addq $3, %rax
dense_1:
    notq %rax
dense_2:
    leaq 1(%rax,%rax,2), %rax
    ret
dense_3:
    subq %rdx, %rax
    jb dense_borrow
    ret
dense_borrow:
    negq %rax
dense_4:
    xorq %rdx, %rax
    ret
dense_5:
    shrq $7, %rax
    ret
dense_default:
    movq $-1, %rax
    ret

# a switch in a loop: rsi has 16 commands of 4 bits, each jumps to the next one by its own copy of the jump
.globl machine
machine:
    pushq %rbx
    pushq %r12
    movq %rdi, %rax
    movq %rdx, %rbx
    movl $17, %r12d
    leaq machine_table(%rip), %rdi
    jmp machine_next
machine_add:
    addq %rbx, %rax
    decl %r12d
    je machine_end
    movl %esi, %ecx
    shrq $4, %rsi
    andl $7, %ecx
    movq (%rdi,%rcx,8), %rcx
    addq %rdi, %rcx
    jmp *%rcx
machine_sub:
    subq $77, %rbx
    decl %r12d
    je machine_end
    movl %esi, %r11d
    shrq $4, %rsi
    andl $7, %r11d
    movq (%rdi,%r11,8), %r11
    addq %rdi, %r11
    notrack jmp *%r11
machine_swap:
    xchgq %rax, %rbx
    jmp machine_next
machine_mul:
    imulq %rbx, %rax
    jmp machine_next
machine_less:
    cmpq %rbx, %rax
    setl %cl
    movzbl %cl, %ecx
    addq %rcx, %rax
machine_next:
    decl %r12d
    je machine_end
    movl %esi, %edx
    shrq $4, %rsi
    andl $7, %edx
    movq (%rdi,%rdx,8), %rdx
    addq %rdi, %rdx
    jmpq *%rdx
machine_stop:
    xorq $5, %rax
machine_end:
    popq %r12
    popq %rbx
    ret

# calls through a register: a table of functions
.globl apply
apply:
    pushq %rbx
    pushq %rbp
    movq %rsi, %rbx
    leaq apply_table(%rip), %rbp
    movl %edi, %eax
    andl $3, %eax
    movslq (%rbp,%rax,4), %rax
    addq %rbp, %rax
    movq %rdx, %rdi
    movq %rcx, %rsi
    call *%rax
    addq %rax, %rbx
    leaq apply_one(%rip), %rbp
    movq %rax, %rdi
    callq *%rbp
    leaq (%rbx,%rax,2), %rax
    popq %rbp
    popq %rbx
    ret
apply_zero:
    movq %rdi, %rax
    subq %rsi, %rax
    ret
apply_one:
    leaq 1(%rdi,%rdi,4), %rax
    ret
apply_two:
    pushq %rsi
    call apply_one
    popq %rsi
    subq %rsi, %rax
    ret

# calls and jumps through memory: addresses on the stack and in .bss. rsp is the base while the call changes it.
.globl through
through:
    pushq %rbx
    movq %rsi, %rbx
    leaq apply_zero(%rip), %rax
    pushq %rax
    leaq apply_one(%rip), %rax
    pushq %rax
    movq %rdi, %rcx
    andl $1, %ecx
    movq %rdx, %rsi
    call *(%rsp,%rcx,8)
    addq %rax, %rbx
    movq %rax, %rdi
    call *8(%rsp)
    addq %rax, %rbx
    leaq 300(%rsp), %rdx
    call *-300(%rdx)
    addq %rax, %rbx
    leaq through_a(%rip), %rax
    leaq through_b(%rip), %rcx
    testq $2, %rdi
    cmoveq %rcx, %rax
    movq %rax, through_there(%rip)
    addq $16, %rsp
    jmp *through_there(%rip)
through_a:
    notq %rbx
through_b:
    movq %rbx, %rax
    popq %rbx
    ret

.section .rodata
.align 4
dense_table:
    .long dense_0-dense_table, dense_1-dense_table, dense_2-dense_table
    .long dense_3 - dense_table
    .long dense_4-dense_table, dense_5-dense_table, dense_1-dense_table, dense_default-dense_table
    .long dense_0-dense_table, dense_2-dense_table
apply_table:
    .long apply_zero-apply_table, apply_one-apply_table, apply_two-apply_table, apply_zero-apply_table
.align 8
machine_table:
    .quad machine_add-machine_table, machine_sub-machine_table, machine_swap-machine_table, machine_mul-machine_table
    .quad machine_less-machine_table, machine_add-machine_table, machine_stop-machine_table, machine_next-machine_table

.bss
.align 8
through_there:
    .zero 8

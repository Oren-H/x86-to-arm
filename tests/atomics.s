# Made by tests/atomics.py: every atomic instruction, with each flag that may be used after it.
.text
.globl a_addb
a_addb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    lock addb %sil, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addb %sil, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addb %sil, -16(%r9,%r8,8)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addb %sil, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addb %sil, 8(%rsp)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addb %sil, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addb %sil, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addb %sil, -16(%r9,%r8,8)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addb %sil, -40000(%r11)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addb %sil, 8(%rsp)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addb %sil, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addb %sil, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addb %sil, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addb $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addb $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addb $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addb $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addb $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addb $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addb $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addb $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_subb
a_subb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    lock subb %sil, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subb %sil, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subb %sil, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subb %sil, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subb %sil, cell(%rip)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subb %sil, (%r9)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subb %sil, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subb %sil, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subb %sil, 8(%rsp)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subb %sil, cell(%rip)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subb %sil, (%r9)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subb %sil, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subb %sil, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subb %sil, 8(%rsp)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subb %sil, cell(%rip)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subb $0, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subb $0, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subb $1, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subb $1, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subb $-1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subb $-1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subb $100, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subb $100, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_andb
a_andb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    lock andb %sil, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andb %sil, cell(%rip)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andb %sil, (%r9)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andb %sil, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andb %sil, -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andb %sil, 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andb %sil, cell(%rip)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andb %sil, (%r9)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andb %sil, -16(%r9,%r8,8)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andb %sil, -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andb %sil, 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andb %sil, cell(%rip)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andb %sil, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andb %sil, -16(%r9,%r8,8)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andb %sil, -40000(%r11)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andb $0, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andb $0, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andb $1, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andb $1, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andb $-1, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andb $-1, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andb $100, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andb $100, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_orb
a_orb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -16(%r9,%r8,8)
    lock orb %sil, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orb %sil, -40000(%r11)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orb %sil, 8(%rsp)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orb %sil, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orb %sil, (%r9)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orb %sil, -16(%r9,%r8,8)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orb %sil, -40000(%r11)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orb %sil, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orb %sil, cell(%rip)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orb %sil, (%r9)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orb %sil, -16(%r9,%r8,8)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orb %sil, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orb %sil, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orb %sil, cell(%rip)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orb %sil, (%r9)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orb $0, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orb $0, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orb $1, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orb $1, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orb $-1, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orb $-1, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orb $100, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orb $100, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xorb
a_xorb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    lock xorb %sil, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorb %sil, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorb %sil, -16(%r9,%r8,8)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorb %sil, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorb %sil, 8(%rsp)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorb %sil, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorb %sil, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorb %sil, -16(%r9,%r8,8)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorb %sil, -40000(%r11)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorb %sil, 8(%rsp)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorb %sil, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorb %sil, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorb %sil, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorb %sil, -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorb %sil, 8(%rsp)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorb $0, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorb $0, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorb $1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorb $1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorb $-1, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorb $-1, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorb $100, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorb $100, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_incb
a_incb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock incb -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incb 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incb cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incb (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incb -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incb -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incb 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incb cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incb (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incb -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incb -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_decb
a_decb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    lock decb 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decb cell(%rip)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decb (%r9)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decb -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decb -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decb 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decb cell(%rip)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decb (%r9)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decb -16(%r9,%r8,8)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decb -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decb 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_notb
a_notb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    cmpq %rdx, %rsi
    lock notb cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    cmpq %rdx, %rsi
    lock notb (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    cmpq %rdx, %rsi
    lock notb -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    cmpq %rdx, %rsi
    lock notb -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    cmpq %rdx, %rsi
    lock notb 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xchgb
a_xchgb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgb %al, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgb %al, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgb %al, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgb %al, -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgb %al, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xchgb cell(%rip), %al
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xaddb
a_xaddb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddb %al, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddb %al, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddb %al, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddb %al, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddb %al, cell(%rip)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddb %al, (%r9)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddb %al, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddb %al, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddb %al, 8(%rsp)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddb %al, cell(%rip)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddb %al, (%r9)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddb %al, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddb %al, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_cmpxchgb
a_cmpxchgb:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgb %sil, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgb %sil, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgb %sil, 8(%rsp)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgb %sil, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgb %sil, -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgb %sil, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgb %sil, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgb %sil, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, cell(%rip)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgb %sil, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgb %sil, -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgb %sil, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgb %sil, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgb %sil, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, cell(%rip)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgb %sil, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %sil, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgb %sil, -40000(%r11)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %al, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgb %al, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_addw
a_addw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    lock addw %si, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addw %si, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addw %si, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addw %si, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addw %si, cell(%rip)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addw %si, (%r9)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addw %si, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addw %si, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addw %si, 8(%rsp)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addw %si, cell(%rip)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addw %si, (%r9)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addw %si, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addw %si, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addw $0, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addw $0, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addw $1, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addw $1, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addw $-1, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addw $-1, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addw $100, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addw $100, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_subw
a_subw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -16(%r9,%r8,8)
    lock subw %si, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subw %si, -40000(%r11)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subw %si, 8(%rsp)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subw %si, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subw %si, (%r9)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subw %si, -16(%r9,%r8,8)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subw %si, -40000(%r11)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subw %si, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subw %si, cell(%rip)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subw %si, (%r9)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subw %si, -16(%r9,%r8,8)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subw %si, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subw %si, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subw %si, cell(%rip)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subw %si, (%r9)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subw $0, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subw $0, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subw $1, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subw $1, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subw $-1, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subw $-1, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subw $100, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subw $100, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_andw
a_andw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    lock andw %si, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andw %si, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andw %si, -16(%r9,%r8,8)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andw %si, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andw %si, 8(%rsp)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andw %si, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andw %si, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andw %si, -16(%r9,%r8,8)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andw %si, -40000(%r11)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andw %si, 8(%rsp)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andw %si, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andw %si, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andw %si, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andw %si, -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andw %si, 8(%rsp)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andw $0, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andw $0, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andw $1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andw $1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andw $-1, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andw $-1, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andw $100, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andw $100, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_orw
a_orw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock orw %si, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orw %si, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orw %si, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orw %si, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orw %si, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orw %si, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orw %si, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orw %si, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orw %si, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orw %si, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orw %si, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orw %si, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orw %si, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orw %si, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orw %si, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orw $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orw $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orw $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orw $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orw $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orw $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orw $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orw $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xorw
a_xorw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    lock xorw %si, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorw %si, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorw %si, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorw %si, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorw %si, cell(%rip)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorw %si, (%r9)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorw %si, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorw %si, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorw %si, 8(%rsp)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorw %si, cell(%rip)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorw %si, (%r9)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorw %si, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorw %si, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorw %si, 8(%rsp)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorw %si, cell(%rip)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorw $0, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorw $0, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorw $1, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorw $1, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorw $-1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorw $-1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorw $100, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorw $100, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_incw
a_incw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    lock incw 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incw cell(%rip)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incw (%r9)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incw -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incw -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incw 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incw cell(%rip)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incw (%r9)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incw -16(%r9,%r8,8)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incw -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incw 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_decw
a_decw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    lock decw cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decw (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decw -16(%r9,%r8,8)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decw -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decw 8(%rsp)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decw cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decw (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decw -16(%r9,%r8,8)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decw -40000(%r11)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decw 8(%rsp)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decw cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_notw
a_notw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    cmpq %rdx, %rsi
    lock notw (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    cmpq %rdx, %rsi
    lock notw -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    cmpq %rdx, %rsi
    lock notw -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    cmpq %rdx, %rsi
    lock notw 8(%rsp)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    cmpq %rdx, %rsi
    lock notw cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xchgw
a_xchgw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgw %ax, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgw %ax, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgw %ax, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgw %ax, 8(%rsp)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgw %ax, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xchgw (%r9), %ax
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xaddw
a_xaddw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddw %ax, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddw %ax, -40000(%r11)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddw %ax, 8(%rsp)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddw %ax, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddw %ax, (%r9)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddw %ax, -16(%r9,%r8,8)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddw %ax, -40000(%r11)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddw %ax, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddw %ax, cell(%rip)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddw %ax, (%r9)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddw %ax, -16(%r9,%r8,8)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddw %ax, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddw %ax, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_cmpxchgw
a_cmpxchgw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgw %si, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgw %si, -40000(%r11)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, 8(%rsp)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgw %si, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgw %si, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgw %si, 8(%rsp)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgw %si, (%r9)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgw %si, -40000(%r11)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgw %si, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgw %si, -16(%r9,%r8,8)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgw %si, 8(%rsp)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgw %si, (%r9)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgw %si, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgw %si, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgw %si, -16(%r9,%r8,8)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %si, -40000(%r11)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgw %si, 8(%rsp)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movw %bx, %ax
    lock cmpxchgw %ax, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgw %ax, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_bitw
a_bitw:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -16(%r9,%r8,8)
    lock btsw $0, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btsw $1, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btsw $7, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btsw $8, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btsw $14, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btsw $15, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btrw $0, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btrw $1, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btrw $7, cell(%rip)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btrw $8, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btrw $14, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btrw $15, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btcw $0, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btcw $1, cell(%rip)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btcw $7, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btcw $8, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btcw $14, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btcw $15, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_addl
a_addl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    lock addl %esi, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addl %esi, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addl %esi, -16(%r9,%r8,8)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addl %esi, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addl %esi, 8(%rsp)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addl %esi, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addl %esi, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addl %esi, -16(%r9,%r8,8)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addl %esi, -40000(%r11)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addl %esi, 8(%rsp)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addl %esi, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addl %esi, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addl %esi, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addl $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addl $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addl $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addl $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addl $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addl $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addl $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addl $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addl $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addl $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_subl
a_subl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock subl %esi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subl %esi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subl %esi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subl %esi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subl %esi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subl %esi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subl %esi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subl %esi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subl %esi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subl %esi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subl %esi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subl %esi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subl %esi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subl %esi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subl %esi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subl $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subl $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subl $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subl $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subl $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subl $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subl $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subl $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subl $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subl $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_andl
a_andl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock andl %esi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andl %esi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andl %esi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andl %esi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andl %esi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andl %esi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andl %esi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andl %esi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andl %esi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andl %esi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andl %esi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andl %esi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andl %esi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andl %esi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andl %esi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andl $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andl $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andl $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andl $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andl $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andl $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andl $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andl $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andl $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andl $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_orl
a_orl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock orl %esi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orl %esi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orl %esi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orl %esi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orl %esi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orl %esi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orl %esi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orl %esi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orl %esi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orl %esi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orl %esi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orl %esi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orl %esi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orl %esi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orl %esi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orl $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orl $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orl $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orl $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orl $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orl $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orl $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orl $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orl $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orl $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xorl
a_xorl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock xorl %esi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorl %esi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorl %esi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorl %esi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorl %esi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorl %esi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorl %esi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorl %esi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorl %esi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorl %esi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorl %esi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorl %esi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorl %esi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorl %esi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorl %esi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorl $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorl $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorl $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorl $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorl $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorl $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorl $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorl $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorl $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorl $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_incl
a_incl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock incl -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incl 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incl cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incl (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incl -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incl -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incl 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incl cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incl (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incl -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incl -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_decl
a_decl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    lock decl 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decl cell(%rip)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decl (%r9)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decl -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decl -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decl 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decl cell(%rip)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decl (%r9)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decl -16(%r9,%r8,8)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decl -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decl 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_notl
a_notl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    cmpq %rdx, %rsi
    lock notl cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    cmpq %rdx, %rsi
    lock notl (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    cmpq %rdx, %rsi
    lock notl -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    cmpq %rdx, %rsi
    lock notl -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    cmpq %rdx, %rsi
    lock notl 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xchgl
a_xchgl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgl %eax, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgl %eax, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgl %eax, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgl %eax, -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgl %eax, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xchgl cell(%rip), %eax
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xaddl
a_xaddl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddl %eax, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddl %eax, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddl %eax, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddl %eax, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddl %eax, cell(%rip)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddl %eax, (%r9)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddl %eax, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddl %eax, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddl %eax, 8(%rsp)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddl %eax, cell(%rip)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddl %eax, (%r9)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddl %eax, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddl %eax, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_cmpxchgl
a_cmpxchgl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgl %esi, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgl %esi, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgl %esi, 8(%rsp)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgl %esi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgl %esi, -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgl %esi, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgl %esi, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgl %esi, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, cell(%rip)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgl %esi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgl %esi, -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgl %esi, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgl %esi, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgl %esi, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, cell(%rip)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgl %esi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %esi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgl %esi, -40000(%r11)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    shrq $32, %rax
    shlq $32, %rax
    movl %ebx, %r10d
    orq %r10, %rax
    lock cmpxchgl %eax, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgl %eax, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_bitl
a_bitl:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    lock btsl $0, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btsl $1, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btsl $7, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btsl $8, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btsl $14, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btsl $15, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btsl $30, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btsl $31, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btrl $0, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btrl $1, cell(%rip)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btrl $7, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btrl $8, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btrl $14, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btrl $15, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btrl $30, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btrl $31, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btcl $0, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btcl $1, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btcl $7, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btcl $8, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btcl $14, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btcl $15, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btcl $30, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btcl $31, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_addq
a_addq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    lock addq %rsi, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addq %rsi, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addq %rsi, -16(%r9,%r8,8)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addq %rsi, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addq %rsi, 8(%rsp)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addq %rsi, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addq %rsi, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addq %rsi, -16(%r9,%r8,8)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addq %rsi, -40000(%r11)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addq %rsi, 8(%rsp)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addq %rsi, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addq %rsi, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addq %rsi, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addq $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addq $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addq $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addq $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addq $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock addq $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock addq $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock addq $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock addq $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock addq $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_subq
a_subq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock subq %rsi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subq %rsi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subq %rsi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subq %rsi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subq %rsi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subq %rsi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subq %rsi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subq %rsi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subq %rsi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subq %rsi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subq %rsi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subq %rsi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subq %rsi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subq %rsi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subq %rsi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subq $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subq $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subq $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subq $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subq $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock subq $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock subq $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock subq $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock subq $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock subq $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_andq
a_andq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock andq %rsi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andq %rsi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andq %rsi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andq %rsi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andq %rsi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andq %rsi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andq %rsi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andq %rsi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andq %rsi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andq %rsi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andq %rsi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andq %rsi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andq %rsi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andq %rsi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andq %rsi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andq $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andq $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andq $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andq $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andq $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock andq $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock andq $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock andq $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock andq $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock andq $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_orq
a_orq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock orq %rsi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orq %rsi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orq %rsi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orq %rsi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orq %rsi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orq %rsi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orq %rsi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orq %rsi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orq %rsi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orq %rsi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orq %rsi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orq %rsi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orq %rsi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orq %rsi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orq %rsi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orq $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orq $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orq $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orq $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orq $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock orq $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock orq $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock orq $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock orq $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock orq $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xorq
a_xorq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock xorq %rsi, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorq %rsi, 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorq %rsi, cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorq %rsi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorq %rsi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorq %rsi, -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorq %rsi, 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorq %rsi, cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorq %rsi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorq %rsi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorq %rsi, -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorq %rsi, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorq %rsi, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorq %rsi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorq %rsi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorq $0, -40000(%r11)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorq $0, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorq $1, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorq $1, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorq $-1, -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock xorq $-1, -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock xorq $100, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock xorq $100, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock xorq $0x12345678, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock xorq $0x12345678, -16(%r9,%r8,8)
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_incq
a_incq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, -40000(%r11)
    lock incq -40000(%r11)
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incq 8(%rsp)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incq cell(%rip)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incq (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incq -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incq -40000(%r11)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock incq 8(%rsp)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock incq cell(%rip)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock incq (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock incq -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock incq -40000(%r11)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_decq
a_decq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    lock decq 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decq cell(%rip)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decq (%r9)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decq -16(%r9,%r8,8)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decq -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decq 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock decq cell(%rip)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock decq (%r9)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock decq -16(%r9,%r8,8)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock decq -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock decq 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_notq
a_notq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    cmpq %rdx, %rsi
    lock notq cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    cmpq %rdx, %rsi
    lock notq (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    cmpq %rdx, %rsi
    lock notq -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    cmpq %rdx, %rsi
    lock notq -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    cmpq %rdx, %rsi
    lock notq 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xchgq
a_xchgq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgq %rax, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgq %rax, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgq %rax, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgq %rax, -40000(%r11)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    cmpq %rdx, %rsi
    xchgq %rax, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xchgq cell(%rip), %rax
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_xaddq
a_xaddq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddq %rax, (%r9)
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddq %rax, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddq %rax, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddq %rax, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddq %rax, cell(%rip)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddq %rax, (%r9)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddq %rax, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddq %rax, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xaddq %rax, 8(%rsp)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddq %rax, cell(%rip)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock xaddq %rax, (%r9)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock xaddq %rax, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock xaddq %rax, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_cmpxchgq
a_cmpxchgq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgq %rsi, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, (%r9)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgq %rsi, -16(%r9,%r8,8)
    seto %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, -40000(%r11)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgq %rsi, 8(%rsp)
    setno %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgq %rsi, (%r9)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, -16(%r9,%r8,8)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgq %rsi, -40000(%r11)
    setnz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, 8(%rsp)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgq %rsi, cell(%rip)
    sets %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, (%r9)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgq %rsi, -16(%r9,%r8,8)
    setns %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, -40000(%r11)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgq %rsi, 8(%rsp)
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, cell(%rip)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgq %rsi, (%r9)
    setge %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, -16(%r9,%r8,8)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgq %rsi, -40000(%r11)
    setle %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, 8(%rsp)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgq %rsi, cell(%rip)
    setg %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    lock cmpxchgq %rsi, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock cmpxchgq %rsi, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, cell(%rip)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %rdx, %rax
    lock cmpxchgq %rsi, (%r9)
    setbe %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -16(%r9,%r8,8)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rsi, -16(%r9,%r8,8)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, -40000(%r11)
    movq %rdx, %rax
    lock cmpxchgq %rsi, -40000(%r11)
    seta %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movq %rbx, %rax
    lock cmpxchgq %rax, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgq %rax, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_bitq
a_bitq:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    lock btsq $0, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btsq $1, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btsq $7, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btsq $8, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btsq $14, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btsq $15, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btsq $30, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btsq $31, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btsq $32, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btsq $40, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btsq $63, (%r9)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btrq $0, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btrq $1, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btrq $7, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btrq $8, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btrq $14, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btrq $15, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btrq $30, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btrq $31, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btrq $32, cell(%rip)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btrq $40, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btrq $63, -16(%r9,%r8,8)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btcq $0, -40000(%r11)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btcq $1, 8(%rsp)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btcq $7, cell(%rip)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btcq $8, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btcq $14, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btcq $15, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    lock btcq $30, 8(%rsp)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    lock btcq $31, cell(%rip)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    lock btcq $32, (%r9)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq (%r9), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -16(%r9,%r8,8)
    lock btcq $40, -16(%r9,%r8,8)
    setnc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -16(%r9,%r8,8), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, -40000(%r11)
    lock btcq $63, -40000(%r11)
    setc %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq -40000(%r11), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_high
a_high:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock addb %ah, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock subb %ah, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock andb %ah, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock orb %ah, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    lock xorb %ah, 8(%rsp)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock xaddb %ah, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    xchgb %ah, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rdx, %rax
    lock cmpxchgb %ah, cell(%rip)
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, 8(%rsp)
    movq %rdx, %rax
    movb %bl, %al
    lock cmpxchgb %ah, 8(%rsp)
    movq 8(%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, cell(%rip)
    movq %rcx, %rax
    lock cmpxchgb %dh, cell(%rip)
    setz %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq cell(%rip), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rdx, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.globl a_same
a_same:
    pushq %rbx
    subq $24, %rsp
    leaq cell(%rip), %r9
    movl $2, %r8d
    leaq 40000(%r9), %r11
    movq %rdi, %rbx
    xorl %edi, %edi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock addl %eax, (%rax)
    movq (%r9), %r10
    subl %r9d, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    xchgl %eax, (%rax)
    movq (%r9), %r10
    movl %eax, %eax
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock xaddl %eax, (%rax)
    movq (%r9), %r10
    movl %eax, %eax
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    subl %r9d, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock addq %rax, (%rax)
    movq (%r9), %r10
    subq %r9, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    xchgq %rax, (%rax)
    movq (%r9), %r10
    nop
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock xaddq %rax, (%rax)
    movq (%r9), %r10
    nop
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    subq %r9, %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock addw %ax, (%rax)
    movq (%r9), %r10
    subw %r9w, %r10w
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    xchgw %ax, (%rax)
    movq (%r9), %r10
    movzwl %ax, %eax
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock xaddw %ax, (%rax)
    movq (%r9), %r10
    movzwl %ax, %eax
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    subw %r9w, %r10w
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock addb %al, (%rax)
    movq (%r9), %r10
    subb %r9b, %r10b
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    xchgb %al, (%rax)
    movq (%r9), %r10
    movzbl %al, %eax
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    movq %rbx, (%r9)
    movq %r9, %rax
    lock xaddb %al, (%rax)
    movq (%r9), %r10
    movzbl %al, %eax
    imulq $0x5bd1e995, %rdi, %rdi
    addq %rax, %rdi
    subb %r9b, %r10b
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rbx, (%rsp)
    lock orq $0, (%rsp)
    movq (%rsp), %r10
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    cmpq %rsi, %rdx
    mfence
    setl %r10b
    movzbl %r10b, %r10d
    imulq $0x5bd1e995, %rdi, %rdi
    addq %r10, %rdi
    movq %rdi, %rax
    addq $24, %rsp
    popq %rbx
    ret
.bss
.balign 16
cell:
    .zero 16
.section .note.GNU-stack,"",@progbits

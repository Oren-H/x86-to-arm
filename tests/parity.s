# Made by tests/parity.py: the parity flag of integer results, for every operation, width and condition that is translated.
# Each function returns a mixture of the results and of the flags. In r10 is the value so far, in r11 the last result.
.text
.globl parity_addb
parity_addb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L0
    movl $9, %r9d
.L0:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L1
    movl $9, %r9d
.L1:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L2
    movl $9, %r9d
.L2:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L3
    movl $9, %r9d
.L3:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L4
    movl $9, %r9d
.L4:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L5
    movl $9, %r9d
.L5:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L6
    movl $9, %r9d
.L6:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_subb
parity_subb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L7
    movl $9, %r9d
.L7:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L8
    movl $9, %r9d
.L8:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L9
    movl $9, %r9d
.L9:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L10
    movl $9, %r9d
.L10:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L11
    movl $9, %r9d
.L11:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L12
    movl $9, %r9d
.L12:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L13
    movl $9, %r9d
.L13:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_adcb
parity_adcb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L14
    movl $9, %r9d
.L14:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L15
    movl $9, %r9d
.L15:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L16
    movl $9, %r9d
.L16:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L17
    movl $9, %r9d
.L17:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L18
    movl $9, %r9d
.L18:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L19
    movl $9, %r9d
.L19:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sbbb
parity_sbbb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L20
    movl $9, %r9d
.L20:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L21
    movl $9, %r9d
.L21:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L22
    movl $9, %r9d
.L22:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L23
    movl $9, %r9d
.L23:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L24
    movl $9, %r9d
.L24:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L25
    movl $9, %r9d
.L25:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L26
    movl $9, %r9d
.L26:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L27
    movl $9, %r9d
.L27:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_andb
parity_andb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L28
    movl $9, %r9d
.L28:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L29
    movl $9, %r9d
.L29:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L30
    movl $9, %r9d
.L30:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L31
    movl $9, %r9d
.L31:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L32
    movl $9, %r9d
.L32:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L33
    movl $9, %r9d
.L33:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_orb
parity_orb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L34
    movl $9, %r9d
.L34:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L35
    movl $9, %r9d
.L35:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L36
    movl $9, %r9d
.L36:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L37
    movl $9, %r9d
.L37:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L38
    movl $9, %r9d
.L38:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L39
    movl $9, %r9d
.L39:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L40
    movl $9, %r9d
.L40:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L41
    movl $9, %r9d
.L41:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_xorb
parity_xorb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L42
    movl $9, %r9d
.L42:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L43
    movl $9, %r9d
.L43:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L44
    movl $9, %r9d
.L44:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L45
    movl $9, %r9d
.L45:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L46
    movl $9, %r9d
.L46:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L47
    movl $9, %r9d
.L47:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_cmpb
parity_cmpb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L48
    movl $9, %r9d
.L48:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L49
    movl $9, %r9d
.L49:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb -16(%rsp), %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L50
    movl $9, %r9d
.L50:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L51
    movl $9, %r9d
.L51:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L52
    movl $9, %r9d
.L52:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L53
    movl $9, %r9d
.L53:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L54
    movl $9, %r9d
.L54:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L55
    movl $9, %r9d
.L55:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpb -16(%rsp), %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_testb
parity_testb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %cl, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L56
    movl $9, %r9d
.L56:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L57
    movl $9, %r9d
.L57:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $-75, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $0, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L58
    movl $9, %r9d
.L58:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L59
    movl $9, %r9d
.L59:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %ah, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L60
    movl $9, %r9d
.L60:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %al, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L61
    movl $9, %r9d
.L61:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %ch, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %dh, %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb $0x35, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L62
    movl $9, %r9d
.L62:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %ah, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L63
    movl $9, %r9d
.L63:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testb %ah, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_incb
parity_incb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L64
    movl $9, %r9d
.L64:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L65
    movl $9, %r9d
.L65:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incb %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_decb
parity_decb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L66
    movl $9, %r9d
.L66:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L67
    movl $9, %r9d
.L67:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decb %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_negb
parity_negb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L68
    movl $9, %r9d
.L68:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L69
    movl $9, %r9d
.L69:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negb %ch
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shlb
parity_shlb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $1, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $1, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L70
    movl $9, %r9d
.L70:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $4, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L71
    movl $9, %r9d
.L71:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $4, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $7, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $7, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $7, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $7, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $31, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L72
    movl $9, %r9d
.L72:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $31, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L73
    movl $9, %r9d
.L73:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $3, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $3, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $1, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlb $1, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shrb
parity_shrb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $1, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $1, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L74
    movl $9, %r9d
.L74:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $4, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L75
    movl $9, %r9d
.L75:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $4, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $7, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $7, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $7, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $7, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $31, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L76
    movl $9, %r9d
.L76:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $31, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L77
    movl $9, %r9d
.L77:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $3, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $3, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $1, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrb $1, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sarb
parity_sarb:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $1, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $1, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L78
    movl $9, %r9d
.L78:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $4, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L79
    movl $9, %r9d
.L79:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $4, %cl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $7, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $7, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $7, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $7, %dl
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $31, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L80
    movl $9, %r9d
.L80:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $31, %al
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L81
    movl $9, %r9d
.L81:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $3, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $3, %ah
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $1, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarb $1, %dh
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_addw
parity_addw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L82
    movl $9, %r9d
.L82:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L83
    movl $9, %r9d
.L83:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L84
    movl $9, %r9d
.L84:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L85
    movl $9, %r9d
.L85:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_subw
parity_subw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L86
    movl $9, %r9d
.L86:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L87
    movl $9, %r9d
.L87:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L88
    movl $9, %r9d
.L88:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L89
    movl $9, %r9d
.L89:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_adcw
parity_adcw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L90
    movl $9, %r9d
.L90:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L91
    movl $9, %r9d
.L91:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sbbw
parity_sbbw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L92
    movl $9, %r9d
.L92:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L93
    movl $9, %r9d
.L93:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L94
    movl $9, %r9d
.L94:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L95
    movl $9, %r9d
.L95:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_andw
parity_andw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L96
    movl $9, %r9d
.L96:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L97
    movl $9, %r9d
.L97:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L98
    movl $9, %r9d
.L98:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L99
    movl $9, %r9d
.L99:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_orw
parity_orw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L100
    movl $9, %r9d
.L100:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L101
    movl $9, %r9d
.L101:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L102
    movl $9, %r9d
.L102:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_xorw
parity_xorw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L103
    movl $9, %r9d
.L103:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L104
    movl $9, %r9d
.L104:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L105
    movl $9, %r9d
.L105:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_cmpw
parity_cmpw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L106
    movl $9, %r9d
.L106:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L107
    movl $9, %r9d
.L107:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L108
    movl $9, %r9d
.L108:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw -16(%rsp), %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L109
    movl $9, %r9d
.L109:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %ax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw %ax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpw $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L110
    movl $9, %r9d
.L110:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_testw
parity_testw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L111
    movl $9, %r9d
.L111:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %cx, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %ax, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw $-75, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L112
    movl $9, %r9d
.L112:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw $0, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L113
    movl $9, %r9d
.L113:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %ax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %ax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw %ax, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testw $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L114
    movl $9, %r9d
.L114:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_incw
parity_incw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incw %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L115
    movl $9, %r9d
.L115:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incw %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incw %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incw %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_decw
parity_decw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decw %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decw %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decw %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L116
    movl $9, %r9d
.L116:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decw %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L117
    movl $9, %r9d
.L117:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_negw
parity_negw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negw %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negw %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negw %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negw %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shlw
parity_shlw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $1, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $1, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L118
    movl $9, %r9d
.L118:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $4, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L119
    movl $9, %r9d
.L119:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $4, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $7, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $7, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $15, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $15, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $31, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L120
    movl $9, %r9d
.L120:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlw $31, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L121
    movl $9, %r9d
.L121:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shrw
parity_shrw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $1, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $1, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $4, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $4, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $7, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $7, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L122
    movl $9, %r9d
.L122:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $15, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L123
    movl $9, %r9d
.L123:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $15, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $31, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrw $31, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sarw
parity_sarw:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $1, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $1, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $4, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L124
    movl $9, %r9d
.L124:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $4, %cx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L125
    movl $9, %r9d
.L125:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $7, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $7, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $15, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $15, %dx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $31, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarw $31, %ax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L126
    movl $9, %r9d
.L126:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_addl
parity_addl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L127
    movl $9, %r9d
.L127:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L128
    movl $9, %r9d
.L128:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L129
    movl $9, %r9d
.L129:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_subl
parity_subl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L130
    movl $9, %r9d
.L130:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L131
    movl $9, %r9d
.L131:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L132
    movl $9, %r9d
.L132:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L133
    movl $9, %r9d
.L133:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_adcl
parity_adcl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L134
    movl $9, %r9d
.L134:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L135
    movl $9, %r9d
.L135:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L136
    movl $9, %r9d
.L136:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L137
    movl $9, %r9d
.L137:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sbbl
parity_sbbl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L138
    movl $9, %r9d
.L138:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L139
    movl $9, %r9d
.L139:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_andl
parity_andl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L140
    movl $9, %r9d
.L140:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L141
    movl $9, %r9d
.L141:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L142
    movl $9, %r9d
.L142:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L143
    movl $9, %r9d
.L143:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_orl
parity_orl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L144
    movl $9, %r9d
.L144:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L145
    movl $9, %r9d
.L145:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L146
    movl $9, %r9d
.L146:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L147
    movl $9, %r9d
.L147:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_xorl
parity_xorl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L148
    movl $9, %r9d
.L148:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L149
    movl $9, %r9d
.L149:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L150
    movl $9, %r9d
.L150:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_cmpl
parity_cmpl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L151
    movl $9, %r9d
.L151:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L152
    movl $9, %r9d
.L152:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L153
    movl $9, %r9d
.L153:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl -16(%rsp), %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %eax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl %eax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L154
    movl $9, %r9d
.L154:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L155
    movl $9, %r9d
.L155:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpl $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_testl
parity_testl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %ecx, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %eax, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L156
    movl $9, %r9d
.L156:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl $-75, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L157
    movl $9, %r9d
.L157:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl $0, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %eax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %eax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl %eax, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L158
    movl $9, %r9d
.L158:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L159
    movl $9, %r9d
.L159:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testl $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_incl
parity_incl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incl %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incl %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incl %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incl %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_decl
parity_decl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decl %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L160
    movl $9, %r9d
.L160:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decl %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L161
    movl $9, %r9d
.L161:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decl %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decl %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_negl
parity_negl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negl %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negl %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negl %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negl %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L162
    movl $9, %r9d
.L162:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shll
parity_shll:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $1, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L163
    movl $9, %r9d
.L163:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $1, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $4, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $4, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $7, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $7, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $31, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L164
    movl $9, %r9d
.L164:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $31, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L165
    movl $9, %r9d
.L165:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $31, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shll $31, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shrl
parity_shrl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $1, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $1, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $4, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $4, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L166
    movl $9, %r9d
.L166:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $7, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L167
    movl $9, %r9d
.L167:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $7, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $31, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $31, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $31, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrl $31, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sarl
parity_sarl:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $1, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L168
    movl $9, %r9d
.L168:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $1, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L169
    movl $9, %r9d
.L169:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $4, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $4, %ecx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $7, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $7, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $31, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $31, %edx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L170
    movl $9, %r9d
.L170:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $31, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L171
    movl $9, %r9d
.L171:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarl $31, %eax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_addq
parity_addq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L172
    movl $9, %r9d
.L172:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L173
    movl $9, %r9d
.L173:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    addq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L174
    movl $9, %r9d
.L174:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_subq
parity_subq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L175
    movl $9, %r9d
.L175:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L176
    movl $9, %r9d
.L176:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L177
    movl $9, %r9d
.L177:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    subq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_adcq
parity_adcq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L178
    movl $9, %r9d
.L178:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L179
    movl $9, %r9d
.L179:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L180
    movl $9, %r9d
.L180:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L181
    movl $9, %r9d
.L181:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    adcq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sbbq
parity_sbbq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L182
    movl $9, %r9d
.L182:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L183
    movl $9, %r9d
.L183:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L184
    movl $9, %r9d
.L184:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rsi, %rdi
    sbbq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L185
    movl $9, %r9d
.L185:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_andq
parity_andq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L186
    movl $9, %r9d
.L186:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L187
    movl $9, %r9d
.L187:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    andq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_orq
parity_orq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L188
    movl $9, %r9d
.L188:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L189
    movl $9, %r9d
.L189:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L190
    movl $9, %r9d
.L190:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L191
    movl $9, %r9d
.L191:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    orq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_xorq
parity_xorq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L192
    movl $9, %r9d
.L192:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L193
    movl $9, %r9d
.L193:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L194
    movl $9, %r9d
.L194:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L195
    movl $9, %r9d
.L195:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    xorq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_cmpq
parity_cmpq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L196
    movl $9, %r9d
.L196:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L197
    movl $9, %r9d
.L197:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq -16(%rsp), %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L198
    movl $9, %r9d
.L198:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L199
    movl $9, %r9d
.L199:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq %rax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    cmpq $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_testq
parity_testq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rcx, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L200
    movl $9, %r9d
.L200:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rax, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L201
    movl $9, %r9d
.L201:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq $-75, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq $0, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rax, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L202
    movl $9, %r9d
.L202:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L203
    movl $9, %r9d
.L203:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq %rax, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    testq $0x47, -16(%rsp)
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_incq
parity_incq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incq %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incq %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incq %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L204
    movl $9, %r9d
.L204:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    incq %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L205
    movl $9, %r9d
.L205:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_decq
parity_decq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decq %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decq %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decq %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    decq %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_negq
parity_negq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negq %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negq %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L206
    movl $9, %r9d
.L206:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negq %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L207
    movl $9, %r9d
.L207:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    negq %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shlq
parity_shlq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $1, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $1, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $4, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $4, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $7, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L208
    movl $9, %r9d
.L208:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $7, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L209
    movl $9, %r9d
.L209:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $63, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $63, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $33, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shlq $33, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_shrq
parity_shrq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $1, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $1, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L210
    movl $9, %r9d
.L210:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $4, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L211
    movl $9, %r9d
.L211:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $4, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $7, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $7, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $63, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $63, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $33, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jnp .L212
    movl $9, %r9d
.L212:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    shrq $33, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jp .L213
    movl $9, %r9d
.L213:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_sarq
parity_sarq:
    movl $1, %r10d
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $1, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $1, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $4, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $4, %rcx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $7, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    setp %r9b
    movzbl %r9b, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $7, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movl $5, %r9d
    jnp .L214
    movl $9, %r9d
.L214:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $63, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movl $5, %r9d
    jp .L215
    movl $9, %r9d
.L215:
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $63, %rdx
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    movq %rsi, %r9
    cmovnpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $33, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    movq %rsi, %r9
    cmovpq %rdi, %r9
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %rdi, %rax
    movq %rsi, %rcx
    movq %rsi, -16(%rsp)
    sarq $33, %rax
    movq %rax, %r11
    leaq (%r11,%rcx,8), %r11
    leaq (%r11,%rdx,2), %r11
    leaq 3(%rsi,%rdi,2), %rax
    movl $77, %ecx
    movzbl %sil, %edx
    setnp -24(%rsp)
    setp %r9b
    movzbl %r9b, %r9d
    addb -24(%rsp), %r9b
    cmovnpl %edi, %r9d
    imulq $0x5bd1e995, %r10, %r10
    addq %r9, %r10
    imulq $0x5bd1e995, %r10, %r10
    addq %r11, %r10
    movq %r10, %rax
    ret
.globl parity_flow
parity_flow:
    xorl %eax, %eax
    movl $9, %ecx
    testb %dil, %dil
.Lloop:
    movl $3, %r8d
    jnp .Lodd
    leaq 1(%rax,%rax,4), %rax
    jp .Lnext
    ud2
.Lodd:
    leaq 2(%rax,%rax,2), %rax
    movl $4, %r8d
    jp .Lnext
    leaq 7(%rax), %rax
.Lnext:
    addq %r8, %rax
    subl $1, %ecx
    je .Lend
    shrq $1, %rdi
    xorb %sil, %dil
    jmp .Lloop
.Lend:
    ret

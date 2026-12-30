# Made by tests/floats.py
.text
.globl fl_addss
fl_addss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm7
    movups -24(%rsp,%r10,8), %xmm9
    movapd %xmm7, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    addss %xmm9, %xmm7
    addss -164(%r11,%r10,4), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, 27(%rsp,%r10)
    movups %xmm8, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_addss
fs_addss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm7
    movups -24(%rsp,%r10,8), %xmm9
    movapd %xmm7, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm7
    addss %xmm7, %xmm7
    addss %xmm8, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm7, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_addsd
fl_addsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm2
    movups -24(%rsp,%r10,8), %xmm9
    movapd %xmm2, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    addsd %xmm9, %xmm2
    addsd -164(%r11,%r10,4), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, -128(%r11)
    movups %xmm0, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_addsd
fs_addsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm2
    movups -24(%rsp,%r10,8), %xmm9
    movapd %xmm2, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm2
    addsd %xmm2, %xmm2
    addsd %xmm0, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_addps
fl_addps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm15
    movups 11(%rsp,%r10), %xmm8
    movapd %xmm15, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    addps %xmm8, %xmm15
    addps 11(%rsp,%r10), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -128(%r11)
    movups %xmm13, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_addps
fs_addps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm15
    movups 11(%rsp,%r10), %xmm8
    movapd %xmm15, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm15
    addps %xmm15, %xmm15
    addps %xmm13, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_addpd
fl_addpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups 16(%rsp), %xmm13
    movapd %xmm4, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    addpd %xmm13, %xmm4
    addpd 16(%rsp), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, -128(%r11)
    movups %xmm8, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_addpd
fs_addpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups 16(%rsp), %xmm13
    movapd %xmm4, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm4
    addpd %xmm4, %xmm4
    addpd %xmm8, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_subss
fl_subss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -24(%rsp,%r10,8), %xmm4
    movapd %xmm1, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    subss %xmm4, %xmm1
    subss 11(%rsp,%r10), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -148(%r11,%r10,4)
    movups %xmm12, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_subss
fs_subss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -24(%rsp,%r10,8), %xmm4
    movapd %xmm1, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm1
    subss %xmm1, %xmm1
    subss %xmm12, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_subsd
fl_subsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm13
    movups 11(%rsp,%r10), %xmm6
    movapd %xmm13, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    subsd %xmm6, %xmm13
    subsd -144(%r11), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -8(%rsp,%r10,8)
    movups %xmm11, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_subsd
fs_subsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm13
    movups 11(%rsp,%r10), %xmm6
    movapd %xmm13, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm13
    subsd %xmm13, %xmm13
    subsd %xmm11, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_subps
fl_subps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm1
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm1, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    subps %xmm2, %xmm1
    subps 11(%rsp,%r10), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm7, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_subps
fs_subps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm1
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm1, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm1
    subps %xmm1, %xmm1
    subps %xmm7, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_subpd
fl_subpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm12, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    subpd %xmm9, %xmm12
    subpd 11(%rsp,%r10), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -148(%r11,%r10,4)
    movups %xmm5, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_subpd
fs_subpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm12, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm12
    subpd %xmm12, %xmm12
    subpd %xmm5, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_mulss
fl_mulss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm10
    movups -164(%r11,%r10,4), %xmm15
    movapd %xmm10, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    mulss %xmm15, %xmm10
    mulss -144(%r11), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -8(%rsp,%r10,8)
    movups %xmm0, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_mulss
fs_mulss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm10
    movups -164(%r11,%r10,4), %xmm15
    movapd %xmm10, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm10
    mulss %xmm10, %xmm10
    mulss %xmm0, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_mulsd
fl_mulsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -164(%r11,%r10,4), %xmm11
    movapd %xmm3, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    mulsd %xmm11, %xmm3
    mulsd -24(%rsp,%r10,8), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -8(%rsp,%r10,8)
    movups %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_mulsd
fs_mulsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -164(%r11,%r10,4), %xmm11
    movapd %xmm3, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm11, %xmm3
    mulsd %xmm3, %xmm3
    mulsd %xmm10, %xmm11
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm11, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_mulps
fl_mulps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm2
    movups 16(%rsp), %xmm7
    movapd %xmm2, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    mulps %xmm7, %xmm2
    mulps -24(%rsp,%r10,8), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, 32(%rsp)
    movups %xmm13, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_mulps
fs_mulps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm2
    movups 16(%rsp), %xmm7
    movapd %xmm2, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm2
    mulps %xmm2, %xmm2
    mulps %xmm13, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_mulpd
fl_mulpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm4, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    mulpd %xmm0, %xmm4
    mulpd 16(%rsp), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, 32(%rsp)
    movups %xmm15, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_mulpd
fs_mulpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm4, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm4
    mulpd %xmm4, %xmm4
    mulpd %xmm15, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_divss
fl_divss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups -24(%rsp,%r10,8), %xmm6
    movapd %xmm1, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    divss %xmm6, %xmm1
    divss -164(%r11,%r10,4), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm11, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_divss
fs_divss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups -24(%rsp,%r10,8), %xmm6
    movapd %xmm1, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm1
    divss %xmm1, %xmm1
    divss %xmm11, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_divsd
fl_divsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm7
    movups 16(%rsp), %xmm0
    movapd %xmm7, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    divsd %xmm0, %xmm7
    divsd 16(%rsp), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, -148(%r11,%r10,4)
    movups %xmm4, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_divsd
fs_divsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm7
    movups 16(%rsp), %xmm0
    movapd %xmm7, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm7
    divsd %xmm7, %xmm7
    divsd %xmm4, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm7, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_divps
fl_divps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm1
    movups -164(%r11,%r10,4), %xmm3
    movapd %xmm1, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    divps %xmm3, %xmm1
    divps -24(%rsp,%r10,8), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -128(%r11)
    movups %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_divps
fs_divps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm1
    movups -164(%r11,%r10,4), %xmm3
    movapd %xmm1, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm1
    divps %xmm1, %xmm1
    divps %xmm6, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_divpd
fl_divpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm10
    movups 11(%rsp,%r10), %xmm5
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    divpd %xmm5, %xmm10
    divpd 11(%rsp,%r10), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, 27(%rsp,%r10)
    movups %xmm14, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_divpd
fs_divpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm10
    movups 11(%rsp,%r10), %xmm5
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm10
    divpd %xmm10, %xmm10
    divpd %xmm14, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_minss
fl_minss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -164(%r11,%r10,4), %xmm10
    movapd %xmm12, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    minss %xmm10, %xmm12
    minss 16(%rsp), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -148(%r11,%r10,4)
    movups %xmm13, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_minss
fs_minss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -164(%r11,%r10,4), %xmm10
    movapd %xmm12, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm12
    minss %xmm12, %xmm12
    minss %xmm13, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_minsd
fl_minsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm8
    movups -24(%rsp,%r10,8), %xmm6
    movapd %xmm8, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    minsd %xmm6, %xmm8
    minsd 11(%rsp,%r10), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, -8(%rsp,%r10,8)
    movups %xmm10, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_minsd
fs_minsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm8
    movups -24(%rsp,%r10,8), %xmm6
    movapd %xmm8, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm8
    minsd %xmm8, %xmm8
    minsd %xmm10, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm8, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_minps
fl_minps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm9
    movups 11(%rsp,%r10), %xmm8
    movapd %xmm9, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    minps %xmm8, %xmm9
    minps -164(%r11,%r10,4), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, -8(%rsp,%r10,8)
    movups %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_minps
fs_minps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm9
    movups 11(%rsp,%r10), %xmm8
    movapd %xmm9, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm9
    minps %xmm9, %xmm9
    minps %xmm5, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm9, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_minpd
fl_minpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm12
    movups 16(%rsp), %xmm9
    movapd %xmm12, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    minpd %xmm9, %xmm12
    minpd -24(%rsp,%r10,8), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, 27(%rsp,%r10)
    movups %xmm14, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_minpd
fs_minpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm12
    movups 16(%rsp), %xmm9
    movapd %xmm12, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm12
    minpd %xmm12, %xmm12
    minpd %xmm14, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_maxss
fl_maxss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups 11(%rsp,%r10), %xmm9
    movapd %xmm11, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    maxss %xmm9, %xmm11
    maxss 16(%rsp), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -148(%r11,%r10,4)
    movups %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_maxss
fs_maxss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups 11(%rsp,%r10), %xmm9
    movapd %xmm11, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm11
    maxss %xmm11, %xmm11
    maxss %xmm15, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_maxsd
fl_maxsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm0, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    maxsd %xmm5, %xmm0
    maxsd -164(%r11,%r10,4), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -148(%r11,%r10,4)
    movups %xmm4, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_maxsd
fs_maxsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm0, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm0
    maxsd %xmm0, %xmm0
    maxsd %xmm4, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_maxps
fl_maxps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm5
    movups -24(%rsp,%r10,8), %xmm15
    movapd %xmm5, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    maxps %xmm15, %xmm5
    maxps -164(%r11,%r10,4), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -8(%rsp,%r10,8)
    movups %xmm2, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_maxps
fs_maxps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm5
    movups -24(%rsp,%r10,8), %xmm15
    movapd %xmm5, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm5
    maxps %xmm5, %xmm5
    maxps %xmm2, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_maxpd
fl_maxpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm12
    movups -164(%r11,%r10,4), %xmm1
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    maxpd %xmm1, %xmm12
    maxpd -144(%r11), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -8(%rsp,%r10,8)
    movups %xmm15, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_maxpd
fs_maxpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm12
    movups -164(%r11,%r10,4), %xmm1
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm12
    maxpd %xmm12, %xmm12
    maxpd %xmm15, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_sqrtss
fl_sqrtss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm7
    movups -144(%r11), %xmm10
    movapd %xmm7, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    sqrtss %xmm10, %xmm7
    sqrtss -24(%rsp,%r10,8), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, -128(%r11)
    movups %xmm12, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_sqrtss
fs_sqrtss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm7
    movups -144(%r11), %xmm10
    movapd %xmm7, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm7
    sqrtss %xmm7, %xmm7
    sqrtss %xmm12, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm7, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_sqrtsd
fl_sqrtsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -24(%rsp,%r10,8), %xmm1
    movapd %xmm3, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    sqrtsd %xmm1, %xmm3
    sqrtsd -144(%r11), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 27(%rsp,%r10)
    movups %xmm9, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_sqrtsd
fs_sqrtsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -24(%rsp,%r10,8), %xmm1
    movapd %xmm3, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm3
    sqrtsd %xmm3, %xmm3
    sqrtsd %xmm9, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_sqrtps
fl_sqrtps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm2
    movups -164(%r11,%r10,4), %xmm5
    movapd %xmm2, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    sqrtps %xmm5, %xmm2
    sqrtps 11(%rsp,%r10), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, -8(%rsp,%r10,8)
    movups %xmm11, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_sqrtps
fs_sqrtps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm2
    movups -164(%r11,%r10,4), %xmm5
    movapd %xmm2, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm2
    sqrtps %xmm2, %xmm2
    sqrtps %xmm11, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_sqrtpd
fl_sqrtpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -24(%rsp,%r10,8), %xmm0
    movapd %xmm3, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    sqrtpd %xmm0, %xmm3
    sqrtpd -164(%r11,%r10,4), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -128(%r11)
    movups %xmm8, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_sqrtpd
fs_sqrtpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -24(%rsp,%r10,8), %xmm0
    movapd %xmm3, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm3
    sqrtpd %xmm3, %xmm3
    sqrtpd %xmm8, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpeqss
fl_cmpeqss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm10, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpeqss %xmm12, %xmm10
    cmpeqss -24(%rsp,%r10,8), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -148(%r11,%r10,4)
    movups %xmm13, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpeqss
fs_cmpeqss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm10, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm10
    cmpeqss %xmm10, %xmm10
    cmpeqss %xmm13, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpeqsd
fl_cmpeqsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm13
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm13, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpeqsd %xmm4, %xmm13
    cmpeqsd -24(%rsp,%r10,8), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, 27(%rsp,%r10)
    movups %xmm8, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpeqsd
fs_cmpeqsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm13
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm13, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm13
    cmpeqsd %xmm13, %xmm13
    cmpeqsd %xmm8, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpeqps
fl_cmpeqps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm13
    movups 11(%rsp,%r10), %xmm9
    movapd %xmm13, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpeqps %xmm9, %xmm13
    cmpeqps -144(%r11), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -128(%r11)
    movups %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpeqps
fs_cmpeqps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm13
    movups 11(%rsp,%r10), %xmm9
    movapd %xmm13, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm13
    cmpeqps %xmm13, %xmm13
    cmpeqps %xmm6, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpeqpd
fl_cmpeqpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm15
    movups 11(%rsp,%r10), %xmm13
    movapd %xmm15, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpeqpd %xmm13, %xmm15
    cmpeqpd -164(%r11,%r10,4), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -128(%r11)
    movups %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpeqpd
fs_cmpeqpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm15
    movups 11(%rsp,%r10), %xmm13
    movapd %xmm15, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm15
    cmpeqpd %xmm15, %xmm15
    cmpeqpd %xmm9, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpltss
fl_cmpltss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm14
    movups -24(%rsp,%r10,8), %xmm13
    movapd %xmm14, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpltss %xmm13, %xmm14
    cmpltss -164(%r11,%r10,4), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -8(%rsp,%r10,8)
    movups %xmm12, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpltss
fs_cmpltss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm14
    movups -24(%rsp,%r10,8), %xmm13
    movapd %xmm14, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm14
    cmpltss %xmm14, %xmm14
    cmpltss %xmm12, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpltsd
fl_cmpltsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm2
    movups 16(%rsp), %xmm13
    movapd %xmm2, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpltsd %xmm13, %xmm2
    cmpltsd -144(%r11), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, 32(%rsp)
    movups %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpltsd
fs_cmpltsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm2
    movups 16(%rsp), %xmm13
    movapd %xmm2, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm2
    cmpltsd %xmm2, %xmm2
    cmpltsd %xmm9, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpltps
fl_cmpltps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups 16(%rsp), %xmm14
    movapd %xmm6, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpltps %xmm14, %xmm6
    cmpltps 16(%rsp), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 27(%rsp,%r10)
    movups %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpltps
fs_cmpltps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups 16(%rsp), %xmm14
    movapd %xmm6, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm14, %xmm6
    cmpltps %xmm6, %xmm6
    cmpltps %xmm15, %xmm14
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpltpd
fl_cmpltpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups 16(%rsp), %xmm8
    movapd %xmm5, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpltpd %xmm8, %xmm5
    cmpltpd -164(%r11,%r10,4), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -148(%r11,%r10,4)
    movups %xmm4, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpltpd
fs_cmpltpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups 16(%rsp), %xmm8
    movapd %xmm5, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm5
    cmpltpd %xmm5, %xmm5
    cmpltpd %xmm4, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpless
fl_cmpless:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -24(%rsp,%r10,8), %xmm14
    movapd %xmm1, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpless %xmm14, %xmm1
    cmpless -144(%r11), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm9, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpless
fs_cmpless:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -24(%rsp,%r10,8), %xmm14
    movapd %xmm1, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm14, %xmm1
    cmpless %xmm1, %xmm1
    cmpless %xmm9, %xmm14
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmplesd
fl_cmplesd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm15
    movups -24(%rsp,%r10,8), %xmm12
    movapd %xmm15, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmplesd %xmm12, %xmm15
    cmplesd -144(%r11), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -128(%r11)
    movups %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmplesd
fs_cmplesd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm15
    movups -24(%rsp,%r10,8), %xmm12
    movapd %xmm15, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm15
    cmplesd %xmm15, %xmm15
    cmplesd %xmm14, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpleps
fl_cmpleps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -144(%r11), %xmm2
    movapd %xmm3, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpleps %xmm2, %xmm3
    cmpleps 16(%rsp), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 27(%rsp,%r10)
    movups %xmm15, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpleps
fs_cmpleps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -144(%r11), %xmm2
    movapd %xmm3, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm3
    cmpleps %xmm3, %xmm3
    cmpleps %xmm15, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmplepd
fl_cmplepd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm12
    movups -144(%r11), %xmm0
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmplepd %xmm0, %xmm12
    cmplepd -24(%rsp,%r10,8), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -148(%r11,%r10,4)
    movups %xmm15, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmplepd
fs_cmplepd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm12
    movups -144(%r11), %xmm0
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm12
    cmplepd %xmm12, %xmm12
    cmplepd %xmm15, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpunordss
fl_cmpunordss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm13
    movups 16(%rsp), %xmm0
    movapd %xmm13, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpunordss %xmm0, %xmm13
    cmpunordss 16(%rsp), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -128(%r11)
    movups %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpunordss
fs_cmpunordss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm13
    movups 16(%rsp), %xmm0
    movapd %xmm13, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm13
    cmpunordss %xmm13, %xmm13
    cmpunordss %xmm7, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpunordsd
fl_cmpunordsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm3
    movups 16(%rsp), %xmm0
    movapd %xmm3, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpunordsd %xmm0, %xmm3
    cmpunordsd 16(%rsp), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -148(%r11,%r10,4)
    movups %xmm1, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpunordsd
fs_cmpunordsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm3
    movups 16(%rsp), %xmm0
    movapd %xmm3, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm3
    cmpunordsd %xmm3, %xmm3
    cmpunordsd %xmm1, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpunordps
fl_cmpunordps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm15
    movups 16(%rsp), %xmm5
    movapd %xmm15, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpunordps %xmm5, %xmm15
    cmpunordps -24(%rsp,%r10,8), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, 27(%rsp,%r10)
    movups %xmm2, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpunordps
fs_cmpunordps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm15
    movups 16(%rsp), %xmm5
    movapd %xmm15, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm15
    cmpunordps %xmm15, %xmm15
    cmpunordps %xmm2, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpunordpd
fl_cmpunordpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm9
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm9, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpunordpd %xmm5, %xmm9
    cmpunordpd 11(%rsp,%r10), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, 32(%rsp)
    movups %xmm4, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpunordpd
fs_cmpunordpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm9
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm9, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm9
    cmpunordpd %xmm9, %xmm9
    cmpunordpd %xmm4, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm9, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpneqss
fl_cmpneqss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups 16(%rsp), %xmm11
    movapd %xmm0, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpneqss %xmm11, %xmm0
    cmpneqss -164(%r11,%r10,4), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -128(%r11)
    movups %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpneqss
fs_cmpneqss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups 16(%rsp), %xmm11
    movapd %xmm0, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm11, %xmm0
    cmpneqss %xmm0, %xmm0
    cmpneqss %xmm14, %xmm11
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm11, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpneqsd
fl_cmpneqsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm11
    movups 11(%rsp,%r10), %xmm7
    movapd %xmm11, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpneqsd %xmm7, %xmm11
    cmpneqsd 16(%rsp), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -148(%r11,%r10,4)
    movups %xmm9, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpneqsd
fs_cmpneqsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm11
    movups 11(%rsp,%r10), %xmm7
    movapd %xmm11, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm11
    cmpneqsd %xmm11, %xmm11
    cmpneqsd %xmm9, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpneqps
fl_cmpneqps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm1
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm1, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpneqps %xmm5, %xmm1
    cmpneqps 11(%rsp,%r10), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, 27(%rsp,%r10)
    movups %xmm10, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpneqps
fs_cmpneqps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm1
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm1, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm1
    cmpneqps %xmm1, %xmm1
    cmpneqps %xmm10, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpneqpd
fl_cmpneqpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm0
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm0, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpneqpd %xmm3, %xmm0
    cmpneqpd -164(%r11,%r10,4), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, 32(%rsp)
    movups %xmm14, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpneqpd
fs_cmpneqpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm0
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm0, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm0
    cmpneqpd %xmm0, %xmm0
    cmpneqpd %xmm14, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnltss
fl_cmpnltss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm7
    movups -24(%rsp,%r10,8), %xmm6
    movapd %xmm7, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnltss %xmm6, %xmm7
    cmpnltss -24(%rsp,%r10,8), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, -148(%r11,%r10,4)
    movups %xmm2, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnltss
fs_cmpnltss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm7
    movups -24(%rsp,%r10,8), %xmm6
    movapd %xmm7, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm7
    cmpnltss %xmm7, %xmm7
    cmpnltss %xmm2, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm7, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnltsd
fl_cmpnltsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm3, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnltsd %xmm7, %xmm3
    cmpnltsd 11(%rsp,%r10), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 32(%rsp)
    movups %xmm11, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnltsd
fs_cmpnltsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm3, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm3
    cmpnltsd %xmm3, %xmm3
    cmpnltsd %xmm11, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnltps
fl_cmpnltps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups 11(%rsp,%r10), %xmm12
    movapd %xmm3, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnltps %xmm12, %xmm3
    cmpnltps -144(%r11), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -128(%r11)
    movups %xmm9, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnltps
fs_cmpnltps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups 11(%rsp,%r10), %xmm12
    movapd %xmm3, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm3
    cmpnltps %xmm3, %xmm3
    cmpnltps %xmm9, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnltpd
fl_cmpnltpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups 16(%rsp), %xmm8
    movapd %xmm1, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnltpd %xmm8, %xmm1
    cmpnltpd 11(%rsp,%r10), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -128(%r11)
    movups %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnltpd
fs_cmpnltpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups 16(%rsp), %xmm8
    movapd %xmm1, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm1
    cmpnltpd %xmm1, %xmm1
    cmpnltpd %xmm15, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnless
fl_cmpnless:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups 16(%rsp), %xmm13
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnless %xmm13, %xmm10
    cmpnless 16(%rsp), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, 27(%rsp,%r10)
    movups %xmm14, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnless
fs_cmpnless:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups 16(%rsp), %xmm13
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm10
    cmpnless %xmm10, %xmm10
    cmpnless %xmm14, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnlesd
fl_cmpnlesd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm9
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm9, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnlesd %xmm12, %xmm9
    cmpnlesd -164(%r11,%r10,4), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, -148(%r11,%r10,4)
    movups %xmm1, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnlesd
fs_cmpnlesd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm9
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm9, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm9
    cmpnlesd %xmm9, %xmm9
    cmpnlesd %xmm1, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm9, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnleps
fl_cmpnleps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm3, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnleps %xmm8, %xmm3
    cmpnleps 16(%rsp), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -148(%r11,%r10,4)
    movups %xmm11, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnleps
fs_cmpnleps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm3, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm3
    cmpnleps %xmm3, %xmm3
    cmpnleps %xmm11, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpnlepd
fl_cmpnlepd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups -144(%r11), %xmm13
    movapd %xmm5, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpnlepd %xmm13, %xmm5
    cmpnlepd -144(%r11), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, 27(%rsp,%r10)
    movups %xmm1, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpnlepd
fs_cmpnlepd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups -144(%r11), %xmm13
    movapd %xmm5, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm5
    cmpnlepd %xmm5, %xmm5
    cmpnlepd %xmm1, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpordss
fl_cmpordss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm12, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpordss %xmm4, %xmm12
    cmpordss -24(%rsp,%r10,8), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -148(%r11,%r10,4)
    movups %xmm5, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpordss
fs_cmpordss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm12, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm12
    cmpordss %xmm12, %xmm12
    cmpordss %xmm5, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpordsd
fl_cmpordsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm2
    movups 11(%rsp,%r10), %xmm6
    movapd %xmm2, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpordsd %xmm6, %xmm2
    cmpordsd -144(%r11), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, 27(%rsp,%r10)
    movups %xmm8, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpordsd
fs_cmpordsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm2
    movups 11(%rsp,%r10), %xmm6
    movapd %xmm2, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm2
    cmpordsd %xmm2, %xmm2
    cmpordsd %xmm8, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpordps
fl_cmpordps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm15
    movups -144(%r11), %xmm2
    movapd %xmm15, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpordps %xmm2, %xmm15
    cmpordps -144(%r11), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, 32(%rsp)
    movups %xmm10, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpordps
fs_cmpordps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm15
    movups -144(%r11), %xmm2
    movapd %xmm15, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm15
    cmpordps %xmm15, %xmm15
    cmpordps %xmm10, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpordpd
fl_cmpordpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm15
    movups 11(%rsp,%r10), %xmm14
    movapd %xmm15, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpordpd %xmm14, %xmm15
    cmpordpd -164(%r11,%r10,4), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -128(%r11)
    movups %xmm11, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpordpd
fs_cmpordpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm15
    movups 11(%rsp,%r10), %xmm14
    movapd %xmm15, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm14, %xmm15
    cmpordpd %xmm15, %xmm15
    cmpordpd %xmm11, %xmm14
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_andps
fl_andps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm8
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm8, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    andps %xmm12, %xmm8
    andps -164(%r11,%r10,4), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, -8(%rsp,%r10,8)
    movups %xmm3, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_andps
fs_andps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm8
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm8, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm8
    andps %xmm8, %xmm8
    andps %xmm3, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm8, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_andpd
fl_andpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm9
    movups -164(%r11,%r10,4), %xmm10
    movapd %xmm9, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    andpd %xmm10, %xmm9
    andpd -164(%r11,%r10,4), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, -148(%r11,%r10,4)
    movups %xmm11, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_andpd
fs_andpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm9
    movups -164(%r11,%r10,4), %xmm10
    movapd %xmm9, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm9
    andpd %xmm9, %xmm9
    andpd %xmm11, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm9, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pand
fl_pand:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm6
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm6, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pand %xmm4, %xmm6
    pand 11(%rsp,%r10), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, -128(%r11)
    movups %xmm0, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pand
fs_pand:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm6
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm6, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm6
    pand %xmm6, %xmm6
    pand %xmm0, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_andnps
fl_andnps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups -144(%r11), %xmm3
    movapd %xmm11, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    andnps %xmm3, %xmm11
    andnps 11(%rsp,%r10), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, 27(%rsp,%r10)
    movups %xmm5, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_andnps
fs_andnps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups -144(%r11), %xmm3
    movapd %xmm11, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm11
    andnps %xmm11, %xmm11
    andnps %xmm5, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_andnpd
fl_andnpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups 16(%rsp), %xmm7
    movapd %xmm6, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    andnpd %xmm7, %xmm6
    andnpd 11(%rsp,%r10), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 32(%rsp)
    movups %xmm9, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_andnpd
fs_andnpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups 16(%rsp), %xmm7
    movapd %xmm6, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm6
    andnpd %xmm6, %xmm6
    andnpd %xmm9, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pandn
fl_pandn:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm1
    movups 16(%rsp), %xmm7
    movapd %xmm1, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pandn %xmm7, %xmm1
    pandn -144(%r11), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm3, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pandn
fs_pandn:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm1
    movups 16(%rsp), %xmm7
    movapd %xmm1, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm1
    pandn %xmm1, %xmm1
    pandn %xmm3, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_orps
fl_orps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm6
    movups -144(%r11), %xmm12
    movapd %xmm6, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    orps %xmm12, %xmm6
    orps -164(%r11,%r10,4), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 32(%rsp)
    movups %xmm4, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_orps
fs_orps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm6
    movups -144(%r11), %xmm12
    movapd %xmm6, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm6
    orps %xmm6, %xmm6
    orps %xmm4, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_orpd
fl_orpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm5
    movups -144(%r11), %xmm13
    movapd %xmm5, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    orpd %xmm13, %xmm5
    orpd 11(%rsp,%r10), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, 32(%rsp)
    movups %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_orpd
fs_orpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm5
    movups -144(%r11), %xmm13
    movapd %xmm5, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm5
    orpd %xmm5, %xmm5
    orpd %xmm0, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_por
fl_por:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups 16(%rsp), %xmm1
    movapd %xmm3, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    por %xmm1, %xmm3
    por -24(%rsp,%r10,8), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 27(%rsp,%r10)
    movups %xmm4, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_por
fs_por:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups 16(%rsp), %xmm1
    movapd %xmm3, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm3
    por %xmm3, %xmm3
    por %xmm4, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_xorps
fl_xorps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm10
    movups -24(%rsp,%r10,8), %xmm0
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    xorps %xmm0, %xmm10
    xorps 11(%rsp,%r10), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, 27(%rsp,%r10)
    movups %xmm14, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_xorps
fs_xorps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm10
    movups -24(%rsp,%r10,8), %xmm0
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm10
    xorps %xmm10, %xmm10
    xorps %xmm14, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_xorpd
fl_xorpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm2
    movups 11(%rsp,%r10), %xmm3
    movapd %xmm2, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    xorpd %xmm3, %xmm2
    xorpd 11(%rsp,%r10), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, -128(%r11)
    movups %xmm10, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_xorpd
fs_xorpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm2
    movups 11(%rsp,%r10), %xmm3
    movapd %xmm2, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm2
    xorpd %xmm2, %xmm2
    xorpd %xmm10, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pxor
fl_pxor:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups 11(%rsp,%r10), %xmm1
    movapd %xmm10, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pxor %xmm1, %xmm10
    pxor 16(%rsp), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, 27(%rsp,%r10)
    movups %xmm4, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pxor
fs_pxor:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups 11(%rsp,%r10), %xmm1
    movapd %xmm10, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm10
    pxor %xmm10, %xmm10
    pxor %xmm4, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtss2sd
fl_cvtss2sd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm8
    movups -24(%rsp,%r10,8), %xmm1
    movapd %xmm8, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtss2sd %xmm1, %xmm8
    cvtss2sd 11(%rsp,%r10), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, -8(%rsp,%r10,8)
    movups %xmm15, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtss2sd
fs_cvtss2sd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm8
    movups -24(%rsp,%r10,8), %xmm1
    movapd %xmm8, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm8
    cvtss2sd %xmm8, %xmm8
    cvtss2sd %xmm15, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm8, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtsd2ss
fl_cvtsd2ss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm3
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm3, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtsd2ss %xmm12, %xmm3
    cvtsd2ss -164(%r11,%r10,4), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 32(%rsp)
    movups %xmm5, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtsd2ss
fs_cvtsd2ss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm3
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm3, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm3
    cvtsd2ss %xmm3, %xmm3
    cvtsd2ss %xmm5, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_unpcklps
fl_unpcklps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -164(%r11,%r10,4), %xmm0
    movapd %xmm11, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    unpcklps %xmm0, %xmm11
    unpcklps -144(%r11), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -128(%r11)
    movups %xmm15, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_unpcklps
fs_unpcklps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -164(%r11,%r10,4), %xmm0
    movapd %xmm11, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm11
    unpcklps %xmm11, %xmm11
    unpcklps %xmm15, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_unpckhps
fl_unpckhps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups 16(%rsp), %xmm14
    movapd %xmm11, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    unpckhps %xmm14, %xmm11
    unpckhps 16(%rsp), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -148(%r11,%r10,4)
    movups %xmm10, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_unpckhps
fs_unpckhps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups 16(%rsp), %xmm14
    movapd %xmm11, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm14, %xmm11
    unpckhps %xmm11, %xmm11
    unpckhps %xmm10, %xmm14
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_unpcklpd
fl_unpcklpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm10
    movups 11(%rsp,%r10), %xmm15
    movapd %xmm10, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    unpcklpd %xmm15, %xmm10
    unpcklpd -164(%r11,%r10,4), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -8(%rsp,%r10,8)
    movups %xmm11, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_unpcklpd
fs_unpcklpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm10
    movups 11(%rsp,%r10), %xmm15
    movapd %xmm10, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm10
    unpcklpd %xmm10, %xmm10
    unpcklpd %xmm11, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_unpckhpd
fl_unpckhpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm14
    movups 16(%rsp), %xmm7
    movapd %xmm14, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    unpckhpd %xmm7, %xmm14
    unpckhpd 16(%rsp), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -128(%r11)
    movups %xmm4, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_unpckhpd
fs_unpckhpd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm14
    movups 16(%rsp), %xmm7
    movapd %xmm14, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm14
    unpckhpd %xmm14, %xmm14
    unpckhpd %xmm4, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpckldq
fl_punpckldq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm12
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm12, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpckldq %xmm5, %xmm12
    punpckldq 11(%rsp,%r10), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, 32(%rsp)
    movups %xmm1, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpckldq
fs_punpckldq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm12
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm12, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm12
    punpckldq %xmm12, %xmm12
    punpckldq %xmm1, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpckhdq
fl_punpckhdq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm1
    movups -144(%r11), %xmm7
    movapd %xmm1, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpckhdq %xmm7, %xmm1
    punpckhdq -164(%r11,%r10,4), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm8, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpckhdq
fs_punpckhdq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm1
    movups -144(%r11), %xmm7
    movapd %xmm1, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm1
    punpckhdq %xmm1, %xmm1
    punpckhdq %xmm8, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpcklqdq
fl_punpcklqdq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm12
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm12, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpcklqdq %xmm7, %xmm12
    punpcklqdq 11(%rsp,%r10), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, 32(%rsp)
    movups %xmm8, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpcklqdq
fs_punpcklqdq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm12
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm12, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm12
    punpcklqdq %xmm12, %xmm12
    punpcklqdq %xmm8, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpckhqdq
fl_punpckhqdq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm8
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm8, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpckhqdq %xmm9, %xmm8
    punpckhqdq 16(%rsp), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, -128(%r11)
    movups %xmm1, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpckhqdq
fs_punpckhqdq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm8
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm8, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm8
    punpckhqdq %xmm8, %xmm8
    punpckhqdq %xmm1, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm8, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movss
fl_movss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -144(%r11), %xmm10
    movapd %xmm13, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movss %xmm10, %xmm13
    movss -164(%r11,%r10,4), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -148(%r11,%r10,4)
    movups %xmm11, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movss
fs_movss:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -144(%r11), %xmm10
    movapd %xmm13, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm13
    movss %xmm13, %xmm13
    movss %xmm11, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movsd
fl_movsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -164(%r11,%r10,4), %xmm15
    movapd %xmm12, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movsd %xmm15, %xmm12
    movsd -144(%r11), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -148(%r11,%r10,4)
    movups %xmm3, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movsd
fs_movsd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -164(%r11,%r10,4), %xmm15
    movapd %xmm12, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm12
    movsd %xmm12, %xmm12
    movsd %xmm3, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movq
fl_movq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm6
    movups -24(%rsp,%r10,8), %xmm13
    movapd %xmm6, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movq %xmm13, %xmm6
    movq 16(%rsp), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 27(%rsp,%r10)
    movups %xmm4, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movq
fs_movq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm6
    movups -24(%rsp,%r10,8), %xmm13
    movapd %xmm6, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm6
    movq %xmm6, %xmm6
    movq %xmm4, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movaps
fl_movaps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm12, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movaps %xmm5, %xmm12
    movaps 11(%rsp,%r10), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -148(%r11,%r10,4)
    movups %xmm8, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movaps
fs_movaps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -24(%rsp,%r10,8), %xmm5
    movapd %xmm12, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm12
    movaps %xmm12, %xmm12
    movaps %xmm8, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movapd
fl_movapd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups 16(%rsp), %xmm0
    movapd %xmm15, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movapd %xmm0, %xmm15
    movapd 16(%rsp), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -128(%r11)
    movups %xmm9, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movapd
fs_movapd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups 16(%rsp), %xmm0
    movapd %xmm15, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm15
    movapd %xmm15, %xmm15
    movapd %xmm9, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movdqa
fl_movdqa:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm5
    movups -144(%r11), %xmm8
    movapd %xmm5, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movdqa %xmm8, %xmm5
    movdqa -144(%r11), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -148(%r11,%r10,4)
    movups %xmm10, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movdqa
fs_movdqa:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm5
    movups -144(%r11), %xmm8
    movapd %xmm5, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm5
    movdqa %xmm5, %xmm5
    movdqa %xmm10, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movups
fl_movups:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm1
    movups 16(%rsp), %xmm13
    movapd %xmm1, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups %xmm13, %xmm1
    movups -164(%r11,%r10,4), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm8, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movups
fs_movups:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm1
    movups 16(%rsp), %xmm13
    movapd %xmm1, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm1
    movups %xmm1, %xmm1
    movups %xmm8, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movupd
fl_movupd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm4
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm4, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movupd %xmm7, %xmm4
    movupd 16(%rsp), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, 32(%rsp)
    movups %xmm12, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movupd
fs_movupd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm4
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm4, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm4
    movupd %xmm4, %xmm4
    movupd %xmm12, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_movdqu
fl_movdqu:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm7
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm7, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movdqu %xmm8, %xmm7
    movdqu 16(%rsp), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, -8(%rsp,%r10,8)
    movups %xmm1, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_movdqu
fs_movdqu:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm7
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm7, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm7
    movdqu %xmm7, %xmm7
    movdqu %xmm1, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm7, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufps_0
fl_shufps_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm11
    movups 16(%rsp), %xmm15
    movapd %xmm11, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $0x0, %xmm15, %xmm11
    shufps $0x0, -164(%r11,%r10,4), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, 32(%rsp)
    movups %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufps_0
fs_shufps_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm11
    movups 16(%rsp), %xmm15
    movapd %xmm11, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm11
    shufps $0x0, %xmm11, %xmm11
    shufps $0x0, %xmm14, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufps_27
fl_shufps_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm6
    movups 11(%rsp,%r10), %xmm14
    movapd %xmm6, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $0x1b, %xmm14, %xmm6
    shufps $0x1b, -144(%r11), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 27(%rsp,%r10)
    movups %xmm1, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufps_27
fs_shufps_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm6
    movups 11(%rsp,%r10), %xmm14
    movapd %xmm6, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm14, %xmm6
    shufps $0x1b, %xmm6, %xmm6
    shufps $0x1b, %xmm1, %xmm14
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufps_78
fl_shufps_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm1
    movups -144(%r11), %xmm6
    movapd %xmm1, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $78, %xmm6, %xmm1
    shufps $78, 11(%rsp,%r10), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, 27(%rsp,%r10)
    movups %xmm15, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufps_78
fs_shufps_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm1
    movups -144(%r11), %xmm6
    movapd %xmm1, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm1
    shufps $78, %xmm1, %xmm1
    shufps $78, %xmm15, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufps_229
fl_shufps_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm13, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $229, %xmm3, %xmm13
    shufps $229, 16(%rsp), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, 27(%rsp,%r10)
    movups %xmm10, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufps_229
fs_shufps_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm13, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm13
    shufps $229, %xmm13, %xmm13
    shufps $229, %xmm10, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufps_216
fl_shufps_216:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm14
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm14, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $0xd8, %xmm2, %xmm14
    shufps $0xd8, -24(%rsp,%r10,8), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -8(%rsp,%r10,8)
    movups %xmm7, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufps_216
fs_shufps_216:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm14
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm14, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm14
    shufps $0xd8, %xmm14, %xmm14
    shufps $0xd8, %xmm7, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufd_0
fl_pshufd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm12
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm12, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $0x0, %xmm3, %xmm12
    pshufd $0x0, -24(%rsp,%r10,8), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -128(%r11)
    movups %xmm0, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufd_0
fs_pshufd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm12
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm12, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm12
    pshufd $0x0, %xmm12, %xmm12
    pshufd $0x0, %xmm0, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufd_27
fl_pshufd_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups -164(%r11,%r10,4), %xmm3
    movapd %xmm5, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $27, %xmm3, %xmm5
    pshufd $27, 11(%rsp,%r10), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -148(%r11,%r10,4)
    movups %xmm0, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufd_27
fs_pshufd_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups -164(%r11,%r10,4), %xmm3
    movapd %xmm5, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm5
    pshufd $27, %xmm5, %xmm5
    pshufd $27, %xmm0, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufd_78
fl_pshufd_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm4
    movups 11(%rsp,%r10), %xmm1
    movapd %xmm4, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $78, %xmm1, %xmm4
    pshufd $78, 11(%rsp,%r10), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, -128(%r11)
    movups %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufd_78
fs_pshufd_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm4
    movups 11(%rsp,%r10), %xmm1
    movapd %xmm4, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm4
    pshufd $78, %xmm4, %xmm4
    pshufd $78, %xmm9, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufd_224
fl_pshufd_224:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm12
    movups 16(%rsp), %xmm7
    movapd %xmm12, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $224, %xmm7, %xmm12
    pshufd $224, 16(%rsp), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -128(%r11)
    movups %xmm5, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufd_224
fs_pshufd_224:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm12
    movups 16(%rsp), %xmm7
    movapd %xmm12, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm12
    pshufd $224, %xmm12, %xmm12
    pshufd $224, %xmm5, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufd_229
fl_pshufd_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm12
    movups -144(%r11), %xmm7
    movapd %xmm12, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $229, %xmm7, %xmm12
    pshufd $229, 16(%rsp), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, 27(%rsp,%r10)
    movups %xmm0, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufd_229
fs_pshufd_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm12
    movups -144(%r11), %xmm7
    movapd %xmm12, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm12
    pshufd $229, %xmm12, %xmm12
    pshufd $229, %xmm0, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufd_245
fl_pshufd_245:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm5
    movups -24(%rsp,%r10,8), %xmm15
    movapd %xmm5, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $245, %xmm15, %xmm5
    pshufd $245, 16(%rsp), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -148(%r11,%r10,4)
    movups %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufd_245
fs_pshufd_245:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm5
    movups -24(%rsp,%r10,8), %xmm15
    movapd %xmm5, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm5
    pshufd $245, %xmm5, %xmm5
    pshufd $245, %xmm9, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufpd_0
fl_shufpd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm8
    movups 11(%rsp,%r10), %xmm12
    movapd %xmm8, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufpd $0x0, %xmm12, %xmm8
    shufpd $0x0, -144(%r11), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, -148(%r11,%r10,4)
    movups %xmm7, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufpd_0
fs_shufpd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm8
    movups 11(%rsp,%r10), %xmm12
    movapd %xmm8, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm8
    shufpd $0x0, %xmm8, %xmm8
    shufpd $0x0, %xmm7, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm8, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufpd_1
fl_shufpd_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm10
    movups 16(%rsp), %xmm15
    movapd %xmm10, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufpd $1, %xmm15, %xmm10
    shufpd $1, 16(%rsp), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, 27(%rsp,%r10)
    movups %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufpd_1
fs_shufpd_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm10
    movups 16(%rsp), %xmm15
    movapd %xmm10, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm10
    shufpd $1, %xmm10, %xmm10
    shufpd $1, %xmm5, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufpd_2
fl_shufpd_2:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups 16(%rsp), %xmm0
    movapd %xmm3, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufpd $2, %xmm0, %xmm3
    shufpd $2, -144(%r11), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -148(%r11,%r10,4)
    movups %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufpd_2
fs_shufpd_2:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups 16(%rsp), %xmm0
    movapd %xmm3, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm3
    shufpd $2, %xmm3, %xmm3
    shufpd $2, %xmm10, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_shufpd_3
fl_shufpd_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm1, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufpd $0x3, %xmm3, %xmm1
    shufpd $0x3, -144(%r11), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, 27(%rsp,%r10)
    movups %xmm10, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_shufpd_3
fs_shufpd_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm1, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm1
    shufpd $0x3, %xmm1, %xmm1
    shufpd $0x3, %xmm10, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_0
fl_cmpsd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups -24(%rsp,%r10,8), %xmm10
    movapd %xmm11, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x0, %xmm10, %xmm11
    cmpsd $0x0, -164(%r11,%r10,4), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, 27(%rsp,%r10)
    movups %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_0
fs_cmpsd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups -24(%rsp,%r10,8), %xmm10
    movapd %xmm11, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm11
    cmpsd $0x0, %xmm11, %xmm11
    cmpsd $0x0, %xmm0, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_1
fl_cmpsd_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm5
    movups -164(%r11,%r10,4), %xmm13
    movapd %xmm5, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x1, %xmm13, %xmm5
    cmpsd $0x1, 11(%rsp,%r10), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -148(%r11,%r10,4)
    movups %xmm6, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_1
fs_cmpsd_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm5
    movups -164(%r11,%r10,4), %xmm13
    movapd %xmm5, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm5
    cmpsd $0x1, %xmm5, %xmm5
    cmpsd $0x1, %xmm6, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_2
fl_cmpsd_2:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm5
    movups -164(%r11,%r10,4), %xmm13
    movapd %xmm5, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x2, %xmm13, %xmm5
    cmpsd $0x2, -24(%rsp,%r10,8), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -128(%r11)
    movups %xmm11, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_2
fs_cmpsd_2:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm5
    movups -164(%r11,%r10,4), %xmm13
    movapd %xmm5, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm5
    cmpsd $0x2, %xmm5, %xmm5
    cmpsd $0x2, %xmm11, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_3
fl_cmpsd_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm14
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm14, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x3, %xmm3, %xmm14
    cmpsd $0x3, -24(%rsp,%r10,8), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -128(%r11)
    movups %xmm7, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_3
fs_cmpsd_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm14
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm14, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm14
    cmpsd $0x3, %xmm14, %xmm14
    cmpsd $0x3, %xmm7, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_4
fl_cmpsd_4:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups 16(%rsp), %xmm0
    movapd %xmm15, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x4, %xmm0, %xmm15
    cmpsd $0x4, 11(%rsp,%r10), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, 32(%rsp)
    movups %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_4
fs_cmpsd_4:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups 16(%rsp), %xmm0
    movapd %xmm15, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm15
    cmpsd $0x4, %xmm15, %xmm15
    cmpsd $0x4, %xmm2, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_5
fl_cmpsd_5:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm7
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm7, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x5, %xmm9, %xmm7
    cmpsd $0x5, 16(%rsp), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, 27(%rsp,%r10)
    movups %xmm13, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_5
fs_cmpsd_5:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm7
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm7, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm7
    cmpsd $0x5, %xmm7, %xmm7
    cmpsd $0x5, %xmm13, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm7, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_6
fl_cmpsd_6:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm11
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm11, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x6, %xmm0, %xmm11
    cmpsd $0x6, 16(%rsp), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -8(%rsp,%r10,8)
    movups %xmm1, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_6
fs_cmpsd_6:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm11
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm11, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm11
    cmpsd $0x6, %xmm11, %xmm11
    cmpsd $0x6, %xmm1, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpsd_7
fl_cmpsd_7:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -144(%r11), %xmm7
    movapd %xmm3, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0x7, %xmm7, %xmm3
    cmpsd $0x7, 16(%rsp), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -128(%r11)
    movups %xmm1, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpsd_7
fs_cmpsd_7:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -144(%r11), %xmm7
    movapd %xmm3, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm3
    cmpsd $0x7, %xmm3, %xmm3
    cmpsd $0x7, %xmm1, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpps_1
fl_cmpps_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -144(%r11), %xmm15
    movapd %xmm3, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpps $1, %xmm15, %xmm3
    cmpps $1, -164(%r11,%r10,4), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -148(%r11,%r10,4)
    movups %xmm4, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpps_1
fs_cmpps_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -144(%r11), %xmm15
    movapd %xmm3, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm3
    cmpps $1, %xmm3, %xmm3
    cmpps $1, %xmm4, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cmpps_6
fl_cmpps_6:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups 16(%rsp), %xmm7
    movapd %xmm6, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpps $0x6, %xmm7, %xmm6
    cmpps $0x6, 16(%rsp), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 32(%rsp)
    movups %xmm2, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cmpps_6
fs_cmpps_6:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups 16(%rsp), %xmm7
    movapd %xmm6, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm6
    cmpps $0x6, %xmm6, %xmm6
    cmpps $0x6, %xmm2, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddb
fl_paddb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm0
    movups -24(%rsp,%r10,8), %xmm13
    movapd %xmm0, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddb %xmm13, %xmm0
    paddb 16(%rsp), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, 32(%rsp)
    movups %xmm1, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddb
fs_paddb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm0
    movups -24(%rsp,%r10,8), %xmm13
    movapd %xmm0, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm0
    paddb %xmm0, %xmm0
    paddb %xmm1, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddw
fl_paddw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups 16(%rsp), %xmm3
    movapd %xmm12, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddw %xmm3, %xmm12
    paddw 11(%rsp,%r10), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -8(%rsp,%r10,8)
    movups %xmm13, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddw
fs_paddw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups 16(%rsp), %xmm3
    movapd %xmm12, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm12
    paddw %xmm12, %xmm12
    paddw %xmm13, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddd
fl_paddd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm14
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm14, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddd %xmm12, %xmm14
    paddd 11(%rsp,%r10), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, 27(%rsp,%r10)
    movups %xmm1, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddd
fs_paddd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm14
    movups -164(%r11,%r10,4), %xmm12
    movapd %xmm14, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm14
    paddd %xmm14, %xmm14
    paddd %xmm1, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddq
fl_paddq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm3
    movups -24(%rsp,%r10,8), %xmm8
    movapd %xmm3, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddq %xmm8, %xmm3
    paddq 16(%rsp), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -8(%rsp,%r10,8)
    movups %xmm0, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddq
fs_paddq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm3
    movups -24(%rsp,%r10,8), %xmm8
    movapd %xmm3, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm3
    paddq %xmm3, %xmm3
    paddq %xmm0, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubb
fl_psubb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm6, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubb %xmm7, %xmm6
    psubb -24(%rsp,%r10,8), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 27(%rsp,%r10)
    movups %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubb
fs_psubb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm6, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm6
    psubb %xmm6, %xmm6
    psubb %xmm12, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubw
fl_psubw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm6, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubw %xmm3, %xmm6
    psubw -144(%r11), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 27(%rsp,%r10)
    movups %xmm5, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubw
fs_psubw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm6, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm6
    psubw %xmm6, %xmm6
    psubw %xmm5, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubd
fl_psubd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm2
    movups -144(%r11), %xmm4
    movapd %xmm2, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubd %xmm4, %xmm2
    psubd -144(%r11), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, -128(%r11)
    movups %xmm3, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubd
fs_psubd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm2
    movups -144(%r11), %xmm4
    movapd %xmm2, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm2
    psubd %xmm2, %xmm2
    psubd %xmm3, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubq
fl_psubq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm14
    movups 11(%rsp,%r10), %xmm15
    movapd %xmm14, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubq %xmm15, %xmm14
    psubq -24(%rsp,%r10,8), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -128(%r11)
    movups %xmm11, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubq
fs_psubq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm14
    movups 11(%rsp,%r10), %xmm15
    movapd %xmm14, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm14
    psubq %xmm14, %xmm14
    psubq %xmm11, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddsb
fl_paddsb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups 11(%rsp,%r10), %xmm7
    movapd %xmm13, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddsb %xmm7, %xmm13
    paddsb -164(%r11,%r10,4), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, 32(%rsp)
    movups %xmm12, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddsb
fs_paddsb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups 11(%rsp,%r10), %xmm7
    movapd %xmm13, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm13
    paddsb %xmm13, %xmm13
    paddsb %xmm12, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddsw
fl_paddsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm0
    movups -144(%r11), %xmm2
    movapd %xmm0, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddsw %xmm2, %xmm0
    paddsw -24(%rsp,%r10,8), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -148(%r11,%r10,4)
    movups %xmm1, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddsw
fs_paddsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm0
    movups -144(%r11), %xmm2
    movapd %xmm0, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm0
    paddsw %xmm0, %xmm0
    paddsw %xmm1, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddusb
fl_paddusb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -144(%r11), %xmm10
    movapd %xmm1, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddusb %xmm10, %xmm1
    paddusb -144(%r11), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm7, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddusb
fs_paddusb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -144(%r11), %xmm10
    movapd %xmm1, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm1
    paddusb %xmm1, %xmm1
    paddusb %xmm7, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_paddusw
fl_paddusw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -144(%r11), %xmm0
    movapd %xmm13, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    paddusw %xmm0, %xmm13
    paddusw -24(%rsp,%r10,8), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -128(%r11)
    movups %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_paddusw
fs_paddusw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -144(%r11), %xmm0
    movapd %xmm13, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm13
    paddusw %xmm13, %xmm13
    paddusw %xmm5, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubsb
fl_psubsb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm14
    movups 16(%rsp), %xmm4
    movapd %xmm14, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubsb %xmm4, %xmm14
    psubsb -144(%r11), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -128(%r11)
    movups %xmm6, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubsb
fs_psubsb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm14
    movups 16(%rsp), %xmm4
    movapd %xmm14, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm14
    psubsb %xmm14, %xmm14
    psubsb %xmm6, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubsw
fl_psubsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm9
    movups -144(%r11), %xmm6
    movapd %xmm9, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubsw %xmm6, %xmm9
    psubsw 11(%rsp,%r10), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, -8(%rsp,%r10,8)
    movups %xmm12, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubsw
fs_psubsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm9
    movups -144(%r11), %xmm6
    movapd %xmm9, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm9
    psubsw %xmm9, %xmm9
    psubsw %xmm12, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm9, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubusb
fl_psubusb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups -24(%rsp,%r10,8), %xmm8
    movapd %xmm15, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubusb %xmm8, %xmm15
    psubusb -24(%rsp,%r10,8), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -8(%rsp,%r10,8)
    movups %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubusb
fs_psubusb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups -24(%rsp,%r10,8), %xmm8
    movapd %xmm15, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm15
    psubusb %xmm15, %xmm15
    psubusb %xmm14, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psubusw
fl_psubusw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm14
    movups -144(%r11), %xmm5
    movapd %xmm14, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psubusw %xmm5, %xmm14
    psubusw -164(%r11,%r10,4), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, 32(%rsp)
    movups %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psubusw
fs_psubusw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm14
    movups -144(%r11), %xmm5
    movapd %xmm14, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm14
    psubusw %xmm14, %xmm14
    psubusw %xmm15, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pcmpeqb
fl_pcmpeqb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm4
    movups -164(%r11,%r10,4), %xmm10
    movapd %xmm4, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pcmpeqb %xmm10, %xmm4
    pcmpeqb 16(%rsp), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, -128(%r11)
    movups %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pcmpeqb
fs_pcmpeqb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm4
    movups -164(%r11,%r10,4), %xmm10
    movapd %xmm4, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm4
    pcmpeqb %xmm4, %xmm4
    pcmpeqb %xmm8, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pcmpeqw
fl_pcmpeqw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm0, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pcmpeqw %xmm3, %xmm0
    pcmpeqw -24(%rsp,%r10,8), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -148(%r11,%r10,4)
    movups %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pcmpeqw
fs_pcmpeqw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm0, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm0
    pcmpeqw %xmm0, %xmm0
    pcmpeqw %xmm12, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pcmpeqd
fl_pcmpeqd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm15
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm15, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pcmpeqd %xmm2, %xmm15
    pcmpeqd 11(%rsp,%r10), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -8(%rsp,%r10,8)
    movups %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pcmpeqd
fs_pcmpeqd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm15
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm15, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm15
    pcmpeqd %xmm15, %xmm15
    pcmpeqd %xmm3, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pcmpgtb
fl_pcmpgtb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -144(%r11), %xmm7
    movapd %xmm3, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pcmpgtb %xmm7, %xmm3
    pcmpgtb 11(%rsp,%r10), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 27(%rsp,%r10)
    movups %xmm4, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pcmpgtb
fs_pcmpgtb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -144(%r11), %xmm7
    movapd %xmm3, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm3
    pcmpgtb %xmm3, %xmm3
    pcmpgtb %xmm4, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pcmpgtw
fl_pcmpgtw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm10
    movups 16(%rsp), %xmm0
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pcmpgtw %xmm0, %xmm10
    pcmpgtw -144(%r11), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -148(%r11,%r10,4)
    movups %xmm14, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pcmpgtw
fs_pcmpgtw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm10
    movups 16(%rsp), %xmm0
    movapd %xmm10, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm10
    pcmpgtw %xmm10, %xmm10
    pcmpgtw %xmm14, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pcmpgtd
fl_pcmpgtd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups -164(%r11,%r10,4), %xmm11
    movapd %xmm4, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pcmpgtd %xmm11, %xmm4
    pcmpgtd -24(%rsp,%r10,8), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, -148(%r11,%r10,4)
    movups %xmm12, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pcmpgtd
fs_pcmpgtd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups -164(%r11,%r10,4), %xmm11
    movapd %xmm4, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm11, %xmm4
    pcmpgtd %xmm4, %xmm4
    pcmpgtd %xmm12, %xmm11
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm11, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pavgb
fl_pavgb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm8
    movups 16(%rsp), %xmm0
    movapd %xmm8, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pavgb %xmm0, %xmm8
    pavgb 11(%rsp,%r10), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, 32(%rsp)
    movups %xmm2, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pavgb
fs_pavgb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm8
    movups 16(%rsp), %xmm0
    movapd %xmm8, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm8
    pavgb %xmm8, %xmm8
    pavgb %xmm2, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm8, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pavgw
fl_pavgw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm14
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm14, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pavgw %xmm8, %xmm14
    pavgw 11(%rsp,%r10), %xmm10
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -8(%rsp,%r10,8)
    movups %xmm10, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pavgw
fs_pavgw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm14
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm14, %xmm10
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm14
    pavgw %xmm14, %xmm14
    pavgw %xmm10, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psllw
fl_psllw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm5
    movups -144(%r11), %xmm4
    movapd %xmm5, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psllw %xmm4, %xmm5
    psllw -164(%r11,%r10,4), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, 32(%rsp)
    movups %xmm2, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psllw
fs_psllw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm5
    movups -144(%r11), %xmm4
    movapd %xmm5, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm5
    psllw %xmm5, %xmm5
    psllw %xmm2, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pslld
fl_pslld:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm11, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pslld %xmm7, %xmm11
    pslld 11(%rsp,%r10), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -8(%rsp,%r10,8)
    movups %xmm14, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pslld
fs_pslld:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm11, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm11
    pslld %xmm11, %xmm11
    pslld %xmm14, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psllq
fl_psllq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm4
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm4, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psllq %xmm9, %xmm4
    psllq 16(%rsp), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, 27(%rsp,%r10)
    movups %xmm5, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psllq
fs_psllq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm4
    movups -164(%r11,%r10,4), %xmm9
    movapd %xmm4, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm4
    psllq %xmm4, %xmm4
    psllq %xmm5, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psrlw
fl_psrlw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm7
    movups -164(%r11,%r10,4), %xmm13
    movapd %xmm7, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psrlw %xmm13, %xmm7
    psrlw -24(%rsp,%r10,8), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, 32(%rsp)
    movups %xmm15, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psrlw
fs_psrlw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm7
    movups -164(%r11,%r10,4), %xmm13
    movapd %xmm7, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm7
    psrlw %xmm7, %xmm7
    psrlw %xmm15, %xmm13
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm7, 32(%rsp)
    movaps %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psrld
fl_psrld:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm3, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psrld %xmm7, %xmm3
    psrld 16(%rsp), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 27(%rsp,%r10)
    movups %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psrld
fs_psrld:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm3
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm3, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm3
    psrld %xmm3, %xmm3
    psrld %xmm2, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psrlq
fl_psrlq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm11, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psrlq %xmm0, %xmm11
    psrlq -144(%r11), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -8(%rsp,%r10,8)
    movups %xmm8, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psrlq
fs_psrlq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm11
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm11, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm11
    psrlq %xmm11, %xmm11
    psrlq %xmm8, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psraw
fl_psraw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm5
    movups -24(%rsp,%r10,8), %xmm10
    movapd %xmm5, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psraw %xmm10, %xmm5
    psraw 16(%rsp), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -8(%rsp,%r10,8)
    movups %xmm6, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psraw
fs_psraw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm5
    movups -24(%rsp,%r10,8), %xmm10
    movapd %xmm5, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm5
    psraw %xmm5, %xmm5
    psraw %xmm6, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psrad
fl_psrad:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups 11(%rsp,%r10), %xmm5
    movapd %xmm1, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psrad %xmm5, %xmm1
    psrad -164(%r11,%r10,4), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -8(%rsp,%r10,8)
    movups %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psrad
fs_psrad:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm1
    movups 11(%rsp,%r10), %xmm5
    movapd %xmm1, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm1
    psrad %xmm1, %xmm1
    psrad %xmm14, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pmullw
fl_pmullw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups 16(%rsp), %xmm6
    movapd %xmm4, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pmullw %xmm6, %xmm4
    pmullw 11(%rsp,%r10), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, -128(%r11)
    movups %xmm15, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pmullw
fs_pmullw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm4
    movups 16(%rsp), %xmm6
    movapd %xmm4, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm4
    pmullw %xmm4, %xmm4
    pmullw %xmm15, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pminub
fl_pminub:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm2
    movups 16(%rsp), %xmm11
    movapd %xmm2, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pminub %xmm11, %xmm2
    pminub 16(%rsp), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm2, -8(%rsp,%r10,8)
    movups %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pminub
fs_pminub:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm2
    movups 16(%rsp), %xmm11
    movapd %xmm2, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm11, %xmm2
    pminub %xmm2, %xmm2
    pminub %xmm8, %xmm11
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm11, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pmaxub
fl_pmaxub:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -24(%rsp,%r10,8), %xmm4
    movapd %xmm13, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pmaxub %xmm4, %xmm13
    pmaxub -24(%rsp,%r10,8), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -148(%r11,%r10,4)
    movups %xmm7, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pmaxub
fs_pmaxub:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -24(%rsp,%r10,8), %xmm4
    movapd %xmm13, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm13
    pmaxub %xmm13, %xmm13
    pmaxub %xmm7, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pminsw
fl_pminsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm1
    movups -144(%r11), %xmm2
    movapd %xmm1, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pminsw %xmm2, %xmm1
    pminsw -144(%r11), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -128(%r11)
    movups %xmm3, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pminsw
fs_pminsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm1
    movups -144(%r11), %xmm2
    movapd %xmm1, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm1
    pminsw %xmm1, %xmm1
    pminsw %xmm3, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pmaxsw
fl_pmaxsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm14
    movups -144(%r11), %xmm10
    movapd %xmm14, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pmaxsw %xmm10, %xmm14
    pmaxsw 11(%rsp,%r10), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, 32(%rsp)
    movups %xmm6, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pmaxsw
fs_pmaxsw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm14
    movups -144(%r11), %xmm10
    movapd %xmm14, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm14
    pmaxsw %xmm14, %xmm14
    pmaxsw %xmm6, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pmulhw
fl_pmulhw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups -144(%r11), %xmm4
    movapd %xmm5, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pmulhw %xmm4, %xmm5
    pmulhw 16(%rsp), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -148(%r11,%r10,4)
    movups %xmm3, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pmulhw
fs_pmulhw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups -144(%r11), %xmm4
    movapd %xmm5, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm5
    pmulhw %xmm5, %xmm5
    pmulhw %xmm3, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pmulhuw
fl_pmulhuw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups 11(%rsp,%r10), %xmm15
    movapd %xmm6, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pmulhuw %xmm15, %xmm6
    pmulhuw 11(%rsp,%r10), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, -128(%r11)
    movups %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pmulhuw
fs_pmulhuw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups 11(%rsp,%r10), %xmm15
    movapd %xmm6, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm6
    pmulhuw %xmm6, %xmm6
    pmulhuw %xmm12, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pmuludq
fl_pmuludq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm8
    movups -144(%r11), %xmm1
    movapd %xmm8, %xmm2
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pmuludq %xmm1, %xmm8
    pmuludq -24(%rsp,%r10,8), %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, -128(%r11)
    movups %xmm2, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pmuludq
fs_pmuludq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm8
    movups -144(%r11), %xmm1
    movapd %xmm8, %xmm2
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm8
    pmuludq %xmm8, %xmm8
    pmuludq %xmm2, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm8, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pmaddwd
fl_pmaddwd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm11
    movups -144(%r11), %xmm14
    movapd %xmm11, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pmaddwd %xmm14, %xmm11
    pmaddwd 16(%rsp), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -8(%rsp,%r10,8)
    movups %xmm9, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pmaddwd
fs_pmaddwd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm11
    movups -144(%r11), %xmm14
    movapd %xmm11, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm14, %xmm11
    pmaddwd %xmm11, %xmm11
    pmaddwd %xmm9, %xmm14
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm14, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_psadbw
fl_psadbw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm15
    movups -164(%r11,%r10,4), %xmm3
    movapd %xmm15, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    psadbw %xmm3, %xmm15
    psadbw 11(%rsp,%r10), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, 32(%rsp)
    movups %xmm1, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_psadbw
fs_psadbw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm15
    movups -164(%r11,%r10,4), %xmm3
    movapd %xmm15, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm15
    psadbw %xmm15, %xmm15
    psadbw %xmm1, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpcklbw
fl_punpcklbw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm15
    movups -164(%r11,%r10,4), %xmm0
    movapd %xmm15, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpcklbw %xmm0, %xmm15
    punpcklbw 11(%rsp,%r10), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -148(%r11,%r10,4)
    movups %xmm11, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpcklbw
fs_punpcklbw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm15
    movups -164(%r11,%r10,4), %xmm0
    movapd %xmm15, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm15
    punpcklbw %xmm15, %xmm15
    punpcklbw %xmm11, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm15, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpcklwd
fl_punpcklwd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm14
    movups 11(%rsp,%r10), %xmm8
    movapd %xmm14, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpcklwd %xmm8, %xmm14
    punpcklwd -144(%r11), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -148(%r11,%r10,4)
    movups %xmm15, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpcklwd
fs_punpcklwd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm14
    movups 11(%rsp,%r10), %xmm8
    movapd %xmm14, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm14
    punpcklwd %xmm14, %xmm14
    punpcklwd %xmm15, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpckhbw
fl_punpckhbw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpckhbw %xmm3, %xmm12
    punpckhbw -144(%r11), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -8(%rsp,%r10,8)
    movups %xmm15, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpckhbw
fs_punpckhbw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm12
    punpckhbw %xmm12, %xmm12
    punpckhbw %xmm15, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm12, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_punpckhwd
fl_punpckhwd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm10
    movups -144(%r11), %xmm4
    movapd %xmm10, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    punpckhwd %xmm4, %xmm10
    punpckhwd 16(%rsp), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -148(%r11,%r10,4)
    movups %xmm13, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_punpckhwd
fs_punpckhwd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm10
    movups -144(%r11), %xmm4
    movapd %xmm10, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm10
    punpckhwd %xmm10, %xmm10
    punpckhwd %xmm13, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_packsswb
fl_packsswb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm13
    movups 16(%rsp), %xmm9
    movapd %xmm13, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    packsswb %xmm9, %xmm13
    packsswb -164(%r11,%r10,4), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, 32(%rsp)
    movups %xmm15, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_packsswb
fs_packsswb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm13
    movups 16(%rsp), %xmm9
    movapd %xmm13, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm13
    packsswb %xmm13, %xmm13
    packsswb %xmm15, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_packssdw
fl_packssdw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm3
    movups -24(%rsp,%r10,8), %xmm12
    movapd %xmm3, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    packssdw %xmm12, %xmm3
    packssdw -164(%r11,%r10,4), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -8(%rsp,%r10,8)
    movups %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_packssdw
fs_packssdw:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm3
    movups -24(%rsp,%r10,8), %xmm12
    movapd %xmm3, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm3
    packssdw %xmm3, %xmm3
    packssdw %xmm6, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_packuswb
fl_packuswb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm14
    movups -24(%rsp,%r10,8), %xmm8
    movapd %xmm14, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    packuswb %xmm8, %xmm14
    packuswb -144(%r11), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -148(%r11,%r10,4)
    movups %xmm9, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_packuswb
fs_packuswb:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm14
    movups -24(%rsp,%r10,8), %xmm8
    movapd %xmm14, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm14
    packuswb %xmm14, %xmm14
    packuswb %xmm9, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtdq2ps
fl_cvtdq2ps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups -164(%r11,%r10,4), %xmm5
    movapd %xmm6, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtdq2ps %xmm5, %xmm6
    cvtdq2ps -24(%rsp,%r10,8), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, -8(%rsp,%r10,8)
    movups %xmm7, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtdq2ps
fs_cvtdq2ps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm6
    movups -164(%r11,%r10,4), %xmm5
    movapd %xmm6, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm6
    cvtdq2ps %xmm6, %xmm6
    cvtdq2ps %xmm7, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm5, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtdq2pd
fl_cvtdq2pd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -24(%rsp,%r10,8), %xmm15
    movapd %xmm11, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtdq2pd %xmm15, %xmm11
    cvtdq2pd -24(%rsp,%r10,8), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, -8(%rsp,%r10,8)
    movups %xmm9, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtdq2pd
fs_cvtdq2pd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -24(%rsp,%r10,8), %xmm15
    movapd %xmm11, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm11
    cvtdq2pd %xmm11, %xmm11
    cvtdq2pd %xmm9, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvttps2dq
fl_cvttps2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm5
    movups -144(%r11), %xmm1
    movapd %xmm5, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvttps2dq %xmm1, %xmm5
    cvttps2dq -24(%rsp,%r10,8), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -128(%r11)
    movups %xmm9, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvttps2dq
fs_cvttps2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm5
    movups -144(%r11), %xmm1
    movapd %xmm5, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm5
    cvttps2dq %xmm5, %xmm5
    cvttps2dq %xmm9, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtps2dq
fl_cvtps2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm13
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm13, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtps2dq %xmm4, %xmm13
    cvtps2dq -24(%rsp,%r10,8), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -148(%r11,%r10,4)
    movups %xmm7, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtps2dq
fs_cvtps2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm13
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm13, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm13
    cvtps2dq %xmm13, %xmm13
    cvtps2dq %xmm7, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvttpd2dq
fl_cvttpd2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm14
    movups 11(%rsp,%r10), %xmm9
    movapd %xmm14, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvttpd2dq %xmm9, %xmm14
    cvttpd2dq 11(%rsp,%r10), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, -148(%r11,%r10,4)
    movups %xmm0, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvttpd2dq
fs_cvttpd2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm14
    movups 11(%rsp,%r10), %xmm9
    movapd %xmm14, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm14
    cvttpd2dq %xmm14, %xmm14
    cvttpd2dq %xmm0, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm14, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtpd2dq
fl_cvtpd2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm9
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm9, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtpd2dq %xmm0, %xmm9
    cvtpd2dq -144(%r11), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, 32(%rsp)
    movups %xmm3, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtpd2dq
fs_cvtpd2dq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm9
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm9, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm9
    cvtpd2dq %xmm9, %xmm9
    cvtpd2dq %xmm3, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm9, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtps2pd
fl_cvtps2pd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm6
    movups 16(%rsp), %xmm0
    movapd %xmm6, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtps2pd %xmm0, %xmm6
    cvtps2pd 11(%rsp,%r10), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 27(%rsp,%r10)
    movups %xmm8, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtps2pd
fs_cvtps2pd:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm6
    movups 16(%rsp), %xmm0
    movapd %xmm6, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm6
    cvtps2pd %xmm6, %xmm6
    cvtps2pd %xmm8, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_cvtpd2ps
fl_cvtpd2ps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -164(%r11,%r10,4), %xmm0
    movapd %xmm11, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cvtpd2ps %xmm0, %xmm11
    cvtpd2ps -24(%rsp,%r10,8), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, 27(%rsp,%r10)
    movups %xmm4, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_cvtpd2ps
fs_cvtpd2ps:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm11
    movups -164(%r11,%r10,4), %xmm0
    movapd %xmm11, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm11
    cvtpd2ps %xmm11, %xmm11
    cvtpd2ps %xmm4, %xmm0
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm11, 32(%rsp)
    movaps %xmm0, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshuflw_0
fl_pshuflw_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -24(%rsp,%r10,8), %xmm9
    movapd %xmm3, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshuflw $0x0, %xmm9, %xmm3
    pshuflw $0x0, -144(%r11), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 32(%rsp)
    movups %xmm7, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshuflw_0
fs_pshuflw_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm3
    movups -24(%rsp,%r10,8), %xmm9
    movapd %xmm3, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm9, %xmm3
    pshuflw $0x0, %xmm3, %xmm3
    pshuflw $0x0, %xmm7, %xmm9
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshuflw_27
fl_pshuflw_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm0
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm0, %xmm1
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshuflw $27, %xmm2, %xmm0
    pshuflw $27, 11(%rsp,%r10), %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -8(%rsp,%r10,8)
    movups %xmm1, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshuflw_27
fs_pshuflw_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm0
    movups -24(%rsp,%r10,8), %xmm2
    movapd %xmm0, %xmm1
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm0
    pshuflw $27, %xmm0, %xmm0
    pshuflw $27, %xmm1, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm2, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshuflw_78
fl_pshuflw_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm0
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm0, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshuflw $78, %xmm8, %xmm0
    pshuflw $78, 11(%rsp,%r10), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -8(%rsp,%r10,8)
    movups %xmm11, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshuflw_78
fs_pshuflw_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm0
    movups -164(%r11,%r10,4), %xmm8
    movapd %xmm0, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm8, %xmm0
    pshuflw $78, %xmm0, %xmm0
    pshuflw $78, %xmm11, %xmm8
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshuflw_229
fl_pshuflw_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -164(%r11,%r10,4), %xmm15
    movapd %xmm10, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshuflw $0xe5, %xmm15, %xmm10
    pshuflw $0xe5, 11(%rsp,%r10), %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -128(%r11)
    movups %xmm9, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshuflw_229
fs_pshuflw_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -164(%r11,%r10,4), %xmm15
    movapd %xmm10, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm15, %xmm10
    pshuflw $0xe5, %xmm10, %xmm10
    pshuflw $0xe5, %xmm9, %xmm15
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshuflw_216
fl_pshuflw_216:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm9
    movups 16(%rsp), %xmm4
    movapd %xmm9, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshuflw $216, %xmm4, %xmm9
    pshuflw $216, -144(%r11), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, -148(%r11,%r10,4)
    movups %xmm8, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshuflw_216
fs_pshuflw_216:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm9
    movups 16(%rsp), %xmm4
    movapd %xmm9, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm9
    pshuflw $216, %xmm9, %xmm9
    pshuflw $216, %xmm8, %xmm4
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm9, 32(%rsp)
    movaps %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufhw_0
fl_pshufhw_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups 16(%rsp), %xmm12
    movapd %xmm0, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufhw $0x0, %xmm12, %xmm0
    pshufhw $0x0, 11(%rsp,%r10), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -128(%r11)
    movups %xmm5, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufhw_0
fs_pshufhw_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm0
    movups 16(%rsp), %xmm12
    movapd %xmm0, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm0
    pshufhw $0x0, %xmm0, %xmm0
    pshufhw $0x0, %xmm5, %xmm12
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm0, 32(%rsp)
    movaps %xmm12, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufhw_27
fl_pshufhw_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm4
    movups 11(%rsp,%r10), %xmm6
    movapd %xmm4, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufhw $0x1b, %xmm6, %xmm4
    pshufhw $0x1b, -164(%r11,%r10,4), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm4, -8(%rsp,%r10,8)
    movups %xmm3, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufhw_27
fs_pshufhw_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm4
    movups 11(%rsp,%r10), %xmm6
    movapd %xmm4, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm6, %xmm4
    pshufhw $0x1b, %xmm4, %xmm4
    pshufhw $0x1b, %xmm3, %xmm6
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm4, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufhw_78
fl_pshufhw_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups 16(%rsp), %xmm10
    movapd %xmm3, %xmm11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufhw $0x4e, %xmm10, %xmm3
    pshufhw $0x4e, 11(%rsp,%r10), %xmm11
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, -8(%rsp,%r10,8)
    movups %xmm11, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufhw_78
fs_pshufhw_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm3
    movups 16(%rsp), %xmm10
    movapd %xmm3, %xmm11
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm3
    pshufhw $0x4e, %xmm3, %xmm3
    pshufhw $0x4e, %xmm11, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufhw_229
fl_pshufhw_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm10, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufhw $229, %xmm7, %xmm10
    pshufhw $229, 11(%rsp,%r10), %xmm6
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -148(%r11,%r10,4)
    movups %xmm6, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufhw_229
fs_pshufhw_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -24(%rsp,%r10,8), %xmm7
    movapd %xmm10, %xmm6
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm10
    pshufhw $229, %xmm10, %xmm10
    pshufhw $229, %xmm6, %xmm7
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
    movaps %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fl_pshufhw_216
fl_pshufhw_216:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups 16(%rsp), %xmm10
    movapd %xmm6, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufhw $0xd8, %xmm10, %xmm6
    pshufhw $0xd8, -164(%r11,%r10,4), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 32(%rsp)
    movups %xmm15, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fs_pshufhw_216
fs_pshufhw_216:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups 16(%rsp), %xmm10
    movapd %xmm6, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm6
    pshufhw $0xd8, %xmm6, %xmm6
    pshufhw $0xd8, %xmm15, %xmm10
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
    movaps %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psllw_all
psllw_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -160(%r11), %xmm7
    psllw $0, %xmm7
    movups -157(%r11), %xmm9
    psllw $3, %xmm9
    movups 1(%rsp,%r10), %xmm13
    psllw $15, %xmm13
    movups -173(%r11,%r10,4), %xmm1
    psllw $16, %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, 32(%rsp)
    paddq %xmm9, %xmm7
    paddq %xmm13, %xmm7
    paddq %xmm1, %xmm7
    movups %xmm7, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl pslld_all
pslld_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -179(%r11,%r10,4), %xmm9
    pslld $1, %xmm9
    movups -156(%r11), %xmm5
    pslld $31, %xmm5
    movups -155(%r11), %xmm7
    pslld $32, %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, 32(%rsp)
    paddq %xmm5, %xmm9
    paddq %xmm7, %xmm9
    movups %xmm9, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psllq_all
psllq_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -160(%r11), %xmm9
    psllq $9, %xmm9
    movups -180(%r11,%r10,4), %xmm5
    psllq $63, %xmm5
    movups -179(%r11,%r10,4), %xmm15
    psllq $64, %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, 32(%rsp)
    paddq %xmm5, %xmm9
    paddq %xmm15, %xmm9
    movups %xmm9, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psrlw_all
psrlw_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -180(%r11,%r10,4), %xmm11
    psrlw $0, %xmm11
    movups -157(%r11), %xmm5
    psrlw $3, %xmm5
    movups 1(%rsp,%r10), %xmm12
    psrlw $15, %xmm12
    movups 7(%rsp), %xmm9
    psrlw $16, %xmm9
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm11, 32(%rsp)
    paddq %xmm5, %xmm11
    paddq %xmm12, %xmm11
    paddq %xmm9, %xmm11
    movups %xmm11, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psrld_all
psrld_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -4(%rsp,%r10), %xmm9
    psrld $1, %xmm9
    movups -156(%r11), %xmm10
    psrld $31, %xmm10
    movups -155(%r11), %xmm3
    psrld $32, %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, 32(%rsp)
    paddq %xmm10, %xmm9
    paddq %xmm3, %xmm9
    movups %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psrlq_all
psrlq_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -5(%rsp,%r10), %xmm14
    psrlq $9, %xmm14
    movups -160(%r11), %xmm1
    psrlq $63, %xmm1
    movups -39(%rsp,%r10,8), %xmm8
    psrlq $64, %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, 32(%rsp)
    paddq %xmm1, %xmm14
    paddq %xmm8, %xmm14
    movups %xmm14, -112(%r11)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psraw_all
psraw_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -5(%rsp,%r10), %xmm1
    psraw $0, %xmm1
    movups 3(%rsp), %xmm5
    psraw $3, %xmm5
    movups -154(%r11), %xmm7
    psraw $15, %xmm7
    movups 2(%rsp,%r10), %xmm3
    psraw $16, %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, 32(%rsp)
    paddq %xmm5, %xmm1
    paddq %xmm7, %xmm1
    paddq %xmm3, %xmm1
    movups %xmm1, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psrad_all
psrad_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -39(%rsp,%r10,8), %xmm12
    psrad $1, %xmm12
    movups -36(%rsp,%r10,8), %xmm3
    psrad $31, %xmm3
    movups -37(%rsp,%r10,8), %xmm2
    psrad $255, %xmm2
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, 32(%rsp)
    paddq %xmm3, %xmm12
    paddq %xmm2, %xmm12
    movups %xmm12, 8(%rsp,%r10,8)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl pslldq_all
pslldq_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -160(%r11), %xmm1
    pslldq $0, %xmm1
    movups -159(%r11), %xmm11
    pslldq $1, %xmm11
    movups -32(%rsp,%r10,8), %xmm5
    pslldq $8, %xmm5
    movups 1(%rsp,%r10), %xmm14
    pslldq $15, %xmm14
    movups -153(%r11), %xmm15
    pslldq $16, %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, 32(%rsp)
    paddq %xmm11, %xmm1
    paddq %xmm5, %xmm1
    paddq %xmm14, %xmm1
    paddq %xmm15, %xmm1
    movups %xmm1, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl psrldq_all
psrldq_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    movups -160(%r11), %xmm5
    psrldq $0, %xmm5
    movups -39(%rsp,%r10,8), %xmm3
    psrldq $1, %xmm3
    movups -172(%r11,%r10,4), %xmm7
    psrldq $8, %xmm7
    movups -154(%r11), %xmm11
    psrldq $15, %xmm11
    movups -153(%r11), %xmm14
    psrldq $16, %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, 32(%rsp)
    paddq %xmm3, %xmm5
    paddq %xmm7, %xmm5
    paddq %xmm11, %xmm5
    paddq %xmm14, %xmm5
    movups %xmm5, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl pinsrw_0
pinsrw_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm12
    movaps %xmm12, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $0, %edx, %xmm12
    pinsrw $0, -153(%r11,%r10,4), %xmm9
    pextrw $7, %xmm12, %r8d
    pextrw $0, %xmm9, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, 32(%rsp)
    movups %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pinsrw_1
pinsrw_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm13
    movaps %xmm13, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $1, %edx, %xmm13
    pinsrw $1, -133(%r11), %xmm9
    pextrw $6, %xmm13, %r8d
    pextrw $1, %xmm9, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, 32(%rsp)
    movups %xmm9, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pinsrw_2
pinsrw_2:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm9
    movaps %xmm9, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $2, %edx, %xmm9
    pinsrw $2, -13(%rsp,%r10,8), %xmm7
    pextrw $5, %xmm9, %r8d
    pextrw $2, %xmm7, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, 32(%rsp)
    movups %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pinsrw_3
pinsrw_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm1
    movaps %xmm1, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $3, %edx, %xmm1
    pinsrw $3, -153(%r11,%r10,4), %xmm15
    pextrw $4, %xmm1, %r8d
    pextrw $3, %xmm15, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, 32(%rsp)
    movups %xmm15, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pinsrw_4
pinsrw_4:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm14
    movaps %xmm14, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $4, %edx, %xmm14
    pinsrw $4, 27(%rsp), %xmm7
    pextrw $3, %xmm14, %r8d
    pextrw $4, %xmm7, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm14, 32(%rsp)
    movups %xmm7, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pinsrw_5
pinsrw_5:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm5
    movaps %xmm5, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $5, %edx, %xmm5
    pinsrw $5, -153(%r11,%r10,4), %xmm4
    pextrw $2, %xmm5, %r8d
    pextrw $5, %xmm4, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, 32(%rsp)
    movups %xmm4, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pinsrw_6
pinsrw_6:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm13
    movaps %xmm13, %xmm10
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $6, %edx, %xmm13
    pinsrw $6, 22(%rsp,%r10), %xmm10
    pextrw $1, %xmm13, %r8d
    pextrw $6, %xmm10, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, 32(%rsp)
    movups %xmm10, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pinsrw_7
pinsrw_7:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm7
    movaps %xmm7, %xmm6
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pinsrw $7, %edx, %xmm7
    pinsrw $7, -153(%r11,%r10,4), %xmm6
    pextrw $0, %xmm7, %r8d
    pextrw $7, %xmm6, %ecx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm7, 32(%rsp)
    movups %xmm6, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    leaq (%rax,%r8,8), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl pmovmskb_all
pmovmskb_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm3
    movups 13(%rsp), %xmm11
    cmpq %rsi, %rdi
    pmovmskb %xmm3, %eax
    pmovmskb %xmm11, %r8d
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    shlq $16, %r8
    orq %r8, %rax
    xorq 64(%rsp), %rax
    addq $88, %rsp
    ret

.globl pconstants
pconstants:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq $0, 64(%rsp)
    movq $0, 72(%rsp)
    movups (%rsp), %xmm0
    movups 16(%rsp), %xmm1
    pand mask+16(%rip), %xmm0
    paddw words(%rip), %xmm0
    pmullw words(%rip), %xmm1
    psraw words+16(%rip), %xmm1
    pinsrw $2, words+6(%rip), %xmm1
    pxor %xmm1, %xmm0
    movups %xmm0, 32(%rsp)
    movups %xmm1, 48(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl ucomisd_set
ucomisd_set:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm5
    ucomisd %xmm5, %xmm15
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl ucomisd_mem
ucomisd_mem:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm5
    ucomisd 11(%rsp,%r10), %xmm15
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl ucomisd_jump
ucomisd_jump:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm5
    xorl %eax, %eax
    ucomisd %xmm5, %xmm15
    jp ucomisd_p
    orq $1, %rax
ucomisd_p:
    movq $256, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmovp %r8, %r9
    orq %r9, %rax
    ucomisd %xmm5, %xmm15
    jnp ucomisd_np
    orq $2, %rax
ucomisd_np:
    movq $512, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmovnp %r8, %r9
    orq %r9, %rax
    ucomisd %xmm5, %xmm15
    je ucomisd_e
    orq $4, %rax
ucomisd_e:
    movq $1024, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmove %r8, %r9
    orq %r9, %rax
    ucomisd %xmm5, %xmm15
    jne ucomisd_ne
    orq $8, %rax
ucomisd_ne:
    movq $2048, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmovne %r8, %r9
    orq %r9, %rax
    ucomisd %xmm5, %xmm15
    jb ucomisd_b
    orq $16, %rax
ucomisd_b:
    movq $4096, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmovb %r8, %r9
    orq %r9, %rax
    ucomisd %xmm5, %xmm15
    jae ucomisd_ae
    orq $32, %rax
ucomisd_ae:
    movq $8192, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmovae %r8, %r9
    orq %r9, %rax
    ucomisd %xmm5, %xmm15
    ja ucomisd_a
    orq $64, %rax
ucomisd_a:
    movq $16384, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmova %r8, %r9
    orq %r9, %rax
    ucomisd %xmm5, %xmm15
    jbe ucomisd_be
    orq $128, %rax
ucomisd_be:
    movq $32768, %r8
    movl $0, %r9d
    ucomisd %xmm15, %xmm5
    cmovbe %r8, %r9
    orq %r9, %rax
    addq $88, %rsp
    ret

.globl ucomisd_equal
ucomisd_equal:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm5
    ucomisd %xmm5, %xmm15
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    ucomisd %xmm5, %xmm15
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    ucomisd %xmm15, %xmm5
    sbbq $0, %rax
    addq $88, %rsp
    ret

.globl comisd_set
comisd_set:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm12
    comisd %xmm12, %xmm15
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl comisd_mem
comisd_mem:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm12
    comisd -144(%r11), %xmm15
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl comisd_jump
comisd_jump:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm12
    xorl %eax, %eax
    comisd %xmm12, %xmm15
    jp comisd_p
    orq $1, %rax
comisd_p:
    movq $256, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmovp %r8, %r9
    orq %r9, %rax
    comisd %xmm12, %xmm15
    jnp comisd_np
    orq $2, %rax
comisd_np:
    movq $512, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmovnp %r8, %r9
    orq %r9, %rax
    comisd %xmm12, %xmm15
    je comisd_e
    orq $4, %rax
comisd_e:
    movq $1024, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmove %r8, %r9
    orq %r9, %rax
    comisd %xmm12, %xmm15
    jne comisd_ne
    orq $8, %rax
comisd_ne:
    movq $2048, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmovne %r8, %r9
    orq %r9, %rax
    comisd %xmm12, %xmm15
    jb comisd_b
    orq $16, %rax
comisd_b:
    movq $4096, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmovb %r8, %r9
    orq %r9, %rax
    comisd %xmm12, %xmm15
    jae comisd_ae
    orq $32, %rax
comisd_ae:
    movq $8192, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmovae %r8, %r9
    orq %r9, %rax
    comisd %xmm12, %xmm15
    ja comisd_a
    orq $64, %rax
comisd_a:
    movq $16384, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmova %r8, %r9
    orq %r9, %rax
    comisd %xmm12, %xmm15
    jbe comisd_be
    orq $128, %rax
comisd_be:
    movq $32768, %r8
    movl $0, %r9d
    comisd %xmm15, %xmm12
    cmovbe %r8, %r9
    orq %r9, %rax
    addq $88, %rsp
    ret

.globl comisd_equal
comisd_equal:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm15
    movq %rdx, %xmm12
    comisd %xmm12, %xmm15
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    comisd %xmm12, %xmm15
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    comisd %xmm15, %xmm12
    sbbq $0, %rax
    addq $88, %rsp
    ret

.globl ucomiss_set
ucomiss_set:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rdx, %xmm11
    ucomiss %xmm11, %xmm3
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl ucomiss_mem
ucomiss_mem:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rdx, %xmm11
    ucomiss 11(%rsp,%r10), %xmm3
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl ucomiss_jump
ucomiss_jump:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rdx, %xmm11
    xorl %eax, %eax
    ucomiss %xmm11, %xmm3
    jp ucomiss_p
    orq $1, %rax
ucomiss_p:
    movq $256, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmovp %r8, %r9
    orq %r9, %rax
    ucomiss %xmm11, %xmm3
    jnp ucomiss_np
    orq $2, %rax
ucomiss_np:
    movq $512, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmovnp %r8, %r9
    orq %r9, %rax
    ucomiss %xmm11, %xmm3
    je ucomiss_e
    orq $4, %rax
ucomiss_e:
    movq $1024, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmove %r8, %r9
    orq %r9, %rax
    ucomiss %xmm11, %xmm3
    jne ucomiss_ne
    orq $8, %rax
ucomiss_ne:
    movq $2048, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmovne %r8, %r9
    orq %r9, %rax
    ucomiss %xmm11, %xmm3
    jb ucomiss_b
    orq $16, %rax
ucomiss_b:
    movq $4096, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmovb %r8, %r9
    orq %r9, %rax
    ucomiss %xmm11, %xmm3
    jae ucomiss_ae
    orq $32, %rax
ucomiss_ae:
    movq $8192, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmovae %r8, %r9
    orq %r9, %rax
    ucomiss %xmm11, %xmm3
    ja ucomiss_a
    orq $64, %rax
ucomiss_a:
    movq $16384, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmova %r8, %r9
    orq %r9, %rax
    ucomiss %xmm11, %xmm3
    jbe ucomiss_be
    orq $128, %rax
ucomiss_be:
    movq $32768, %r8
    movl $0, %r9d
    ucomiss %xmm3, %xmm11
    cmovbe %r8, %r9
    orq %r9, %rax
    addq $88, %rsp
    ret

.globl ucomiss_equal
ucomiss_equal:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rdx, %xmm11
    ucomiss %xmm11, %xmm3
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    ucomiss %xmm11, %xmm3
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    ucomiss %xmm3, %xmm11
    sbbq $0, %rax
    addq $88, %rsp
    ret

.globl comiss_set
comiss_set:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm10
    movq %rdx, %xmm13
    comiss %xmm13, %xmm10
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl comiss_mem
comiss_mem:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm10
    movq %rdx, %xmm13
    comiss -144(%r11), %xmm10
    setp 0(%rsp)
    setnp 1(%rsp)
    sete 2(%rsp)
    setne 3(%rsp)
    setb 4(%rsp)
    setae 5(%rsp)
    seta 6(%rsp)
    setbe 7(%rsp)
    movq (%rsp), %rax
    addq $88, %rsp
    ret

.globl comiss_jump
comiss_jump:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm10
    movq %rdx, %xmm13
    xorl %eax, %eax
    comiss %xmm13, %xmm10
    jp comiss_p
    orq $1, %rax
comiss_p:
    movq $256, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmovp %r8, %r9
    orq %r9, %rax
    comiss %xmm13, %xmm10
    jnp comiss_np
    orq $2, %rax
comiss_np:
    movq $512, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmovnp %r8, %r9
    orq %r9, %rax
    comiss %xmm13, %xmm10
    je comiss_e
    orq $4, %rax
comiss_e:
    movq $1024, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmove %r8, %r9
    orq %r9, %rax
    comiss %xmm13, %xmm10
    jne comiss_ne
    orq $8, %rax
comiss_ne:
    movq $2048, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmovne %r8, %r9
    orq %r9, %rax
    comiss %xmm13, %xmm10
    jb comiss_b
    orq $16, %rax
comiss_b:
    movq $4096, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmovb %r8, %r9
    orq %r9, %rax
    comiss %xmm13, %xmm10
    jae comiss_ae
    orq $32, %rax
comiss_ae:
    movq $8192, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmovae %r8, %r9
    orq %r9, %rax
    comiss %xmm13, %xmm10
    ja comiss_a
    orq $64, %rax
comiss_a:
    movq $16384, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmova %r8, %r9
    orq %r9, %rax
    comiss %xmm13, %xmm10
    jbe comiss_be
    orq $128, %rax
comiss_be:
    movq $32768, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm13
    cmovbe %r8, %r9
    orq %r9, %rax
    addq $88, %rsp
    ret

.globl comiss_equal
comiss_equal:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm10
    movq %rdx, %xmm13
    comiss %xmm13, %xmm10
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    comiss %xmm13, %xmm10
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    comiss %xmm10, %xmm13
    sbbq $0, %rax
    addq $88, %rsp
    ret

.globl cvtss2si_all
cvtss2si_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm10
    cmpq %rsi, %rdi
    cvtss2sil %xmm10, %eax
    cvtss2siq %xmm10, %r8
    cvtss2sil -24(%rsp,%r10,8), %r9d
    cvtss2siq -164(%r11,%r10,4), %rdx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    rolq $9, %rax
    xorq %r8, %rax
    rolq $9, %rax
    xorq %r9, %rax
    rolq $9, %rax
    xorq %rdx, %rax
    xorq 64(%rsp), %rax
    addq $88, %rsp
    ret

.globl cvttss2si_all
cvttss2si_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm10
    cmpq %rsi, %rdi
    cvttss2sil %xmm10, %eax
    cvttss2siq %xmm10, %r8
    cvttss2sil -144(%r11), %r9d
    cvttss2siq -24(%rsp,%r10,8), %rdx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    rolq $9, %rax
    xorq %r8, %rax
    rolq $9, %rax
    xorq %r9, %rax
    rolq $9, %rax
    xorq %rdx, %rax
    xorq 64(%rsp), %rax
    addq $88, %rsp
    ret

.globl cvtsi2ss_all
cvtsi2ss_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 8(%rsp), %xmm10
    movups 8(%rsp), %xmm1
    cmpq %rsi, %rdi
    cvtsi2ssl %edi, %xmm10
    movups %xmm10, 32(%rsp)
    cvtsi2ssq %rdi, %xmm1
    cvtsi2ssq %rsi, %xmm10
    movlps %xmm10, 48(%rsp)
    cvtsi2ssl 11(%rsp,%r10), %xmm10
    movlps %xmm10, 56(%rsp)
    cvtsi2ssq -156(%r11,%r10,4), %xmm10
    cvtsi2ss %edi, %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movq %xmm10, 72(%rsp)
    movq %xmm1, %r8
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    xorq %r8, %rax
    addq $88, %rsp
    ret

.globl cvtsd2si_all
cvtsd2si_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm4
    cmpq %rsi, %rdi
    cvtsd2sil %xmm4, %eax
    cvtsd2siq %xmm4, %r8
    cvtsd2sil 11(%rsp,%r10), %r9d
    cvtsd2siq -24(%rsp,%r10,8), %rdx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    rolq $9, %rax
    xorq %r8, %rax
    rolq $9, %rax
    xorq %r9, %rax
    rolq $9, %rax
    xorq %rdx, %rax
    xorq 64(%rsp), %rax
    addq $88, %rsp
    ret

.globl cvttsd2si_all
cvttsd2si_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm4
    cmpq %rsi, %rdi
    cvttsd2sil %xmm4, %eax
    cvttsd2siq %xmm4, %r8
    cvttsd2sil 11(%rsp,%r10), %r9d
    cvttsd2siq 16(%rsp), %rdx
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    rolq $9, %rax
    xorq %r8, %rax
    rolq $9, %rax
    xorq %r9, %rax
    rolq $9, %rax
    xorq %rdx, %rax
    xorq 64(%rsp), %rax
    addq $88, %rsp
    ret

.globl cvtsi2sd_all
cvtsi2sd_all:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 8(%rsp), %xmm4
    movups 8(%rsp), %xmm13
    cmpq %rsi, %rdi
    cvtsi2sdl %edi, %xmm4
    movups %xmm4, 32(%rsp)
    cvtsi2sdq %rdi, %xmm13
    cvtsi2sdq %rsi, %xmm4
    movlps %xmm4, 48(%rsp)
    cvtsi2sdl -164(%r11,%r10,4), %xmm4
    movlps %xmm4, 56(%rsp)
    cvtsi2sdq -16(%rsp,%r10,8), %xmm4
    cvtsi2sd %edi, %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movq %xmm4, 72(%rsp)
    movq %xmm13, %r8
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    xorq %r8, %rax
    addq $88, %rsp
    ret

.globl fmoves
fmoves:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm0
    movups 16(%rsp), %xmm9
    movd %edi, %xmm1
    movq %rsi, %xmm10
    movd %xmm9, %eax
    movq %xmm9, %r8
    movups %xmm1, 32(%rsp)
    movups %xmm10, 48(%rsp)
    addq %r8, %rax
    xorq 32(%rsp), %rax
    addq 48(%rsp), %rax
    xorq 40(%rsp), %rax
    xorq 56(%rsp), %rax
    movhlps %xmm9, %xmm0
    movlhps %xmm0, %xmm9
    movups %xmm0, 32(%rsp)
    movups %xmm9, 48(%rsp)
    rolq $7, %rax
    xorq 32(%rsp), %rax
    rolq $7, %rax
    xorq 40(%rsp), %rax
    rolq $7, %rax
    xorq 48(%rsp), %rax
    rolq $7, %rax
    xorq 56(%rsp), %rax
    movmskpd %xmm0, %r8d
    movmskps %xmm9, %r9d
    leaq (%rax,%r8,8), %rax
    addq %r9, %rax
    addq $88, %rsp
    ret

.globl fstores
fstores:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups (%rsp), %xmm3
    movups 16(%rsp), %xmm12
    movups %xmm3, 32(%rsp)
    movups %xmm3, 48(%rsp)
    movups %xmm3, 64(%rsp)
    movss %xmm12, 33(%rsp)
    movsd %xmm12, 41(%rsp)
    movhpd %xmm12, 49(%rsp)
    movlpd %xmm12, 57(%rsp)
    movd %xmm12, 65(%rsp)
    movq %xmm12, 70(%rsp)
    movhps %xmm3, 2(%rsp)
    movlps %xmm12, 12(%rsp)
    movlpd 3(%rsp), %xmm3
    movhpd 5(%rsp), %xmm12
    movlps 7(%rsp), %xmm12
    movhps 1(%rsp), %xmm3
    movss 9(%rsp), %xmm4
    movsd 1(%rsp), %xmm5
    movd 6(%rsp), %xmm6
    movq 3(%rsp), %xmm7
    movups %xmm4, 16(%rsp)
    xorpd %xmm5, %xmm3
    subpd %xmm6, %xmm3
    xorps %xmm7, %xmm12
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    xorq 16(%rsp), %rax
    xorq 24(%rsp), %rax
    movups %xmm3, 32(%rsp)
    movups %xmm12, 48(%rsp)
    rolq $5, %rax
    xorq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    addq $88, %rsp
    ret

.globl fclobber
fclobber:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm0
    movq %rdi, %xmm1
    movq %rdi, %xmm2
    movq %rdi, %xmm3
    movq %rdi, %xmm4
    movq %rdi, %xmm5
    movq %rdi, %xmm6
    movq %rdi, %xmm7
    movq %rdi, %xmm8
    movq %rdi, %xmm9
    movq %rdi, %xmm10
    movq %rdi, %xmm11
    movq %rdi, %xmm12
    movq %rdi, %xmm13
    movq %rdi, %xmm14
    movq %rdi, %xmm15
    movq %xmm15, %rax
    addq $88, %rsp
    ret

.globl frep_stosl
frep_stosl:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rsi, %xmm4
    movq $0, 32(%rsp)
    movups 8(%rsp), %xmm5
    movups %xmm5, 40(%rsp)
    movups %xmm5, 56(%rsp)
    movl %edx, %ecx
    andl $3, %ecx
    movq %rsi, %rax
    movq %rsp, %rsi
    leaq 40(%rsp), %rdi
    ucomisd %xmm4, %xmm3
    rep stosl
    setp 72(%rsp)
    setnp 73(%rsp)
    sete 74(%rsp)
    setne 75(%rsp)
    setb 76(%rsp)
    setae 77(%rsp)
    seta 78(%rsp)
    setbe 79(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    subq %rsp, %rdi
    leaq (%rax,%rdi,4), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl frep_stosq
frep_stosq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rsi, %xmm4
    movq $0, 32(%rsp)
    movups 8(%rsp), %xmm5
    movups %xmm5, 40(%rsp)
    movups %xmm5, 56(%rsp)
    movl %edx, %ecx
    andl $3, %ecx
    movq %rsi, %rax
    movq %rsp, %rsi
    leaq 40(%rsp), %rdi
    ucomisd %xmm4, %xmm3
    rep stosq
    setp 72(%rsp)
    setnp 73(%rsp)
    sete 74(%rsp)
    setne 75(%rsp)
    setb 76(%rsp)
    setae 77(%rsp)
    seta 78(%rsp)
    setbe 79(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    subq %rsp, %rdi
    leaq (%rax,%rdi,4), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl frep_movsl
frep_movsl:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rsi, %xmm4
    movq $0, 32(%rsp)
    movups 8(%rsp), %xmm5
    movups %xmm5, 40(%rsp)
    movups %xmm5, 56(%rsp)
    movl %edx, %ecx
    andl $3, %ecx
    movq %rsi, %rax
    movq %rsp, %rsi
    leaq 40(%rsp), %rdi
    ucomisd %xmm4, %xmm3
    rep movsl
    setp 72(%rsp)
    setnp 73(%rsp)
    sete 74(%rsp)
    setne 75(%rsp)
    setb 76(%rsp)
    setae 77(%rsp)
    seta 78(%rsp)
    setbe 79(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    subq %rsp, %rdi
    leaq (%rax,%rdi,4), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl frep_movsq
frep_movsq:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm3
    movq %rsi, %xmm4
    movq $0, 32(%rsp)
    movups 8(%rsp), %xmm5
    movups %xmm5, 40(%rsp)
    movups %xmm5, 56(%rsp)
    movl %edx, %ecx
    andl $3, %ecx
    movq %rsi, %rax
    movq %rsp, %rsi
    leaq 40(%rsp), %rdi
    ucomisd %xmm4, %xmm3
    rep movsq
    setp 72(%rsp)
    setnp 73(%rsp)
    sete 74(%rsp)
    setne 75(%rsp)
    setb 76(%rsp)
    setae 77(%rsp)
    seta 78(%rsp)
    setbe 79(%rsp)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
    xorq 48(%rsp), %rax
    rolq $11, %rax
    xorq 56(%rsp), %rax
    rolq $11, %rax
    xorq 64(%rsp), %rax
    rolq $11, %rax
    xorq 72(%rsp), %rax
    subq %rsp, %rdi
    leaq (%rax,%rdi,4), %rax
    addq %rcx, %rax
    addq $88, %rsp
    ret

.globl fconstants
fconstants:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm0
    mulsd three(%rip), %xmm0
    addsd table+8(%rip), %xmm0
    leaq table(%rip), %r8
    andl $3, %esi
    divsd (%r8,%rsi,8), %xmm0
    movq %rdx, %xmm1
    andpd mask(%rip), %xmm1
    xorpd sign(%rip), %xmm1
    ucomisd table(%rip), %xmm1
    ja fconstants_1
    subsd %xmm1, %xmm0
fconstants_1:
    movsd %xmm0, cell(%rip)
    cvtsd2ss cell(%rip), %xmm2
    movss %xmm2, cell+8(%rip)
    movq cell(%rip), %rax
    xorq cell+8(%rip), %rax
    addq $88, %rsp
    ret

.section .rodata
.balign 16
mask: .quad 0x7fffffffffffffff, 0, 0xff00ff00ff00ff00, 0x0ff00ff00ff00ff0
words: .quad 0x0001000200030004, 0x7fff8000ffff0101, 3, 0
sign: .quad 0x8000000000000000, 0
three: .quad 0x4008000000000000
table: .quad 0xbff8000000000000, 0x3fb999999999999a, 0x7e37e43c8800759c, 1   # -1.5, 0.1, 1e300, the smallest one
.bss
.balign 8
cell: .zero 16

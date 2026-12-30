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
    movups -160(%r11), %xmm10
    movups 16(%rsp), %xmm13
    movapd %xmm10, %xmm5
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $0, %xmm13, %xmm10
    shufps $0, -164(%r11,%r10,4), %xmm5
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, 32(%rsp)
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

.globl fs_shufps_0
fs_shufps_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm10
    movups 16(%rsp), %xmm13
    movapd %xmm10, %xmm5
    movq $0, 72(%rsp)
    ucomisd %xmm13, %xmm10
    shufps $0, %xmm10, %xmm10
    shufps $0, %xmm5, %xmm13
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

.globl fl_shufps_27
fl_shufps_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -144(%r11), %xmm12
    movapd %xmm10, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $27, %xmm12, %xmm10
    shufps $27, 11(%rsp,%r10), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -128(%r11)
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

.globl fs_shufps_27
fs_shufps_27:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups -144(%r11), %xmm12
    movapd %xmm10, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm12, %xmm10
    shufps $27, %xmm10, %xmm10
    shufps $27, %xmm3, %xmm12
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

.globl fl_shufps_78
fl_shufps_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups 11(%rsp,%r10), %xmm1
    movapd %xmm10, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $78, %xmm1, %xmm10
    shufps $78, 16(%rsp), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -128(%r11)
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

.globl fs_shufps_78
fs_shufps_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm10
    movups 11(%rsp,%r10), %xmm1
    movapd %xmm10, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm10
    shufps $78, %xmm10, %xmm10
    shufps $78, %xmm12, %xmm1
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

.globl fl_shufps_229
fl_shufps_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm12
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm12, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $229, %xmm7, %xmm12
    shufps $229, 11(%rsp,%r10), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, -128(%r11)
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

.globl fs_shufps_229
fs_shufps_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm12
    movups -164(%r11,%r10,4), %xmm7
    movapd %xmm12, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm12
    shufps $229, %xmm12, %xmm12
    shufps $229, %xmm14, %xmm7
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

.globl fl_shufps_216
fl_shufps_216:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm9
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm9, %xmm7
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufps $216, %xmm0, %xmm9
    shufps $216, 11(%rsp,%r10), %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, -128(%r11)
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
    movups -5(%rsp,%r10), %xmm9
    movups 11(%rsp,%r10), %xmm0
    movapd %xmm9, %xmm7
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm9
    shufps $216, %xmm9, %xmm9
    shufps $216, %xmm7, %xmm0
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

.globl fl_pshufd_0
fl_pshufd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm1
    movups -24(%rsp,%r10,8), %xmm11
    movapd %xmm1, %xmm4
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $0, %xmm11, %xmm1
    pshufd $0, 11(%rsp,%r10), %xmm4
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, -148(%r11,%r10,4)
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

.globl fs_pshufd_0
fs_pshufd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm1
    movups -24(%rsp,%r10,8), %xmm11
    movapd %xmm1, %xmm4
    movq $0, 72(%rsp)
    ucomisd %xmm11, %xmm1
    pshufd $0, %xmm1, %xmm1
    pshufd $0, %xmm4, %xmm11
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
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

.globl fl_pshufd_27
fl_pshufd_27:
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
    pshufd $27, %xmm3, %xmm12
    pshufd $27, -24(%rsp,%r10,8), %xmm0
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

.globl fs_pshufd_27
fs_pshufd_27:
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
    pshufd $27, %xmm12, %xmm12
    pshufd $27, %xmm0, %xmm3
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

.globl fl_pshufd_78
fl_pshufd_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups -144(%r11), %xmm2
    movapd %xmm6, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $78, %xmm2, %xmm6
    pshufd $78, -164(%r11,%r10,4), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm6, 27(%rsp,%r10)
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

.globl fs_pshufd_78
fs_pshufd_78:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm6
    movups -144(%r11), %xmm2
    movapd %xmm6, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm6
    pshufd $78, %xmm6, %xmm6
    pshufd $78, %xmm3, %xmm2
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm6, 32(%rsp)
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

.globl fl_pshufd_229
fl_pshufd_229:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm5
    movups 16(%rsp), %xmm10
    movapd %xmm5, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $229, %xmm10, %xmm5
    pshufd $229, -164(%r11,%r10,4), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm5, -128(%r11)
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
    movups -160(%r11), %xmm5
    movups 16(%rsp), %xmm10
    movapd %xmm5, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm10, %xmm5
    pshufd $229, %xmm5, %xmm5
    pshufd $229, %xmm0, %xmm10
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

.globl fl_pshufd_245
fl_pshufd_245:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm15
    movups 11(%rsp,%r10), %xmm2
    movapd %xmm15, %xmm0
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    pshufd $245, %xmm2, %xmm15
    pshufd $245, 11(%rsp,%r10), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, -8(%rsp,%r10,8)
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

.globl fs_pshufd_245
fs_pshufd_245:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm15
    movups 11(%rsp,%r10), %xmm2
    movapd %xmm15, %xmm0
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm15
    pshufd $245, %xmm15, %xmm15
    pshufd $245, %xmm0, %xmm2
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

.globl fl_shufpd_0
fl_shufpd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -144(%r11), %xmm11
    movapd %xmm1, %xmm14
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufpd $0, %xmm11, %xmm1
    shufpd $0, 11(%rsp,%r10), %xmm14
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm1, 32(%rsp)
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

.globl fs_shufpd_0
fs_shufpd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm1
    movups -144(%r11), %xmm11
    movapd %xmm1, %xmm14
    movq $0, 72(%rsp)
    ucomisd %xmm11, %xmm1
    shufpd $0, %xmm1, %xmm1
    shufpd $0, %xmm14, %xmm11
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm1, 32(%rsp)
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

.globl fl_shufpd_1
fl_shufpd_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups 16(%rsp), %xmm0
    movapd %xmm15, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufpd $1, %xmm0, %xmm15
    shufpd $1, 11(%rsp,%r10), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm15, 27(%rsp,%r10)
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

.globl fs_shufpd_1
fs_shufpd_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -160(%r11), %xmm15
    movups 16(%rsp), %xmm0
    movapd %xmm15, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm15
    shufpd $1, %xmm15, %xmm15
    shufpd $1, %xmm3, %xmm0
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

.globl fl_shufpd_2
fl_shufpd_2:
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
    shufpd $2, %xmm15, %xmm5
    shufpd $2, 16(%rsp), %xmm9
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

.globl fs_shufpd_2
fs_shufpd_2:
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
    shufpd $2, %xmm5, %xmm5
    shufpd $2, %xmm9, %xmm15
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

.globl fl_shufpd_3
fl_shufpd_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm9
    movups -24(%rsp,%r10,8), %xmm4
    movapd %xmm9, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    shufpd $3, %xmm4, %xmm9
    shufpd $3, 11(%rsp,%r10), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm9, -128(%r11)
    movups %xmm12, -132(%r11,%r10,4)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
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
    movups -5(%rsp,%r10), %xmm9
    movups -24(%rsp,%r10,8), %xmm4
    movapd %xmm9, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm9
    shufpd $3, %xmm9, %xmm9
    shufpd $3, %xmm12, %xmm4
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

.globl fl_cmpsd_0
fl_cmpsd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm8
    movups -24(%rsp,%r10,8), %xmm0
    movapd %xmm8, %xmm13
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $0, %xmm0, %xmm8
    cmpsd $0, -24(%rsp,%r10,8), %xmm13
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm8, 32(%rsp)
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

.globl fs_cmpsd_0
fs_cmpsd_0:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -40(%rsp,%r10,8), %xmm8
    movups -24(%rsp,%r10,8), %xmm0
    movapd %xmm8, %xmm13
    movq $0, 72(%rsp)
    ucomisd %xmm0, %xmm8
    cmpsd $0, %xmm8, %xmm8
    cmpsd $0, %xmm13, %xmm0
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

.globl fl_cmpsd_1
fl_cmpsd_1:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm13
    movups 16(%rsp), %xmm1
    movapd %xmm13, %xmm9
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $1, %xmm1, %xmm13
    cmpsd $1, 16(%rsp), %xmm9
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
    movups -180(%r11,%r10,4), %xmm13
    movups 16(%rsp), %xmm1
    movapd %xmm13, %xmm9
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm13
    cmpsd $1, %xmm13, %xmm13
    cmpsd $1, %xmm9, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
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

.globl fl_cmpsd_2
fl_cmpsd_2:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm0
    movups 11(%rsp,%r10), %xmm2
    movapd %xmm0, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $2, %xmm2, %xmm0
    cmpsd $2, 16(%rsp), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm0, -128(%r11)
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

.globl fs_cmpsd_2
fs_cmpsd_2:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups 0(%rsp), %xmm0
    movups 11(%rsp,%r10), %xmm2
    movapd %xmm0, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm2, %xmm0
    cmpsd $2, %xmm0, %xmm0
    cmpsd $2, %xmm8, %xmm2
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

.globl fl_cmpsd_3
fl_cmpsd_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm10
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm10, %xmm12
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $3, %xmm3, %xmm10
    cmpsd $3, 11(%rsp,%r10), %xmm12
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm10, -8(%rsp,%r10,8)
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

.globl fs_cmpsd_3
fs_cmpsd_3:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm10
    movups -24(%rsp,%r10,8), %xmm3
    movapd %xmm10, %xmm12
    movq $0, 72(%rsp)
    ucomisd %xmm3, %xmm10
    cmpsd $3, %xmm10, %xmm10
    cmpsd $3, %xmm12, %xmm3
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm10, 32(%rsp)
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
    movups -180(%r11,%r10,4), %xmm12
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $4, %xmm4, %xmm12
    cmpsd $4, 16(%rsp), %xmm15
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

.globl fs_cmpsd_4
fs_cmpsd_4:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm12
    movups 11(%rsp,%r10), %xmm4
    movapd %xmm12, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm4, %xmm12
    cmpsd $4, %xmm12, %xmm12
    cmpsd $4, %xmm15, %xmm4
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

.globl fl_cmpsd_5
fl_cmpsd_5:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups -164(%r11,%r10,4), %xmm1
    movapd %xmm13, %xmm8
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $5, %xmm1, %xmm13
    cmpsd $5, -24(%rsp,%r10,8), %xmm8
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -148(%r11,%r10,4)
    movups %xmm8, 43(%rsp,%r10)
    movq 32(%rsp), %rax
    rolq $11, %rax
    xorq 40(%rsp), %rax
    rolq $11, %rax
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
    movups -5(%rsp,%r10), %xmm13
    movups -164(%r11,%r10,4), %xmm1
    movapd %xmm13, %xmm8
    movq $0, 72(%rsp)
    ucomisd %xmm1, %xmm13
    cmpsd $5, %xmm13, %xmm13
    cmpsd $5, %xmm8, %xmm1
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm13, 32(%rsp)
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

.globl fl_cmpsd_6
fl_cmpsd_6:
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
    cmpsd $6, %xmm13, %xmm5
    cmpsd $6, -24(%rsp,%r10,8), %xmm11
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

.globl fs_cmpsd_6
fs_cmpsd_6:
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
    cmpsd $6, %xmm5, %xmm5
    cmpsd $6, %xmm11, %xmm13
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

.globl fl_cmpsd_7
fl_cmpsd_7:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups 11(%rsp,%r10), %xmm7
    movapd %xmm13, %xmm3
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpsd $7, %xmm7, %xmm13
    cmpsd $7, -24(%rsp,%r10,8), %xmm3
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm13, -8(%rsp,%r10,8)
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

.globl fs_cmpsd_7
fs_cmpsd_7:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -5(%rsp,%r10), %xmm13
    movups 11(%rsp,%r10), %xmm7
    movapd %xmm13, %xmm3
    movq $0, 72(%rsp)
    ucomisd %xmm7, %xmm13
    cmpsd $7, %xmm13, %xmm13
    cmpsd $7, %xmm3, %xmm7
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

.globl fl_cmpps_1
fl_cmpps_1:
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
    cmpps $1, %xmm7, %xmm12
    cmpps $1, 16(%rsp), %xmm0
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm12, 27(%rsp,%r10)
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

.globl fs_cmpps_1
fs_cmpps_1:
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
    cmpps $1, %xmm12, %xmm12
    cmpps $1, %xmm0, %xmm7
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

.globl fl_cmpps_6
fl_cmpps_6:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm3
    movups 16(%rsp), %xmm5
    movapd %xmm3, %xmm15
    movq $0, 72(%rsp)
    cmpq %rsi, %rdi
    cmpps $6, %xmm5, %xmm3
    cmpps $6, -164(%r11,%r10,4), %xmm15
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movups %xmm3, 32(%rsp)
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

.globl fs_cmpps_6
fs_cmpps_6:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movups -180(%r11,%r10,4), %xmm3
    movups 16(%rsp), %xmm5
    movapd %xmm3, %xmm15
    movq $0, 72(%rsp)
    ucomisd %xmm5, %xmm3
    cmpps $6, %xmm3, %xmm3
    cmpps $6, %xmm15, %xmm5
    setp 64(%rsp)
    setnp 65(%rsp)
    sete 66(%rsp)
    setne 67(%rsp)
    setb 68(%rsp)
    setae 69(%rsp)
    seta 70(%rsp)
    setbe 71(%rsp)
    movaps %xmm3, 32(%rsp)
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

.globl ucomisd_set
ucomisd_set:
    subq $88, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    movq %rcx, 24(%rsp)
    movq $5, %r10
    leaq 160(%rsp), %r11
    movq %rdi, %xmm14
    movq %rdx, %xmm15
    ucomisd %xmm15, %xmm14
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
    movq %rdi, %xmm14
    movq %rdx, %xmm15
    ucomisd -24(%rsp,%r10,8), %xmm14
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
    movq %rdi, %xmm14
    movq %rdx, %xmm15
    xorl %eax, %eax
    ucomisd %xmm15, %xmm14
    jp ucomisd_p
    orq $1, %rax
ucomisd_p:
    movq $256, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
    cmovp %r8, %r9
    orq %r9, %rax
    ucomisd %xmm15, %xmm14
    jnp ucomisd_np
    orq $2, %rax
ucomisd_np:
    movq $512, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
    cmovnp %r8, %r9
    orq %r9, %rax
    ucomisd %xmm15, %xmm14
    je ucomisd_e
    orq $4, %rax
ucomisd_e:
    movq $1024, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
    cmove %r8, %r9
    orq %r9, %rax
    ucomisd %xmm15, %xmm14
    jne ucomisd_ne
    orq $8, %rax
ucomisd_ne:
    movq $2048, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
    cmovne %r8, %r9
    orq %r9, %rax
    ucomisd %xmm15, %xmm14
    jb ucomisd_b
    orq $16, %rax
ucomisd_b:
    movq $4096, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
    cmovb %r8, %r9
    orq %r9, %rax
    ucomisd %xmm15, %xmm14
    jae ucomisd_ae
    orq $32, %rax
ucomisd_ae:
    movq $8192, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
    cmovae %r8, %r9
    orq %r9, %rax
    ucomisd %xmm15, %xmm14
    ja ucomisd_a
    orq $64, %rax
ucomisd_a:
    movq $16384, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
    cmova %r8, %r9
    orq %r9, %rax
    ucomisd %xmm15, %xmm14
    jbe ucomisd_be
    orq $128, %rax
ucomisd_be:
    movq $32768, %r8
    movl $0, %r9d
    ucomisd %xmm14, %xmm15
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
    movq %rdi, %xmm14
    movq %rdx, %xmm15
    ucomisd %xmm15, %xmm14
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    ucomisd %xmm15, %xmm14
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    ucomisd %xmm14, %xmm15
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
    movq %rdi, %xmm11
    movq %rdx, %xmm0
    comisd %xmm0, %xmm11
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
    movq %rdi, %xmm11
    movq %rdx, %xmm0
    comisd 16(%rsp), %xmm11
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
    movq %rdi, %xmm11
    movq %rdx, %xmm0
    xorl %eax, %eax
    comisd %xmm0, %xmm11
    jp comisd_p
    orq $1, %rax
comisd_p:
    movq $256, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
    cmovp %r8, %r9
    orq %r9, %rax
    comisd %xmm0, %xmm11
    jnp comisd_np
    orq $2, %rax
comisd_np:
    movq $512, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
    cmovnp %r8, %r9
    orq %r9, %rax
    comisd %xmm0, %xmm11
    je comisd_e
    orq $4, %rax
comisd_e:
    movq $1024, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
    cmove %r8, %r9
    orq %r9, %rax
    comisd %xmm0, %xmm11
    jne comisd_ne
    orq $8, %rax
comisd_ne:
    movq $2048, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
    cmovne %r8, %r9
    orq %r9, %rax
    comisd %xmm0, %xmm11
    jb comisd_b
    orq $16, %rax
comisd_b:
    movq $4096, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
    cmovb %r8, %r9
    orq %r9, %rax
    comisd %xmm0, %xmm11
    jae comisd_ae
    orq $32, %rax
comisd_ae:
    movq $8192, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
    cmovae %r8, %r9
    orq %r9, %rax
    comisd %xmm0, %xmm11
    ja comisd_a
    orq $64, %rax
comisd_a:
    movq $16384, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
    cmova %r8, %r9
    orq %r9, %rax
    comisd %xmm0, %xmm11
    jbe comisd_be
    orq $128, %rax
comisd_be:
    movq $32768, %r8
    movl $0, %r9d
    comisd %xmm11, %xmm0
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
    movq %rdi, %xmm11
    movq %rdx, %xmm0
    comisd %xmm0, %xmm11
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    comisd %xmm0, %xmm11
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    comisd %xmm11, %xmm0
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
    movq %rdi, %xmm6
    movq %rdx, %xmm15
    ucomiss %xmm15, %xmm6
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
    movq %rdi, %xmm6
    movq %rdx, %xmm15
    ucomiss 16(%rsp), %xmm6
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
    movq %rdi, %xmm6
    movq %rdx, %xmm15
    xorl %eax, %eax
    ucomiss %xmm15, %xmm6
    jp ucomiss_p
    orq $1, %rax
ucomiss_p:
    movq $256, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
    cmovp %r8, %r9
    orq %r9, %rax
    ucomiss %xmm15, %xmm6
    jnp ucomiss_np
    orq $2, %rax
ucomiss_np:
    movq $512, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
    cmovnp %r8, %r9
    orq %r9, %rax
    ucomiss %xmm15, %xmm6
    je ucomiss_e
    orq $4, %rax
ucomiss_e:
    movq $1024, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
    cmove %r8, %r9
    orq %r9, %rax
    ucomiss %xmm15, %xmm6
    jne ucomiss_ne
    orq $8, %rax
ucomiss_ne:
    movq $2048, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
    cmovne %r8, %r9
    orq %r9, %rax
    ucomiss %xmm15, %xmm6
    jb ucomiss_b
    orq $16, %rax
ucomiss_b:
    movq $4096, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
    cmovb %r8, %r9
    orq %r9, %rax
    ucomiss %xmm15, %xmm6
    jae ucomiss_ae
    orq $32, %rax
ucomiss_ae:
    movq $8192, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
    cmovae %r8, %r9
    orq %r9, %rax
    ucomiss %xmm15, %xmm6
    ja ucomiss_a
    orq $64, %rax
ucomiss_a:
    movq $16384, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
    cmova %r8, %r9
    orq %r9, %rax
    ucomiss %xmm15, %xmm6
    jbe ucomiss_be
    orq $128, %rax
ucomiss_be:
    movq $32768, %r8
    movl $0, %r9d
    ucomiss %xmm6, %xmm15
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
    movq %rdi, %xmm6
    movq %rdx, %xmm15
    ucomiss %xmm15, %xmm6
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    ucomiss %xmm15, %xmm6
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    ucomiss %xmm6, %xmm15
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
    movq %rdx, %xmm9
    comiss %xmm9, %xmm10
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
    movq %rdx, %xmm9
    comiss -24(%rsp,%r10,8), %xmm10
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
    movq %rdx, %xmm9
    xorl %eax, %eax
    comiss %xmm9, %xmm10
    jp comiss_p
    orq $1, %rax
comiss_p:
    movq $256, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
    cmovp %r8, %r9
    orq %r9, %rax
    comiss %xmm9, %xmm10
    jnp comiss_np
    orq $2, %rax
comiss_np:
    movq $512, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
    cmovnp %r8, %r9
    orq %r9, %rax
    comiss %xmm9, %xmm10
    je comiss_e
    orq $4, %rax
comiss_e:
    movq $1024, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
    cmove %r8, %r9
    orq %r9, %rax
    comiss %xmm9, %xmm10
    jne comiss_ne
    orq $8, %rax
comiss_ne:
    movq $2048, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
    cmovne %r8, %r9
    orq %r9, %rax
    comiss %xmm9, %xmm10
    jb comiss_b
    orq $16, %rax
comiss_b:
    movq $4096, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
    cmovb %r8, %r9
    orq %r9, %rax
    comiss %xmm9, %xmm10
    jae comiss_ae
    orq $32, %rax
comiss_ae:
    movq $8192, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
    cmovae %r8, %r9
    orq %r9, %rax
    comiss %xmm9, %xmm10
    ja comiss_a
    orq $64, %rax
comiss_a:
    movq $16384, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
    cmova %r8, %r9
    orq %r9, %rax
    comiss %xmm9, %xmm10
    jbe comiss_be
    orq $128, %rax
comiss_be:
    movq $32768, %r8
    movl $0, %r9d
    comiss %xmm10, %xmm9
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
    movq %rdx, %xmm9
    comiss %xmm9, %xmm10
    setnp %al
    movl $0, %edx
    cmovne %edx, %eax
    movzbl %al, %r8d
    comiss %xmm9, %xmm10
    setp %al
    movl $1, %edx
    cmovne %edx, %eax
    movzbl %al, %eax
    leaq (%r8,%rax,2), %rax
    comiss %xmm10, %xmm9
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
    movq %rdi, %xmm3
    cmpq %rsi, %rdi
    cvtss2sil %xmm3, %eax
    cvtss2siq %xmm3, %r8
    cvtss2sil 16(%rsp), %r9d
    cvtss2siq -144(%r11), %rdx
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
    movq %rdi, %xmm3
    cmpq %rsi, %rdi
    cvttss2sil %xmm3, %eax
    cvttss2siq %xmm3, %r8
    cvttss2sil -144(%r11), %r9d
    cvttss2siq 16(%rsp), %rdx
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
    movups 8(%rsp), %xmm3
    cmpq %rsi, %rdi
    cvtsi2ssl %edi, %xmm3
    movups %xmm3, 32(%rsp)
    cvtsi2ssq %rdi, %xmm7
    cvtsi2ssq %rsi, %xmm3
    movlps %xmm3, 48(%rsp)
    cvtsi2ssl -144(%r11), %xmm3
    movlps %xmm3, 56(%rsp)
    cvtsi2ssq -136(%r11), %xmm3
    cvtsi2ss %edi, %xmm7
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movq %xmm3, 72(%rsp)
    movq %xmm7, %r8
    movq 32(%rsp), %rax
    rolq $11, %rax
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
    movq %rdi, %xmm0
    cmpq %rsi, %rdi
    cvtsd2sil %xmm0, %eax
    cvtsd2siq %xmm0, %r8
    cvtsd2sil -144(%r11), %r9d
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
    movq %rdi, %xmm0
    cmpq %rsi, %rdi
    cvttsd2sil %xmm0, %eax
    cvttsd2siq %xmm0, %r8
    cvttsd2sil -144(%r11), %r9d
    cvttsd2siq -144(%r11), %rdx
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
    movups 8(%rsp), %xmm0
    cmpq %rsi, %rdi
    cvtsi2sdl %edi, %xmm0
    movups %xmm0, 32(%rsp)
    cvtsi2sdq %rdi, %xmm1
    cvtsi2sdq %rsi, %xmm0
    movlps %xmm0, 48(%rsp)
    cvtsi2sdl -164(%r11,%r10,4), %xmm0
    movlps %xmm0, 56(%rsp)
    cvtsi2sdq -156(%r11,%r10,4), %xmm0
    cvtsi2sd %edi, %xmm1
    setl 64(%rsp)
    setb 65(%rsp)
    sete 66(%rsp)
    seto 67(%rsp)
    sets 68(%rsp)
    seta 69(%rsp)
    setg 70(%rsp)
    setne 71(%rsp)
    movq %xmm0, 72(%rsp)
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
mask: .quad 0x7fffffffffffffff, 0
sign: .quad 0x8000000000000000, 0
three: .quad 0x4008000000000000
table: .quad 0xbff8000000000000, 0x3fb999999999999a, 0x7e37e43c8800759c, 1   # -1.5, 0.1, 1e300, the smallest one
.bss
.balign 8
cell: .zero 16

	.file	"__rem_pio2_large.c"
	.text
	.p2align 4
	.globl	__musl_rem_pio2_large
	.hidden	__musl_rem_pio2_large
	.type	__musl_rem_pio2_large, @function
__musl_rem_pio2_large:
	pushq	%r15
	movl	%edx, %r15d
	leaq	init_jk(%rip), %rdx
	movq	%rsi, %rax
	pushq	%r14
	pushq	%r13
	movq	%rdi, %r13
	movslq	%ecx, %rdi
	movslq	%r8d, %rcx
	pushq	%r12
	movq	%rcx, %rsi
	leal	-1(%rdi), %r14d
	pushq	%rbp
	pushq	%rbx
	subq	$648, %rsp
	movl	(%rdx,%rcx,4), %r8d
	cmpl	$-20, %r15d
	jl	.L84
	leal	-3(%r15), %ecx
	movslq	%ecx, %rdx
	sarl	$31, %ecx
	imulq	$715827883, %rdx, %rdx
	sarq	$34, %rdx
	subl	%ecx, %edx
	movl	%edx, 8(%rsp)
	addl	$1, %edx
	leal	0(,%rdx,4), %ecx
	subl	%ecx, %edx
	sall	$3, %edx
.L2:
	addl	%edx, %r15d
	movl	8(%rsp), %edx
	movl	%r8d, %ecx
	subl	%r14d, %edx
	addl	%r14d, %ecx
	js	.L8
	movslq	%edx, %rdx
	movslq	%ecx, %rcx
	leaq	ipio2(%rip), %r10
	leaq	1(%rdx,%rcx), %r9
	movq	%rdx, %rcx
	negq	%rcx
	leaq	160(%rsp,%rcx,8), %rcx
	.p2align 4,,10
	.p2align 3
.L7:
	pxor	%xmm0, %xmm0
	testl	%edx, %edx
	js	.L6
	pxor	%xmm0, %xmm0
	cvtsi2sdl	(%r10,%rdx,4), %xmm0
.L6:
	movsd	%xmm0, (%rcx,%rdx,8)
	addq	$1, %rdx
	cmpq	%r9, %rdx
	jne	.L7
.L8:
	testl	%r8d, %r8d
	js	.L175
	movq	%rdi, 16(%rsp)
	leal	(%r8,%rdi), %r11d
	movl	%r14d, %r9d
	leaq	480(%rsp), %r10
	leaq	0(%r13,%rdi,8), %rdi
	leaq	160(%rsp), %rbx
	.p2align 4,,10
	.p2align 3
.L5:
	pxor	%xmm1, %xmm1
	testl	%r14d, %r14d
	js	.L11
	movslq	%r9d, %rdx
	pxor	%xmm1, %xmm1
	leaq	(%rbx,%rdx,8), %rcx
	movq	%r13, %rdx
	.p2align 4,,10
	.p2align 3
.L9:
	movsd	(%rdx), %xmm0
	mulsd	(%rcx), %xmm0
	addq	$8, %rdx
	subq	$8, %rcx
	addsd	%xmm0, %xmm1
	cmpq	%rdi, %rdx
	jne	.L9
.L11:
	addl	$1, %r9d
	movsd	%xmm1, (%r10)
	addq	$8, %r10
	cmpl	%r11d, %r9d
	jne	.L5
.L4:
	movslq	%r8d, %rcx
	leaq	80(%rsp), %rbp
	movl	%r8d, 40(%rsp)
	movl	%r15d, %r12d
	leaq	0(%rbp,%rcx,4), %rdi
	movl	$24, %ecx
	movq	%rax, 48(%rsp)
	movsd	.LC1(%rip), %xmm4
	subl	%r15d, %ecx
	movq	%rdi, 32(%rsp)
	movq	16(%rsp), %rdi
	movl	%ecx, 44(%rsp)
	movl	$23, %ecx
	movsd	.LC2(%rip), %xmm3
	subl	%r15d, %ecx
	leaq	0(%r13,%rdi,8), %rbx
	movl	%esi, 60(%rsp)
	movl	%ecx, 56(%rsp)
	leal	-1(%r8), %ecx
	movslq	%ecx, %rdi
	movq	%rdi, 24(%rsp)
	movq	%r13, %rdi
	movl	%r8d, %r13d
	movq	%rdi, %r15
	.p2align 4,,10
	.p2align 3
.L12:
	movslq	%r13d, %r9
	movsd	480(%rsp,%r9,8), %xmm0
	testl	%r13d, %r13d
	jle	.L13
	leal	-1(%r13), %esi
	movq	%rbp, %rax
	leaq	472(%rsp,%r9,8), %rcx
	leaq	84(%rsp,%rsi,4), %rdi
	.p2align 4,,10
	.p2align 3
.L14:
	movapd	%xmm0, %xmm1
	addq	$4, %rax
	subq	$8, %rcx
	mulsd	%xmm4, %xmm1
	cvttsd2sil	%xmm1, %edx
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%edx, %xmm1
	movapd	%xmm1, %xmm2
	addsd	8(%rcx), %xmm1
	mulsd	%xmm3, %xmm2
	subsd	%xmm2, %xmm0
	cvttsd2sil	%xmm0, %edx
	movapd	%xmm1, %xmm0
	movl	%edx, -4(%rax)
	cmpq	%rdi, %rax
	jne	.L14
.L13:
	movl	%r12d, %edi
	movq	%r9, (%rsp)
	call	scalbn@PLT
	movsd	.LC3(%rip), %xmm1
	movsd	.LC5(%rip), %xmm5
	movsd	.LC4(%rip), %xmm7
	movsd	.LC1(%rip), %xmm4
	mulsd	%xmm0, %xmm1
	movsd	.LC2(%rip), %xmm3
	movq	(%rsp), %r9
	movapd	%xmm1, %xmm2
	andpd	%xmm5, %xmm2
	ucomisd	%xmm2, %xmm7
	jbe	.L15
	cvttsd2siq	%xmm1, %rax
	pxor	%xmm2, %xmm2
	movsd	.LC6(%rip), %xmm7
	andnpd	%xmm1, %xmm5
	cvtsi2sdq	%rax, %xmm2
	movapd	%xmm2, %xmm6
	cmpnlesd	%xmm1, %xmm6
	andpd	%xmm7, %xmm6
	subsd	%xmm6, %xmm2
	orpd	%xmm5, %xmm2
	movapd	%xmm2, %xmm1
.L15:
	mulsd	.LC7(%rip), %xmm1
	pxor	%xmm2, %xmm2
	subsd	%xmm1, %xmm0
	cvttsd2sil	%xmm0, %r10d
	movapd	%xmm0, %xmm1
	cvtsi2sdl	%r10d, %xmm2
	subsd	%xmm2, %xmm1
	testl	%r12d, %r12d
	jle	.L16
	leal	-1(%r13), %eax
	movl	44(%rsp), %edi
	cltq
	movl	80(%rsp,%rax,4), %r11d
	movl	%edi, %ecx
	movl	%r11d, %esi
	sarl	%cl, %esi
	addl	%esi, %r10d
	sall	%cl, %esi
	movzbl	56(%rsp), %ecx
	subl	%esi, %r11d
	movl	%r11d, 80(%rsp,%rax,4)
	sarl	%cl, %r11d
	testl	%r11d, %r11d
	jg	.L176
.L18:
	pxor	%xmm0, %xmm0
	ucomisd	%xmm0, %xmm1
	jp	.L33
	jne	.L33
	movl	40(%rsp), %edi
	cmpl	%edi, %r13d
	jle	.L35
	leaq	0(,%r9,4), %rcx
	leaq	0(%rbp,%rcx), %rax
	leaq	76(%rsp,%rcx), %rsi
	movl	%r13d, %ecx
	subl	%edi, %ecx
	movq	%rax, %rdi
	subl	$1, %ecx
	salq	$2, %rcx
	subq	%rcx, %rsi
	xorl	%ecx, %ecx
	subq	%rsi, %rdi
	andl	$4, %edi
	je	.L36
	movl	-4(%rax), %ecx
	subq	$4, %rax
	cmpq	%rsi, %rax
	je	.L163
	.p2align 4,,10
	.p2align 3
.L36:
	orl	-4(%rax), %ecx
	subq	$8, %rax
	orl	(%rax), %ecx
	cmpq	%rsi, %rax
	jne	.L36
.L163:
	testl	%ecx, %ecx
	jne	.L37
.L35:
	movq	24(%rsp), %rax
	movl	80(%rsp,%rax,4), %edi
	testl	%edi, %edi
	jne	.L38
	movq	32(%rsp), %rax
	movl	$1, %edi
	.p2align 4,,10
	.p2align 3
.L39:
	movl	-8(%rax), %esi
	subq	$4, %rax
	addl	$1, %edi
	testl	%esi, %esi
	je	.L39
	addl	%r13d, %edi
	addl	$1, %r13d
.L41:
	movl	8(%rsp), %edx
	movslq	%r13d, %rcx
	movslq	%r14d, %rax
	leaq	ipio2(%rip), %r11
	addq	%rcx, %rax
	leal	(%rdx,%r13), %r10d
	movq	16(%rsp), %rdx
	leaq	160(%rsp,%rax,8), %rsi
	movslq	%r10d, %r10
	leaq	(%rdx,%r9), %r13
	subq	%r9, %r10
	subq	%r13, %rax
	leaq	(%r11,%r10,4), %r11
	leaq	480(%rsp), %r10
	movq	%rax, %r9
	.p2align 4,,10
	.p2align 3
.L44:
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-4(%r11,%rcx,4), %xmm0
	movsd	%xmm0, (%rsi,%r9,8)
	testl	%r14d, %r14d
	js	.L89
	movq	%rsi, %rdx
	movq	%r15, %rax
	pxor	%xmm1, %xmm1
	.p2align 4,,10
	.p2align 3
.L43:
	movsd	(%rax), %xmm0
	mulsd	(%rdx), %xmm0
	addq	$8, %rax
	subq	$8, %rdx
	addsd	%xmm0, %xmm1
	cmpq	%rbx, %rax
	jne	.L43
.L42:
	movsd	%xmm1, (%r10,%rcx,8)
	addq	$1, %rcx
	addq	$8, %rsi
	cmpl	%ecx, %edi
	jge	.L44
	movl	%edi, %r13d
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L89:
	pxor	%xmm1, %xmm1
	jmp	.L42
.L16:
	jne	.L19
	leal	-1(%r13), %eax
	cltq
	movl	80(%rsp,%rax,4), %r11d
	sarl	$23, %r11d
	testl	%r11d, %r11d
	jle	.L18
	addl	$1, %r10d
	testl	%r13d, %r13d
	jle	.L24
.L22:
	movl	0(%rbp), %esi
	movq	%rbp, %rax
	xorl	%ecx, %ecx
.L28:
	testl	%esi, %esi
	je	.L25
	movl	$16777216, %edi
	subl	%esi, %edi
	movl	%edi, (%rax)
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L177:
	movl	$16777215, %edx
	subl	(%rax), %edx
	movl	%edx, (%rax)
.L27:
	addl	$1, %ecx
	addq	$4, %rax
	cmpl	%ecx, %r13d
	jg	.L177
	movl	$1, %esi
.L26:
	testl	%r12d, %r12d
	jle	.L29
	cmpl	$1, %r12d
	je	.L30
.L178:
	cmpl	$2, %r12d
	jne	.L29
	leal	-1(%r13), %eax
	cltq
	andl	$4194303, 80(%rsp,%rax,4)
.L29:
	cmpl	$2, %r11d
	jne	.L18
	movsd	.LC6(%rip), %xmm6
	subsd	%xmm1, %xmm6
	movapd	%xmm6, %xmm1
	testl	%esi, %esi
	je	.L18
	movsd	.LC6(%rip), %xmm0
	movl	%r12d, %edi
	movq	%r9, 72(%rsp)
	movl	%r11d, 68(%rsp)
	movl	%r10d, 64(%rsp)
	movsd	%xmm6, (%rsp)
	call	scalbn@PLT
	movsd	(%rsp), %xmm1
	movl	64(%rsp), %r10d
	movsd	.LC1(%rip), %xmm4
	movsd	.LC2(%rip), %xmm3
	subsd	%xmm0, %xmm1
	movl	68(%rsp), %r11d
	movq	72(%rsp), %r9
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L25:
	addl	$1, %ecx
	addq	$4, %rax
	cmpl	%ecx, %r13d
	jle	.L26
	movl	(%rax), %esi
	jmp	.L28
.L19:
	xorl	%r11d, %r11d
	comisd	.LC8(%rip), %xmm1
	jb	.L18
	addl	$1, %r10d
	movl	$2, %r11d
	testl	%r13d, %r13d
	jg	.L22
	movsd	.LC6(%rip), %xmm6
	subsd	%xmm1, %xmm6
	movapd	%xmm6, %xmm1
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L176:
	addl	$1, %r10d
	xorl	%esi, %esi
	testl	%r13d, %r13d
	jg	.L22
	cmpl	$1, %r12d
	jne	.L178
.L30:
	leal	-1(%r13), %eax
	cltq
	andl	$8388607, 80(%rsp,%rax,4)
	jmp	.L29
.L38:
	addl	$1, %r13d
	movl	%r13d, %edi
	jmp	.L41
.L84:
	movl	$0, 8(%rsp)
	movl	$-24, %edx
	jmp	.L2
.L33:
	movl	%r12d, %r15d
	movl	40(%rsp), %r8d
	movq	48(%rsp), %rax
	movl	%r13d, %r12d
	movl	60(%rsp), %esi
	movl	%r15d, %edi
	movapd	%xmm1, %xmm0
	movl	%r10d, 32(%rsp)
	negl	%edi
	movl	%r8d, 24(%rsp)
	movl	%r11d, 16(%rsp)
	movq	%rax, 8(%rsp)
	movl	%esi, 40(%rsp)
	movq	%r9, (%rsp)
	call	scalbn@PLT
	movq	(%rsp), %r9
	movl	40(%rsp), %esi
	movsd	.LC2(%rip), %xmm3
	movq	8(%rsp), %rax
	movl	16(%rsp), %r11d
	movl	24(%rsp), %r8d
	comisd	%xmm3, %xmm0
	movl	32(%rsp), %r10d
	jb	.L155
	movsd	.LC1(%rip), %xmm2
	pxor	%xmm1, %xmm1
	addl	$1, %r12d
	addl	$24, %r15d
	mulsd	%xmm0, %xmm2
	cvttsd2sil	%xmm2, %ecx
	cvtsi2sdl	%ecx, %xmm1
	mulsd	%xmm3, %xmm1
	subsd	%xmm1, %xmm0
	unpcklpd	%xmm2, %xmm0
	cvttpd2dq	%xmm0, %xmm0
	movq	%xmm0, 80(%rsp,%r9,4)
.L45:
	movsd	.LC6(%rip), %xmm0
	movl	%r15d, %edi
	movl	%esi, 24(%rsp)
	movq	%rax, 16(%rsp)
	movl	%r11d, 8(%rsp)
	movl	%r10d, (%rsp)
	movl	%r8d, 40(%rsp)
	call	scalbn@PLT
	testl	%r12d, %r12d
	movl	(%rsp), %r10d
	movl	24(%rsp), %esi
	movl	8(%rsp), %r11d
	movq	16(%rsp), %rax
	movapd	%xmm0, %xmm1
	js	.L49
	movslq	%r12d, %r13
	movsd	.LC1(%rip), %xmm2
	movl	40(%rsp), %r8d
	leaq	480(%rsp), %rdi
	movq	%r13, %rcx
	.p2align 4,,10
	.p2align 3
.L50:
	pxor	%xmm0, %xmm0
	cvtsi2sdl	0(%rbp,%rcx,4), %xmm0
	mulsd	%xmm1, %xmm0
	mulsd	%xmm2, %xmm1
	movsd	%xmm0, (%rdi,%rcx,8)
	subq	$1, %rcx
	testl	%ecx, %ecx
	jns	.L50
	leaq	0(,%r13,8), %rcx
	xorl	%ebp, %ebp
	leaq	320(%rsp), %r14
	addq	%rcx, %rdi
	leaq	PIo2(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L51:
	movl	%r8d, %r9d
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	movl	%ebp, %r15d
	orl	%ebp, %r9d
	jns	.L53
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L179:
	addq	$1, %rdx
	cmpl	%edx, %r15d
	jl	.L52
.L53:
	movsd	(%rbx,%rdx,8), %xmm0
	mulsd	(%rdi,%rdx,8), %xmm0
	leal	1(%rdx), %r9d
	addsd	%xmm0, %xmm1
	cmpl	%r9d, %r8d
	jge	.L179
.L52:
	movsd	%xmm1, (%r14,%rbp,8)
	leaq	1(%rbp), %rdx
	subq	$8, %rdi
	cmpq	%r13, %rbp
	je	.L54
	movq	%rdx, %rbp
	jmp	.L51
.L37:
	movl	%r12d, %r15d
	movl	%r13d, %r12d
	movl	40(%rsp), %r8d
	movl	60(%rsp), %esi
	subl	$1, %r12d
	movq	48(%rsp), %rax
	subl	$24, %r15d
	movslq	%r12d, %rcx
	movl	80(%rsp,%rcx,4), %ecx
	testl	%ecx, %ecx
	jne	.L45
	leaq	0(%rbp,%r9,4), %rcx
.L46:
	movl	-8(%rcx), %edx
	subq	$4, %rcx
	subl	$1, %r12d
	subl	$24, %r15d
	testl	%edx, %edx
	je	.L46
	jmp	.L45
.L54:
	cmpl	$2, %esi
	jg	.L55
	testl	%esi, %esi
	jg	.L56
	jne	.L60
	addq	%rcx, %r14
	leaq	312(%rsp,%rcx), %rdx
	salq	$3, %rbp
	pxor	%xmm0, %xmm0
	subq	%rbp, %rdx
	movq	%r14, %rcx
	subq	%rdx, %rcx
	andl	$8, %ecx
	je	.L64
	addsd	(%r14), %xmm0
	subq	$8, %r14
	cmpq	%r14, %rdx
	je	.L82
.L64:
	addsd	(%r14), %xmm0
	subq	$16, %r14
	addsd	8(%r14), %xmm0
	cmpq	%r14, %rdx
	jne	.L64
.L82:
	testl	%r11d, %r11d
	jne	.L180
.L65:
	movsd	%xmm0, (%rax)
.L60:
	addq	$648, %rsp
	movl	%r10d, %eax
	popq	%rbx
	andl	$7, %eax
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L155:
	cvttsd2sil	%xmm0, %ecx
	movl	%ecx, 80(%rsp,%r9,4)
	jmp	.L45
.L56:
	leaq	(%r14,%rcx), %rdx
	salq	$3, %rbp
	leaq	312(%rsp,%rcx), %rcx
	subq	%rbp, %rcx
	movq	%rdx, %rsi
	pxor	%xmm1, %xmm1
	subq	%rcx, %rsi
	andl	$8, %esi
	je	.L66
	addsd	(%rdx), %xmm1
	subq	$8, %rdx
	cmpq	%rdx, %rcx
	je	.L158
.L66:
	addsd	(%rdx), %xmm1
	subq	$16, %rdx
	addsd	8(%rdx), %xmm1
	cmpq	%rdx, %rcx
	jne	.L66
.L158:
	movsd	320(%rsp), %xmm0
	subsd	%xmm1, %xmm0
	testl	%r11d, %r11d
	jne	.L71
	movsd	%xmm1, (%rax)
	testl	%r12d, %r12d
	je	.L69
.L73:
	leal	-1(%r12), %ecx
	addsd	8(%r14), %xmm0
	movl	$2, %edx
	andl	$1, %ecx
	cmpl	$2, %r12d
	jl	.L159
	testl	%ecx, %ecx
	je	.L72
	addsd	16(%r14), %xmm0
	movl	$3, %edx
	cmpl	$3, %r12d
	jl	.L159
.L72:
	addsd	(%r14,%rdx,8), %xmm0
	addsd	8(%r14,%rdx,8), %xmm0
	addq	$2, %rdx
	cmpl	%edx, %r12d
	jge	.L72
.L159:
	testl	%r11d, %r11d
	je	.L69
	movq	.LC9(%rip), %xmm2
.L70:
	xorpd	%xmm2, %xmm0
.L69:
	movsd	%xmm0, 8(%rax)
	jmp	.L60
.L55:
	cmpl	$3, %esi
	jne	.L60
	testl	%r12d, %r12d
	je	.L62
	addq	%rcx, %r14
	leal	-1(%r12), %edx
	leaq	312(%rsp,%rcx), %rcx
	salq	$3, %rdx
	movq	%rcx, %rdi
	movsd	(%r14), %xmm1
	movq	%r14, %rsi
	subq	%rdx, %rdi
	movq	%r14, %rdx
.L74:
	movsd	-8(%rdx), %xmm0
	movapd	%xmm1, %xmm2
	subq	$8, %rdx
	addsd	%xmm0, %xmm1
	subsd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	movapd	%xmm1, %xmm2
	unpcklpd	%xmm0, %xmm2
	movups	%xmm2, (%rdx)
	cmpq	%rdx, %rdi
	jne	.L74
	cmpl	$1, %r12d
	je	.L62
	leal	-2(%r12), %edx
	movsd	(%r14), %xmm1
	salq	$3, %rdx
	subq	%rdx, %rcx
	movq	%r14, %rdx
.L76:
	movsd	-8(%rdx), %xmm0
	movapd	%xmm1, %xmm2
	subq	$8, %rdx
	addsd	%xmm0, %xmm1
	subsd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	movapd	%xmm1, %xmm2
	unpcklpd	%xmm0, %xmm2
	movups	%xmm2, (%rdx)
	cmpq	%rcx, %rdx
	jne	.L76
	movq	%r14, %rdx
	pxor	%xmm0, %xmm0
	subq	%rcx, %rdx
	andl	$8, %edx
	je	.L77
	leaq	-8(%r14), %rsi
	addsd	(%r14), %xmm0
	cmpq	%rcx, %rsi
	je	.L78
.L77:
	addsd	(%rsi), %xmm0
	subq	$16, %rsi
	addsd	8(%rsi), %xmm0
	cmpq	%rcx, %rsi
	jne	.L77
.L78:
	movapd	320(%rsp), %xmm1
	testl	%r11d, %r11d
	jne	.L79
	movups	%xmm1, (%rax)
	movsd	%xmm0, 16(%rax)
	jmp	.L60
.L79:
	movsd	.LC10(%rip), %xmm2
	xorpd	.LC9(%rip), %xmm0
	unpcklpd	%xmm2, %xmm2
	movsd	%xmm0, 16(%rax)
	xorpd	%xmm2, %xmm1
	movups	%xmm1, (%rax)
	jmp	.L60
.L180:
	xorpd	.LC9(%rip), %xmm0
	jmp	.L65
.L71:
	movq	.LC9(%rip), %xmm2
	xorpd	%xmm2, %xmm1
	movsd	%xmm1, (%rax)
	testl	%r12d, %r12d
	jne	.L73
	jmp	.L70
	.p2align 4,,10
	.p2align 3
.L175:
	movq	%rdi, 16(%rsp)
	jmp	.L4
.L24:
	cmpl	$2, %r11d
	jne	.L18
	movsd	.LC6(%rip), %xmm7
	subsd	%xmm1, %xmm7
	movapd	%xmm7, %xmm1
	jmp	.L18
.L49:
	cmpl	$2, %esi
	jg	.L80
	testl	%esi, %esi
	jg	.L81
	pxor	%xmm0, %xmm0
	je	.L82
	jmp	.L60
.L80:
	cmpl	$3, %esi
	jne	.L60
.L62:
	pxor	%xmm0, %xmm0
	jmp	.L78
.L81:
	movsd	320(%rsp), %xmm0
	testl	%r11d, %r11d
	jne	.L68
	movq	$0x000000000, (%rax)
	jmp	.L69
.L68:
	movq	.LC10(%rip), %rsi
	movq	.LC9(%rip), %xmm2
	movq	%rsi, (%rax)
	jmp	.L70
	.size	__musl_rem_pio2_large, .-__musl_rem_pio2_large
	.section	.rodata
	.align 32
	.type	PIo2, @object
	.size	PIo2, 64
PIo2:
	.long	1073741824
	.long	1073291771
	.long	0
	.long	1047807021
	.long	-2147483648
	.long	1022903960
	.long	1610612736
	.long	997772369
	.long	-2147483648
	.long	972036995
	.long	1073741824
	.long	947528992
	.long	-2147483648
	.long	920879650
	.long	0
	.long	896135965
	.align 32
	.type	ipio2, @object
	.size	ipio2, 2760
ipio2:
	.long	10680707
	.long	7228996
	.long	1387004
	.long	2578385
	.long	16069853
	.long	12639074
	.long	9804092
	.long	4427841
	.long	16666979
	.long	11263675
	.long	12935607
	.long	2387514
	.long	4345298
	.long	14681673
	.long	3074569
	.long	13734428
	.long	16653803
	.long	1880361
	.long	10960616
	.long	8533493
	.long	3062596
	.long	8710556
	.long	7349940
	.long	6258241
	.long	3772886
	.long	3769171
	.long	3798172
	.long	8675211
	.long	12450088
	.long	3874808
	.long	9961438
	.long	366607
	.long	15675153
	.long	9132554
	.long	7151469
	.long	3571407
	.long	2607881
	.long	12013382
	.long	4155038
	.long	6285869
	.long	7677882
	.long	13102053
	.long	15825725
	.long	473591
	.long	9065106
	.long	15363067
	.long	6271263
	.long	9264392
	.long	5636912
	.long	4652155
	.long	7056368
	.long	13614112
	.long	10155062
	.long	1944035
	.long	9527646
	.long	15080200
	.long	6658437
	.long	6231200
	.long	6832269
	.long	16767104
	.long	5075751
	.long	3212806
	.long	1398474
	.long	7579849
	.long	6349435
	.long	12618859
	.long	4703257
	.long	12806093
	.long	14477321
	.long	2786137
	.long	12875403
	.long	9837734
	.long	14528324
	.long	13719321
	.long	343717
	.long	16713477
	.long	4161075
	.long	15217346
	.long	14569368
	.long	3308987
	.long	12795174
	.long	15690526
	.long	6224031
	.long	3809077
	.long	13300351
	.long	1935345
	.long	2199676
	.long	8135786
	.long	16412373
	.long	7810352
	.long	4406037
	.long	12981429
	.long	10295747
	.long	12764333
	.long	4279596
	.long	6094860
	.long	4619654
	.long	2978275
	.long	10143387
	.long	25139
	.long	8180404
	.long	9938868
	.long	13980983
	.long	16137943
	.long	1577123
	.long	16545357
	.long	2792804
	.long	11261808
	.long	16284771
	.long	5746810
	.long	15144215
	.long	5654976
	.long	14276155
	.long	3703975
	.long	13312804
	.long	7834326
	.long	2315354
	.long	12132096
	.long	1772273
	.long	14667289
	.long	16724383
	.long	6954598
	.long	6379417
	.long	4717484
	.long	14188414
	.long	12018978
	.long	9037874
	.long	6340582
	.long	13485295
	.long	603756
	.long	13909853
	.long	14147094
	.long	14564184
	.long	9608158
	.long	2630354
	.long	15238696
	.long	5069026
	.long	3328710
	.long	1499912
	.long	13336032
	.long	5292055
	.long	10952179
	.long	6021144
	.long	3412782
	.long	6427267
	.long	84099
	.long	6000373
	.long	8368301
	.long	15919390
	.long	4409928
	.long	13854480
	.long	14212522
	.long	4349870
	.long	13525354
	.long	10758154
	.long	11835859
	.long	15902214
	.long	8353628
	.long	8635043
	.long	8928353
	.long	7893898
	.long	5934255
	.long	12441455
	.long	6530605
	.long	13352948
	.long	15696269
	.long	6799654
	.long	4573781
	.long	3594698
	.long	13805608
	.long	9265602
	.long	7850258
	.long	1320452
	.long	10176018
	.long	12868036
	.long	4507080
	.long	9548365
	.long	15931136
	.long	11355092
	.long	15026473
	.long	1103357
	.long	16563712
	.long	13407262
	.long	15650416
	.long	16072211
	.long	8450540
	.long	12838835
	.long	2685127
	.long	9700755
	.long	4092353
	.long	11733294
	.long	15942923
	.long	10228360
	.long	8069291
	.long	10466606
	.long	12751431
	.long	3093115
	.long	7165196
	.long	9480050
	.long	2090859
	.long	9882417
	.long	4855417
	.long	14842177
	.long	9035764
	.long	9934056
	.long	8709858
	.long	9908633
	.long	7073160
	.long	3563359
	.long	982459
	.long	11835976
	.long	7119975
	.long	4354673
	.long	3300749
	.long	12064159
	.long	648636
	.long	2437517
	.long	3765495
	.long	1836336
	.long	68621
	.long	6817867
	.long	5828140
	.long	9480775
	.long	190324
	.long	2414269
	.long	10911223
	.long	7489646
	.long	15668895
	.long	10917006
	.long	16159156
	.long	5329873
	.long	15862479
	.long	3381280
	.long	8276981
	.long	6841266
	.long	6242013
	.long	220480
	.long	8358277
	.long	2708053
	.long	12608567
	.long	1103981
	.long	3295282
	.long	7687259
	.long	13922638
	.long	7230533
	.long	12650763
	.long	6944042
	.long	13985300
	.long	10290983
	.long	5243997
	.long	14367668
	.long	12941034
	.long	1571207
	.long	8219465
	.long	12199709
	.long	2714006
	.long	11324614
	.long	5510317
	.long	7004816
	.long	9034120
	.long	5272108
	.long	12493828
	.long	9701239
	.long	7352563
	.long	2620416
	.long	11039210
	.long	4833894
	.long	4055140
	.long	8641943
	.long	9912227
	.long	16618563
	.long	9209357
	.long	14565681
	.long	10303890
	.long	9203933
	.long	15185687
	.long	3923720
	.long	2832149
	.long	10518620
	.long	9666650
	.long	9572624
	.long	14215183
	.long	11501676
	.long	4980699
	.long	1019960
	.long	7739481
	.long	1418594
	.long	12307297
	.long	12159431
	.long	12402704
	.long	324306
	.long	2585929
	.long	16168683
	.long	12264155
	.long	11146250
	.long	3090057
	.long	7766884
	.long	3357449
	.long	1741838
	.long	11156049
	.long	12755741
	.long	11464111
	.long	1189468
	.long	5096045
	.long	10254893
	.long	9918144
	.long	8601347
	.long	16183305
	.long	9191467
	.long	10039661
	.long	504889
	.long	1384460
	.long	6013912
	.long	12882677
	.long	4959686
	.long	10865230
	.long	13449127
	.long	3582438
	.long	9736875
	.long	6832861
	.long	14574361
	.long	15699062
	.long	5409640
	.long	3660796
	.long	11248046
	.long	3216863
	.long	10595840
	.long	14351116
	.long	6704484
	.long	11994605
	.long	3171625
	.long	12539479
	.long	3866439
	.long	12188010
	.long	15974005
	.long	14652200
	.long	3178667
	.long	16157798
	.long	1428228
	.long	402170
	.long	1959129
	.long	10793789
	.long	9378647
	.long	642358
	.long	15286862
	.long	10796563
	.long	11871027
	.long	1747696
	.long	11035983
	.long	10863058
	.long	999179
	.long	13465691
	.long	7797027
	.long	297851
	.long	7477129
	.long	5482182
	.long	14839407
	.long	60399
	.long	5786267
	.long	12049092
	.long	12215978
	.long	13619062
	.long	1901265
	.long	3010993
	.long	12687756
	.long	7843267
	.long	14305414
	.long	10509815
	.long	16023750
	.long	3141804
	.long	10153181
	.long	12344383
	.long	7200464
	.long	2082704
	.long	11983658
	.long	3810723
	.long	10137344
	.long	9655213
	.long	284598
	.long	11808041
	.long	8290379
	.long	10946522
	.long	961142
	.long	10574203
	.long	2757142
	.long	2996188
	.long	16639482
	.long	16702345
	.long	16629385
	.long	7108324
	.long	16558342
	.long	7372862
	.long	1404549
	.long	16746493
	.long	474664
	.long	3368801
	.long	8788010
	.long	15383885
	.long	11528115
	.long	7237007
	.long	3762069
	.long	6012721
	.long	4773764
	.long	1498928
	.long	4402631
	.long	3498277
	.long	13529289
	.long	12110640
	.long	16608447
	.long	10616996
	.long	14969861
	.long	10542426
	.long	4681505
	.long	13767266
	.long	8674489
	.long	4809072
	.long	14702187
	.long	86681
	.long	3626320
	.long	12047646
	.long	12906803
	.long	6254099
	.long	14954589
	.long	11087493
	.long	12825117
	.long	3551905
	.long	10794760
	.long	13939178
	.long	2225942
	.long	14969231
	.long	7864103
	.long	8389388
	.long	2965645
	.long	10538319
	.long	10069280
	.long	13869747
	.long	679215
	.long	4389300
	.long	13359633
	.long	13680253
	.long	12704667
	.long	12392363
	.long	8495818
	.long	6056456
	.long	1529134
	.long	5570599
	.long	15733887
	.long	8783841
	.long	6556436
	.long	9257366
	.long	14597767
	.long	2817498
	.long	11937131
	.long	3443067
	.long	16708357
	.long	10403769
	.long	5204584
	.long	11020874
	.long	5948495
	.long	12384301
	.long	9984727
	.long	9816052
	.long	9260301
	.long	10893856
	.long	6248356
	.long	11616020
	.long	9779328
	.long	73932
	.long	8838513
	.long	11984585
	.long	16081087
	.long	1140045
	.long	7014145
	.long	11317388
	.long	13680818
	.long	4740433
	.long	981790
	.long	12808853
	.long	3868323
	.long	3489984
	.long	8117254
	.long	13387232
	.long	16394574
	.long	13159126
	.long	4322280
	.long	14574716
	.long	14181531
	.long	3260121
	.long	12818340
	.long	13916279
	.long	12968809
	.long	1301232
	.long	3947194
	.long	4593734
	.long	6255957
	.long	16104914
	.long	13013614
	.long	6106796
	.long	15549454
	.long	4341276
	.long	8897633
	.long	15334697
	.long	15980263
	.long	13270050
	.long	3510639
	.long	12967944
	.long	9295871
	.long	14838382
	.long	13041072
	.long	12650643
	.long	7626108
	.long	11709803
	.long	10317517
	.long	8090174
	.long	6951366
	.long	11128823
	.long	14644009
	.long	12241333
	.long	5308599
	.long	897762
	.long	2407028
	.long	6323685
	.long	9099380
	.long	2888973
	.long	792705
	.long	9725566
	.long	1452289
	.long	7764639
	.long	12516861
	.long	15680854
	.long	3571417
	.long	1300972
	.long	12171915
	.long	16553924
	.long	2598961
	.long	12807921
	.long	3589524
	.long	5679320
	.long	11905204
	.long	969935
	.long	2984210
	.long	3430255
	.long	9000492
	.long	14929561
	.long	12132566
	.long	11165291
	.long	10234430
	.long	13393681
	.long	4852733
	.long	16512225
	.long	7158670
	.long	2918114
	.long	8705257
	.long	11121916
	.long	13758191
	.long	13186350
	.long	6371631
	.long	4464952
	.long	13162779
	.long	720001
	.long	6966011
	.long	14162991
	.long	8696915
	.long	9214286
	.long	13378132
	.long	14439722
	.long	14075584
	.long	9836811
	.long	12087322
	.long	6591849
	.long	6314534
	.long	15618623
	.long	987519
	.long	1160692
	.long	16108540
	.long	2997300
	.long	15645748
	.long	13393384
	.long	6315741
	.long	10194535
	.long	15676306
	.long	12064713
	.long	10180705
	.long	12343265
	.long	13009745
	.long	1064664
	.long	4747741
	.long	14490669
	.long	10557615
	.long	4598817
	.long	14152537
	.long	9992921
	.long	12604574
	.long	16418383
	.long	16516694
	.long	11434469
	.long	3547785
	.long	2272568
	.long	14455655
	.long	11200597
	.long	3679874
	.long	10217418
	.long	10751313
	.long	11613081
	.long	972713
	.long	4719977
	.long	15774309
	.long	10979455
	.long	9915528
	.long	3592697
	.long	11768353
	.long	4883067
	.long	2215832
	.long	14458688
	.long	5588956
	.long	3831009
	.long	4385639
	.long	14654974
	.long	6280286
	.long	10774395
	.long	8039610
	.long	10679893
	.long	2328619
	.long	5618241
	.long	552537
	.long	8792609
	.long	8603449
	.long	15131529
	.long	13934309
	.long	4258633
	.long	15292159
	.long	13242140
	.long	9066949
	.long	2882196
	.long	12960211
	.long	13616399
	.long	11426523
	.long	8832327
	.long	6439813
	.long	3900961
	.long	9730348
	.long	8872208
	.long	8080426
	.long	1715328
	.long	1228611
	.long	9447048
	.long	8993912
	.long	14992552
	.long	8117221
	.long	12729028
	.long	15397926
	.long	9070583
	.long	12554765
	.long	2859877
	.long	11637565
	.long	752829
	.long	14438820
	.long	6544679
	.long	14541161
	.long	1676442
	.long	9775528
	.long	2674280
	.long	11857161
	.long	2137924
	.long	13277262
	.long	6521456
	.long	2325630
	.long	3324175
	.long	9368999
	.long	15160852
	.long	586017
	.long	2792885
	.long	5078639
	.long	5314981
	.long	11270581
	.long	14081922
	.long	6413718
	.long	144918
	.long	10435268
	.long	10592899
	.long	7204210
	.long	8031545
	.long	11122818
	.long	6042219
	.long	5973830
	.long	15545344
	.long	7798994
	.long	5633276
	.long	5069057
	.long	8417760
	.align 16
	.type	init_jk, @object
	.size	init_jk, 16
init_jk:
	.long	3
	.long	4
	.long	4
	.long	6
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1047527424
	.align 8
.LC2:
	.long	0
	.long	1097859072
	.align 8
.LC3:
	.long	0
	.long	1069547520
	.align 8
.LC4:
	.long	0
	.long	1127219200
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC5:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC6:
	.long	0
	.long	1072693248
	.align 8
.LC7:
	.long	0
	.long	1075838976
	.align 8
.LC8:
	.long	0
	.long	1071644672
	.section	.rodata.cst16
	.align 16
.LC9:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.set	.LC10,.LC9
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

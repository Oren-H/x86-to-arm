	.file	"mathlib.c"
	.text
	.p2align 4
	.type	any, @function
any:
	movq	state(%rip), %rcx
	leal	1(%rdi,%rdi), %r8d
	movabsq	$6364136223846793005, %rdx
	movabsq	$1442695040888963407, %rax
	movslq	%r8d, %r8
	imulq	%rdx, %rcx
	addq	%rax, %rcx
	movq	%rcx, %rsi
	shrq	$29, %rsi
	xorq	%rcx, %rsi
	imulq	%rdx, %rcx
	xorl	%edx, %edx
	addq	%rax, %rcx
	movq	%rsi, %rax
	shrq	$52, %rax
	movq	%rcx, state(%rip)
	divq	%r8
	movq	%rcx, %rax
	shrq	$29, %rax
	xorq	%rcx, %rax
	movabsq	$4503599627370495, %rcx
	salq	$63, %rax
	andq	%rcx, %rsi
	orq	%rsi, %rax
	subl	%edi, %edx
	addl	$1023, %edx
	salq	$52, %rdx
	orq	%rax, %rdx
	movq	%rdx, %xmm0
	ret
	.size	any, .-any
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"%s(%a) = %a\n"
.LC2:
	.string	"%s(%a, %a) = %a\n"
.LC3:
	.string	"%s(%d, %a) = %a\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC4:
	.string	"lgamma_r(%a) = %a with sign %d; lgamma gives %a and signgam %d\n"
	.align 8
.LC5:
	.string	"sincos(%a) = %a %a, sincosf %a %a\n"
	.section	.rodata.str1.1
.LC8:
	.string	"by name %a\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	leaq	ones(%rip), %r13
	pushq	%r12
	leaq	448(%r13), %r14
	pushq	%rbp
	pushq	%rbx
	leaq	.LC1(%rip), %rbx
	subq	$88, %rsp
	.p2align 4,,10
	.p2align 3
.L4:
	leaq	edges(%rip), %rax
	movq	%rax, 16(%rsp)
	movq	%rax, %r15
	.p2align 4,,10
	.p2align 3
.L5:
	movsd	(%r15), %xmm2
	movq	8(%r13), %rbp
	addq	$8, %r15
	movapd	%xmm2, %xmm0
	movsd	%xmm2, 8(%rsp)
	call	*%rbp
	movq	0(%r13), %r12
	movsd	8(%rsp), %xmm2
	movq	%rbx, %rsi
	movapd	%xmm0, %xmm1
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	movq	%r12, %rdx
	call	__printf_chk@PLT
	leaq	472+edges(%rip), %rax
	cmpq	%rax, %r15
	jne	.L5
	xorl	%r15d, %r15d
	.p2align 4,,10
	.p2align 3
.L8:
	cmpl	$29, %r15d
	jle	.L6
	movl	$40, %edi
	addl	$1, %r15d
	call	any
	movsd	%xmm0, 8(%rsp)
	call	*%rbp
	movsd	8(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movapd	%xmm0, %xmm1
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	call	__printf_chk@PLT
	cmpl	$60, %r15d
	jne	.L8
	addq	$16, %r13
	cmpq	%r14, %r13
	jne	.L4
	movq	16(%rsp), %r8
	leaq	twos(%rip), %r14
	leaq	480(%r8), %r13
	movq	%r8, 32(%rsp)
	movq	%r13, 24(%rsp)
.L9:
	movq	32(%rsp), %r15
	.p2align 4,,10
	.p2align 3
.L16:
	movq	32(%rsp), %r13
	.p2align 4,,10
	.p2align 3
.L10:
	movsd	0(%r13), %xmm1
	movsd	(%r15), %xmm3
	addq	$24, %r13
	movq	8(%r14), %rbp
	movsd	%xmm1, 16(%rsp)
	movapd	%xmm3, %xmm0
	movsd	%xmm3, 8(%rsp)
	call	*%rbp
	movq	(%r14), %r12
	movsd	8(%rsp), %xmm3
	movl	$2, %edi
	movsd	16(%rsp), %xmm1
	movapd	%xmm0, %xmm2
	movl	$3, %eax
	leaq	.LC2(%rip), %rsi
	movapd	%xmm3, %xmm0
	movq	%r12, %rdx
	call	__printf_chk@PLT
	movq	24(%rsp), %rax
	cmpq	%rax, %r13
	jne	.L10
	addq	$24, %r15
	cmpq	%rax, %r15
	jne	.L16
	xorl	%r15d, %r15d
	.p2align 4,,10
	.p2align 3
.L11:
	cmpl	$49, %r15d
	jg	.L12
.L70:
	movl	$4, %edi
	addl	$1, %r15d
	call	any
	movq	%xmm0, %r13
	call	any
	movapd	%xmm0, %xmm1
	movsd	%xmm0, 8(%rsp)
	movq	%r13, %xmm0
	call	*%rbp
	movsd	8(%rsp), %xmm1
	movq	%r12, %rdx
	movl	$2, %edi
	movapd	%xmm0, %xmm2
	leaq	.LC2(%rip), %rsi
	movq	%r13, %xmm0
	movl	$3, %eax
	call	__printf_chk@PLT
	cmpl	$49, %r15d
	jle	.L70
.L12:
	movl	$40, %edi
	addl	$1, %r15d
	call	any
	movl	$10, %edi
	movq	%xmm0, %r13
	call	any
	movapd	%xmm0, %xmm1
	movsd	%xmm0, 8(%rsp)
	movq	%r13, %xmm0
	call	*%rbp
	movsd	8(%rsp), %xmm1
	movq	%r12, %rdx
	movl	$2, %edi
	movapd	%xmm0, %xmm2
	leaq	.LC2(%rip), %rsi
	movq	%r13, %xmm0
	movl	$3, %eax
	call	__printf_chk@PLT
	cmpl	$100, %r15d
	jne	.L11
	addq	$16, %r14
	leaq	48+twos(%rip), %rax
	cmpq	%rax, %r14
	jne	.L9
	movq	32(%rsp), %r8
	leaq	onesf(%rip), %r14
	leaq	44+edgesf(%rip), %r15
	movq	%r8, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L22:
	movq	16(%rsp), %r13
	.p2align 4,,10
	.p2align 3
.L17:
	pxor	%xmm2, %xmm2
	movq	8(%r14), %rbp
	addq	$8, %r13
	cvtsd2ss	-8(%r13), %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, 8(%rsp)
	call	*%rbp
	movq	(%r14), %r12
	movss	8(%rsp), %xmm2
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	movq	%r12, %rdx
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	leaq	472+edges(%rip), %rax
	cmpq	%rax, %r13
	jne	.L17
	leaq	edgesf(%rip), %r13
	.p2align 4,,10
	.p2align 3
.L18:
	movss	0(%r13), %xmm2
	addq	$4, %r13
	movaps	%xmm2, %xmm0
	movss	%xmm2, 8(%rsp)
	call	*%rbp
	movss	8(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpq	%r15, %r13
	jne	.L18
	xorl	%r13d, %r13d
	.p2align 4,,10
	.p2align 3
.L21:
	cmpl	$29, %r13d
	jle	.L19
	movl	$40, %edi
	pxor	%xmm2, %xmm2
	addl	$1, %r13d
	call	any
	cvtsd2ss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, 8(%rsp)
	call	*%rbp
	movss	8(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpl	$60, %r13d
	jne	.L21
	addq	$16, %r14
	leaq	448+onesf(%rip), %rax
	cmpq	%rax, %r14
	jne	.L22
	movq	16(%rsp), %r8
	movq	24(%rsp), %r13
	leaq	twosf(%rip), %r12
	movq	%r8, 32(%rsp)
.L23:
	leaq	24+edges(%rip), %r14
	pxor	%xmm2, %xmm2
	movq	%r14, %rbx
	.p2align 4,,10
	.p2align 3
.L30:
	pxor	%xmm6, %xmm6
	movq	32(%rsp), %r15
	cvtsd2ss	%xmm2, %xmm2
	movss	%xmm2, 24(%rsp)
	cvtss2sd	%xmm2, %xmm6
	movsd	%xmm6, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L24:
	pxor	%xmm1, %xmm1
	movq	8(%r12), %rbp
	movss	24(%rsp), %xmm0
	addq	$24, %r15
	cvtsd2ss	-24(%r15), %xmm1
	movss	%xmm1, 8(%rsp)
	call	*%rbp
	movq	(%r12), %r14
	pxor	%xmm2, %xmm2
	movss	8(%rsp), %xmm1
	cvtss2sd	%xmm0, %xmm2
	movsd	16(%rsp), %xmm0
	movl	$2, %edi
	leaq	.LC2(%rip), %rsi
	movq	%r14, %rdx
	movl	$3, %eax
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpq	%r13, %r15
	jne	.L24
	cmpq	%r13, %rbx
	je	.L52
	movsd	(%rbx), %xmm2
	addq	$24, %rbx
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L19:
	movl	$4, %edi
	pxor	%xmm2, %xmm2
	addl	$1, %r13d
	call	any
	cvtsd2ss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, 8(%rsp)
	call	*%rbp
	movss	8(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L6:
	movl	$4, %edi
	addl	$1, %r15d
	call	any
	movsd	%xmm0, 8(%rsp)
	call	*%rbp
	movsd	8(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movapd	%xmm0, %xmm1
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	call	__printf_chk@PLT
	jmp	.L8
.L52:
	movq	%rbp, %rbx
	movq	%r14, %rbp
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L25:
	cmpl	$49, %r14d
	jle	.L26
	movl	$40, %edi
	pxor	%xmm5, %xmm5
	pxor	%xmm1, %xmm1
	addl	$1, %r14d
	call	any
	movl	$10, %edi
	cvtsd2ss	%xmm0, %xmm5
	call	any
	movd	%xmm5, %r15d
	cvtsd2ss	%xmm0, %xmm1
	movaps	%xmm5, %xmm0
	movss	%xmm1, 8(%rsp)
	call	*%rbx
	movss	8(%rsp), %xmm1
	movd	%r15d, %xmm6
	movq	%rbp, %rdx
	movaps	%xmm0, %xmm2
	leaq	.LC2(%rip), %rsi
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movl	$3, %eax
	cvtss2sd	%xmm6, %xmm0
	cvtss2sd	%xmm2, %xmm2
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpl	$100, %r14d
	jne	.L25
	addq	$16, %r12
	leaq	48+twosf(%rip), %rax
	cmpq	%rax, %r12
	jne	.L23
	movq	32(%rsp), %r8
	leaq	ints(%rip), %r15
	leaq	.LC3(%rip), %rbp
.L36:
	leaq	orders(%rip), %rax
	movq	%r8, 24(%rsp)
	movq	%rax, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L38:
	movq	24(%rsp), %r14
	.p2align 4,,10
	.p2align 3
.L31:
	movq	16(%rsp), %rax
	movsd	(%r14), %xmm2
	addq	$8, %r14
	movq	8(%r15), %r12
	movl	(%rax), %ebx
	movapd	%xmm2, %xmm0
	movsd	%xmm2, 8(%rsp)
	movl	%ebx, %edi
	call	*%r12
	movq	(%r15), %r13
	movsd	8(%rsp), %xmm2
	movl	%ebx, %ecx
	movapd	%xmm0, %xmm1
	movq	%rbp, %rsi
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	movq	%r13, %rdx
	call	__printf_chk@PLT
	leaq	472+edges(%rip), %rax
	cmpq	%rax, %r14
	jne	.L31
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L34:
	cmpl	$9, %r14d
	jle	.L32
	movl	$8, %edi
	addl	$1, %r14d
	call	any
	movl	%ebx, %edi
	movsd	%xmm0, 8(%rsp)
	call	*%r12
	movsd	8(%rsp), %xmm2
	movl	%ebx, %ecx
	movq	%r13, %rdx
	movapd	%xmm0, %xmm1
	movq	%rbp, %rsi
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	call	__printf_chk@PLT
	cmpl	$20, %r14d
	jne	.L34
	addq	$4, 16(%rsp)
	movq	16(%rsp), %rax
	leaq	44+orders(%rip), %rcx
	cmpq	%rax, %rcx
	jne	.L38
	addq	$16, %r15
	leaq	32+ints(%rip), %rax
	movq	24(%rsp), %r8
	cmpq	%rax, %r15
	jne	.L36
	leaq	intsf(%rip), %r15
	movq	%r15, %r14
.L37:
	leaq	orders(%rip), %rax
	movq	%r8, 24(%rsp)
	movq	%rax, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L45:
	movq	24(%rsp), %r15
	.p2align 4,,10
	.p2align 3
.L39:
	movq	16(%rsp), %rax
	pxor	%xmm2, %xmm2
	movq	8(%r14), %r12
	addq	$8, %r15
	cvtsd2ss	-8(%r15), %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, 8(%rsp)
	movl	(%rax), %ebx
	movl	%ebx, %edi
	call	*%r12
	movq	(%r14), %r13
	movss	8(%rsp), %xmm2
	movl	%ebx, %ecx
	movaps	%xmm0, %xmm1
	movq	%rbp, %rsi
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movq	%r13, %rdx
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	leaq	472+edges(%rip), %rax
	cmpq	%rax, %r15
	jne	.L39
	xorl	%r15d, %r15d
	.p2align 4,,10
	.p2align 3
.L42:
	cmpl	$9, %r15d
	jle	.L40
	movl	$8, %edi
	pxor	%xmm2, %xmm2
	addl	$1, %r15d
	call	any
	movl	%ebx, %edi
	cvtsd2ss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, 8(%rsp)
	call	*%r12
	movss	8(%rsp), %xmm2
	movl	%ebx, %ecx
	movq	%r13, %rdx
	movaps	%xmm0, %xmm1
	movq	%rbp, %rsi
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpl	$20, %r15d
	jne	.L42
	addq	$4, 16(%rsp)
	movq	16(%rsp), %rax
	leaq	44+orders(%rip), %rcx
	cmpq	%rax, %rcx
	jne	.L45
	addq	$16, %r14
	leaq	32+intsf(%rip), %rax
	movq	24(%rsp), %r8
	cmpq	%rax, %r14
	jne	.L37
	leaq	56(%rsp), %rbx
	leaq	52(%rsp), %r14
	movq	%rbx, 24(%rsp)
	leaq	.LC4(%rip), %r15
	leaq	72(%rsp), %r13
	movq	%r8, %rbx
	leaq	64(%rsp), %r12
	leaq	60(%rsp), %rbp
	.p2align 4,,10
	.p2align 3
.L44:
	movsd	(%rbx), %xmm5
	movq	%r14, %rdi
	movl	$7, 52(%rsp)
	addq	$8, %rbx
	movapd	%xmm5, %xmm0
	movsd	%xmm5, 8(%rsp)
	call	lgamma_r@PLT
	movl	$7, signgam(%rip)
	movsd	%xmm0, 16(%rsp)
	movsd	8(%rsp), %xmm0
	call	lgamma@PLT
	movl	signgam(%rip), %ecx
	movl	52(%rsp), %edx
	movq	%r15, %rsi
	movapd	%xmm0, %xmm2
	movsd	16(%rsp), %xmm1
	movsd	8(%rsp), %xmm0
	movl	$2, %edi
	movl	$3, %eax
	call	__printf_chk@PLT
	movsd	8(%rsp), %xmm0
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	sincos@PLT
	movq	24(%rsp), %rdi
	movq	%rbp, %rsi
	pxor	%xmm0, %xmm0
	cvtsd2ss	8(%rsp), %xmm0
	call	sincosf@PLT
	movsd	72(%rsp), %xmm2
	movsd	64(%rsp), %xmm1
	pxor	%xmm4, %xmm4
	movsd	8(%rsp), %xmm0
	pxor	%xmm3, %xmm3
	movl	$2, %edi
	leaq	.LC5(%rip), %rsi
	movl	$5, %eax
	cvtss2sd	60(%rsp), %xmm4
	cvtss2sd	56(%rsp), %xmm3
	call	__printf_chk@PLT
	leaq	472+edges(%rip), %rax
	cmpq	%rax, %rbx
	jne	.L44
	movq	$0x000000000, 8(%rsp)
	movl	$40, %r12d
	.p2align 4,,10
	.p2align 3
.L46:
	movl	$3, %edi
	call	any
	movq	%xmm0, %rbx
	call	sin@PLT
	movsd	%xmm0, 16(%rsp)
	movq	%rbx, %xmm0
	call	cos@PLT
	movsd	16(%rsp), %xmm7
	mulsd	%xmm0, %xmm7
	movq	%rbx, %xmm0
	movsd	%xmm7, 16(%rsp)
	call	exp@PLT
	movsd	%xmm0, 24(%rsp)
	movq	%rbx, %xmm0
	call	fabs@PLT
	movsd	.LC6(%rip), %xmm3
	movsd	%xmm0, 40(%rsp)
	addsd	%xmm0, %xmm3
	movapd	%xmm3, %xmm0
	movsd	%xmm3, 32(%rsp)
	call	log@PLT
	movsd	24(%rsp), %xmm1
	movsd	40(%rsp), %xmm2
	mulsd	%xmm0, %xmm1
	movapd	%xmm2, %xmm0
	addsd	16(%rsp), %xmm1
	movsd	%xmm1, 16(%rsp)
	movsd	.LC7(%rip), %xmm1
	call	pow@PLT
	addsd	16(%rsp), %xmm0
	movsd	.LC6(%rip), %xmm1
	movq	%xmm0, %rbp
	movq	%rbx, %xmm0
	call	atan2@PLT
	movq	%rbp, %xmm4
	movq	%rbx, %xmm5
	subsd	%xmm0, %xmm4
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm5, %xmm0
	movsd	%xmm4, 16(%rsp)
	call	sinf@PLT
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	addsd	16(%rsp), %xmm1
	movq	%rbx, %xmm0
	movsd	%xmm1, 16(%rsp)
	call	erf@PLT
	movsd	32(%rsp), %xmm3
	movsd	%xmm0, 24(%rsp)
	movapd	%xmm3, %xmm0
	call	tgamma@PLT
	movsd	24(%rsp), %xmm7
	movsd	16(%rsp), %xmm4
	mulsd	%xmm0, %xmm7
	movq	%rbx, %xmm0
	addsd	%xmm7, %xmm4
	movsd	%xmm4, 16(%rsp)
	call	j0@PLT
	addsd	16(%rsp), %xmm0
	movl	$3, %edi
	movsd	%xmm0, 16(%rsp)
	movq	%rbx, %xmm0
	call	jn@PLT
	addsd	16(%rsp), %xmm0
	movsd	%xmm0, 16(%rsp)
	movq	%rbx, %xmm0
	call	lgamma@PLT
	movsd	16(%rsp), %xmm1
	addsd	%xmm0, %xmm1
	addsd	8(%rsp), %xmm1
	movsd	%xmm1, 8(%rsp)
	subl	$1, %r12d
	jne	.L46
	movsd	8(%rsp), %xmm0
	movl	$2, %edi
	movl	$1, %eax
	leaq	.LC8(%rip), %rsi
	call	__printf_chk@PLT
	addq	$88, %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	movl	$4, %edi
	pxor	%xmm2, %xmm2
	addl	$1, %r15d
	call	any
	movl	%ebx, %edi
	cvtsd2ss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, 8(%rsp)
	call	*%r12
	movss	8(%rsp), %xmm2
	movl	%ebx, %ecx
	movq	%r13, %rdx
	movaps	%xmm0, %xmm1
	movq	%rbp, %rsi
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L32:
	movl	$4, %edi
	addl	$1, %r14d
	call	any
	movl	%ebx, %edi
	movsd	%xmm0, 8(%rsp)
	call	*%r12
	movsd	8(%rsp), %xmm2
	movl	%ebx, %ecx
	movq	%r13, %rdx
	movapd	%xmm0, %xmm1
	movq	%rbp, %rsi
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	call	__printf_chk@PLT
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L26:
	movl	$4, %edi
	pxor	%xmm7, %xmm7
	pxor	%xmm1, %xmm1
	addl	$1, %r14d
	call	any
	cvtsd2ss	%xmm0, %xmm7
	call	any
	movd	%xmm7, %r15d
	cvtsd2ss	%xmm0, %xmm1
	movaps	%xmm7, %xmm0
	movss	%xmm1, 8(%rsp)
	call	*%rbx
	movss	8(%rsp), %xmm1
	movd	%r15d, %xmm4
	movq	%rbp, %rdx
	movaps	%xmm0, %xmm2
	leaq	.LC2(%rip), %rsi
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movl	$3, %eax
	cvtss2sd	%xmm4, %xmm0
	cvtss2sd	%xmm2, %xmm2
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	jmp	.L25
	.size	main, .-main
	.data
	.align 8
	.type	state, @object
	.size	state, 8
state:
	.quad	-7046029254386353131
	.section	.rodata
	.align 32
	.type	edgesf, @object
	.size	edgesf, 44
edgesf:
	.long	2139095039
	.long	-8388609
	.long	8388608
	.long	1
	.long	-2147483647
	.long	1118922342
	.long	1118961664
	.long	-1026569011
	.long	-1026555904
	.long	1
	.long	2123789977
	.align 32
	.type	edges, @object
	.size	edges, 472
edges:
	.long	0
	.long	0
	.long	0
	.long	-2147483648
	.long	0
	.long	1072693248
	.long	0
	.long	-1074790400
	.long	0
	.long	1071644672
	.long	0
	.long	-1075838976
	.long	0
	.long	1073741824
	.long	0
	.long	-1073741824
	.long	0
	.long	1074266112
	.long	0
	.long	1076101120
	.long	-1717986918
	.long	1069128089
	.long	858993459
	.long	1070805811
	.long	1717986918
	.long	1072064102
	.long	-900720
	.long	1072693247
	.long	450360
	.long	1072693248
	.long	-1998362383
	.long	1055193269
	.long	-640172613
	.long	1037794527
	.long	210911779
	.long	1002937505
	.long	-1023872167
	.long	27618847
	.long	0
	.long	1048576
	.long	1
	.long	0
	.long	1
	.long	-2147483648
	.long	-1
	.long	2146435071
	.long	-1
	.long	-1048577
	.long	-2013235812
	.long	2117592124
	.long	105764242
	.long	1149300943
	.long	937459712
	.long	1128383353
	.long	640942080
	.long	1124887541
	.long	0
	.long	1093567616
	.long	0
	.long	1079574528
	.long	0
	.long	-1067909120
	.long	0
	.long	1082533888
	.long	1889785610
	.long	1082535485
	.long	0
	.long	1082535936
	.long	0
	.long	-1064951808
	.long	0
	.long	-1064876032
	.long	0
	.long	-1064873984
	.long	-858993459
	.long	1079389388
	.long	-1717986918
	.long	-1067845223
	.long	0
	.long	1083176960
	.long	0
	.long	1083179008
	.long	0
	.long	-1064252416
	.long	1413754136
	.long	1072243195
	.long	1413754136
	.long	1073291771
	.long	1413754136
	.long	-1074191877
	.long	1413754136
	.long	1074340347
	.long	1413754136
	.long	1075388923
	.long	1413754136
	.long	1074340347
	.long	1069465393
	.long	1150983230
	.long	-1961601175
	.long	1074118410
	.long	-17155601
	.long	1072049730
	.long	0
	.long	1127219200
	.long	0
	.long	1128267776
	.long	0
	.long	1138753536
	.long	0
	.long	-1008730112
	.long	0
	.long	2146435072
	.long	0
	.long	-1048576
	.long	0
	.long	2146959360
	.long	0
	.long	-524288
	.align 32
	.type	orders, @object
	.size	orders, 44
orders:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	5
	.long	10
	.long	25
	.long	100
	.long	-1
	.long	-2
	.long	-7
	.section	.rodata.str1.1
.LC9:
	.string	"jnf"
.LC10:
	.string	"ynf"
	.section	.data.rel.ro,"aw"
	.align 32
	.type	intsf, @object
	.size	intsf, 32
intsf:
	.quad	.LC9
	.quad	jnf
	.quad	.LC10
	.quad	ynf
	.section	.rodata.str1.1
.LC11:
	.string	"jn"
.LC12:
	.string	"yn"
	.section	.data.rel.ro
	.align 32
	.type	ints, @object
	.size	ints, 32
ints:
	.quad	.LC11
	.quad	jn
	.quad	.LC12
	.quad	yn
	.section	.rodata.str1.1
.LC13:
	.string	"atan2f"
.LC14:
	.string	"powf"
.LC15:
	.string	"hypotf"
	.section	.data.rel.ro
	.align 32
	.type	twosf, @object
	.size	twosf, 48
twosf:
	.quad	.LC13
	.quad	atan2f
	.quad	.LC14
	.quad	powf
	.quad	.LC15
	.quad	hypotf
	.section	.rodata.str1.1
.LC16:
	.string	"sinf"
.LC17:
	.string	"cosf"
.LC18:
	.string	"tanf"
.LC19:
	.string	"asinf"
.LC20:
	.string	"acosf"
.LC21:
	.string	"atanf"
.LC22:
	.string	"sinhf"
.LC23:
	.string	"coshf"
.LC24:
	.string	"tanhf"
.LC25:
	.string	"asinhf"
.LC26:
	.string	"acoshf"
.LC27:
	.string	"atanhf"
.LC28:
	.string	"expf"
.LC29:
	.string	"exp2f"
.LC30:
	.string	"expm1f"
.LC31:
	.string	"logf"
.LC32:
	.string	"log2f"
.LC33:
	.string	"log10f"
.LC34:
	.string	"log1pf"
.LC35:
	.string	"cbrtf"
.LC36:
	.string	"erff"
.LC37:
	.string	"erfcf"
.LC38:
	.string	"tgammaf"
.LC39:
	.string	"lgammaf"
.LC40:
	.string	"j0f"
.LC41:
	.string	"j1f"
.LC42:
	.string	"y0f"
.LC43:
	.string	"y1f"
	.section	.data.rel.ro
	.align 32
	.type	onesf, @object
	.size	onesf, 448
onesf:
	.quad	.LC16
	.quad	sinf
	.quad	.LC17
	.quad	cosf
	.quad	.LC18
	.quad	tanf
	.quad	.LC19
	.quad	asinf
	.quad	.LC20
	.quad	acosf
	.quad	.LC21
	.quad	atanf
	.quad	.LC22
	.quad	sinhf
	.quad	.LC23
	.quad	coshf
	.quad	.LC24
	.quad	tanhf
	.quad	.LC25
	.quad	asinhf
	.quad	.LC26
	.quad	acoshf
	.quad	.LC27
	.quad	atanhf
	.quad	.LC28
	.quad	expf
	.quad	.LC29
	.quad	exp2f
	.quad	.LC30
	.quad	expm1f
	.quad	.LC31
	.quad	logf
	.quad	.LC32
	.quad	log2f
	.quad	.LC33
	.quad	log10f
	.quad	.LC34
	.quad	log1pf
	.quad	.LC35
	.quad	cbrtf
	.quad	.LC36
	.quad	erff
	.quad	.LC37
	.quad	erfcf
	.quad	.LC38
	.quad	tgammaf
	.quad	.LC39
	.quad	lgammaf
	.quad	.LC40
	.quad	j0f
	.quad	.LC41
	.quad	j1f
	.quad	.LC42
	.quad	y0f
	.quad	.LC43
	.quad	y1f
	.section	.rodata.str1.1
.LC44:
	.string	"atan2"
.LC45:
	.string	"pow"
.LC46:
	.string	"hypot"
	.section	.data.rel.ro
	.align 32
	.type	twos, @object
	.size	twos, 48
twos:
	.quad	.LC44
	.quad	atan2
	.quad	.LC45
	.quad	pow
	.quad	.LC46
	.quad	hypot
	.section	.rodata.str1.1
.LC47:
	.string	"sin"
.LC48:
	.string	"cos"
.LC49:
	.string	"tan"
.LC50:
	.string	"asin"
.LC51:
	.string	"acos"
.LC52:
	.string	"atan"
.LC53:
	.string	"sinh"
.LC54:
	.string	"cosh"
.LC55:
	.string	"tanh"
.LC56:
	.string	"asinh"
.LC57:
	.string	"acosh"
.LC58:
	.string	"atanh"
.LC59:
	.string	"exp"
.LC60:
	.string	"exp2"
.LC61:
	.string	"expm1"
.LC62:
	.string	"log"
.LC63:
	.string	"log2"
.LC64:
	.string	"log10"
.LC65:
	.string	"log1p"
.LC66:
	.string	"cbrt"
.LC67:
	.string	"erf"
.LC68:
	.string	"erfc"
.LC69:
	.string	"tgamma"
.LC70:
	.string	"lgamma"
.LC71:
	.string	"j0"
.LC72:
	.string	"j1"
.LC73:
	.string	"y0"
.LC74:
	.string	"y1"
	.section	.data.rel.ro
	.align 32
	.type	ones, @object
	.size	ones, 448
ones:
	.quad	.LC47
	.quad	sin
	.quad	.LC48
	.quad	cos
	.quad	.LC49
	.quad	tan
	.quad	.LC50
	.quad	asin
	.quad	.LC51
	.quad	acos
	.quad	.LC52
	.quad	atan
	.quad	.LC53
	.quad	sinh
	.quad	.LC54
	.quad	cosh
	.quad	.LC55
	.quad	tanh
	.quad	.LC56
	.quad	asinh
	.quad	.LC57
	.quad	acosh
	.quad	.LC58
	.quad	atanh
	.quad	.LC59
	.quad	exp
	.quad	.LC60
	.quad	exp2
	.quad	.LC61
	.quad	expm1
	.quad	.LC62
	.quad	log
	.quad	.LC63
	.quad	log2
	.quad	.LC64
	.quad	log10
	.quad	.LC65
	.quad	log1p
	.quad	.LC66
	.quad	cbrt
	.quad	.LC67
	.quad	erf
	.quad	.LC68
	.quad	erfc
	.quad	.LC69
	.quad	tgamma
	.quad	.LC70
	.quad	lgamma
	.quad	.LC71
	.quad	j0
	.quad	.LC72
	.quad	j1
	.quad	.LC73
	.quad	y0
	.quad	.LC74
	.quad	y1
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC6:
	.long	0
	.long	1072693248
	.align 8
.LC7:
	.long	0
	.long	1071644672
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"numbers.c"
	.text
	.type	bits, @function
bits:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movsd	%xmm0, -24(%rbp)
	leaq	-24(%rbp), %rcx
	leaq	-8(%rbp), %rax
	movl	$8, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcpy@PLT
	movq	-8(%rbp), %rax
	leave
	ret
	.size	bits, .-bits
	.type	fbits, @function
fbits:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movss	%xmm0, -20(%rbp)
	leaq	-20(%rbp), %rcx
	leaq	-4(%rbp), %rax
	movl	$4, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcpy@PLT
	movl	-4(%rbp), %eax
	leave
	ret
	.size	fbits, .-fbits
	.type	number, @function
number:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	leaq	-24(%rbp), %rcx
	leaq	-8(%rbp), %rax
	movl	$8, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcpy@PLT
	movsd	-8(%rbp), %xmm0
	leave
	ret
	.size	number, .-number
	.type	fnumber, @function
fnumber:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	leaq	-20(%rbp), %rcx
	leaq	-4(%rbp), %rax
	movl	$4, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcpy@PLT
	movss	-4(%rbp), %xmm0
	leave
	ret
	.size	fnumber, .-fnumber
	.section	.rodata
.LC0:
	.string	" [%zu %s]\n"
	.text
	.type	say, @function
say:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$640, %rsp
	movq	%rdi, -632(%rbp)
	movq	%rsi, -168(%rbp)
	movq	%rdx, -160(%rbp)
	movq	%rcx, -152(%rbp)
	movq	%r8, -144(%rbp)
	movq	%r9, -136(%rbp)
	testb	%al, %al
	je	.L11
	movaps	%xmm0, -128(%rbp)
	movaps	%xmm1, -112(%rbp)
	movaps	%xmm2, -96(%rbp)
	movaps	%xmm3, -80(%rbp)
	movaps	%xmm4, -64(%rbp)
	movaps	%xmm5, -48(%rbp)
	movaps	%xmm6, -32(%rbp)
	movaps	%xmm7, -16(%rbp)
.L11:
	movl	$8, -600(%rbp)
	movl	$48, -596(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -592(%rbp)
	leaq	-176(%rbp), %rax
	movq	%rax, -584(%rbp)
	leaq	-624(%rbp), %rcx
	leaq	-600(%rbp), %rsi
	movq	(%rsi), %rax
	movq	8(%rsi), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	16(%rsi), %rax
	movq	%rax, 16(%rcx)
	leaq	-600(%rbp), %rdx
	movq	-632(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	leaq	-624(%rbp), %rcx
	movq	-632(%rbp), %rdx
	leaq	-576(%rbp), %rax
	movl	$400, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	leaq	-576(%rbp), %rax
	movq	%rax, %rdi
	call	strlen@PLT
	movq	%rax, %rcx
	leaq	-576(%rbp), %rax
	movq	%rax, %rdx
	movq	%rcx, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	say, .-say
	.type	order, @function
order:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	%xmm0, -8(%rbp)
	movq	-32(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	%xmm0, -16(%rbp)
	movsd	-8(%rbp), %xmm0
	comisd	-16(%rbp), %xmm0
	seta	%al
	movzbl	%al, %edx
	movsd	-16(%rbp), %xmm0
	comisd	-8(%rbp), %xmm0
	seta	%al
	movzbl	%al, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	popq	%rbp
	ret
	.size	order, .-order
	.section	.data.rel.ro,"aw"
	.align 32
	.type	one, @object
	.size	one, 64
one:
	.quad	floor
	.quad	ceil
	.quad	trunc
	.quad	round
	.quad	rint
	.quad	nearbyint
	.quad	fabs
	.quad	sqrt
	.align 32
	.type	onef, @object
	.size	onef, 64
onef:
	.quad	floorf
	.quad	ceilf
	.quad	truncf
	.quad	roundf
	.quad	rintf
	.quad	nearbyintf
	.quad	fabsf
	.quad	sqrtf
	.align 16
	.type	two, @object
	.size	two, 16
two:
	.quad	fmod
	.quad	copysign
	.align 16
	.type	twof, @object
	.size	twof, 16
twof:
	.quad	fmodf
	.quad	copysignf
	.section	.rodata
.LC1:
	.string	"%llx %x:"
.LC2:
	.string	" %llx %x"
.LC3:
	.string	"\n frexp %llx"
.LC4:
	.string	" %x"
.LC7:
	.string	" %d %d"
.LC8:
	.string	" modf %llx"
.LC9:
	.string	" %llx"
.LC10:
	.string	" %llx %llx %llx %x %x"
.LC11:
	.string	"\n"
	.text
	.type	math, @function
math:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$80, %rsp
	movl	$0, -36(%rbp)
	jmp	.L15
.L25:
	movl	-36(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	addl	%edx, %eax
	sarl	%eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	edge.2(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	salq	$63, %rdx
	orq	%rdx, %rax
	movq	%rax, %rdi
	call	number
	movq	%xmm0, %rax
	movq	%rax, -64(%rbp)
	movl	-36(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	addl	%edx, %eax
	sarl	%eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	edgef.1(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	-36(%rbp), %edx
	sall	$31, %edx
	orl	%edx, %eax
	movl	%eax, %edi
	call	fnumber
	movd	%xmm0, %eax
	movl	%eax, -68(%rbp)
	movl	$0, -104(%rbp)
	movl	$0, -108(%rbp)
	movl	-68(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %ebx
	movq	-64(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movl	%ebx, %edx
	movq	%rax, %rsi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -40(%rbp)
	jmp	.L16
.L17:
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	onef(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-68(%rbp), %eax
	movd	%eax, %xmm0
	call	*%rdx
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %ebx
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	one(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-64(%rbp), %rax
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movl	%ebx, %edx
	movq	%rax, %rsi
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -40(%rbp)
.L16:
	cmpl	$7, -40(%rbp)
	jle	.L17
	leaq	-104(%rbp), %rdx
	movq	-64(%rbp), %rax
	movq	%rdx, %rdi
	movq	%rax, %xmm0
	call	frexp@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rsi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-108(%rbp), %rdx
	movl	-68(%rbp), %eax
	movq	%rdx, %rdi
	movd	%eax, %xmm0
	call	frexpf@PLT
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %esi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movsd	-64(%rbp), %xmm0
	movq	.LC5(%rip), %xmm1
	andpd	%xmm0, %xmm1
	movsd	.LC6(%rip), %xmm0
	ucomisd	%xmm1, %xmm0
	setb	%al
	xorl	$1, %eax
	testb	%al, %al
	je	.L18
	movl	-108(%rbp), %edx
	movl	-104(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L18:
	leaq	-96(%rbp), %rdx
	movq	-64(%rbp), %rax
	movq	%rdx, %rdi
	movq	%rax, %xmm0
	call	modf@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rsi
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-96(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rsi
	leaq	.LC9(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-100(%rbp), %rdx
	movl	-68(%rbp), %eax
	movq	%rdx, %rdi
	movd	%eax, %xmm0
	call	modff@PLT
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %esi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-100(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %esi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$-1100, -44(%rbp)
	jmp	.L19
.L20:
	movl	-44(%rbp), %eax
	leal	7(%rax), %edx
	testl	%eax, %eax
	cmovs	%edx, %eax
	sarl	$3, %eax
	movl	%eax, %edx
	movl	-68(%rbp), %eax
	movl	%edx, %edi
	movd	%eax, %xmm0
	call	scalbnf@PLT
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %r14d
	movl	-44(%rbp), %eax
	leal	7(%rax), %edx
	testl	%eax, %eax
	cmovs	%edx, %eax
	sarl	$3, %eax
	movl	%eax, %edx
	movl	-68(%rbp), %eax
	movl	%edx, %edi
	movd	%eax, %xmm0
	call	ldexpf@PLT
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %r13d
	movl	-44(%rbp), %eax
	movslq	%eax, %rdx
	movq	-64(%rbp), %rax
	movq	%rdx, %rdi
	movq	%rax, %xmm0
	call	scalbln@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %r12
	movl	-44(%rbp), %edx
	movq	-64(%rbp), %rax
	movl	%edx, %edi
	movq	%rax, %xmm0
	call	scalbn@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movl	-44(%rbp), %edx
	movq	-64(%rbp), %rax
	movl	%edx, %edi
	movq	%rax, %xmm0
	call	ldexp@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movl	%r14d, %r9d
	movl	%r13d, %r8d
	movq	%r12, %rcx
	movq	%rbx, %rdx
	movq	%rax, %rsi
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$275, -44(%rbp)
.L19:
	cmpl	$1100, -44(%rbp)
	jle	.L20
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -48(%rbp)
	jmp	.L21
.L24:
	movl	-48(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	addl	%edx, %eax
	sarl	%eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	edge.2(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-48(%rbp), %edx
	movslq	%edx, %rdx
	salq	$63, %rdx
	orq	%rdx, %rax
	movq	%rax, %rdi
	call	number
	movq	%xmm0, %rax
	movq	%rax, -80(%rbp)
	movl	-48(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	addl	%edx, %eax
	sarl	%eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	edgef.1(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	-48(%rbp), %edx
	sall	$31, %edx
	orl	%edx, %eax
	movl	%eax, %edi
	call	fnumber
	movd	%xmm0, %eax
	movl	%eax, -84(%rbp)
	movl	$0, -52(%rbp)
	jmp	.L22
.L23:
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	twof(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movss	-84(%rbp), %xmm0
	movl	-68(%rbp), %eax
	movaps	%xmm0, %xmm1
	movd	%eax, %xmm0
	call	*%rdx
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %ebx
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	two(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movsd	-80(%rbp), %xmm0
	movq	-64(%rbp), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movl	%ebx, %edx
	movq	%rax, %rsi
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -52(%rbp)
.L22:
	cmpl	$1, -52(%rbp)
	jle	.L23
	addl	$1, -48(%rbp)
.L21:
	cmpl	$39, -48(%rbp)
	jle	.L24
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -36(%rbp)
.L15:
	cmpl	$39, -36(%rbp)
	jle	.L25
	nop
	nop
	addq	$80, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%rbp
	ret
	.size	math, .-math
	.section	.rodata
.LC12:
	.string	"%lf"
.LC13:
	.string	"%19s %f"
.LC14:
	.string	"%d numbers, %s %f\n"
.LC16:
	.string	"%.17g%c"
	.align 8
.LC18:
	.string	"mean %.10f deviation %.10f median %g found %d\n"
.LC21:
	.string	"text"
	.align 8
.LC27:
	.string	"%f %5.2f %-12.3e| %g %a %+.0f %s %d %c %08.3f %E %G"
	.align 8
.LC36:
	.string	"%d %f %d %f %d %f %d %f %d %f %d %f %f %f %f %f %f"
.LC45:
	.string	"%*.*f %f %f %f %f"
.LC53:
	.string	"six"
	.align 8
.LC54:
	.string	"%g %d %g %g %g %g %g %s %g %g %g %d\n"
.LC55:
	.string	"%s: %llx %d %x %d %llx\n"
.LC56:
	.string	"%lf,%lf;%d"
.LC57:
	.string	"1.5,2.5e3;17"
.LC58:
	.string	"%d %g %g %d\n"
.LC59:
	.string	"%.17g %.17g %ld\n"
.LC60:
	.string	"%f %f\n"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$480, %rsp
	movl	$0, -420(%rbp)
	jmp	.L27
.L29:
	movl	-420(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -420(%rbp)
.L27:
	movl	-420(%rbp), %eax
	cmpl	$39, %eax
	jg	.L28
	movl	-420(%rbp), %edx
	leaq	-416(%rbp), %rax
	movslq	%edx, %rdx
	salq	$3, %rdx
	addq	%rdx, %rax
	movq	%rax, %rsi
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_scanf@PLT
	cmpl	$1, %eax
	je	.L29
.L28:
	leaq	-424(%rbp), %rdx
	leaq	-448(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC13(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_scanf@PLT
	cmpl	$2, %eax
	jne	.L30
	movss	-424(%rbp), %xmm0
	pxor	%xmm5, %xmm5
	cvtss2sd	%xmm0, %xmm5
	movq	%xmm5, %rcx
	movl	-420(%rbp), %eax
	leaq	-448(%rbp), %rdx
	movq	%rcx, %xmm0
	movl	%eax, %esi
	leaq	.LC14(%rip), %rax
	movq	%rax, %rdi
	movl	$1, %eax
	call	printf@PLT
.L30:
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -40(%rbp)
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -48(%rbp)
	movl	$0, -52(%rbp)
	jmp	.L31
.L32:
	movl	-52(%rbp), %eax
	cltq
	movsd	-416(%rbp,%rax,8), %xmm0
	movsd	-40(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -40(%rbp)
	movl	-52(%rbp), %eax
	cltq
	movsd	-416(%rbp,%rax,8), %xmm1
	movl	-52(%rbp), %eax
	cltq
	movsd	-416(%rbp,%rax,8), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	-48(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -48(%rbp)
	addl	$1, -52(%rbp)
.L31:
	movl	-420(%rbp), %eax
	cmpl	%eax, -52(%rbp)
	jl	.L32
	movl	-420(%rbp), %eax
	movslq	%eax, %rsi
	leaq	-416(%rbp), %rax
	leaq	order(%rip), %rdx
	movq	%rdx, %rcx
	movl	$8, %edx
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$0, -56(%rbp)
	jmp	.L33
.L36:
	movl	-56(%rbp), %eax
	leal	1(%rax), %edx
	movl	-420(%rbp), %eax
	cmpl	%eax, %edx
	jge	.L34
	movl	$32, %edx
	jmp	.L35
.L34:
	movl	$10, %edx
.L35:
	movl	-56(%rbp), %eax
	cltq
	movq	-416(%rbp,%rax,8), %rax
	movl	%edx, %esi
	movq	%rax, %xmm0
	leaq	.LC16(%rip), %rax
	movq	%rax, %rdi
	movl	$1, %eax
	call	printf@PLT
	addl	$1, -56(%rbp)
.L33:
	movl	-420(%rbp), %eax
	cmpl	%eax, -56(%rbp)
	jl	.L36
	movsd	.LC17(%rip), %xmm0
	movsd	%xmm0, -456(%rbp)
	movl	-420(%rbp), %eax
	movslq	%eax, %rdx
	leaq	-416(%rbp), %rsi
	leaq	-456(%rbp), %rax
	leaq	order(%rip), %r8
	movl	$8, %ecx
	movq	%rax, %rdi
	call	bsearch@PLT
	movq	%rax, -72(%rbp)
	cmpq	$0, -72(%rbp)
	je	.L37
	leaq	-416(%rbp), %rax
	movq	-72(%rbp), %rdx
	subq	%rax, %rdx
	movq	%rdx, %rax
	sarq	$3, %rax
	movl	%eax, %ebx
	jmp	.L38
.L37:
	movl	$-1, %ebx
.L38:
	movl	-420(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	addl	%edx, %eax
	sarl	%eax
	cltq
	movsd	-416(%rbp,%rax,8), %xmm6
	movsd	%xmm6, -504(%rbp)
	movsd	-40(%rbp), %xmm0
	mulsd	%xmm0, %xmm0
	movl	-420(%rbp), %eax
	pxor	%xmm2, %xmm2
	cvtsi2sdl	%eax, %xmm2
	movapd	%xmm0, %xmm1
	divsd	%xmm2, %xmm1
	movsd	-48(%rbp), %xmm0
	subsd	%xmm1, %xmm0
	movl	-420(%rbp), %eax
	subl	$1, %eax
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	divsd	%xmm1, %xmm0
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	sqrt@PLT
	movq	%xmm0, %rdx
	movl	-420(%rbp), %eax
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	movsd	-40(%rbp), %xmm0
	divsd	%xmm1, %xmm0
	movq	%xmm0, %rax
	movl	%ebx, %esi
	movsd	-504(%rbp), %xmm2
	movq	%rdx, %xmm1
	movq	%rax, %xmm0
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	movl	$3, %eax
	call	printf@PLT
	movsd	.LC19(%rip), %xmm7
	movsd	.LC20(%rip), %xmm6
	movsd	.LC17(%rip), %xmm5
	movsd	.LC22(%rip), %xmm4
	movsd	.LC23(%rip), %xmm3
	movsd	.LC24(%rip), %xmm2
	movsd	.LC25(%rip), %xmm1
	movq	.LC26(%rip), %rax
	subq	$8, %rsp
	movsd	.LC28(%rip), %xmm0
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	movl	$120, %ecx
	movl	$42, %edx
	leaq	.LC21(%rip), %rsi
	movq	%rax, %xmm0
	leaq	.LC27(%rip), %rax
	movq	%rax, %rdi
	movl	$8, %eax
	call	say
	addq	$16, %rsp
	movsd	.LC29(%rip), %xmm7
	movsd	.LC30(%rip), %xmm6
	movsd	.LC31(%rip), %xmm5
	movsd	.LC32(%rip), %xmm4
	movsd	.LC33(%rip), %xmm3
	movsd	.LC34(%rip), %xmm2
	movsd	.LC17(%rip), %xmm1
	movq	.LC35(%rip), %rax
	movsd	.LC37(%rip), %xmm0
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	movsd	.LC38(%rip), %xmm0
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	movsd	.LC39(%rip), %xmm0
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	pushq	$6
	movl	$5, %r9d
	movl	$4, %r8d
	movl	$3, %ecx
	movl	$2, %edx
	movq	%rax, %xmm0
	movl	$1, %esi
	leaq	.LC36(%rip), %rax
	movq	%rax, %rdi
	movl	$8, %eax
	call	say
	addq	$32, %rsp
	movq	.LC40(%rip), %rax
	pxor	%xmm1, %xmm1
	movq	%rax, %xmm0
	call	fmod@PLT
	movq	%xmm0, %rbx
	movq	.LC41(%rip), %rax
	movq	%rax, %xmm0
	call	sqrt@PLT
	movq	%xmm0, %rdx
	movsd	.LC42(%rip), %xmm1
	movsd	.LC43(%rip), %xmm0
	movq	.LC44(%rip), %rax
	movq	%rbx, %xmm4
	movq	%rdx, %xmm3
	movapd	%xmm1, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	movl	$3, %edx
	movl	$12, %esi
	leaq	.LC45(%rip), %rax
	movq	%rax, %rdi
	movl	$5, %eax
	call	say
	movsd	-40(%rbp), %xmm1
	movsd	.LC46(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	-40(%rbp), %xmm2
	movsd	.LC47(%rip), %xmm1
	movapd	%xmm2, %xmm7
	addsd	%xmm1, %xmm7
	movsd	-40(%rbp), %xmm2
	movsd	.LC48(%rip), %xmm1
	movapd	%xmm2, %xmm6
	addsd	%xmm1, %xmm6
	movsd	-40(%rbp), %xmm2
	movsd	.LC49(%rip), %xmm1
	movapd	%xmm2, %xmm5
	addsd	%xmm1, %xmm5
	movsd	-40(%rbp), %xmm2
	movsd	.LC50(%rip), %xmm1
	movapd	%xmm2, %xmm4
	addsd	%xmm1, %xmm4
	movsd	-40(%rbp), %xmm2
	movsd	.LC51(%rip), %xmm1
	movapd	%xmm2, %xmm3
	addsd	%xmm1, %xmm3
	movsd	-40(%rbp), %xmm2
	movsd	.LC52(%rip), %xmm1
	addsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm8
	movsd	-40(%rbp), %xmm2
	movsd	.LC40(%rip), %xmm1
	addsd	%xmm2, %xmm1
	movq	-40(%rbp), %rax
	subq	$8, %rsp
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	movl	$2, %ecx
	leaq	.LC53(%rip), %rdx
	movapd	%xmm8, %xmm2
	movl	$1, %esi
	movq	%rax, %xmm0
	leaq	.LC54(%rip), %rax
	movq	%rax, %rdi
	movl	$8, %eax
	call	printf@PLT
	addq	$16, %rsp
	movl	$0, -60(%rbp)
	jmp	.L39
.L40:
	movl	-60(%rbp), %eax
	leaq	0(,%rax,8), %rdx
	leaq	text.0(%rip), %rax
	movq	(%rdx,%rax), %rax
	leaq	-480(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strtod@PLT
	movq	%xmm0, %rax
	movq	%rax, -88(%rbp)
	movl	-60(%rbp), %eax
	leaq	0(,%rax,8), %rdx
	leaq	text.0(%rip), %rax
	movq	(%rdx,%rax), %rax
	leaq	-488(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strtof@PLT
	movd	%xmm0, %eax
	movl	%eax, -92(%rbp)
	movl	-60(%rbp), %eax
	leaq	0(,%rax,8), %rdx
	leaq	text.0(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	%rax, %rdi
	call	atof@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	-488(%rbp), %rdx
	movl	-60(%rbp), %eax
	leaq	0(,%rax,8), %rcx
	leaq	text.0(%rip), %rax
	movq	(%rcx,%rax), %rax
	subq	%rax, %rdx
	movl	%edx, %r14d
	movl	-92(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %r12d
	movq	-480(%rbp), %rdx
	movl	-60(%rbp), %eax
	leaq	0(,%rax,8), %rcx
	leaq	text.0(%rip), %rax
	movq	(%rcx,%rax), %rax
	subq	%rax, %rdx
	movl	%edx, %r13d
	movq	-88(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movl	-60(%rbp), %eax
	leaq	0(,%rax,8), %rcx
	leaq	text.0(%rip), %rax
	movq	(%rcx,%rax), %rax
	subq	$8, %rsp
	pushq	%rbx
	movl	%r14d, %r9d
	movl	%r12d, %r8d
	movl	%r13d, %ecx
	movq	%rax, %rsi
	leaq	.LC55(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$16, %rsp
	addl	$1, -60(%rbp)
.L39:
	cmpl	$10, -60(%rbp)
	jbe	.L40
	leaq	-420(%rbp), %rcx
	leaq	-472(%rbp), %rdx
	leaq	-464(%rbp), %rax
	movq	%rcx, %r8
	movq	%rdx, %rcx
	movq	%rax, %rdx
	leaq	.LC56(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC57(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_sscanf@PLT
	movl	%eax, -76(%rbp)
	movl	-420(%rbp), %edx
	movsd	-472(%rbp), %xmm0
	movq	-464(%rbp), %rcx
	movl	-76(%rbp), %eax
	movapd	%xmm0, %xmm1
	movq	%rcx, %xmm0
	movl	%eax, %esi
	leaq	.LC58(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	movl	$42, %edi
	call	srand48@PLT
	call	lrand48@PLT
	movq	%rax, %r12
	call	drand48@PLT
	movq	%xmm0, %rbx
	call	drand48@PLT
	movq	%xmm0, %rax
	movq	%r12, %rsi
	movq	%rbx, %xmm1
	movq	%rax, %xmm0
	leaq	.LC59(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	call	clock@PLT
	testq	%rax, %rax
	js	.L41
	movsd	.LC40(%rip), %xmm7
	movsd	%xmm7, -504(%rbp)
	jmp	.L42
.L41:
	pxor	%xmm3, %xmm3
	movsd	%xmm3, -504(%rbp)
.L42:
	movl	$10, %esi
	movl	$1000, %edi
	call	difftime@PLT
	movq	%xmm0, %rax
	movsd	-504(%rbp), %xmm1
	movq	%rax, %xmm0
	leaq	.LC60(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	call	math
	movsd	-40(%rbp), %xmm0
	movsd	.LC61(%rip), %xmm1
	divsd	%xmm1, %xmm0
	cvttsd2sil	%xmm0, %eax
	leaq	-32(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%rbp
	ret
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	edge.2, @object
	.size	edge.2, 160
edge.2:
	.quad	0
	.quad	1
	.quad	4503599627370495
	.quad	4503599627370496
	.quad	4602678819172646912
	.quad	4602678819172646911
	.quad	4607182418800017408
	.quad	4609434218613702656
	.quad	4612811918334230528
	.quad	4636737291354636289
	.quad	4841369599423283201
	.quad	4845873199050653697
	.quad	9218868437227405311
	.quad	9218868437227405312
	.quad	9221120237041090560
	.quad	9221120237041090851
	.quad	9218868437227405313
	.quad	9219994337134247936
	.quad	4841369599423283199
	.quad	4591870180066957722
	.align 32
	.type	edgef.1, @object
	.size	edgef.1, 80
edgef.1:
	.long	0
	.long	1
	.long	8388607
	.long	8388608
	.long	1056964608
	.long	1056964607
	.long	1065353216
	.long	1069547520
	.long	1075838976
	.long	1120403457
	.long	1258291201
	.long	1266679809
	.long	2139095039
	.long	2139095040
	.long	2143289344
	.long	2143289635
	.long	2139095041
	.long	2141192192
	.long	1258291199
	.long	1036831949
.LC62:
	.string	"3.25"
.LC63:
	.string	"-1e-310"
.LC64:
	.string	"0x1.8p3"
.LC65:
	.string	"1e400"
.LC66:
	.string	"  +7.5rest"
.LC67:
	.string	"nan"
.LC68:
	.string	"-inf"
.LC69:
	.string	"none"
.LC70:
	.string	"0.1"
	.align 8
.LC71:
	.string	"123456789012345678901234567890"
.LC72:
	.string	"2.2250738585072011e-308"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	text.0, @object
	.size	text.0, 88
text.0:
	.quad	.LC62
	.quad	.LC63
	.quad	.LC64
	.quad	.LC65
	.quad	.LC66
	.quad	.LC67
	.quad	.LC68
	.quad	.LC69
	.quad	.LC70
	.quad	.LC71
	.quad	.LC72
	.section	.rodata
	.align 16
.LC5:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC6:
	.long	-1
	.long	2146435071
	.align 8
.LC17:
	.long	0
	.long	1074003968
	.align 8
.LC19:
	.long	630506365
	.long	1420970413
	.align 8
.LC20:
	.long	-266631570
	.long	1074340345
	.align 8
.LC22:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC23:
	.long	-1998362383
	.long	1055193269
	.align 8
.LC24:
	.long	-927712936
	.long	1086856406
	.align 8
.LC25:
	.long	1546188227
	.long	-1073560945
	.align 8
.LC26:
	.long	1431655765
	.long	1070945621
	.align 8
.LC28:
	.long	-1023872167
	.long	27618847
	.align 8
.LC29:
	.long	0
	.long	1075904512
	.align 8
.LC30:
	.long	0
	.long	1075707904
	.align 8
.LC31:
	.long	0
	.long	1075445760
	.align 8
.LC32:
	.long	0
	.long	1075183616
	.align 8
.LC33:
	.long	0
	.long	1074921472
	.align 8
.LC34:
	.long	0
	.long	1074528256
	.align 8
.LC35:
	.long	0
	.long	1073217536
	.align 8
.LC37:
	.long	0
	.long	1076297728
	.align 8
.LC38:
	.long	0
	.long	1076166656
	.align 8
.LC39:
	.long	0
	.long	1076035584
	.align 8
.LC40:
	.long	0
	.long	1072693248
	.align 8
.LC41:
	.long	0
	.long	-1074790400
	.align 8
.LC42:
	.long	0
	.long	-1048576
	.align 8
.LC43:
	.long	0
	.long	2146435072
	.align 8
.LC44:
	.long	1413754136
	.long	1074340347
	.align 8
.LC46:
	.long	0
	.long	1075838976
	.align 8
.LC47:
	.long	0
	.long	1075576832
	.align 8
.LC48:
	.long	0
	.long	1075314688
	.align 8
.LC49:
	.long	0
	.long	1075052544
	.align 8
.LC50:
	.long	0
	.long	1074790400
	.align 8
.LC51:
	.long	0
	.long	1074266112
	.align 8
.LC52:
	.long	0
	.long	1073741824
	.align 8
.LC61:
	.long	0
	.long	1076101120
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

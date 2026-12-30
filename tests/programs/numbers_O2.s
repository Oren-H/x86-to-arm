	.file	"numbers.c"
	.text
	.p2align 4
	.type	order, @function
order:
	movsd	(%rdi), %xmm0
	movsd	(%rsi), %xmm1
	xorl	%eax, %eax
	comisd	%xmm1, %xmm0
	seta	%al
	xorl	%edx, %edx
	comisd	%xmm0, %xmm1
	seta	%dl
	subl	%edx, %eax
	ret
	.size	order, .-order
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	" [%zu %s]\n"
	.text
	.p2align 4
	.type	say, @function
say:
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	movq	%rdi, %rbx
	subq	$624, %rsp
	movq	%rsi, 456(%rsp)
	movq	%rdx, 464(%rsp)
	movq	%rcx, 472(%rsp)
	movq	%r8, 480(%rsp)
	movq	%r9, 488(%rsp)
	testb	%al, %al
	je	.L5
	movaps	%xmm0, 496(%rsp)
	movaps	%xmm1, 512(%rsp)
	movaps	%xmm2, 528(%rsp)
	movaps	%xmm3, 544(%rsp)
	movaps	%xmm4, 560(%rsp)
	movaps	%xmm5, 576(%rsp)
	movaps	%xmm6, 592(%rsp)
	movaps	%xmm7, 608(%rsp)
.L5:
	leaq	656(%rsp), %rax
	leaq	48(%rsp), %rbp
	movq	%rsp, %rcx
	movl	$8, (%rsp)
	movq	%rax, 8(%rsp)
	movq	stdout(%rip), %rdi
	leaq	24(%rsp), %r12
	leaq	448(%rsp), %rax
	movl	$48, 4(%rsp)
	movdqu	(%rsp), %xmm0
	movq	%rbx, %rdx
	movl	$2, %esi
	movq	%rax, 16(%rsp)
	movups	%xmm0, 24(%rsp)
	movq	%rax, 40(%rsp)
	call	__vfprintf_chk@PLT
	movq	%r12, %r9
	movq	%rbx, %r8
	movl	$400, %ecx
	movl	$2, %edx
	movl	$400, %esi
	movq	%rbp, %rdi
	call	__vsnprintf_chk@PLT
	movq	%rbp, %rdi
	call	strlen@PLT
	movq	%rbp, %rcx
	movl	$2, %edi
	leaq	.LC0(%rip), %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$624, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say, .-say
	.section	.rodata.str1.1
.LC3:
	.string	"%19s %f"
.LC4:
	.string	"%lf"
.LC5:
	.string	"%d numbers, %s %f\n"
.LC6:
	.string	"%.17g%c"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC8:
	.string	"mean %.10f deviation %.10f median %g found %d\n"
	.section	.rodata.str1.1
.LC11:
	.string	"text"
	.section	.rodata.str1.8
	.align 8
.LC17:
	.string	"%f %5.2f %-12.3e| %g %a %+.0f %s %d %c %08.3f %E %G"
	.align 8
.LC26:
	.string	"%d %f %d %f %d %f %d %f %d %f %d %f %f %f %f %f %f"
	.section	.rodata.str1.1
.LC34:
	.string	"%*.*f %f %f %f %f"
.LC37:
	.string	"six"
	.section	.rodata.str1.8
	.align 8
.LC42:
	.string	"%g %d %g %g %g %g %g %s %g %g %g %d\n"
	.section	.rodata.str1.1
.LC44:
	.string	"%s: %llx %d %x %d %llx\n"
.LC45:
	.string	"%lf,%lf;%d"
.LC46:
	.string	"1.5,2.5e3;17"
.LC47:
	.string	"%d %g %g %d\n"
.LC48:
	.string	"%.17g %.17g %ld\n"
.LC49:
	.string	"%f %f\n"
.LC50:
	.string	"%llx %x:"
.LC51:
	.string	" %llx %x"
.LC52:
	.string	"\n frexp %llx"
.LC53:
	.string	" %x"
.LC56:
	.string	" %d %d"
.LC57:
	.string	" modf %llx"
.LC58:
	.string	" %llx"
.LC59:
	.string	" %llx %llx %llx %x %x"
.LC60:
	.string	"\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	pushq	%r15
	xorl	%eax, %eax
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	leaq	.LC4(%rip), %rbp
	pushq	%rbx
	subq	$488, %rsp
	movl	$0, 84(%rsp)
	leaq	160(%rsp), %rbx
	jmp	.L8
.L11:
	movl	84(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 84(%rsp)
	cmpl	$39, %eax
	jg	.L12
.L8:
	cltq
	movq	%rbp, %rdi
	leaq	(%rbx,%rax,8), %rsi
	xorl	%eax, %eax
	call	__isoc99_scanf@PLT
	cmpl	$1, %eax
	je	.L11
.L12:
	leaq	128(%rsp), %rbp
	xorl	%eax, %eax
	leaq	88(%rsp), %rdx
	movq	%rbp, %rsi
	leaq	.LC3(%rip), %rdi
	call	__isoc99_scanf@PLT
	cmpl	$2, %eax
	je	.L44
.L10:
	movslq	84(%rsp), %rsi
	testl	%esi, %esi
	jle	.L32
	pxor	%xmm1, %xmm1
	movq	%rbx, %rax
	leaq	(%rbx,%rsi,8), %rdx
	movsd	%xmm1, 48(%rsp)
.L14:
	movsd	(%rax), %xmm0
	movsd	48(%rsp), %xmm7
	addq	$8, %rax
	addsd	%xmm0, %xmm7
	mulsd	%xmm0, %xmm0
	movsd	%xmm7, 48(%rsp)
	addsd	%xmm0, %xmm1
	cmpq	%rdx, %rax
	jne	.L14
.L13:
	leaq	order(%rip), %rcx
	movl	$8, %edx
	movq	%rbx, %rdi
	movsd	%xmm1, 8(%rsp)
	call	qsort@PLT
	movl	84(%rsp), %eax
	movsd	8(%rsp), %xmm1
	testl	%eax, %eax
	jle	.L15
	xorl	%ebp, %ebp
	leaq	.LC6(%rip), %r13
	movl	$10, %r12d
.L17:
	leal	1(%rbp), %edx
	movsd	(%rbx,%rbp,8), %xmm0
	movq	%r13, %rsi
	movl	$2, %edi
	cmpl	%eax, %edx
	movl	$32, %edx
	movl	$1, %eax
	movsd	%xmm1, 8(%rsp)
	cmovge	%r12d, %edx
	addq	$1, %rbp
	call	__printf_chk@PLT
	movl	84(%rsp), %eax
	movsd	8(%rsp), %xmm1
	cmpl	%ebp, %eax
	jg	.L17
.L15:
	movslq	%eax, %r8
	xorl	%edi, %edi
.L19:
	cmpq	%r8, %rdi
	jnb	.L45
.L21:
	leaq	(%r8,%rdi), %rcx
	movsd	.LC7(%rip), %xmm7
	xorl	%esi, %esi
	shrq	%rcx
	leaq	0(,%rcx,8), %rdx
	movsd	160(%rsp,%rdx), %xmm0
	comisd	%xmm0, %xmm7
	seta	%sil
	xorl	%r9d, %r9d
	comisd	%xmm7, %xmm0
	seta	%r9b
	subl	%r9d, %esi
	cmpl	$-1, %esi
	je	.L34
	testl	%esi, %esi
	je	.L20
	leaq	1(%rcx), %rdi
	cmpq	%r8, %rdi
	jb	.L21
.L45:
	orl	$-1, %ebx
.L31:
	movsd	48(%rsp), %xmm5
	pxor	%xmm3, %xmm3
	movl	%eax, %edx
	leaq	text.2(%rip), %r15
	cvtsi2sdl	%eax, %xmm3
	shrl	$31, %edx
	leaq	88(%r15), %r13
	movq	%r15, %rbp
	movapd	%xmm5, %xmm0
	addl	%eax, %edx
	leaq	.LC44(%rip), %r12
	subl	$1, %eax
	mulsd	%xmm5, %xmm0
	sarl	%edx
	movslq	%edx, %rdx
	movsd	160(%rsp,%rdx,8), %xmm2
	movsd	%xmm2, 8(%rsp)
	divsd	%xmm3, %xmm0
	subsd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	divsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	call	sqrt@PLT
	movsd	48(%rsp), %xmm3
	movl	%ebx, %edx
	movsd	8(%rsp), %xmm2
	movapd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movl	$3, %eax
	cvtsi2sdl	84(%rsp), %xmm0
	leaq	.LC8(%rip), %rsi
	divsd	%xmm0, %xmm3
	movapd	%xmm3, %xmm0
	call	__printf_chk@PLT
	subq	$8, %rsp
	movabsq	$118622047889322841, %rdi
	movsd	.LC9(%rip), %xmm7
	pushq	%rdi
	movsd	.LC10(%rip), %xmm6
	movl	$120, %ecx
	movl	$42, %edx
	movsd	.LC7(%rip), %xmm5
	movsd	.LC12(%rip), %xmm4
	leaq	.LC11(%rip), %rsi
	leaq	.LC17(%rip), %rdi
	movsd	.LC13(%rip), %xmm3
	movsd	.LC14(%rip), %xmm2
	movl	$8, %eax
	movsd	.LC15(%rip), %xmm1
	movsd	.LC16(%rip), %xmm0
	call	say
	movsd	.LC19(%rip), %xmm7
	movabsq	$4621537642612260864, %r10
	movabsq	$4622663542519103488, %r8
	pushq	%r8
	movsd	.LC20(%rip), %xmm6
	movabsq	$4622100592565682176, %r9
	movl	$4, %r8d
	pushq	%r9
	movsd	.LC21(%rip), %xmm5
	movl	$5, %r9d
	movl	$3, %ecx
	pushq	%r10
	movsd	.LC22(%rip), %xmm4
	movl	$2, %edx
	movl	$1, %esi
	pushq	$6
	movsd	.LC23(%rip), %xmm3
	leaq	.LC26(%rip), %rdi
	movl	$8, %eax
	movsd	.LC24(%rip), %xmm2
	movsd	.LC7(%rip), %xmm1
	movsd	.LC25(%rip), %xmm0
	call	say
	addq	$48, %rsp
	pxor	%xmm1, %xmm1
	movsd	.LC2(%rip), %xmm0
	call	fmod@PLT
	movsd	%xmm0, 8(%rsp)
	movsd	.LC30(%rip), %xmm0
	call	sqrt@PLT
	movsd	8(%rsp), %xmm4
	movl	$3, %edx
	movsd	.LC31(%rip), %xmm2
	movapd	%xmm0, %xmm3
	movsd	.LC32(%rip), %xmm1
	movsd	.LC33(%rip), %xmm0
	movl	$12, %esi
	leaq	.LC34(%rip), %rdi
	movl	$5, %eax
	call	say
	subq	$16, %rsp
	movsd	.LC43(%rip), %xmm0
	movsd	.LC35(%rip), %xmm7
	movsd	64(%rsp), %xmm5
	movsd	.LC36(%rip), %xmm6
	movl	$2, %r8d
	leaq	.LC37(%rip), %rcx
	movsd	.LC39(%rip), %xmm4
	movsd	.LC40(%rip), %xmm3
	movl	$1, %edx
	leaq	.LC42(%rip), %rsi
	addsd	%xmm5, %xmm0
	movsd	.LC41(%rip), %xmm2
	movsd	.LC2(%rip), %xmm1
	addsd	%xmm5, %xmm7
	addsd	%xmm5, %xmm6
	movl	$2, %edi
	movl	$8, %eax
	movsd	%xmm0, (%rsp)
	movapd	%xmm5, %xmm0
	addsd	.LC38(%rip), %xmm5
	addsd	%xmm0, %xmm4
	addsd	%xmm0, %xmm3
	addsd	%xmm0, %xmm2
	addsd	%xmm0, %xmm1
	call	__printf_chk@PLT
	popq	%r11
	popq	%rbx
	leaq	120(%rsp), %rax
	leaq	112(%rsp), %r14
	movq	%rax, 40(%rsp)
.L22:
	movq	0(%rbp), %rbx
	movq	%r14, %rsi
	addq	$8, %rbp
	movq	%rbx, %rdi
	call	strtod@PLT
	movq	40(%rsp), %rsi
	movq	%rbx, %rdi
	movsd	%xmm0, 8(%rsp)
	call	strtof@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	movd	%xmm0, %r15d
	call	strtod@PLT
	subq	$8, %rsp
	movq	%r12, %rsi
	movl	%r15d, %r9d
	movq	128(%rsp), %rax
	movq	%xmm0, (%rsp)
	movq	%rbx, %rdx
	movl	$2, %edi
	subq	%rbx, %rax
	pushq	%rax
	movl	128(%rsp), %r8d
	xorl	%eax, %eax
	movsd	24(%rsp), %xmm1
	subl	%ebx, %r8d
	movq	%xmm1, %rcx
	call	__printf_chk@PLT
	popq	%rcx
	popq	%rsi
	cmpq	%r13, %rbp
	jne	.L22
	leaq	84(%rsp), %r8
	leaq	104(%rsp), %rdx
	movq	%r14, %rcx
	xorl	%eax, %eax
	leaq	.LC45(%rip), %rsi
	leaq	.LC46(%rip), %rdi
	call	__isoc99_sscanf@PLT
	movl	84(%rsp), %ecx
	movsd	112(%rsp), %xmm1
	leaq	.LC47(%rip), %rsi
	movsd	104(%rsp), %xmm0
	movl	%eax, %edx
	movl	$2, %edi
	movl	$2, %eax
	call	__printf_chk@PLT
	movl	$42, %edi
	call	srand48@PLT
	call	lrand48@PLT
	movq	%rax, %rbx
	call	drand48@PLT
	movsd	%xmm0, 8(%rsp)
	call	drand48@PLT
	movsd	8(%rsp), %xmm1
	movq	%rbx, %rdx
	leaq	.LC48(%rip), %rsi
	movl	$2, %edi
	movl	$2, %eax
	call	__printf_chk@PLT
	call	clock@PLT
	pxor	%xmm1, %xmm1
	testq	%rax, %rax
	js	.L23
	movsd	.LC2(%rip), %xmm1
.L23:
	movl	$10, %esi
	movl	$1000, %edi
	leaq	92(%rsp), %r15
	xorl	%r13d, %r13d
	movsd	%xmm1, 8(%rsp)
	leaq	.LC51(%rip), %r14
	call	difftime@PLT
	movsd	8(%rsp), %xmm1
	movl	$2, %edi
	leaq	.LC49(%rip), %rsi
	movl	$2, %eax
	call	__printf_chk@PLT
	leaq	96(%rsp), %rax
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movq	%r15, 72(%rsp)
	movq	%rdx, %rsi
	movq	%rax, 64(%rsp)
	leaq	100(%rsp), %rax
	movq	%rax, 56(%rsp)
	movl	%ecx, %eax
.L30:
	movq	%r13, %rdx
	movl	%r13d, %ecx
	movl	$2, %edi
	movl	%r13d, %r15d
	salq	$63, %rdx
	sall	$31, %ecx
	movl	$0, 96(%rsp)
	leaq	onef(%rip), %r12
	orq	%rsi, %rdx
	orl	%eax, %ecx
	xorl	%eax, %eax
	movl	$0, 100(%rsp)
	leaq	.LC50(%rip), %rsi
	movq	%rdx, 8(%rsp)
	leaq	one(%rip), %rbp
	movl	%ecx, 32(%rsp)
	call	__printf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L24:
	movss	32(%rsp), %xmm0
	call	*(%r12)
	addq	$8, %r12
	movd	%xmm0, %ebx
	movsd	8(%rsp), %xmm0
	call	*0(%rbp)
	movl	%ebx, %ecx
	movq	%r14, %rsi
	movl	$2, %edi
	movq	%xmm0, %rdx
	xorl	%eax, %eax
	addq	$8, %rbp
	call	__printf_chk@PLT
	leaq	64+onef(%rip), %rax
	cmpq	%r12, %rax
	jne	.L24
	movq	64(%rsp), %rdi
	movsd	8(%rsp), %xmm0
	call	frexp@PLT
	leaq	.LC52(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	movq	%xmm0, %rdx
	call	__printf_chk@PLT
	movq	56(%rsp), %rdi
	movss	32(%rsp), %xmm0
	call	frexpf@PLT
	xorl	%eax, %eax
	movl	$2, %edi
	leaq	.LC53(%rip), %rsi
	movd	%xmm0, %edx
	call	__printf_chk@PLT
	movsd	8(%rsp), %xmm0
	movsd	.LC55(%rip), %xmm6
	andpd	.LC54(%rip), %xmm0
	ucomisd	%xmm0, %xmm6
	jnb	.L46
.L25:
	movq	40(%rsp), %rdi
	movsd	8(%rsp), %xmm0
	movq	$-1100, %rbx
	call	modf@PLT
	leaq	.LC57(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	movq	%xmm0, %rdx
	call	__printf_chk@PLT
	movq	120(%rsp), %rdx
	leaq	.LC58(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	72(%rsp), %rdi
	movss	32(%rsp), %xmm0
	call	modff@PLT
	leaq	.LC53(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	movd	%xmm0, %edx
	call	__printf_chk@PLT
	movl	92(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC53(%rip), %rsi
	call	__printf_chk@PLT
	movq	%r13, 24(%rsp)
	movl	%r15d, 36(%rsp)
	movq	%rbx, %r15
	.p2align 4,,10
	.p2align 3
.L26:
	testl	%r15d, %r15d
	leal	7(%r15), %ebp
	movss	32(%rsp), %xmm0
	cmovns	%r15d, %ebp
	sarl	$3, %ebp
	movl	%ebp, %edi
	call	scalbnf@PLT
	movl	%ebp, %edi
	movd	%xmm0, %r13d
	movss	32(%rsp), %xmm0
	call	ldexpf@PLT
	movq	%r15, %rdi
	movd	%xmm0, %r12d
	movsd	8(%rsp), %xmm0
	call	scalbln@PLT
	movl	%r15d, %edi
	movq	%xmm0, %rbp
	movsd	8(%rsp), %xmm0
	call	scalbn@PLT
	movl	%r15d, %edi
	addq	$275, %r15
	movsd	%xmm0, 16(%rsp)
	movsd	8(%rsp), %xmm0
	call	ldexp@PLT
	subq	$8, %rsp
	movl	%r12d, %r9d
	movq	%rbp, %r8
	pushq	%r13
	movsd	32(%rsp), %xmm1
	movq	%xmm0, %rdx
	xorl	%eax, %eax
	leaq	.LC59(%rip), %rsi
	movl	$2, %edi
	movq	%xmm1, %rcx
	call	__printf_chk@PLT
	popq	%rax
	popq	%rdx
	cmpq	$1375, %r15
	jne	.L26
	movq	24(%rsp), %r13
	leaq	.LC60(%rip), %rsi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	movl	$2, %edi
	movl	36(%rsp), %r15d
	call	__printf_chk@PLT
	xorl	%edx, %edx
	xorl	%eax, %eax
	movq	%r13, 16(%rsp)
	movq	%rax, %r12
	movq	%rbx, %r13
	movl	%edx, %ebx
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L47:
	sarl	%eax
	leaq	edge.1(%rip), %rsi
	cltq
	movq	(%rsi,%rax,8), %r12
	leaq	edgef.0(%rip), %rsi
	movl	(%rsi,%rax,4), %ebx
.L28:
	movq	%r13, %rax
	movss	32(%rsp), %xmm0
	salq	$63, %rax
	orq	%rax, %r12
	movl	%r13d, %eax
	sall	$31, %eax
	orl	%eax, %ebx
	movd	%ebx, %xmm1
	call	fmodf@PLT
	movq	%r12, %xmm1
	movd	%xmm0, %ebp
	movsd	8(%rsp), %xmm0
	call	fmod@PLT
	movl	%ebp, %ecx
	movq	%r14, %rsi
	movl	$2, %edi
	movq	%xmm0, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movss	32(%rsp), %xmm0
	movd	%ebx, %xmm1
	call	copysignf@PLT
	movq	%r12, %xmm1
	movd	%xmm0, %ebx
	movsd	8(%rsp), %xmm0
	call	copysign@PLT
	movl	%ebx, %ecx
	movq	%r14, %rsi
	movl	$2, %edi
	movq	%xmm0, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leal	1(%r13), %eax
	addq	$1, %r13
	cmpq	$40, %r13
	jne	.L47
	movq	16(%rsp), %r13
	movl	$2, %edi
	xorl	%eax, %eax
	addl	$1, %r15d
	leaq	.LC60(%rip), %rsi
	call	__printf_chk@PLT
	addq	$1, %r13
	cmpq	$40, %r13
	je	.L29
	sarl	%r15d
	leaq	edge.1(%rip), %rsi
	leaq	edgef.0(%rip), %rbx
	movslq	%r15d, %rax
	movq	(%rsi,%rax,8), %rsi
	movl	(%rbx,%rax,4), %eax
	jmp	.L30
.L46:
	movl	100(%rsp), %ecx
	movl	96(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC56(%rip), %rsi
	call	__printf_chk@PLT
	jmp	.L25
.L34:
	movq	%rcx, %r8
	jmp	.L19
.L29:
	movsd	48(%rsp), %xmm0
	divsd	.LC61(%rip), %xmm0
	addq	$488, %rsp
	cvttsd2sil	%xmm0, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L20:
	sarq	$3, %rdx
	movl	%edx, %ebx
	jmp	.L31
.L44:
	movl	84(%rsp), %edx
	pxor	%xmm0, %xmm0
	movq	%rbp, %rcx
	movl	$2, %edi
	leaq	.LC5(%rip), %rsi
	movl	$1, %eax
	cvtss2sd	88(%rsp), %xmm0
	call	__printf_chk@PLT
	jmp	.L10
.L32:
	pxor	%xmm1, %xmm1
	movsd	%xmm1, 48(%rsp)
	jmp	.L13
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	edgef.0, @object
	.size	edgef.0, 80
edgef.0:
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
	.align 32
	.type	edge.1, @object
	.size	edge.1, 160
edge.1:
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
	.section	.rodata.str1.1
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
	.section	.rodata.str1.8
	.align 8
.LC71:
	.string	"123456789012345678901234567890"
	.section	.rodata.str1.1
.LC72:
	.string	"2.2250738585072011e-308"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	text.2, @object
	.size	text.2, 88
text.2:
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
	.section	.data.rel.ro,"aw"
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
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.align 8
.LC7:
	.long	0
	.long	1074003968
	.align 8
.LC9:
	.long	630506365
	.long	1420970413
	.align 8
.LC10:
	.long	-266631570
	.long	1074340345
	.align 8
.LC12:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC13:
	.long	-1998362383
	.long	1055193269
	.align 8
.LC14:
	.long	-927712936
	.long	1086856406
	.align 8
.LC15:
	.long	1546188227
	.long	-1073560945
	.align 8
.LC16:
	.long	1431655765
	.long	1070945621
	.align 8
.LC19:
	.long	0
	.long	1075904512
	.align 8
.LC20:
	.long	0
	.long	1075707904
	.align 8
.LC21:
	.long	0
	.long	1075445760
	.align 8
.LC22:
	.long	0
	.long	1075183616
	.align 8
.LC23:
	.long	0
	.long	1074921472
	.align 8
.LC24:
	.long	0
	.long	1074528256
	.align 8
.LC25:
	.long	0
	.long	1073217536
	.align 8
.LC30:
	.long	0
	.long	-1074790400
	.align 8
.LC31:
	.long	0
	.long	-1048576
	.align 8
.LC32:
	.long	0
	.long	2146435072
	.align 8
.LC33:
	.long	1413754136
	.long	1074340347
	.align 8
.LC35:
	.long	0
	.long	1075576832
	.align 8
.LC36:
	.long	0
	.long	1075314688
	.align 8
.LC38:
	.long	0
	.long	1075052544
	.align 8
.LC39:
	.long	0
	.long	1074790400
	.align 8
.LC40:
	.long	0
	.long	1074266112
	.align 8
.LC41:
	.long	0
	.long	1073741824
	.align 8
.LC43:
	.long	0
	.long	1075838976
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC54:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC55:
	.long	-1
	.long	2146435071
	.align 8
.LC61:
	.long	0
	.long	1076101120
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

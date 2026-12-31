	.file	"atomics_c.c"
	.text
	.local	c
	.comm	c,1,1
	.local	h
	.comm	h,2,2
	.local	i
	.comm	i,4,4
	.local	l
	.comm	l,8,8
	.local	p
	.comm	p,8,8
	.local	flag
	.comm	flag,1,1
	.local	yes
	.comm	yes,1,1
	.globl	at_fetch_O0
	.type	at_fetch_O0, @function
at_fetch_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -88(%rbp)
	movq	%rsi, -96(%rbp)
	leaq	c(%rip), %rax
	movq	%rax, -8(%rbp)
	movq	-88(%rbp), %rax
	movb	%al, -56(%rbp)
	movzbl	-56(%rbp), %eax
	movzbl	%al, %edx
	movq	-8(%rbp), %rax
	xchgb	(%rax), %dl
	leaq	h(%rip), %rax
	movq	%rax, -16(%rbp)
	movq	-88(%rbp), %rax
	shrq	$3, %rax
	movw	%ax, -58(%rbp)
	movzwl	-58(%rbp), %eax
	movzwl	%ax, %edx
	movq	-16(%rbp), %rax
	xchgw	(%rax), %dx
	leaq	i(%rip), %rax
	movq	%rax, -24(%rbp)
	movq	-88(%rbp), %rax
	movl	%eax, -64(%rbp)
	movl	-64(%rbp), %eax
	movl	%eax, %edx
	movq	-24(%rbp), %rax
	xchgl	(%rax), %edx
	leaq	l(%rip), %rax
	movq	%rax, -32(%rbp)
	movq	-88(%rbp), %rax
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rdx
	movq	-32(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-96(%rbp), %rax
	movzbl	%al, %eax
	lock xaddb	%al, c(%rip)
	movzbl	%al, %eax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	movzwl	%ax, %eax
	lock xaddw	%ax, h(%rip)
	movzwl	%ax, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	lock xaddl	%eax, i(%rip)
	movl	%eax, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	lock xaddq	%rax, l(%rip)
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movl	$5, %eax
	negl	%eax
	lock xaddb	%al, c(%rip)
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	shrq	$7, %rax
	movzwl	%ax, %eax
	negl	%eax
	lock xaddw	%ax, h(%rip)
	movzwl	%ax, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	shrq	$5, %rax
	negl	%eax
	lock xaddl	%eax, i(%rip)
	movl	%eax, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	shrq	$9, %rax
	negq	%rax
	lock xaddq	%rax, l(%rip)
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movzbl	c(%rip), %eax
.L2:
	movl	%eax, %esi
	movl	%eax, %edx
	orl	$9, %edx
	lock cmpxchgb	%dl, c(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L2
	movzbl	%sil, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	movzwl	%ax, %esi
	movzwl	h(%rip), %eax
.L3:
	movl	%eax, %edi
	movl	%eax, %edx
	andl	%esi, %edx
	lock cmpxchgw	%dx, h(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L3
	movzwl	%di, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-96(%rbp), %rax
	movl	%eax, %esi
	movl	i(%rip), %eax
.L4:
	movl	%eax, %edi
	movl	%eax, %edx
	xorl	%esi, %edx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L4
	movl	%edi, %eax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-88(%rbp), %rax
	shrq	$3, %rax
	movq	%rax, %rsi
	movq	l(%rip), %rax
.L5:
	movq	%rax, %rdi
	movq	%rax, %rdx
	xorq	%rsi, %rdx
	lock cmpxchgq	%rdx, l(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L5
	leaq	(%rcx,%rdi), %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movzbl	c(%rip), %eax
	movb	%al, -55(%rbp)
	movzbl	-55(%rbp), %eax
	movzbl	%al, %eax
	leaq	(%rcx,%rax), %rdx
	movzwl	h(%rip), %eax
	movw	%ax, -54(%rbp)
	movzwl	-54(%rbp), %eax
	movzwl	%ax, %eax
	addq	%rax, %rdx
	movl	i(%rip), %eax
	movl	%eax, -52(%rbp)
	movl	-52(%rbp), %eax
	movl	%eax, %eax
	addq	%rax, %rdx
	leaq	l(%rip), %rax
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -80(%rbp)
	movq	-80(%rbp), %rax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	at_fetch_O0, .-at_fetch_O0
	.globl	at_quiet_O0
	.type	at_quiet_O0, @function
at_quiet_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$216, %rsp
	movq	%rdi, -328(%rbp)
	movq	%rsi, -336(%rbp)
	movq	-328(%rbp), %rax
	movb	%al, -311(%rbp)
	movzbl	-311(%rbp), %eax
	movzbl	%al, %eax
	xchgb	c(%rip), %al
	movq	-328(%rbp), %rax
	movw	%ax, -310(%rbp)
	movzwl	-310(%rbp), %eax
	movzwl	%ax, %eax
	xchgw	h(%rip), %ax
	movq	-328(%rbp), %rax
	movl	%eax, -308(%rbp)
	movl	-308(%rbp), %eax
	xchgl	i(%rip), %eax
	movq	-328(%rbp), %rax
	movq	%rax, -304(%rbp)
	movq	-304(%rbp), %rax
	xchgq	l(%rip), %rax
	movq	-336(%rbp), %rax
	movq	%rax, -296(%rbp)
	movq	-296(%rbp), %rax
	movzbl	%al, %edx
	movl	%edx, %eax
	lock xaddb	%al, c(%rip)
	addl	%edx, %eax
	movb	%al, -281(%rbp)
	movl	$3, -280(%rbp)
	movl	-280(%rbp), %eax
	movzbl	%al, %ecx
	movzbl	c(%rip), %eax
.L8:
	movl	%eax, %edx
	orl	%ecx, %edx
	movl	%edx, %esi
	lock cmpxchgb	%dl, c(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L8
	movl	%esi, %eax
	movb	%al, -273(%rbp)
	movq	-336(%rbp), %rax
	movq	%rax, -272(%rbp)
	movq	-272(%rbp), %rax
	movzbl	%al, %ecx
	movzbl	c(%rip), %eax
.L9:
	movl	%eax, %edx
	xorl	%ecx, %edx
	movl	%edx, %esi
	lock cmpxchgb	%dl, c(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L9
	movl	%esi, %eax
	movb	%al, -257(%rbp)
	movl	$125, -256(%rbp)
	movl	-256(%rbp), %eax
	movzbl	%al, %ecx
	movzbl	c(%rip), %eax
.L10:
	movl	%eax, %edx
	andl	%ecx, %edx
	movl	%edx, %esi
	lock cmpxchgb	%dl, c(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L10
	movl	%esi, %eax
	movb	%al, -249(%rbp)
	movq	-336(%rbp), %rax
	movq	%rax, -248(%rbp)
	movq	-248(%rbp), %rax
	movzwl	%ax, %eax
	movl	%eax, %edx
	negl	%edx
	movl	%edx, %eax
	lock xaddw	%ax, h(%rip)
	addl	%edx, %eax
	movw	%ax, -234(%rbp)
	movq	-336(%rbp), %rax
	movq	%rax, -232(%rbp)
	movq	-232(%rbp), %rax
	movzwl	%ax, %esi
	movzwl	h(%rip), %eax
.L11:
	movl	%eax, %edx
	orl	%esi, %edx
	movl	%edx, %ecx
	lock cmpxchgw	%dx, h(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L11
	movw	%cx, -218(%rbp)
	movl	$257, -216(%rbp)
	movl	-216(%rbp), %eax
	movzwl	%ax, %esi
	movzwl	h(%rip), %eax
.L12:
	movl	%eax, %edx
	xorl	%esi, %edx
	movl	%edx, %ecx
	lock cmpxchgw	%dx, h(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L12
	movw	%cx, -210(%rbp)
	movq	-336(%rbp), %rax
	notq	%rax
	movq	%rax, -208(%rbp)
	movq	-208(%rbp), %rax
	movzwl	%ax, %esi
	movzwl	h(%rip), %eax
.L13:
	movl	%eax, %edx
	andl	%esi, %edx
	movl	%edx, %ecx
	lock cmpxchgw	%dx, h(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L13
	movw	%cx, -194(%rbp)
	movl	$1, -192(%rbp)
	movl	-192(%rbp), %eax
	movzwl	%ax, %eax
	lock xaddw	%ax, h(%rip)
	movw	%ax, -186(%rbp)
	movl	$1, -184(%rbp)
	movl	-184(%rbp), %eax
	movl	%eax, %edx
	movl	%edx, %eax
	lock xaddl	%eax, i(%rip)
	addl	%edx, %eax
	movl	%eax, -180(%rbp)
	movq	-336(%rbp), %rax
	movq	%rax, -176(%rbp)
	movq	-176(%rbp), %rax
	negl	%eax
	movl	%eax, %edx
	movl	%edx, %eax
	lock xaddl	%eax, i(%rip)
	addl	%edx, %eax
	movl	%eax, -164(%rbp)
	movl	$65552, -160(%rbp)
	movl	-160(%rbp), %eax
	movl	%eax, %esi
	movl	i(%rip), %eax
.L14:
	movl	%eax, %edx
	orl	%esi, %edx
	movl	%edx, %ecx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L14
	movl	%ecx, %eax
	movl	%eax, -156(%rbp)
	movq	-336(%rbp), %rax
	orq	$65535, %rax
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
	movl	%eax, %esi
	movl	i(%rip), %eax
.L15:
	movl	%eax, %edx
	andl	%esi, %edx
	movl	%edx, %ecx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L15
	movl	%ecx, %eax
	movl	%eax, -140(%rbp)
	movl	$-1, -136(%rbp)
	movl	-136(%rbp), %eax
	movl	%eax, %esi
	movl	i(%rip), %eax
.L16:
	movl	%eax, %edx
	xorl	%esi, %edx
	movl	%edx, %ecx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L16
	movl	%ecx, %eax
	movl	%eax, -132(%rbp)
	movl	$1, -128(%rbp)
	movl	-128(%rbp), %eax
	negl	%eax
	lock xaddl	%eax, i(%rip)
	movl	%eax, -124(%rbp)
	movl	$1, -120(%rbp)
	movl	-120(%rbp), %eax
	lock xaddl	%eax, i(%rip)
	movl	%eax, -116(%rbp)
	movq	-336(%rbp), %rax
	movq	%rax, -112(%rbp)
	movq	-112(%rbp), %rdx
	movq	%rdx, %rax
	lock xaddq	%rax, l(%rip)
	addq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movl	$77, -92(%rbp)
	movl	-92(%rbp), %eax
	cltq
	negq	%rax
	movq	%rax, %rdx
	movq	%rdx, %rax
	lock xaddq	%rax, l(%rip)
	addq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movq	-336(%rbp), %rax
	shrq	%rax
	movq	%rax, -80(%rbp)
	movq	-80(%rbp), %rcx
	movq	l(%rip), %rax
.L17:
	movq	%rax, %rdx
	orq	%rcx, %rdx
	movq	%rdx, %rsi
	lock cmpxchgq	%rdx, l(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L17
	movq	%rsi, -72(%rbp)
	movq	-328(%rbp), %rax
	salq	$9, %rax
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rcx
	movq	l(%rip), %rax
.L18:
	movq	%rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, %rsi
	lock cmpxchgq	%rdx, l(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L18
	movq	%rsi, -56(%rbp)
	movq	$-8, -48(%rbp)
	movq	-48(%rbp), %rsi
	movq	l(%rip), %rax
.L19:
	movq	%rax, %rdx
	andq	%rsi, %rdx
	movq	%rdx, %rcx
	lock cmpxchgq	%rdx, l(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L19
	movq	%rcx, -40(%rbp)
	movl	$1, -28(%rbp)
	movl	-28(%rbp), %eax
	cltq
	negq	%rax
	lock xaddq	%rax, l(%rip)
	movq	%rax, -24(%rbp)
	movzbl	c(%rip), %eax
	movb	%al, -15(%rbp)
	movzbl	-15(%rbp), %eax
	movzbl	%al, %edx
	movzwl	h(%rip), %eax
	movw	%ax, -14(%rbp)
	movzwl	-14(%rbp), %eax
	movzwl	%ax, %eax
	salq	$8, %rax
	addq	%rax, %rdx
	movl	i(%rip), %eax
	movl	%eax, -12(%rbp)
	movl	-12(%rbp), %eax
	movl	%eax, %eax
	salq	$24, %rax
	addq	%rax, %rdx
	movq	l(%rip), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	xorq	%rdx, %rax
	leave
	ret
	.size	at_quiet_O0, .-at_quiet_O0
	.globl	at_flags_O0
	.type	at_flags_O0, @function
at_flags_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -56(%rbp)
	movq	%rsi, -64(%rbp)
	movq	$0, -8(%rbp)
	movq	-56(%rbp), %rax
	andl	$3, %eax
	movl	%eax, -44(%rbp)
	movl	-44(%rbp), %eax
	xchgl	i(%rip), %eax
	movq	-56(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$2, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movq	%rdx, -40(%rbp)
	movq	-40(%rbp), %rax
	xchgq	l(%rip), %rax
	movq	-64(%rbp), %rax
	movw	%ax, -32(%rbp)
	movzwl	-32(%rbp), %eax
	movzwl	%ax, %eax
	xchgw	h(%rip), %ax
	movq	-64(%rbp), %rax
	movb	%al, -29(%rbp)
	movzbl	-29(%rbp), %eax
	movzbl	%al, %eax
	xchgb	c(%rip), %al
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movl	$1, %eax
	negl	%eax
	lock xaddl	%eax, i(%rip)
	cmpl	$1, %eax
	sete	%al
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movl	$1, %eax
	negq	%rax
	lock xaddq	%rax, l(%rip)
	cmpq	$1, %rax
	sete	%al
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movl	$1, %eax
	lock xaddl	%eax, i(%rip)
	cmpl	$-1, %eax
	sete	%al
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-64(%rbp), %rax
	lock xaddl	%eax, i(%rip)
	movl	%eax, %ecx
	movq	-64(%rbp), %rax
	addl	%ecx, %eax
	shrl	$31, %eax
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movzwl	h(%rip), %eax
.L22:
	movl	%eax, %esi
	movl	%eax, %edx
	andw	$240, %dx
	lock cmpxchgw	%dx, h(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L22
	movzwl	%si, %eax
	andl	$240, %eax
	testl	%eax, %eax
	sete	%al
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movq	-56(%rbp), %rax
	movzbl	%al, %eax
	andl	$129, %eax
	movl	%eax, %esi
	movzbl	c(%rip), %eax
.L23:
	movl	%eax, %edi
	movl	%eax, %edx
	orl	%esi, %edx
	lock cmpxchgb	%dl, c(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L23
	movl	%edi, %edx
	movq	-56(%rbp), %rax
	andl	$-127, %eax
	orl	%edx, %eax
	testb	%al, %al
	sete	%al
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movq	-56(%rbp), %rax
	movl	%eax, %edi
	movl	i(%rip), %eax
.L24:
	movl	%eax, %esi
	movl	%eax, %edx
	xorl	%edi, %edx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L24
	movq	-56(%rbp), %rax
	cmpl	%eax, %esi
	sete	%al
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movl	$0, -12(%rbp)
	jmp	.L25
.L27:
	movq	-64(%rbp), %rax
	shrq	$60, %rax
	negq	%rax
	lock xaddq	%rax, l(%rip)
	movq	%rax, %rdx
	movq	-64(%rbp), %rax
	shrq	$60, %rax
	cmpq	%rax, %rdx
	jne	.L26
	addq	$1048576, -8(%rbp)
.L26:
	addl	$1, -12(%rbp)
.L25:
	cmpl	$19, -12(%rbp)
	jle	.L27
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movl	i(%rip), %eax
.L28:
	movl	%eax, %esi
	movl	%eax, %edx
	orl	$8, %edx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L28
	movl	%esi, %eax
	andl	$8, %eax
	testl	%eax, %eax
	setne	%al
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movl	i(%rip), %eax
.L29:
	movl	%eax, %esi
	movl	%eax, %edx
	andl	$2147483647, %edx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L29
	movl	%esi, %eax
	shrl	$31, %eax
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movq	l(%rip), %rax
.L30:
	movq	%rax, %rsi
	movabsq	$1099511627776, %rdx
	xorq	%rax, %rdx
	lock cmpxchgq	%rdx, l(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L30
	movabsq	$1099511627776, %rax
	andq	%rsi, %rax
	testq	%rax, %rax
	setne	%al
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movq	l(%rip), %rax
.L31:
	movq	%rax, %rsi
	movabsq	$-9223372036854775808, %rdx
	orq	%rax, %rdx
	lock cmpxchgq	%rdx, l(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L31
	movq	%rsi, %rax
	notq	%rax
	shrq	$63, %rax
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movzwl	h(%rip), %eax
.L32:
	movl	%eax, %esi
	movl	%eax, %edx
	orl	$8, %edx
	lock cmpxchgw	%dx, h(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L32
	movzwl	%si, %eax
	andl	$8, %eax
	testl	%eax, %eax
	setne	%al
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movzwl	h(%rip), %eax
.L33:
	movl	%eax, %esi
	movl	%eax, %edx
	xorw	$-32768, %dx
	lock cmpxchgw	%dx, h(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L33
	movl	%esi, %eax
	shrw	$15, %ax
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rsi
	movq	-64(%rbp), %rax
	andl	$31, %eax
	movl	$1, %edx
	movl	%eax, %ecx
	sall	%cl, %edx
	movl	%edx, %eax
	movl	%eax, %edi
	movl	i(%rip), %eax
.L34:
	movl	%eax, %ecx
	movl	%eax, %edx
	orl	%edi, %edx
	lock cmpxchgl	%edx, i(%rip)
	sete	%dl
	testb	%dl, %dl
	je	.L34
	movl	%ecx, %edx
	movq	-64(%rbp), %rax
	andl	$31, %eax
	movl	%eax, %ecx
	sarl	%cl, %edx
	movl	%edx, %eax
	andl	$1, %eax
	testl	%eax, %eax
	setne	%al
	movzbl	%al, %eax
	addq	%rsi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movl	i(%rip), %eax
	movl	%eax, -28(%rbp)
	movl	-28(%rbp), %eax
	movl	%eax, %eax
	leaq	(%rcx,%rax), %rdx
	movq	l(%rip), %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	addq	%rax, %rdx
	movzwl	h(%rip), %eax
	movw	%ax, -16(%rbp)
	movzwl	-16(%rbp), %eax
	movzwl	%ax, %eax
	addq	%rax, %rdx
	movzbl	c(%rip), %eax
	movb	%al, -13(%rbp)
	movzbl	-13(%rbp), %eax
	movzbl	%al, %eax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	at_flags_O0, .-at_flags_O0
	.globl	at_exchange_O0
	.type	at_exchange_O0, @function
at_exchange_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$136, %rsp
	movq	%rdi, -248(%rbp)
	movq	%rsi, -256(%rbp)
	movq	$0, -8(%rbp)
	movq	-248(%rbp), %rax
	movb	%al, -135(%rbp)
	movzbl	-135(%rbp), %eax
	movzbl	%al, %eax
	xchgb	c(%rip), %al
	movq	-248(%rbp), %rax
	movw	%ax, -134(%rbp)
	movzwl	-134(%rbp), %eax
	movzwl	%ax, %eax
	xchgw	h(%rip), %ax
	movq	-248(%rbp), %rax
	movl	%eax, -132(%rbp)
	movl	-132(%rbp), %eax
	xchgl	i(%rip), %eax
	movq	-248(%rbp), %rax
	movq	%rax, -128(%rbp)
	movq	-128(%rbp), %rax
	xchgq	l(%rip), %rax
	movq	-256(%rbp), %rcx
	movabsq	$-6148914691236517205, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	%rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	testq	%rdx, %rdx
	je	.L37
	movq	-256(%rbp), %rax
	jmp	.L38
.L37:
	movq	-248(%rbp), %rax
.L38:
	movb	%al, -136(%rbp)
	movq	-256(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$2, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	testq	%rdx, %rdx
	je	.L39
	movq	-256(%rbp), %rax
	jmp	.L40
.L39:
	movq	-248(%rbp), %rax
.L40:
	movw	%ax, -138(%rbp)
	movq	-256(%rbp), %rax
	andl	$1, %eax
	testq	%rax, %rax
	je	.L41
	movq	-256(%rbp), %rax
	jmp	.L42
.L41:
	movq	-248(%rbp), %rax
.L42:
	movl	%eax, -144(%rbp)
	movq	-256(%rbp), %rax
	andl	$3, %eax
	testq	%rax, %rax
	je	.L43
	movq	-256(%rbp), %rax
	jmp	.L44
.L43:
	movq	-248(%rbp), %rax
.L44:
	movq	%rax, -152(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rdi
	leaq	c(%rip), %rax
	movq	%rax, -16(%rbp)
	movb	$17, -169(%rbp)
	movzbl	-169(%rbp), %eax
	movzbl	%al, %ecx
	movq	-16(%rbp), %rsi
	leaq	-136(%rbp), %rdx
	movzbl	(%rdx), %eax
	lock cmpxchgb	%cl, (%rsi)
	movl	%eax, %ecx
	sete	%al
	testb	%al, %al
	jne	.L45
	movb	%cl, (%rdx)
.L45:
	movzbl	%al, %eax
	addq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rdi
	leaq	h(%rip), %rax
	movq	%rax, -24(%rbp)
	movq	-256(%rbp), %rax
	shrq	$20, %rax
	movw	%ax, -172(%rbp)
	movzwl	-172(%rbp), %eax
	movzwl	%ax, %ecx
	movq	-24(%rbp), %rsi
	leaq	-138(%rbp), %rdx
	movzwl	(%rdx), %eax
	lock cmpxchgw	%cx, (%rsi)
	movl	%eax, %ecx
	sete	%al
	testb	%al, %al
	jne	.L46
	movw	%cx, (%rdx)
.L46:
	movzbl	%al, %eax
	addq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rdi
	leaq	i(%rip), %rax
	movq	%rax, -32(%rbp)
	movq	-256(%rbp), %rax
	shrq	$9, %rax
	movl	%eax, -176(%rbp)
	movl	-176(%rbp), %eax
	movl	%eax, %ecx
	movq	-32(%rbp), %rsi
	leaq	-144(%rbp), %rdx
	movl	(%rdx), %eax
	lock cmpxchgl	%ecx, (%rsi)
	movl	%eax, %ecx
	sete	%al
	testb	%al, %al
	jne	.L47
	movl	%ecx, (%rdx)
.L47:
	movzbl	%al, %eax
	addq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rdi
	leaq	l(%rip), %rax
	movq	%rax, -40(%rbp)
	movq	-256(%rbp), %rax
	shrq	%rax
	movq	%rax, -184(%rbp)
	movq	-184(%rbp), %rcx
	movq	-40(%rbp), %rsi
	leaq	-152(%rbp), %rdx
	movq	(%rdx), %rax
	lock cmpxchgq	%rcx, (%rsi)
	movq	%rax, %rcx
	sete	%al
	testb	%al, %al
	jne	.L48
	movq	%rcx, (%rdx)
.L48:
	movzbl	%al, %eax
	addq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movzbl	-136(%rbp), %eax
	movzbl	%al, %eax
	leaq	(%rcx,%rax), %rdx
	movzwl	-138(%rbp), %eax
	movzwl	%ax, %eax
	addq	%rax, %rdx
	movl	-144(%rbp), %eax
	movl	%eax, %eax
	addq	%rax, %rdx
	movq	-152(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	leaq	c(%rip), %rax
	movq	%rax, -48(%rbp)
	movq	-256(%rbp), %rax
	shrq	$8, %rax
	movb	%al, -185(%rbp)
	movzbl	-185(%rbp), %eax
	movzbl	%al, %edx
	movq	-48(%rbp), %rax
	xchgb	(%rax), %dl
	movl	%edx, %eax
	movb	%al, -186(%rbp)
	movzbl	-186(%rbp), %eax
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	leaq	h(%rip), %rax
	movq	%rax, -56(%rbp)
	movq	-256(%rbp), %rax
	shrq	$9, %rax
	movw	%ax, -188(%rbp)
	movzwl	-188(%rbp), %eax
	movzwl	%ax, %eax
	movq	-56(%rbp), %rdx
	xchgw	(%rdx), %ax
	movw	%ax, -190(%rbp)
	movzwl	-190(%rbp), %eax
	movzwl	%ax, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	leaq	i(%rip), %rax
	movq	%rax, -64(%rbp)
	movq	-256(%rbp), %rax
	shrq	$10, %rax
	movl	%eax, -196(%rbp)
	movl	-196(%rbp), %eax
	movl	%eax, %edx
	movq	-64(%rbp), %rax
	xchgl	(%rax), %edx
	movl	%edx, %eax
	movl	%eax, -200(%rbp)
	movl	-200(%rbp), %eax
	movl	%eax, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	leaq	l(%rip), %rax
	movq	%rax, -72(%rbp)
	movq	-256(%rbp), %rax
	shrq	$11, %rax
	movq	%rax, -208(%rbp)
	movq	-208(%rbp), %rax
	movq	-72(%rbp), %rdx
	xchgq	(%rdx), %rax
	movq	%rax, -216(%rbp)
	movq	-216(%rbp), %rax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movl	i(%rip), %eax
	movl	%eax, -116(%rbp)
	movl	-116(%rbp), %eax
	movl	%eax, -156(%rbp)
	jmp	.L49
.L51:
	addq	$1, -8(%rbp)
.L49:
	leaq	i(%rip), %rax
	movq	%rax, -80(%rbp)
	movl	-156(%rbp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	addl	$1, %eax
	movl	%eax, -220(%rbp)
	movl	-220(%rbp), %eax
	movl	%eax, %ecx
	movq	-80(%rbp), %rsi
	leaq	-156(%rbp), %rdx
	movl	(%rdx), %eax
	lock cmpxchgl	%ecx, (%rsi)
	movl	%eax, %ecx
	sete	%al
	testb	%al, %al
	jne	.L50
	movl	%ecx, (%rdx)
.L50:
	xorl	$1, %eax
	testb	%al, %al
	jne	.L51
	movq	l(%rip), %rax
	movq	%rax, -112(%rbp)
	movq	-112(%rbp), %rax
	movq	%rax, -168(%rbp)
	jmp	.L52
.L55:
	addq	$1, -8(%rbp)
.L52:
	movq	-168(%rbp), %rax
	cmpq	-256(%rbp), %rax
	jnb	.L53
	leaq	l(%rip), %rax
	movq	%rax, -88(%rbp)
	movq	-256(%rbp), %rax
	movq	%rax, -232(%rbp)
	movq	-232(%rbp), %rcx
	movq	-88(%rbp), %rsi
	leaq	-168(%rbp), %rdx
	movq	(%rdx), %rax
	lock cmpxchgq	%rcx, (%rsi)
	movq	%rax, %rcx
	sete	%al
	testb	%al, %al
	jne	.L54
	movq	%rcx, (%rdx)
.L54:
	xorl	$1, %eax
	testb	%al, %al
	jne	.L55
.L53:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movzbl	c(%rip), %eax
	movb	%al, -103(%rbp)
	movzbl	-103(%rbp), %eax
	movzbl	%al, %eax
	leaq	(%rcx,%rax), %rdx
	movzwl	h(%rip), %eax
	movw	%ax, -102(%rbp)
	movzwl	-102(%rbp), %eax
	movzwl	%ax, %eax
	addq	%rax, %rdx
	movl	i(%rip), %eax
	movl	%eax, -100(%rbp)
	movl	-100(%rbp), %eax
	movl	%eax, %eax
	addq	%rax, %rdx
	movq	l(%rip), %rax
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	addq	%rdx, %rax
	leave
	ret
	.size	at_exchange_O0, .-at_exchange_O0
	.globl	at_others_O0
	.type	at_others_O0, @function
at_others_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -72(%rbp)
	movq	%rsi, -80(%rbp)
	movl	$1, %eax
	xchgb	flag(%rip), %al
	movzbl	%al, %eax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movl	$1, %eax
	xchgb	flag(%rip), %al
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movl	$0, %eax
	xchgb	flag(%rip), %al
	lock orq	$0, (%rsp)
	leaq	yes(%rip), %rax
	movq	%rax, -16(%rbp)
	movq	-72(%rbp), %rax
	andl	$1, %eax
	testq	%rax, %rax
	setne	%al
	movb	%al, -50(%rbp)
	movzbl	-50(%rbp), %eax
	movzbl	%al, %edx
	movq	-16(%rbp), %rax
	xchgb	(%rax), %dl
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movzbl	yes(%rip), %eax
	movb	%al, -49(%rbp)
	movzbl	-49(%rbp), %eax
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	leaq	yes(%rip), %rax
	movq	%rax, -24(%rbp)
	movq	-80(%rbp), %rax
	andl	$1, %eax
	testq	%rax, %rax
	setne	%al
	movb	%al, -51(%rbp)
	movzbl	-51(%rbp), %eax
	movzbl	%al, %edx
	movq	-24(%rbp), %rax
	xchgb	(%rax), %dl
	movl	%edx, %eax
	movb	%al, -52(%rbp)
	movzbl	-52(%rbp), %eax
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	leaq	p(%rip), %rax
	movq	%rax, -32(%rbp)
	movq	-72(%rbp), %rax
	andl	$63, %eax
	movq	%rax, %rdx
	leaq	text.0(%rip), %rax
	addq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	movq	%rax, %rdx
	movq	-32(%rbp), %rax
	xchgq	(%rax), %rdx
	movq	-8(%rbp), %rax
	salq	$6, %rax
	movq	%rax, %rdx
	movl	$5, %eax
	lock xaddq	%rax, p(%rip)
	movq	%rax, %rcx
	leaq	text.0(%rip), %rax
	subq	%rax, %rcx
	movq	%rcx, %rax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	salq	$6, %rax
	movq	%rax, %rcx
	movq	p(%rip), %rax
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rdx
	leaq	text.0(%rip), %rax
	subq	%rax, %rdx
	movq	%rdx, %rax
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	lock orq	$0, (%rsp)
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movzbl	yes(%rip), %eax
	movb	%al, -33(%rbp)
	movzbl	-33(%rbp), %eax
	movzbl	%al, %eax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	at_others_O0, .-at_others_O0
	.local	text.0
	.comm	text.0,64,32
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

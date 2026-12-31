	.file	"atomics_c.c"
	.text
	.p2align 4
	.globl	at_fetch
	.type	at_fetch, @function
at_fetch:
	movq	%rsi, %rax
	movl	%edi, %ecx
	xchgb	c(%rip), %cl
	movq	%rdi, %rcx
	shrq	$3, %rcx
	movl	%ecx, %esi
	xchgw	h(%rip), %si
	movl	%edi, %esi
	xchgl	i(%rip), %esi
	movl	%eax, %edx
	movq	%rdi, l(%rip)
	lock xaddb	%dl, c(%rip)
	movzbl	%dl, %edx
	movzwl	%ax, %edi
	movq	%rdx, %rsi
	salq	$5, %rsi
	subq	%rdx, %rsi
	movl	%edi, %edx
	lock xaddw	%dx, h(%rip)
	movzwl	%dx, %edx
	movl	%eax, %r8d
	addq	%rsi, %rdx
	movl	%eax, %esi
	movq	%rdx, %r9
	salq	$5, %r9
	subq	%rdx, %r9
	lock xaddl	%r8d, i(%rip)
	movl	%r8d, %r8d
	addq	%r9, %r8
	movq	%r8, %rdx
	salq	$5, %rdx
	subq	%r8, %rdx
	movq	%rax, %r8
	lock xaddq	%r8, l(%rip)
	addq	%r8, %rdx
	movq	%rdx, %r8
	salq	$5, %r8
	subq	%rdx, %r8
	movl	$-5, %edx
	lock xaddb	%dl, c(%rip)
	movzbl	%dl, %edx
	addq	%r8, %rdx
	movq	%rdx, %r8
	salq	$5, %r8
	subq	%rdx, %r8
	movq	%rax, %rdx
	shrq	$7, %rdx
	negl	%edx
	lock xaddw	%dx, h(%rip)
	movzwl	%dx, %edx
	addq	%r8, %rdx
	movq	%rdx, %r8
	salq	$5, %r8
	subq	%rdx, %r8
	movq	%rax, %rdx
	shrq	$5, %rdx
	negl	%edx
	lock xaddl	%edx, i(%rip)
	movl	%edx, %edx
	shrq	$9, %rax
	addq	%r8, %rdx
	negq	%rax
	movq	%rdx, %r8
	salq	$5, %r8
	subq	%rdx, %r8
	lock xaddq	%rax, l(%rip)
	addq	%r8, %rax
	movq	%rax, %r8
	salq	$5, %r8
	subq	%rax, %r8
	movzbl	c(%rip), %eax
.L2:
	movl	%eax, %r9d
	movl	%eax, %edx
	orl	$9, %r9d
	lock cmpxchgb	%r9b, c(%rip)
	jne	.L2
	movzbl	%dl, %eax
	addq	%r8, %rax
	movq	%rax, %r8
	salq	$5, %r8
	subq	%rax, %r8
	movzwl	h(%rip), %eax
.L3:
	movl	%eax, %r9d
	movl	%eax, %edx
	andl	%edi, %r9d
	lock cmpxchgw	%r9w, h(%rip)
	jne	.L3
	movzwl	%dx, %eax
	addq	%r8, %rax
	movq	%rax, %rdi
	salq	$5, %rdi
	subq	%rax, %rdi
	movl	i(%rip), %eax
.L4:
	movl	%eax, %r8d
	movl	%eax, %edx
	xorl	%esi, %r8d
	lock cmpxchgl	%r8d, i(%rip)
	jne	.L4
	movl	%edx, %eax
	addq	%rdi, %rax
	movq	%rax, %rdx
	salq	$5, %rdx
	subq	%rax, %rdx
	movq	l(%rip), %rax
.L5:
	movq	%rax, %rsi
	movq	%rax, %rdi
	xorq	%rcx, %rsi
	lock cmpxchgq	%rsi, l(%rip)
	jne	.L5
	addq	%rdi, %rdx
	movzbl	c(%rip), %eax
	movzwl	h(%rip), %esi
	addq	%rsi, %rax
	movl	i(%rip), %ecx
	movq	l(%rip), %r8
	addq	%r8, %rax
	addq	%rcx, %rax
	movq	%rdx, %rcx
	salq	$5, %rcx
	subq	%rdx, %rcx
	addq	%rcx, %rax
	ret
	.size	at_fetch, .-at_fetch
	.p2align 4
	.globl	at_quiet
	.type	at_quiet, @function
at_quiet:
	movl	%edi, %eax
	xchgb	c(%rip), %al
	movl	%edi, %eax
	xchgw	h(%rip), %ax
	movl	%edi, %eax
	xchgl	i(%rip), %eax
	movq	%rdi, %rax
	xchgq	l(%rip), %rax
	movzbl	%sil, %eax
	lock addb	%al, c(%rip)
	lock orb	$3, c(%rip)
	lock xorb	%al, c(%rip)
	lock andb	$125, c(%rip)
	movzwl	%si, %eax
	lock subw	%ax, h(%rip)
	lock orw	%ax, h(%rip)
	lock xorw	$257, h(%rip)
	movq	%rsi, %rax
	notq	%rax
	lock andw	%ax, h(%rip)
	lock addw	$1, h(%rip)
	lock addl	$1, i(%rip)
	lock subl	%esi, i(%rip)
	lock orl	$65552, i(%rip)
	movq	%rsi, %rax
	orq	$65535, %rax
	lock andl	%eax, i(%rip)
	lock xorl	$-1, i(%rip)
	lock subl	$1, i(%rip)
	lock addl	$1, i(%rip)
	lock addq	%rsi, l(%rip)
	lock subq	$77, l(%rip)
	shrq	%rsi
	lock orq	%rsi, l(%rip)
	salq	$9, %rdi
	lock xorq	%rdi, l(%rip)
	lock andq	$-8, l(%rip)
	lock subq	$1, l(%rip)
	movzbl	c(%rip), %ecx
	movzwl	h(%rip), %eax
	salq	$8, %rax
	movl	i(%rip), %edx
	salq	$24, %rdx
	addq	%rdx, %rax
	movzbl	%cl, %edx
	addq	%rdx, %rax
	movq	l(%rip), %rsi
	xorq	%rsi, %rax
	ret
	.size	at_quiet, .-at_quiet
	.p2align 4
	.globl	at_flags
	.type	at_flags, @function
at_flags:
	movl	%edi, %eax
	movq	%rsi, %rcx
	andl	$3, %eax
	xchgl	i(%rip), %eax
	movabsq	$-3689348814741910323, %rax
	mulq	%rdi
	movq	%rdx, %rax
	andq	$-4, %rdx
	shrq	$2, %rax
	addq	%rax, %rdx
	movq	%rdi, %rax
	subq	%rdx, %rax
	xchgq	l(%rip), %rax
	movl	%esi, %eax
	xchgw	h(%rip), %ax
	movl	%esi, %eax
	xchgb	c(%rip), %al
	lock subl	$1, i(%rip)
	sete	%al
	lock subq	$1, l(%rip)
	sete	%dl
	movzbl	%al, %eax
	movzbl	%dl, %edx
	leaq	(%rdx,%rax,2), %rax
	xorl	%edx, %edx
	addq	%rax, %rax
	lock addl	$1, i(%rip)
	sete	%dl
	addq	%rax, %rdx
	movl	%esi, %eax
	addq	%rdx, %rdx
	lock xaddl	%eax, i(%rip)
	addl	%esi, %eax
	cltq
	shrq	$63, %rax
	addq	%rdx, %rax
	xorl	%edx, %edx
	addq	%rax, %rax
	lock andw	$240, h(%rip)
	sete	%dl
	movl	%edi, %r9d
	addq	%rax, %rdx
	movzbl	c(%rip), %eax
	andl	$-127, %r9d
	addq	%rdx, %rdx
.L17:
	movl	%eax, %r8d
	movl	%eax, %esi
	orl	%r9d, %r8d
	lock cmpxchgb	%r8b, c(%rip)
	jne	.L17
	movl	%edi, %eax
	andl	$-127, %eax
	orl	%esi, %eax
	cmpb	$1, %al
	adcq	$0, %rdx
	xorl	%eax, %eax
	addq	%rdx, %rdx
	lock xorl	%edi, i(%rip)
	sete	%al
	movq	%rcx, %rsi
	addq	%rdx, %rax
	shrq	$60, %rsi
	movl	$20, %edx
	.p2align 4,,10
	.p2align 3
.L19:
	lock subq	%rsi, l(%rip)
	sete	%r8b
	leaq	1048576(%rax), %rdi
	testb	%r8b, %r8b
	cmovne	%rdi, %rax
	subl	$1, %edx
	jne	.L19
	addq	%rax, %rax
	xorl	%edx, %edx
	lock btsl	$3, i(%rip)
	setc	%dl
	addq	%rdx, %rax
	xorl	%edx, %edx
	addq	%rax, %rax
	lock btrl	$31, i(%rip)
	setc	%dl
	addq	%rax, %rdx
	xorl	%eax, %eax
	addq	%rdx, %rdx
	lock btcq	$40, l(%rip)
	setc	%al
	addq	%rdx, %rax
	xorl	%edx, %edx
	addq	%rax, %rax
	lock btsq	$63, l(%rip)
	setnc	%dl
	addq	%rax, %rdx
	xorl	%eax, %eax
	addq	%rdx, %rdx
	lock btsw	$3, h(%rip)
	setc	%al
	xorl	%r9d, %r9d
	addq	%rdx, %rax
	addq	%rax, %rax
	lock btcw	$15, h(%rip)
	setc	%r9b
	movl	%ecx, %r11d
	addq	%rax, %r9
	movl	$1, %eax
	andl	$31, %r11d
	sall	%cl, %eax
	addq	%r9, %r9
	movl	%eax, %ecx
	movl	i(%rip), %eax
.L20:
	movl	%eax, %edx
	movl	%eax, %esi
	orl	%ecx, %edx
	lock cmpxchgl	%edx, i(%rip)
	jne	.L20
	movl	%r11d, %ecx
	sarl	%cl, %esi
	movl	i(%rip), %edx
	andl	$1, %esi
	leaq	(%rsi,%r9), %rcx
	movq	%rcx, %rax
	salq	$5, %rax
	subq	%rcx, %rax
	movq	l(%rip), %r10
	movzwl	h(%rip), %r8d
	addq	%r8, %rdx
	addq	%r10, %rdx
	movzbl	c(%rip), %edi
	addq	%rdi, %rdx
	addq	%rdx, %rax
	ret
	.size	at_flags, .-at_flags
	.p2align 4
	.globl	at_exchange
	.type	at_exchange, @function
at_exchange:
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	movl	%edi, %eax
	xchgb	c(%rip), %al
	movl	%edi, %eax
	xchgw	h(%rip), %ax
	movl	%edi, %r8d
	movl	%edi, %eax
	xchgl	i(%rip), %eax
	movq	%rdi, %rax
	xchgq	l(%rip), %rax
	movabsq	$-6148914691236517205, %rax
	imulq	%rsi, %rax
	movl	%edx, %r9d
	movabsq	$6148914691236517205, %rsi
	cmpq	%rax, %rsi
	movl	%edx, %eax
	movabsq	$3689348814741910323, %rsi
	cmovnb	%edi, %eax
	movabsq	$-3689348814741910323, %rdi
	imulq	%rdx, %rdi
	cmpq	%rdi, %rsi
	movl	$17, %esi
	cmovnb	%ecx, %r9d
	testb	$1, %dl
	cmovne	%edx, %r8d
	testb	$3, %dl
	cmovne	%rdx, %rcx
	lock cmpxchgb	%sil, c(%rip)
	movq	%rdx, %r10
	movzbl	%al, %esi
	sete	%dil
	movl	%r9d, %eax
	shrq	$20, %r10
	lock cmpxchgw	%r10w, h(%rip)
	movzbl	%dil, %edi
	movzwl	%ax, %r9d
	sete	%al
	negq	%rdi
	movzbl	%al, %eax
	andl	$31, %edi
	addq	%rax, %rdi
	movl	%r8d, %eax
	movq	%rdi, %r10
	salq	$5, %r10
	subq	%rdi, %r10
	movq	%rdx, %rdi
	shrq	$9, %rdi
	lock cmpxchgl	%edi, i(%rip)
	movl	%eax, %r8d
	sete	%al
	movq	%rdx, %r11
	movzbl	%al, %eax
	shrq	%r11
	addq	%r10, %rax
	movq	%rax, %r10
	salq	$5, %r10
	subq	%rax, %r10
	movq	%rcx, %rax
	lock cmpxchgq	%r11, l(%rip)
	movq	%rax, %rcx
	sete	%al
	addq	%r9, %rsi
	movzbl	%al, %eax
	addq	%rcx, %rsi
	addq	%r10, %rax
	movq	%rax, %r10
	salq	$5, %r10
	subq	%rax, %r10
	leaq	(%rsi,%r8), %rax
	addq	%r10, %rax
	movq	%rax, %rcx
	salq	$5, %rcx
	subq	%rax, %rcx
	movq	%rdx, %rax
	shrq	$8, %rax
	xchgb	c(%rip), %al
	movzbl	%al, %eax
	addq	%rcx, %rax
	movq	%rax, %rcx
	salq	$5, %rcx
	subq	%rax, %rcx
	xchgw	h(%rip), %di
	movzwl	%di, %edi
	movq	%rdx, %rax
	addq	%rcx, %rdi
	shrq	$10, %rax
	movq	%rdi, %rcx
	salq	$5, %rcx
	subq	%rdi, %rcx
	xchgl	i(%rip), %eax
	movl	%eax, %eax
	addq	%rcx, %rax
	movq	%rax, %rcx
	salq	$5, %rcx
	subq	%rax, %rcx
	movq	%rdx, %rax
	shrq	$11, %rax
	xchgq	l(%rip), %rax
	addq	%rax, %rcx
	movl	i(%rip), %eax
	leal	1(%rax,%rax,2), %esi
	lock cmpxchgl	%esi, i(%rip)
	jne	.L34
.L33:
	movq	l(%rip), %rax
	cmpq	%rdx, %rax
	jnb	.L36
.L35:
	lock cmpxchgq	%rdx, l(%rip)
	jne	.L37
.L36:
	movq	%rcx, %rax
	salq	$5, %rax
	movzbl	c(%rip), %edi
	subq	%rcx, %rax
	movzbl	%dil, %ecx
	addq	%rcx, %rax
	movzwl	h(%rip), %esi
	movzwl	%si, %ecx
	movl	i(%rip), %edx
	movq	l(%rip), %r8
	addq	%r8, %rax
	addq	%rcx, %rax
	addq	%rdx, %rax
	ret
.L34:
	leal	(%rax,%rax,2), %esi
	addq	$1, %rcx
	addl	$1, %esi
	lock cmpxchgl	%esi, i(%rip)
	je	.L33
	jmp	.L34
.L37:
	addq	$1, %rcx
	cmpq	%rdx, %rax
	jb	.L35
	jmp	.L36
	.size	at_exchange, .-at_exchange
	.p2align 4
	.globl	at_others
	.type	at_others, @function
at_others:
	movl	$1, %ecx
	movq	%rsi, %rax
	movq	%rdi, %rdx
	movl	%ecx, %esi
	xchgb	flag(%rip), %sil
	movzbl	%sil, %esi
	addq	%rsi, %rsi
	xchgb	flag(%rip), %cl
	xorl	%edi, %edi
	xchgb	flag(%rip), %dil
	movl	%edx, %edi
	lock orq	$0, (%rsp)
	andl	$1, %edi
	xchgb	yes(%rip), %dil
	movzbl	%cl, %ecx
	andl	$1, %eax
	addq	%rsi, %rcx
	movzbl	yes(%rip), %esi
	leaq	(%rsi,%rcx,2), %rcx
	addq	%rcx, %rcx
	xchgb	yes(%rip), %al
	leaq	text.0(%rip), %rsi
	andl	$63, %edx
	addq	%rsi, %rdx
	xchgq	p(%rip), %rdx
	movl	$5, %edx
	movzbl	%al, %eax
	addq	%rcx, %rax
	salq	$6, %rax
	lock xaddq	%rdx, p(%rip)
	subq	%rsi, %rdx
	addq	%rdx, %rax
	movq	p(%rip), %rdx
	salq	$6, %rax
	subq	%rsi, %rdx
	addq	%rdx, %rax
	lock orq	$0, (%rsp)
	movzbl	yes(%rip), %ecx
	movzbl	%cl, %edx
	leaq	(%rdx,%rax,2), %rax
	ret
	.size	at_others, .-at_others
	.local	text.0
	.comm	text.0,64,32
	.local	yes
	.comm	yes,1,1
	.local	flag
	.comm	flag,1,1
	.local	p
	.comm	p,8,8
	.local	l
	.comm	l,8,8
	.local	i
	.comm	i,4,4
	.local	h
	.comm	h,2,2
	.local	c
	.comm	c,1,1
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

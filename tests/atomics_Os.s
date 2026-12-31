	.file	"atomics_c.c"
	.text
	.globl	at_fetch_Os
	.type	at_fetch_Os, @function
at_fetch_Os:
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
	imulq	$31, %rdx, %rdx
	movl	%edi, %r8d
	lock xaddw	%r8w, h(%rip)
	movzwl	%r8w, %r8d
	movl	%eax, %esi
	addq	%rdx, %r8
	movl	%eax, %edx
	imulq	$31, %r8, %r8
	lock xaddl	%edx, i(%rip)
	movl	%edx, %edx
	addq	%r8, %rdx
	movq	%rax, %r8
	imulq	$31, %rdx, %rdx
	lock xaddq	%r8, l(%rip)
	addq	%r8, %rdx
	movb	$-5, %r8b
	imulq	$31, %rdx, %rdx
	lock xaddb	%r8b, c(%rip)
	movzbl	%r8b, %r8d
	addq	%r8, %rdx
	movq	%rax, %r8
	imulq	$31, %rdx, %rdx
	shrq	$7, %r8
	negl	%r8d
	lock xaddw	%r8w, h(%rip)
	movzwl	%r8w, %r8d
	addq	%rdx, %r8
	movq	%rax, %rdx
	imulq	$31, %r8, %r8
	shrq	$5, %rdx
	negl	%edx
	lock xaddl	%edx, i(%rip)
	movl	%edx, %edx
	shrq	$9, %rax
	addq	%r8, %rdx
	negq	%rax
	imulq	$31, %rdx, %rdx
	lock xaddq	%rax, l(%rip)
	addq	%rax, %rdx
	movb	c(%rip), %al
	imulq	$31, %rdx, %rdx
.L2:
	movl	%eax, %r9d
	movzbl	%al, %r8d
	orl	$9, %r9d
	lock cmpxchgb	%r9b, c(%rip)
	jne	.L2
	addq	%rdx, %r8
	movw	h(%rip), %ax
	imulq	$31, %r8, %r8
.L3:
	movl	%eax, %r9d
	movl	%eax, %edx
	andl	%edi, %r9d
	lock cmpxchgw	%r9w, h(%rip)
	jne	.L3
	movzwl	%dx, %edi
	movl	i(%rip), %eax
	addq	%r8, %rdi
	imulq	$31, %rdi, %rdi
.L4:
	movl	%eax, %r8d
	movl	%eax, %edx
	xorl	%esi, %r8d
	lock cmpxchgl	%r8d, i(%rip)
	jne	.L4
	addq	%rdi, %rdx
	movq	l(%rip), %rax
	imulq	$31, %rdx, %rdx
.L5:
	movq	%rax, %rsi
	movq	%rax, %rdi
	xorq	%rcx, %rsi
	lock cmpxchgq	%rsi, l(%rip)
	jne	.L5
	addq	%rdi, %rdx
	imulq	$31, %rdx, %rdx
	movzbl	c(%rip), %eax
	movzwl	h(%rip), %esi
	addq	%rsi, %rax
	movl	i(%rip), %ecx
	movq	l(%rip), %r8
	addq	%r8, %rax
	addq	%rcx, %rax
	addq	%rdx, %rax
	ret
	.size	at_fetch_Os, .-at_fetch_Os
	.globl	at_quiet_Os
	.type	at_quiet_Os, @function
at_quiet_Os:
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
	lock incw	h(%rip)
	lock incl	i(%rip)
	lock subl	%esi, i(%rip)
	lock orl	$65552, i(%rip)
	movq	%rsi, %rax
	orq	$65535, %rax
	lock andl	%eax, i(%rip)
	lock xorl	$-1, i(%rip)
	lock decl	i(%rip)
	lock incl	i(%rip)
	lock addq	%rsi, l(%rip)
	lock subq	$77, l(%rip)
	shrq	%rsi
	lock orq	%rsi, l(%rip)
	salq	$9, %rdi
	lock xorq	%rdi, l(%rip)
	lock andq	$-8, l(%rip)
	lock decq	l(%rip)
	movb	c(%rip), %cl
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
	.size	at_quiet_Os, .-at_quiet_Os
	.globl	at_flags_Os
	.type	at_flags_Os, @function
at_flags_Os:
	movl	%edi, %eax
	movq	%rsi, %rcx
	andl	$3, %eax
	xchgl	i(%rip), %eax
	movl	$5, %esi
	xorl	%edx, %edx
	movq	%rdi, %rax
	divq	%rsi
	xchgq	l(%rip), %rdx
	movl	%ecx, %eax
	xchgw	h(%rip), %ax
	movl	%ecx, %eax
	xchgb	c(%rip), %al
	lock decl	i(%rip)
	sete	%al
	lock decq	l(%rip)
	sete	%dl
	movzbl	%al, %eax
	addq	%rax, %rax
	movzbl	%dl, %edx
	addq	%rdx, %rax
	xorl	%edx, %edx
	addq	%rax, %rax
	lock incl	i(%rip)
	sete	%dl
	addq	%rdx, %rax
	movl	%ecx, %edx
	addq	%rax, %rax
	lock xaddl	%edx, i(%rip)
	addl	%ecx, %edx
	movslq	%edx, %rdx
	shrq	$63, %rdx
	addq	%rax, %rdx
	xorl	%eax, %eax
	addq	%rdx, %rdx
	lock andw	$240, h(%rip)
	sete	%al
	movl	%edi, %r9d
	addq	%rax, %rdx
	movb	c(%rip), %al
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
.L19:
	lock subq	%rsi, l(%rip)
	jne	.L18
	addq	$1048576, %rax
.L18:
	decl	%edx
	jne	.L19
	addq	%rax, %rax
	xorl	%edx, %edx
	lock btsl	$3, i(%rip)
	setc	%dl
	addq	%rdx, %rax
	leaq	(%rax,%rax), %rdx
	xorl	%eax, %eax
	lock btrl	$31, i(%rip)
	setc	%al
	addq	%rdx, %rax
	leaq	(%rax,%rax), %rdx
	xorl	%eax, %eax
	lock btcq	$40, l(%rip)
	setc	%al
	addq	%rdx, %rax
	leaq	(%rax,%rax), %rdx
	xorl	%eax, %eax
	lock btsq	$63, l(%rip)
	setnc	%al
	addq	%rdx, %rax
	leaq	(%rax,%rax), %rdx
	xorl	%eax, %eax
	lock btsw	$3, h(%rip)
	setc	%al
	addq	%rdx, %rax
	xorl	%edx, %edx
	addq	%rax, %rax
	lock btcw	$15, h(%rip)
	setc	%dl
	movl	%ecx, %r11d
	addq	%rdx, %rax
	andl	$31, %r11d
	leaq	(%rax,%rax), %rdi
	movl	$1, %eax
	sall	%cl, %eax
	movl	%eax, %ecx
	movl	i(%rip), %eax
.L20:
	movl	%eax, %esi
	movl	%eax, %edx
	orl	%ecx, %esi
	lock cmpxchgl	%esi, i(%rip)
	jne	.L20
	movl	%edx, %eax
	movl	%r11d, %ecx
	sarl	%cl, %eax
	movl	i(%rip), %esi
	andl	$1, %eax
	addq	%rdi, %rax
	imulq	$31, %rax, %rax
	movq	l(%rip), %r10
	movzwl	h(%rip), %r9d
	addq	%r9, %rsi
	addq	%r10, %rsi
	movzbl	c(%rip), %r8d
	addq	%r8, %rsi
	addq	%rsi, %rax
	ret
	.size	at_flags_Os, .-at_flags_Os
	.globl	at_exchange_Os
	.type	at_exchange_Os, @function
at_exchange_Os:
	movq	%rsi, %rcx
	movl	%edi, %eax
	xchgb	c(%rip), %al
	movl	%edi, %eax
	xchgw	h(%rip), %ax
	movl	%edi, %eax
	xchgl	i(%rip), %eax
	movq	%rdi, %rax
	xchgq	l(%rip), %rax
	movl	$3, %esi
	xorl	%edx, %edx
	movq	%rcx, %rax
	movl	%ecx, %r8d
	movl	%ecx, %r9d
	movl	%ecx, %r10d
	divq	%rsi
	movl	$5, %esi
	movq	%rcx, %rax
	testq	%rdx, %rdx
	cmove	%edi, %r8d
	xorl	%edx, %edx
	divq	%rsi
	movl	%r8d, %eax
	testq	%rdx, %rdx
	movb	$17, %dl
	cmove	%edi, %r9d
	testb	$1, %cl
	cmove	%edi, %r10d
	testb	$3, %cl
	cmovne	%rcx, %rdi
	lock cmpxchgb	%dl, c(%rip)
	movq	%rcx, %r8
	movzbl	%al, %edx
	sete	%sil
	movl	%r9d, %eax
	shrq	$20, %r8
	lock cmpxchgw	%r8w, h(%rip)
	movzbl	%sil, %esi
	movzwl	%ax, %r9d
	sete	%al
	movq	%rcx, %r8
	negq	%rsi
	movzbl	%al, %eax
	shrq	$9, %r8
	andl	$31, %esi
	addq	%rax, %rsi
	movl	%r10d, %eax
	imulq	$31, %rsi, %rsi
	lock cmpxchgl	%r8d, i(%rip)
	sete	%r11b
	movl	%eax, %r10d
	movq	%rdi, %rax
	movzbl	%r11b, %r11d
	addq	%rsi, %r11
	movq	%rcx, %rsi
	imulq	$31, %r11, %r11
	shrq	%rsi
	lock cmpxchgq	%rsi, l(%rip)
	sete	%sil
	addq	%r9, %rdx
	movzbl	%sil, %esi
	addq	%rax, %rdx
	movq	%rcx, %rax
	addq	%r11, %rsi
	addq	%r10, %rdx
	shrq	$8, %rax
	imulq	$31, %rsi, %rsi
	addq	%rsi, %rdx
	imulq	$31, %rdx, %rdx
	xchgb	c(%rip), %al
	movzbl	%al, %eax
	addq	%rdx, %rax
	imulq	$31, %rax, %rax
	xchgw	h(%rip), %r8w
	movzwl	%r8w, %r8d
	movq	%rcx, %rdx
	addq	%rax, %r8
	shrq	$10, %rdx
	imulq	$31, %r8, %r8
	xchgl	i(%rip), %edx
	movl	%edx, %edx
	movq	%rcx, %rax
	addq	%r8, %rdx
	shrq	$11, %rax
	imulq	$31, %rdx, %rdx
	xchgq	l(%rip), %rax
	addq	%rax, %rdx
	movl	i(%rip), %eax
.L36:
	leal	(%rax,%rax,2), %esi
	incl	%esi
	lock cmpxchgl	%esi, i(%rip)
	je	.L48
	incq	%rdx
	jmp	.L36
.L48:
	movq	l(%rip), %rax
.L38:
	cmpq	%rcx, %rax
	jnb	.L40
	lock cmpxchgq	%rcx, l(%rip)
	je	.L40
	incq	%rdx
	jmp	.L38
.L40:
	imulq	$31, %rdx, %rax
	movb	c(%rip), %dil
	movzbl	%dil, %edx
	addq	%rdx, %rax
	movw	h(%rip), %si
	movzwl	%si, %edx
	movl	i(%rip), %ecx
	movq	l(%rip), %r8
	addq	%r8, %rax
	addq	%rdx, %rax
	movl	%ecx, %edx
	addq	%rdx, %rax
	ret
	.size	at_exchange_Os, .-at_exchange_Os
	.globl	at_others_Os
	.type	at_others_Os, @function
at_others_Os:
	movb	$1, %dl
	movq	%rsi, %rax
	movq	%rdi, %rcx
	movl	%edx, %esi
	xchgb	flag(%rip), %sil
	movzbl	%sil, %esi
	addq	%rsi, %rsi
	xchgb	flag(%rip), %dl
	xorl	%edi, %edi
	xchgb	flag(%rip), %dil
	movl	%ecx, %edi
	mfence
	andl	$1, %edi
	xchgb	yes(%rip), %dil
	movzbl	%dl, %edx
	andl	$1, %eax
	addq	%rsi, %rdx
	addq	%rdx, %rdx
	movzbl	yes(%rip), %esi
	addq	%rsi, %rdx
	addq	%rdx, %rdx
	xchgb	yes(%rip), %al
	leaq	text.0(%rip), %rsi
	andl	$63, %ecx
	addq	%rsi, %rcx
	xchgq	p(%rip), %rcx
	movzbl	%al, %eax
	addq	%rdx, %rax
	movl	$5, %edx
	salq	$6, %rax
	lock xaddq	%rdx, p(%rip)
	subq	%rsi, %rdx
	addq	%rax, %rdx
	movq	p(%rip), %rax
	salq	$6, %rdx
	subq	%rsi, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	mfence
	movb	yes(%rip), %cl
	movzbl	%cl, %edx
	addq	%rdx, %rax
	ret
	.size	at_others_Os, .-at_others_Os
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

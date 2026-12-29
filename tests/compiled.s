	.file	"compiled.c"
	.text
	.p2align 4
	.globl	gcd
	.type	gcd, @function
gcd:
	movq	%rdi, %rax
	movq	%rsi, %rdx
	testq	%rsi, %rsi
	je	.L4
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rdx, %rcx
	xorl	%edx, %edx
	divq	%rcx
	movq	%rcx, %rax
	testq	%rdx, %rdx
	jne	.L3
	movq	%rcx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rdi, %rcx
	movq	%rcx, %rax
	ret
	.size	gcd, .-gcd
	.p2align 4
	.globl	fib
	.type	fib, @function
fib:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	movq	%rdi, %r13
	pushq	%r12
	andl	$15, %r13d
	pushq	%rbp
	pushq	%rbx
	subq	$104, %rsp
	andl	$14, %edi
	je	.L7
	xorl	%r15d, %r15d
	movq	%r13, %r14
.L38:
	leaq	-1(%r14), %rax
	movq	%rax, %rbx
	andl	$15, %ebx
	testb	$14, %al
	je	.L9
	xorl	%r13d, %r13d
	movq	%r15, %rax
	movq	%r14, %r12
.L37:
	leaq	-1(%rbx), %r15
	testb	$14, %r15b
	je	.L67
	movq	%rax, %rcx
	movq	%rbx, %rdx
	xorl	%ebp, %ebp
	movq	%r13, %rax
	movq	%r15, %r14
	movq	%r12, %rbx
.L35:
	leaq	-1(%r14), %r12
	testb	$14, %r12b
	je	.L65
	movq	%rcx, %rdi
	movq	%rdx, %rsi
	movq	%rax, %rcx
	xorl	%r13d, %r13d
	movq	%rbx, %rax
	movq	%r14, %rdx
	movq	%rbp, %r15
	movq	%r12, %rbx
.L32:
	leaq	-1(%rbx), %r12
	testb	$14, %r12b
	je	.L64
	xorl	%ebp, %ebp
	movq	%r13, 32(%rsp)
	movq	%rsi, %r10
	movq	%rcx, %r9
	movq	%rdi, %r11
	movq	%rdx, %r8
	movq	%rbx, %r13
	movq	%rbp, %rsi
	movq	%rax, %rcx
.L29:
	leaq	-1(%r12), %rbp
	testb	$14, %bpl
	je	.L63
	xorl	%r14d, %r14d
	movq	%rbp, %rbx
	.p2align 4,,10
	.p2align 3
.L26:
	leaq	-1(%rbx), %rdi
	testb	$14, %dil
	je	.L57
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L23:
	leaq	-1(%rdi), %rdx
	testb	$14, %dl
	je	.L62
	movq	$0, (%rsp)
	movq	%rbp, 24(%rsp)
	movq	%r11, 8(%rsp)
	movq	%rdi, %r11
	movq	%r10, 16(%rsp)
	movq	%r14, %r10
	movq	%r12, %r14
	movq	%rbx, %r12
.L20:
	leaq	-1(%rdx), %rbx
	testb	$14, %bl
	je	.L61
	xorl	%ebp, %ebp
.L17:
	leaq	-1(%rbx), %rdi
	movq	%rcx, 88(%rsp)
	subq	$2, %rbx
	movq	%rdx, 80(%rsp)
	movq	%r11, 72(%rsp)
	movq	%r10, 64(%rsp)
	movq	%rsi, 56(%rsp)
	movq	%r8, 48(%rsp)
	movq	%r9, 40(%rsp)
	call	fib
	movq	40(%rsp), %r9
	movq	48(%rsp), %r8
	addq	%rax, %rbp
	testb	$14, %bl
	movq	56(%rsp), %rsi
	movq	64(%rsp), %r10
	movq	72(%rsp), %r11
	movq	80(%rsp), %rdx
	movq	88(%rsp), %rcx
	jne	.L17
	subq	$2, %rdx
	addq	%rbp, %rbx
	addq	%rbx, (%rsp)
	testb	$14, %dl
	jne	.L20
.L61:
	movq	(%rsp), %rax
	movq	%r11, %rdi
	movq	24(%rsp), %rbp
	movq	%r12, %rbx
	subq	$2, %rdi
	movq	%r14, %r12
	movq	8(%rsp), %r11
	movq	%r10, %r14
	addq	$1, %rax
	movq	16(%rsp), %r10
	addq	%rax, %rbp
	testb	$14, %dil
	jne	.L23
.L62:
	movq	%rbp, %rax
	subq	$2, %rbx
	addq	$1, %rax
	addq	%rax, %r14
	testb	$14, %bl
	jne	.L26
.L57:
	addq	$1, %r14
	subq	$2, %r12
	addq	%r14, %rsi
	testb	$14, %r12b
	jne	.L29
.L63:
	movq	%r13, %rbx
	movq	%rsi, %rbp
	movq	32(%rsp), %r13
	movq	%rcx, %rax
	addq	$1, %rbp
	subq	$2, %rbx
	movq	%r11, %rdi
	movq	%r8, %rdx
	movq	%r10, %rsi
	movq	%r9, %rcx
	addq	%rbp, %r13
	testb	$14, %bl
	jne	.L32
.L64:
	movq	%rdx, %r14
	movq	%r15, %rbp
	addq	$1, %r13
	movq	%rax, %rbx
	subq	$2, %r14
	movq	%rcx, %rax
	movq	%rsi, %rdx
	movq	%rdi, %rcx
	addq	%r13, %rbp
	testb	$14, %r14b
	jne	.L35
.L65:
	movq	%rbx, %r12
	movq	%rdx, %rbx
	movq	%rax, %r13
	addq	$1, %rbp
	subq	$2, %rbx
	movq	%rcx, %rax
	addq	%rbp, %r13
	testb	$14, %bl
	jne	.L37
.L67:
	movq	%rax, %r15
	movq	%r12, %r14
	leaq	1(%r13), %rbx
.L9:
	leaq	-2(%r14), %rax
	addq	%rbx, %r15
	movq	%rax, %r14
	andl	$15, %r14d
	testb	$14, %al
	jne	.L38
	movq	%r14, %r13
	addq	%r15, %r13
.L7:
	addq	$104, %rsp
	movq	%r13, %rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.size	fib, .-fib
	.p2align 4
	.globl	collatz
	.type	collatz, @function
collatz:
	xorl	%eax, %eax
	cmpl	$1, %edi
	ja	.L72
	ret
	.p2align 4,,10
	.p2align 3
.L80:
	leal	1(%rdi,%rdi,2), %edi
	addl	$1, %eax
	cmpl	$1, %edi
	jbe	.L68
.L81:
	cmpl	$499, %eax
	ja	.L79
.L72:
	testb	$1, %dil
	jne	.L80
	shrl	%edi
	addl	$1, %eax
	cmpl	$1, %edi
	ja	.L81
.L68:
	ret
	.p2align 4,,10
	.p2align 3
.L79:
	ret
	.size	collatz, .-collatz
	.p2align 4
	.globl	order
	.type	order, @function
order:
	xorl	%r8d, %r8d
	cmpq	%rsi, %rdi
	setl	%al
	setle	%r8b
	movzbl	%al, %eax
	leal	(%rax,%r8,2), %r9d
	cmpq	%rcx, %rdx
	jnb	.L83
	addl	$4, %r9d
	movl	$8, %r8d
.L84:
	xorl	%eax, %eax
	cmpl	%esi, %edi
	setl	%al
	addl	%r9d, %r8d
	sall	$4, %eax
	addl	%r8d, %eax
	cmpb	%cl, %dl
	setb	%dl
	movzbl	%dl, %edx
	sall	$5, %edx
	addl	%edx, %eax
	xorl	%edx, %edx
	cmpw	%si, %di
	setge	%dl
	sall	$6, %edx
	addl	%edx, %eax
	cmpq	%rsi, %rdi
	leal	1000(%rax), %edx
	cmove	%edx, %eax
	cltq
	ret
	.p2align 4,,10
	.p2align 3
.L83:
	sete	%r8b
	movzbl	%r8b, %r8d
	sall	$3, %r8d
	jmp	.L84
	.size	order, .-order
	.p2align 4
	.globl	hash
	.type	hash, @function
hash:
	movabsq	$-3750763034362895579, %rax
	testq	%rsi, %rsi
	je	.L86
	movabsq	$1099511628211, %rcx
	addq	%rdi, %rsi
	.p2align 4,,10
	.p2align 3
.L88:
	movzbl	(%rdi), %edx
	addq	$1, %rdi
	xorq	%rdx, %rax
	imulq	%rcx, %rax
	cmpq	%rdi, %rsi
	jne	.L88
.L86:
	ret
	.size	hash, .-hash
	.p2align 4
	.globl	sort
	.type	sort, @function
sort:
	leaq	8(%rdi), %r11
	movl	$1, %r10d
	cmpq	$1, %rsi
	jbe	.L92
	.p2align 4,,10
	.p2align 3
.L97:
	movq	(%r11), %r9
	movq	%r11, %rax
	movq	%r10, %rdx
	jmp	.L94
	.p2align 4,,10
	.p2align 3
.L96:
	movq	%rcx, (%rax)
	leaq	-8(%r8), %rax
	subq	$1, %rdx
	je	.L99
.L94:
	movq	-8(%rax), %rcx
	movq	%rax, %r8
	cmpq	%r9, %rcx
	jg	.L96
	addq	$1, %r10
	movq	%r9, (%r8)
	addq	$8, %r11
	cmpq	%r10, %rsi
	jne	.L97
.L92:
	ret
	.p2align 4,,10
	.p2align 3
.L99:
	movq	%rdi, %r8
	addq	$1, %r10
	addq	$8, %r11
	movq	%r9, (%r8)
	cmpq	%r10, %rsi
	jne	.L97
	ret
	.size	sort, .-sort
	.p2align 4
	.globl	crc32
	.type	crc32, @function
crc32:
	testq	%rsi, %rsi
	je	.L105
	addq	%rdi, %rsi
	movl	$-1, %edx
	leaq	nibble(%rip), %rcx
	.p2align 4,,10
	.p2align 3
.L104:
	movzbl	(%rdi), %eax
	addq	$1, %rdi
	xorl	%edx, %eax
	movl	%eax, %edx
	andl	$15, %eax
	shrl	$4, %edx
	xorl	(%rcx,%rax,4), %edx
	movl	%edx, %eax
	andl	$15, %edx
	shrl	$4, %eax
	xorl	(%rcx,%rdx,4), %eax
	movl	%eax, %edx
	cmpq	%rsi, %rdi
	jne	.L104
	notl	%eax
	ret
	.p2align 4,,10
	.p2align 3
.L105:
	xorl	%eax, %eax
	ret
	.size	crc32, .-crc32
	.p2align 4
	.globl	next
	.type	next, @function
next:
	movq	state(%rip), %rcx
	movq	calls(%rip), %rax
	movq	%rcx, %rdx
	addq	$1, %rax
	salq	$13, %rdx
	movq	%rax, calls(%rip)
	xorq	%rcx, %rdx
	movq	%rdx, %rcx
	shrq	$7, %rcx
	xorq	%rdx, %rcx
	movq	%rcx, %rdx
	salq	$17, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, state(%rip)
	addq	%rdx, %rax
	ret
	.size	next, .-next
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"x86 to arm"
	.text
	.p2align 4
	.globl	same
	.type	same, @function
same:
	movzbl	(%rdi), %eax
	movl	$120, %ecx
	leaq	.LC0(%rip), %rdx
	testb	%al, %al
	jne	.L109
	jmp	.L115
	.p2align 4,,10
	.p2align 3
.L111:
	movzbl	1(%rdi), %eax
	addq	$1, %rdi
	addq	$1, %rdx
	movzbl	(%rdx), %ecx
	testb	%al, %al
	je	.L116
.L109:
	cmpb	%cl, %al
	je	.L111
.L115:
	xorl	%eax, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L116:
	xorl	%eax, %eax
	testb	%cl, %cl
	sete	%al
	ret
	.size	same, .-same
	.globl	calls
	.bss
	.align 8
	.type	calls, @object
	.size	calls, 8
calls:
	.zero	8
	.globl	state
	.data
	.align 8
	.type	state, @object
	.size	state, 8
state:
	.quad	88172645463325252
	.section	.rodata
	.align 32
	.type	nibble, @object
	.size	nibble, 64
nibble:
	.long	0
	.long	498536548
	.long	997073096
	.long	651767980
	.long	1994146192
	.long	1802195444
	.long	1303535960
	.long	1342533948
	.long	-306674912
	.long	-267414716
	.long	-690576408
	.long	-882789492
	.long	-1687895376
	.long	-2032938284
	.long	-1609899400
	.long	-1111625188
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

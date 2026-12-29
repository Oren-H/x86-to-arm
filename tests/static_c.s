	.file	"static_c.c"
	.text
	.p2align 4
	.globl	elements
	.type	elements, @function
elements:
	movq	24+zeros(%rip), %rax
	movzbl	byte(%rip), %edx
	addq	16+table(%rip), %rdi
	xorq	40+table(%rip), %rsi
	leaq	-1(%rax), %r8
	movq	32+table(%rip), %rcx
	movl	count(%rip), %eax
	addl	$1, %edx
	addq	15992+zeros(%rip), %rcx
	addl	8+table(%rip), %eax
	movq	%rdi, 16+table(%rip)
	addq	%rsi, %rdi
	movq	%rcx, 15992+zeros(%rip)
	leaq	(%rcx,%rcx,2), %rcx
	movl	%eax, count(%rip)
	negl	%eax
	addq	%rcx, %rdi
	addl	%eax, %eax
	movb	%dl, byte(%rip)
	addq	%r8, %rdi
	movsbl	%dl, %edx
	cltq
	addl	8+visible(%rip), %edx
	movq	%rsi, 40+table(%rip)
	movl	%edx, 8+visible(%rip)
	leaq	5(%rdi,%rax), %rax
	movslq	%edx, %rdx
	movq	%r8, 24+zeros(%rip)
	addq	%rdx, %rax
	ret
	.size	elements, .-elements
	.p2align 4
	.globl	fields
	.type	fields, @function
fields:
	movzbl	record(%rip), %r8d
	movzwl	2+record(%rip), %ecx
	movl	4+record(%rip), %edx
	addl	%edi, %r8d
	xorl	%esi, %ecx
	addq	16+record(%rip), %rsi
	subl	%edi, %edx
	movw	%cx, 2+record(%rip)
	movsbl	%r8b, %eax
	movswl	%cx, %ecx
	addl	%ecx, %eax
	movl	%edx, 4+record(%rip)
	movslq	%edx, %rdx
	movl	$7, %ecx
	movq	%rsi, 16+record(%rip)
	cltq
	xorq	%rdx, %rsi
	addq	%rsi, %rax
	testb	%r8b, %r8b
	movb	%r8b, record(%rip)
	cmovle	%rcx, %rdx
	movq	%rsi, 24+record(%rip)
	addq	%rdx, %rax
	ret
	.size	fields, .-fields
	.p2align 4
	.globl	pointer
	.type	pointer, @function
pointer:
	andl	$1, %edi
	leaq	24+table(%rip), %rdx
	leaq	8000+zeros(%rip), %rax
	cmovne	%rdx, %rax
	movq	last.2(%rip), %rdx
	addq	(%rax), %rsi
	movq	%rax, last.2(%rip)
	movq	%rsi, (%rax)
	testq	%rdx, %rdx
	je	.L7
	addq	(%rdx), %rsi
.L7:
	cmpq	%rdx, %rax
	sete	%al
	movzbl	%al, %eax
	addq	%rsi, %rax
	ret
	.size	pointer, .-pointer
	.p2align 4
	.globl	counter
	.type	counter, @function
counter:
	movl	calls.1(%rip), %eax
	movq	best.0(%rip), %rcx
	leal	1(%rax), %edx
	movl	%edx, calls.1(%rip)
	cmpq	%rdi, %rcx
	jge	.L13
	movq	%rdi, best.0(%rip)
	movq	%rdi, %rcx
.L14:
	movslq	%edx, %rax
	addq	%rax, shared_zeros(%rip)
	andl	$1023, %edi
	imull	$1000003, %edx, %eax
	leaq	zeros(%rip), %rdx
	cltq
	addq	%rcx, %rax
	addq	(%rdx,%rdi,8), %rax
	addq	$1493, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	testq	%rsi, %rsi
	jns	.L14
	movq	$1, best.0(%rip)
	movl	$1, %ecx
	jmp	.L14
	.size	counter, .-counter
	.data
	.align 8
	.type	best.0, @object
	.size	best.0, 8
best.0:
	.quad	1
	.local	calls.1
	.comm	calls.1,4,4
	.local	last.2
	.comm	last.2,8,8
	.globl	visible
	.bss
	.align 16
	.type	visible, @object
	.size	visible, 16
visible:
	.zero	16
	.local	byte
	.comm	byte,1,1
	.local	count
	.comm	count,4,4
	.local	record
	.comm	record,32,32
	.local	zeros
	.comm	zeros,16000,32
	.data
	.align 32
	.type	table, @object
	.size	table, 48
table:
	.quad	1
	.quad	2
	.quad	3
	.quad	5
	.quad	5
	.quad	6
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

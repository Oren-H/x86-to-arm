	.file	"static_c.c"
	.text
	.data
	.align 32
	.type	table, @object
	.size	table, 48
table:
	.quad	-9
	.quad	2
	.quad	3
	.quad	-5
	.quad	5
	.quad	6
	.local	zeros
	.comm	zeros,16000,32
	.local	record
	.comm	record,32,32
	.section	.rodata
	.align 8
	.type	shorts, @object
	.size	shorts, 10
shorts:
	.value	1
	.value	-2
	.value	-9
	.value	-4
	.value	5
	.local	count
	.comm	count,4,4
	.local	byte
	.comm	byte,1,1
	.globl	visible_O0
	.bss
	.align 16
	.type	visible_O0, @object
	.size	visible_O0, 16
visible_O0:
	.zero	16
	.text
	.globl	elements_O0
	.type	elements_O0, @function
elements_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	16+table(%rip), %rdx
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, 16+table(%rip)
	movq	40+table(%rip), %rax
	xorq	-16(%rbp), %rax
	movq	%rax, 40+table(%rip)
	movq	15992+zeros(%rip), %rdx
	movq	32+table(%rip), %rax
	addq	%rdx, %rax
	movq	%rax, 15992+zeros(%rip)
	movq	24+zeros(%rip), %rax
	subq	$1, %rax
	movq	%rax, 24+zeros(%rip)
	movq	8+table(%rip), %rax
	movl	%eax, %edx
	movl	count(%rip), %eax
	addl	%edx, %eax
	movl	%eax, count(%rip)
	movzbl	byte(%rip), %eax
	addl	$1, %eax
	movb	%al, byte(%rip)
	movl	8+visible_O0(%rip), %edx
	movzbl	byte(%rip), %eax
	movsbl	%al, %eax
	addl	%edx, %eax
	movl	%eax, 8+visible_O0(%rip)
	movq	16+table(%rip), %rdx
	movq	40+table(%rip), %rax
	leaq	(%rdx,%rax), %rcx
	movq	15992+zeros(%rip), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	(%rcx,%rax), %rdx
	movq	24+zeros(%rip), %rax
	leaq	(%rdx,%rax), %rcx
	movl	$-2, %eax
	movswl	%ax, %edx
	movl	count(%rip), %eax
	imull	%edx, %eax
	cltq
	leaq	(%rcx,%rax), %rdx
	movl	$5, %eax
	movswq	%ax, %rax
	addq	%rax, %rdx
	movl	8+visible_O0(%rip), %eax
	cltq
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	elements_O0, .-elements_O0
	.globl	fields_O0
	.type	fields_O0, @function
fields_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movzbl	record(%rip), %eax
	movl	%eax, %edx
	movq	-8(%rbp), %rax
	addl	%edx, %eax
	movb	%al, record(%rip)
	movzwl	2+record(%rip), %eax
	movq	-16(%rbp), %rdx
	xorl	%edx, %eax
	movw	%ax, 2+record(%rip)
	movl	4+record(%rip), %eax
	movq	-8(%rbp), %rdx
	subl	%edx, %eax
	movl	%eax, 4+record(%rip)
	movq	16+record(%rip), %rdx
	movq	-16(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, 16+record(%rip)
	movq	16+record(%rip), %rdx
	movl	4+record(%rip), %eax
	cltq
	xorq	%rdx, %rax
	movq	%rax, 24+record(%rip)
	movzbl	record(%rip), %eax
	movsbl	%al, %edx
	movzwl	2+record(%rip), %eax
	cwtl
	addl	%edx, %eax
	movslq	%eax, %rdx
	movq	24+record(%rip), %rax
	addq	%rax, %rdx
	movzbl	record(%rip), %eax
	testb	%al, %al
	jle	.L4
	movl	4+record(%rip), %eax
	cltq
	jmp	.L5
.L4:
	movl	$7, %eax
.L5:
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	fields_O0, .-fields_O0
	.globl	pointer_O0
	.type	pointer_O0, @function
pointer_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	andl	$1, %eax
	testq	%rax, %rax
	je	.L8
	leaq	24+table(%rip), %rax
	jmp	.L9
.L8:
	leaq	8000+zeros(%rip), %rax
.L9:
	movq	%rax, -8(%rbp)
	movq	last.2(%rip), %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, last.2(%rip)
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	-32(%rbp), %rax
	addq	%rax, %rdx
	movq	-8(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	cmpq	$0, -16(%rbp)
	je	.L10
	movq	-16(%rbp), %rax
	movq	(%rax), %rax
	jmp	.L11
.L10:
	movl	$0, %eax
.L11:
	addq	%rax, %rdx
	movq	-8(%rbp), %rax
	cmpq	-16(%rbp), %rax
	sete	%al
	movzbl	%al, %eax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	pointer_O0, .-pointer_O0
	.globl	counter_O0
	.type	counter_O0, @function
counter_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movl	calls.1(%rip), %eax
	addl	$1, %eax
	movl	%eax, calls.1(%rip)
	movq	best.0(%rip), %rax
	cmpq	%rax, -8(%rbp)
	jle	.L14
	movq	-8(%rbp), %rax
	movq	%rax, best.0(%rip)
	jmp	.L15
.L14:
	cmpq	$0, -16(%rbp)
	jns	.L15
	movq	$-9, best.0(%rip)
.L15:
	movq	shared_zeros(%rip), %rdx
	movl	calls.1(%rip), %eax
	cltq
	addq	%rdx, %rax
	movq	%rax, shared_zeros(%rip)
	movl	calls.1(%rip), %eax
	imull	$1000003, %eax, %eax
	movslq	%eax, %rdx
	movq	best.0(%rip), %rax
	leaq	(%rdx,%rax), %rcx
	movq	-8(%rbp), %rax
	andl	$1023, %eax
	leaq	0(,%rax,8), %rdx
	leaq	zeros(%rip), %rax
	movq	(%rdx,%rax), %rax
	addq	%rcx, %rax
	addq	$1493, %rax
	popq	%rbp
	ret
	.size	counter_O0, .-counter_O0
	.local	last.2
	.comm	last.2,8,8
	.local	calls.1
	.comm	calls.1,4,4
	.data
	.align 8
	.type	best.0, @object
	.size	best.0, 8
best.0:
	.quad	-9
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

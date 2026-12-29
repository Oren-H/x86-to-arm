	.file	"files_a.c"
	.text
	.p2align 4
	.type	step, @function
step:
	movq	%rdi, %rcx
	leaq	state(%rip), %rdx
	leaq	(%rdi,%rdi,2), %rax
	andl	$3, %ecx
	addq	(%rdx,%rcx,8), %rax
	ret
	.size	step, .-step
	.p2align 4
	.type	mix, @function
mix:
	movq	%rsi, %rdx
	leaq	state(%rip), %rax
	andl	$7, %esi
	andl	$3, %edx
	addq	%rdi, (%rax,%rdx,8)
	call	step
	movq	%rax, %rdx
	leaq	weights(%rip), %rax
	movslq	(%rax,%rsi,4), %rax
	xorq	%rdx, %rax
	ret
	.size	mix, .-mix
	.p2align 4
	.type	choose, @function
choose:
	movl	%edi, %eax
	andl	$7, %eax
	cmpl	$5, %eax
	ja	.L5
	leaq	.L7(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L7:
	.long	.L11-.L7
	.long	.L10-.L7
	.long	.L9-.L7
	.long	.L8-.L7
	.long	.L5-.L7
	.long	.L12-.L7
	.text
	.p2align 4,,10
	.p2align 3
.L12:
	movl	$77, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movl	$5, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	leal	1(%rdi), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	leal	(%rdi,%rdi,2), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	movl	%edi, %eax
	negl	%eax
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	movl	%edi, %eax
	xorl	$21, %eax
	ret
	.size	choose, .-choose
	.p2align 4
	.globl	shared
	.type	shared, @function
shared:
	leaq	-1000(%rdi), %rax
	ret
	.size	shared, .-shared
	.p2align 4
	.globl	files_a
	.type	files_a, @function
files_a:
	movq	%rsi, %r8
	call	mix
	addq	total(%rip), %rax
	movq	%rax, %rcx
	movq	%rax, total(%rip)
	call	choose
	cltq
	imulq	only_a(%rip), %rax
	addq	%rcx, %rax
	leaq	-1000(%r8,%rax), %rax
	ret
	.size	files_a, .-files_a
	.globl	only_a
	.data
	.align 8
	.type	only_a, @object
	.size	only_a, 8
only_a:
	.quad	17
	.align 8
	.type	total, @object
	.size	total, 8
total:
	.quad	40
	.section	.rodata
	.align 32
	.type	weights, @object
	.size	weights, 32
weights:
	.long	1
	.long	10
	.long	100
	.long	1000
	.long	10000
	.long	100000
	.long	1000000
	.long	10000000
	.data
	.align 32
	.type	state, @object
	.size	state, 32
state:
	.quad	3
	.quad	5
	.quad	7
	.quad	11
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

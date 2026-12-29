	.file	"files_b.c"
	.text
	.p2align 4
	.type	mix, @function
mix:
	movq	%rdi, %rdx
	leaq	state(%rip), %rax
	andl	$3, %edx
	subq	%rsi, (%rax,%rdx,8)
	andl	$7, %esi
	leaq	weights(%rip), %rax
	movslq	(%rax,%rsi,4), %rax
	imulq	%rdi, %rax
	ret
	.size	mix, .-mix
	.p2align 4
	.type	step, @function
step:
	movq	%rdi, %rcx
	leaq	state(%rip), %rdx
	movq	%rdi, %rax
	andl	$3, %ecx
	movq	(%rdx,%rcx,8), %rdx
	addq	%rdx, %rdx
	subq	%rdx, %rax
	ret
	.size	step, .-step
	.p2align 4
	.type	shared, @function
shared:
	movq	only_a(%rip), %rax
	sarq	$3, %rdi
	leaq	1(%rax), %rdx
	addq	%rdi, %rax
	movq	%rdx, only_a(%rip)
	ret
	.size	shared, .-shared
	.p2align 4
	.type	choose, @function
choose:
	movl	%edi, %eax
	andl	$7, %eax
	cmpl	$6, %eax
	ja	.L6
	leaq	.L8(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L8:
	.long	.L12-.L8
	.long	.L11-.L8
	.long	.L10-.L8
	.long	.L6-.L8
	.long	.L9-.L8
	.long	.L6-.L8
	.long	.L13-.L8
	.text
	.p2align 4,,10
	.p2align 3
.L13:
	movl	$1, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	leal	100(%rdi), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	leal	-9(%rdi), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	movl	%edi, %eax
	notl	%eax
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	leal	(%rdi,%rdi,4), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movl	$6, %eax
	ret
	.size	choose, .-choose
	.p2align 4
	.globl	files_b
	.type	files_b, @function
files_b:
	movq	%rsi, %r9
	movq	%rdi, %r8
	call	mix
	movq	%r9, %rdi
	movq	%rax, %rsi
	call	step
	movl	%r8d, %edi
	addq	%rax, %rsi
	xorq	total(%rip), %rsi
	movq	%rsi, total(%rip)
	call	choose
	movq	%r9, %rdi
	movslq	%eax, %rcx
	imulq	only_a(%rip), %rcx
	call	shared
	addq	%rsi, %rcx
	addq	%rcx, %rax
	ret
	.size	files_b, .-files_b
	.p2align 4
	.globl	files_ab
	.type	files_ab, @function
files_ab:
	pushq	%rbp
	movq	%rdi, %rbp
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$8, %rsp
	call	files_a@PLT
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	movq	%rax, %r10
	call	files_b
	addq	$8, %rsp
	leaq	0(,%rax,4), %rdx
	popq	%rbx
	popq	%rbp
	subq	%rdx, %rax
	addq	%r10, %rax
	ret
	.size	files_ab, .-files_ab
	.data
	.align 8
	.type	only_a, @object
	.size	only_a, 8
only_a:
	.quad	1
	.align 8
	.type	total, @object
	.size	total, 8
total:
	.quad	-9
	.align 32
	.type	state, @object
	.size	state, 32
state:
	.quad	100
	.quad	-200
	.quad	300
	.quad	-400
	.section	.rodata
	.align 32
	.type	weights, @object
	.size	weights, 32
weights:
	.long	-7
	.long	6
	.long	-5
	.long	4
	.long	-3
	.long	2
	.long	-1
	.long	9
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

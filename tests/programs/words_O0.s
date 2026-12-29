	.file	"words.c"
	.text
	.local	table
	.comm	table,8,8
	.data
	.align 8
	.type	size, @object
	.size	size, 8
size:
	.quad	4
	.local	used
	.comm	used,8,8
	.text
	.type	hash, @function
hash:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	$5381, -8(%rbp)
	jmp	.L2
.L3:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	leaq	(%rax,%rdx), %rcx
	movq	-24(%rbp), %rax
	leaq	1(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	xorq	%rcx, %rax
	movq	%rax, -8(%rbp)
.L2:
	movq	-24(%rbp), %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	jne	.L3
	movq	-8(%rbp), %rax
	popq	%rbp
	ret
	.size	hash, .-hash
	.section	.rodata
.LC0:
	.string	"calloc"
	.text
	.type	grow, @function
grow:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$56, %rsp
	movq	table(%rip), %rax
	movq	%rax, -40(%rbp)
	movq	size(%rip), %rax
	movq	%rax, -48(%rbp)
	movq	size(%rip), %rax
	addq	%rax, %rax
	movq	%rax, size(%rip)
	movq	size(%rip), %rax
	movl	$8, %esi
	movq	%rax, %rdi
	call	calloc@PLT
	movq	%rax, table(%rip)
	movq	table(%rip), %rax
	testq	%rax, %rax
	jne	.L6
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	call	perror@PLT
	movl	$3, %edi
	call	exit@PLT
.L6:
	movq	$0, -24(%rbp)
	jmp	.L7
.L10:
	movq	-24(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	movq	-40(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, -32(%rbp)
	jmp	.L8
.L9:
	movq	-32(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -56(%rbp)
	movq	table(%rip), %rbx
	movq	-32(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, %rdi
	call	hash
	movq	size(%rip), %rcx
	movl	$0, %edx
	divq	%rcx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rbx, %rax
	movq	(%rax), %rdx
	movq	-32(%rbp), %rax
	movq	%rdx, 24(%rax)
	movq	table(%rip), %rbx
	movq	-32(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, %rdi
	call	hash
	movq	size(%rip), %rcx
	movl	$0, %edx
	divq	%rcx
	movq	%rdx, %rax
	salq	$3, %rax
	leaq	(%rbx,%rax), %rdx
	movq	-32(%rbp), %rax
	movq	%rax, (%rdx)
	movq	-56(%rbp), %rax
	movq	%rax, -32(%rbp)
.L8:
	cmpq	$0, -32(%rbp)
	jne	.L9
	addq	$1, -24(%rbp)
.L7:
	movq	-24(%rbp), %rax
	cmpq	-48(%rbp), %rax
	jb	.L10
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
	nop
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	grow, .-grow
	.type	count, @function
count:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$88, %rsp
	movq	%rdi, -88(%rbp)
	movq	%rsi, -96(%rbp)
	movq	table(%rip), %rbx
	movq	-88(%rbp), %rax
	movq	%rax, %rdi
	call	hash
	movq	size(%rip), %rcx
	movl	$0, %edx
	divq	%rcx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rbx, %rax
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -24(%rbp)
	jmp	.L12
.L15:
	movq	-24(%rbp), %rax
	movq	(%rax), %rax
	movq	-88(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L13
	movq	-24(%rbp), %rax
	movq	8(%rax), %rax
	leaq	1(%rax), %rdx
	movq	-24(%rbp), %rax
	movq	%rdx, 8(%rax)
	jmp	.L11
.L13:
	movq	-24(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -24(%rbp)
.L12:
	cmpq	$0, -24(%rbp)
	jne	.L15
	movl	$32, %edi
	call	malloc@PLT
	movq	%rax, -40(%rbp)
	movq	-88(%rbp), %rax
	movq	%rax, %rdi
	call	strdup@PLT
	movq	%rax, %rcx
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	-40(%rbp), %rax
	movq	%rcx, (%rax)
	movq	-40(%rbp), %rax
	movq	$1, 8(%rax)
	movq	-40(%rbp), %rax
	movq	-96(%rbp), %rcx
	movq	%rcx, 16(%rax)
	movq	-40(%rbp), %rax
	movq	%rdx, 24(%rax)
	movq	-32(%rbp), %rax
	movq	-40(%rbp), %rdx
	movq	%rdx, (%rax)
	movq	used(%rip), %rax
	addq	$1, %rax
	movq	%rax, used(%rip)
	movq	used(%rip), %rax
	movq	size(%rip), %rdx
	cmpq	%rax, %rdx
	jnb	.L11
	call	grow
.L11:
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	count, .-count
	.type	by_count, @function
by_count:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	movq	-32(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	8(%rax), %rdx
	movq	-16(%rbp), %rax
	movq	8(%rax), %rax
	cmpq	%rax, %rdx
	je	.L19
	movq	-8(%rbp), %rax
	movq	8(%rax), %rdx
	movq	-16(%rbp), %rax
	movq	8(%rax), %rax
	cmpq	%rax, %rdx
	jnb	.L20
	movl	$1, %eax
	jmp	.L22
.L20:
	movl	$-1, %eax
	jmp	.L22
.L19:
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	-8(%rbp), %rax
	movq	(%rax), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strcmp@PLT
.L22:
	leave
	ret
	.size	by_count, .-by_count
	.section	.rodata
.LC1:
	.string	" "
.LC2:
	.string	" *"
.LC3:
	.string	""
	.align 8
.LC4:
	.string	"%5lu  %-20s first in line %lu, %zu letters%s\n"
	.align 8
.LC5:
	.string	"%lu lines, %lu bytes, %zu words\n"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$136, %rsp
	movl	%edi, -132(%rbp)
	movq	%rsi, -144(%rbp)
	movq	$0, -112(%rbp)
	movq	$0, -120(%rbp)
	movq	$0, -24(%rbp)
	movq	$0, -32(%rbp)
	movq	$0, -40(%rbp)
	movq	size(%rip), %rax
	movl	$8, %esi
	movq	%rax, %rdi
	call	calloc@PLT
	movq	%rax, table(%rip)
	jmp	.L24
.L31:
	addq	$1, -32(%rbp)
	movq	-96(%rbp), %rax
	addq	%rax, -40(%rbp)
	movq	-112(%rbp), %rax
	movq	%rax, -48(%rbp)
	jmp	.L25
.L28:
	call	__ctype_b_loc@PLT
	movq	(%rax), %rdx
	movq	-48(%rbp), %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	addq	%rax, %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	movzwl	%ax, %eax
	andl	$8, %eax
	testl	%eax, %eax
	je	.L26
	movq	-48(%rbp), %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	movl	%eax, %edi
	call	tolower@PLT
	movl	%eax, %edx
	jmp	.L27
.L26:
	movl	$32, %edx
.L27:
	movq	-48(%rbp), %rax
	movb	%dl, (%rax)
	addq	$1, -48(%rbp)
.L25:
	movq	-48(%rbp), %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	jne	.L28
	movq	-112(%rbp), %rax
	leaq	.LC1(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strtok@PLT
	movq	%rax, -56(%rbp)
	jmp	.L29
.L30:
	movq	-32(%rbp), %rdx
	movq	-56(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	count
	leaq	.LC1(%rip), %rax
	movq	%rax, %rsi
	movl	$0, %edi
	call	strtok@PLT
	movq	%rax, -56(%rbp)
.L29:
	cmpq	$0, -56(%rbp)
	jne	.L30
.L24:
	movq	stdin(%rip), %rdx
	leaq	-120(%rbp), %rcx
	leaq	-112(%rbp), %rax
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	getline@PLT
	movq	%rax, -96(%rbp)
	cmpq	$0, -96(%rbp)
	jg	.L31
	movq	-112(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
	movq	$0, -64(%rbp)
	movq	$0, -72(%rbp)
	jmp	.L32
.L35:
	movq	table(%rip), %rax
	movq	-72(%rbp), %rdx
	salq	$3, %rdx
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, -80(%rbp)
	jmp	.L33
.L34:
	movq	-24(%rbp), %rax
	addq	$1, %rax
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	realloc@PLT
	movq	%rax, -64(%rbp)
	movq	-24(%rbp), %rax
	leaq	1(%rax), %rdx
	movq	%rdx, -24(%rbp)
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	addq	%rax, %rdx
	movq	-80(%rbp), %rax
	movq	%rax, (%rdx)
	movq	-80(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -80(%rbp)
.L33:
	cmpq	$0, -80(%rbp)
	jne	.L34
	addq	$1, -72(%rbp)
.L32:
	movq	size(%rip), %rax
	cmpq	%rax, -72(%rbp)
	jb	.L35
	movq	-24(%rbp), %rsi
	movq	-64(%rbp), %rax
	leaq	by_count(%rip), %rdx
	movq	%rdx, %rcx
	movl	$8, %edx
	movq	%rax, %rdi
	call	qsort@PLT
	cmpl	$1, -132(%rbp)
	jle	.L36
	movq	-144(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rax
	movl	$10, %edx
	movl	$0, %esi
	movq	%rax, %rdi
	call	strtoul@PLT
	jmp	.L37
.L36:
	movq	-24(%rbp), %rax
.L37:
	movq	%rax, -104(%rbp)
	movq	$0, -88(%rbp)
	jmp	.L38
.L42:
	movq	-88(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	8(%rax), %rax
	cmpq	$9, %rax
	jbe	.L39
	leaq	.LC2(%rip), %rbx
	jmp	.L40
.L39:
	leaq	.LC3(%rip), %rbx
.L40:
	movq	-88(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	(%rax), %rax
	movq	%rax, %rdi
	call	strlen@PLT
	movq	%rax, %rsi
	movq	-88(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	16(%rax), %rcx
	movq	-88(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	(%rax), %rdx
	movq	-88(%rbp), %rax
	leaq	0(,%rax,8), %rdi
	movq	-64(%rbp), %rax
	addq	%rdi, %rax
	movq	(%rax), %rax
	movq	8(%rax), %rax
	movq	%rbx, %r9
	movq	%rsi, %r8
	movq	%rax, %rsi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$1, -88(%rbp)
.L38:
	movq	-88(%rbp), %rax
	cmpq	-24(%rbp), %rax
	jnb	.L41
	movq	-88(%rbp), %rax
	cmpq	-104(%rbp), %rax
	jb	.L42
.L41:
	movq	stderr(%rip), %rax
	movq	-24(%rbp), %rsi
	movq	-40(%rbp), %rcx
	movq	-32(%rbp), %rdx
	movq	%rsi, %r8
	leaq	.LC5(%rip), %rsi
	movq	%rax, %rdi
	movl	$0, %eax
	call	fprintf@PLT
	movq	-24(%rbp), %rcx
	movq	%rcx, %rax
	shrq	$3, %rax
	movabsq	$2951479051793528259, %rdx
	mulq	%rdx
	shrq	$2, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,4), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

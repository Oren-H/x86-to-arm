	.file	"pointers_c.c"
	.text
	.type	add, @function
add:
	leaq	25(%rdi,%rsi), %rax
	ret
	.size	add, .-add
	.type	sub, @function
sub:
	movq	%rdi, %rax
	subq	%rsi, %rax
	ret
	.size	sub, .-sub
	.type	max, @function
max:
	cmpq	%rdi, %rsi
	movq	%rdi, %rax
	cmovge	%rsi, %rax
	ret
	.size	max, .-max
	.globl	times_Os
	.type	times_Os, @function
times_Os:
	movq	%rdi, %rax
	imulq	%rsi, %rax
	ret
	.size	times_Os, .-times_Os
	.type	depth, @function
depth:
	movl	$1, %ecx
	xorl	%eax, %eax
.L8:
	testq	%rdi, %rdi
	je	.L5
	cmpq	%rsi, 16(%rdi)
	movq	8(%rdi), %rdx
	cmovg	(%rdi), %rdx
	addq	%rcx, %rax
	addq	%rcx, %rcx
	movq	%rdx, %rdi
	jmp	.L8
.L5:
	ret
	.size	depth, .-depth
	.globl	lengths_Os
	.type	lengths_Os, @function
lengths_Os:
	movl	$6, %ecx
	movq	%rdi, %rax
	xorl	%edx, %edx
	movq	%rsi, %r8
	divq	%rcx
	leaq	names(%rip), %r9
	xorl	%ecx, %ecx
	movq	(%r9,%rdx,8), %rdx
.L11:
	movsbq	(%rdx), %rax
	testb	%al, %al
	je	.L21
	imulq	$131, %rcx, %rcx
	incq	%rdx
	addq	%rax, %rcx
	jmp	.L11
.L21:
	xorl	%esi, %esi
.L16:
	movq	%r8, %rax
	leaq	2(%rsi), %rdi
	cqto
	idivq	%rdi
	testq	%rdx, %rdx
	je	.L13
	movq	(%r9,%rsi,8), %rax
	movl	%esi, %edi
.L14:
	movsbl	(%rax), %edx
	testb	%dl, %dl
	je	.L13
	xorl	%edi, %edx
	incq	%rax
	movslq	%edx, %rdx
	addq	%rdx, %rcx
	jmp	.L14
.L13:
	incq	%rsi
	cmpq	$6, %rsi
	jne	.L16
	movq	%rcx, %rax
	ret
	.size	lengths_Os, .-lengths_Os
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"mas"
	.text
	.globl	operate_Os
	.type	operate_Os, @function
operate_Os:
	movl	$3, %ecx
	movq	%rsi, %rax
	xorl	%edx, %edx
	pushq	%r15
	divq	%rcx
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	subq	$24, %rsp
	leaq	ops(%rip), %rbx
	movq	%rdi, %r13
	xorl	%r12d, %r12d
	movq	%rsi, 8(%rsp)
	leaq	120(%rbx), %r15
	leaq	.LC0(%rip), %rbp
	movq	%rdx, %r14
.L24:
	movq	(%rbx), %rax
	movb	0(%rbp,%r14), %dl
	cmpb	%dl, (%rax)
	je	.L23
	movq	8(%rsp), %rsi
	movq	%r13, %rdi
	call	*8(%rbx)
	movq	%rax, %rcx
	movslq	16(%rbx), %rax
	imulq	%rcx, %rax
	addq	%rax, %r12
.L23:
	addq	$24, %rbx
	cmpq	%r15, %rbx
	jne	.L24
	addq	$24, %rsp
	movq	%r12, %rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.size	operate_Os, .-operate_Os
	.globl	cells_Os
	.type	cells_Os, @function
cells_Os:
	movq	chosen(%rip), %rax
	movq	%rdi, %rcx
	leaq	rows(%rip), %rdx
	andl	$3, %ecx
	movq	(%rax), %rax
	leaq	(%rdx,%rcx,8), %r8
	movq	(%rdx,%rcx,8), %rdx
	leaq	88+grid(%rip), %rcx
	movq	%r8, chosen(%rip)
	movq	(%rax), %rax
	addq	%rsi, (%rdx)
	andl	$4, %edi
	leaq	-48(%rcx), %rdx
	cmovne	%rdx, %rcx
	leaq	grid(%rip), %rdi
	xorl	%edx, %edx
	movq	%rcx, 24+rows(%rip)
.L29:
	movl	%edx, %esi
	imulq	$7, %rax, %rax
	movl	%edx, %r8d
	incl	%edx
	sarl	$2, %esi
	andl	$3, %r8d
	movslq	%esi, %rsi
	leaq	(%r8,%rsi,4), %rsi
	addq	(%rdi,%rsi,8), %rax
	cmpl	$12, %edx
	jne	.L29
	addq	(%rcx), %rax
	ret
	.size	cells_Os, .-cells_Os
	.globl	search_Os
	.type	search_Os, @function
search_Os:
	movq	%rdi, %rax
	movl	$50, %ecx
	movq	%rsi, %r10
	movq	%rdi, %r9
	cqto
	leaq	root(%rip), %r11
	andl	$1, %r9d
	idivq	%rcx
	movq	%r11, %rdi
	movq	%rdx, %rsi
	call	depth
	movq	%r10, %rsi
	movq	%r11, %rdi
	movq	%rax, %r8
	call	depth
	imulq	$100, %r8, %r8
	addq	%r9, 16+leaf1(%rip)
	addq	%r8, %rax
	ret
	.size	search_Os, .-search_Os
	.section	.data.rel.local,"aw"
	.align 16
	.type	root, @object
	.size	root, 24
root:
	.quad	inner
	.quad	leaf3
	.quad	30
	.data
	.align 16
	.type	leaf3, @object
	.size	leaf3, 24
leaf3:
	.quad	0
	.quad	0
	.quad	40
	.section	.data.rel.local
	.align 16
	.type	inner, @object
	.size	inner, 24
inner:
	.quad	leaf1
	.quad	leaf2
	.quad	20
	.data
	.align 16
	.type	leaf2, @object
	.size	leaf2, 24
leaf2:
	.quad	0
	.quad	0
	.quad	25
	.align 16
	.type	leaf1, @object
	.size	leaf1, 24
leaf1:
	.quad	0
	.quad	0
	.quad	10
	.section	.data.rel.local
	.align 8
	.type	chosen, @object
	.size	chosen, 8
chosen:
	.quad	rows+8
	.align 32
	.type	rows, @object
	.size	rows, 32
rows:
	.quad	grid+64
	.quad	grid+8
	.quad	grid+32
	.quad	grid+88
	.data
	.align 32
	.type	grid, @object
	.size	grid, 96
grid:
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	5
	.quad	25
	.quad	7
	.quad	8
	.quad	9
	.quad	10
	.quad	11
	.quad	12
	.section	.rodata.str1.1
.LC1:
	.string	"add"
.LC2:
	.string	"sub"
.LC3:
	.string	"times"
.LC4:
	.string	"max"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	ops, @object
	.size	ops, 120
ops:
	.quad	.LC1
	.quad	add
	.long	3
	.zero	4
	.quad	.LC2
	.quad	sub
	.long	25
	.zero	4
	.quad	.LC3
	.quad	times_Os
	.long	1
	.zero	4
	.quad	.LC4
	.quad	max
	.long	7
	.zero	4
	.quad	.LC1
	.quad	add
	.long	-1
	.zero	4
	.section	.rodata.str1.1
.LC5:
	.string	"zero"
.LC6:
	.string	"one25"
.LC7:
	.string	""
.LC8:
	.string	"a longer name"
.LC9:
	.string	"x\ty"
	.section	.data.rel.ro.local
	.align 32
	.type	names, @object
	.size	names, 48
names:
	.quad	.LC5
	.quad	.LC6
	.quad	.LC7
	.quad	.LC8
	.quad	.LC9
	.quad	.LC6
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

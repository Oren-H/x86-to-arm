	.file	"pointers_c.c"
	.text
	.p2align 4
	.type	add, @function
add:
	leaq	1(%rdi,%rsi), %rax
	ret
	.size	add, .-add
	.p2align 4
	.type	sub, @function
sub:
	movq	%rdi, %rax
	subq	%rsi, %rax
	ret
	.size	sub, .-sub
	.p2align 4
	.type	max, @function
max:
	cmpq	%rdi, %rsi
	movq	%rdi, %rax
	cmovge	%rsi, %rax
	ret
	.size	max, .-max
	.p2align 4
	.globl	times
	.type	times, @function
times:
	movq	%rdi, %rax
	imulq	%rsi, %rax
	ret
	.size	times, .-times
	.p2align 4
	.type	depth, @function
depth:
	testq	%rdi, %rdi
	je	.L10
	movl	$1, %eax
	xorl	%edx, %edx
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L11:
	movq	%rcx, %rax
.L9:
	movq	16(%rdi), %r8
	movq	(%rdi), %rcx
	cmpq	%r8, %rsi
	cmovge	8(%rdi), %rcx
	addq	%rax, %rdx
	movq	%rcx, %rdi
	leaq	(%rax,%rax), %rcx
	testq	%rdi, %rdi
	jne	.L11
	movq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	xorl	%edx, %edx
	movq	%rdx, %rax
	ret
	.size	depth, .-depth
	.p2align 4
	.globl	lengths
	.type	lengths, @function
lengths:
	movabsq	$-6148914691236517205, %rax
	leaq	names(%rip), %r9
	movq	%rsi, %r8
	xorl	%ecx, %ecx
	mulq	%rdi
	shrq	$2, %rdx
	leaq	(%rdx,%rdx,2), %rax
	addq	%rax, %rax
	subq	%rax, %rdi
	movq	(%r9,%rdi,8), %rax
	movsbq	(%rax), %rdx
	testb	%dl, %dl
	je	.L13
	.p2align 4,,10
	.p2align 3
.L14:
	movq	%rcx, %rsi
	addq	$1, %rax
	salq	$6, %rsi
	addq	%rcx, %rsi
	leaq	(%rcx,%rsi,2), %rcx
	addq	%rdx, %rcx
	movsbq	(%rax), %rdx
	testb	%dl, %dl
	jne	.L14
.L13:
	xorl	%edi, %edi
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L15:
	addq	$1, %rdi
	cmpq	$6, %rdi
	je	.L28
.L17:
	movq	%r8, %rax
	leaq	2(%rdi), %rsi
	cqto
	idivq	%rsi
	testq	%rdx, %rdx
	je	.L15
	movq	(%r9,%rdi,8), %rsi
	movsbl	(%rsi), %edx
	testb	%dl, %dl
	je	.L15
	movl	%edi, %eax
	.p2align 4,,10
	.p2align 3
.L16:
	xorl	%eax, %edx
	addq	$1, %rsi
	movslq	%edx, %rdx
	addq	%rdx, %rcx
	movsbl	(%rsi), %edx
	testb	%dl, %dl
	jne	.L16
	addq	$1, %rdi
	cmpq	$6, %rdi
	jne	.L17
.L28:
	movq	%rcx, %rax
	ret
	.size	lengths, .-lengths
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"mas"
	.text
	.p2align 4
	.globl	operate
	.type	operate, @function
operate:
	movabsq	$-6148914691236517205, %rax
	pushq	%r15
	mulq	%rsi
	pushq	%r14
	movl	$97, %eax
	pushq	%r13
	leaq	.LC0(%rip), %r13
	pushq	%r12
	xorl	%r12d, %r12d
	pushq	%rbp
	movq	%rdx, %r15
	andq	$-2, %rdx
	movq	%rsi, %rbp
	pushq	%rbx
	shrq	%r15
	leaq	ops(%rip), %rbx
	addq	%r15, %rdx
	movq	%rsi, %r15
	leaq	120(%rbx), %r14
	subq	%rdx, %r15
	subq	$24, %rsp
	movq	%rdi, 8(%rsp)
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L34:
	movq	(%rbx), %rax
	movzbl	(%rax), %eax
.L32:
	cmpb	%al, 0(%r13,%r15)
	je	.L30
	movq	8(%rsp), %rdi
	movq	%rbp, %rsi
	call	*8(%rbx)
	movslq	16(%rbx), %rdx
	imulq	%rax, %rdx
	addq	%rdx, %r12
.L30:
	addq	$24, %rbx
	cmpq	%r14, %rbx
	jne	.L34
	addq	$24, %rsp
	movq	%r12, %rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.size	operate, .-operate
	.p2align 4
	.globl	cells
	.type	cells, @function
cells:
	movq	chosen(%rip), %rax
	movq	%rdi, %rcx
	leaq	rows(%rip), %rdx
	andl	$3, %ecx
	movq	(%rax), %rax
	leaq	(%rdx,%rcx,8), %r8
	movq	(%rdx,%rcx,8), %rdx
	movq	%r8, chosen(%rip)
	leaq	88+grid(%rip), %r8
	movq	(%rax), %rax
	addq	%rsi, (%rdx)
	andl	$4, %edi
	leaq	-48(%r8), %rdx
	cmovne	%rdx, %r8
	leaq	grid(%rip), %rdi
	xorl	%edx, %edx
	movq	%r8, 24+rows(%rip)
	.p2align 4,,10
	.p2align 3
.L37:
	leaq	0(,%rax,8), %rcx
	movl	%edx, %esi
	subq	%rax, %rcx
	movl	%edx, %eax
	andl	$3, %esi
	addl	$1, %edx
	sarl	$2, %eax
	cltq
	leaq	(%rsi,%rax,4), %rax
	addq	(%rdi,%rax,8), %rcx
	movq	%rcx, %rax
	cmpl	$12, %edx
	jne	.L37
	addq	(%r8), %rax
	ret
	.size	cells, .-cells
	.p2align 4
	.globl	search
	.type	search, @function
search:
	movabsq	$-6640827866535438581, %rax
	pushq	%rbx
	movq	%rsi, %r11
	leaq	root(%rip), %rbx
	imulq	%rdi
	movq	%rdi, %rax
	movq	%rdi, %rsi
	movq	%rdi, %r9
	sarq	$63, %rax
	andl	$1, %r9d
	addq	%rdi, %rdx
	movq	%rbx, %rdi
	sarq	$5, %rdx
	subq	%rax, %rdx
	leaq	(%rdx,%rdx,4), %rax
	leaq	(%rax,%rax,4), %rax
	addq	%rax, %rax
	subq	%rax, %rsi
	call	depth
	movq	%rbx, %rdi
	movq	%r11, %rsi
	movq	%rax, %r10
	call	depth
	addq	%r9, 16+leaf1(%rip)
	popq	%rbx
	movq	%rax, %rdx
	leaq	(%r10,%r10,4), %rax
	leaq	(%rax,%rax,4), %rax
	leaq	(%rdx,%rax,4), %rax
	ret
	.size	search, .-search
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
	.quad	1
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
	.quad	1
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
	.long	1
	.zero	4
	.quad	.LC3
	.quad	times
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
	.string	"one1"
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

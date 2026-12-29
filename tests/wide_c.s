	.file	"wide_c.c"
	.text
	.p2align 4
	.globl	high_signed
	.type	high_signed, @function
high_signed:
	movq	%rdi, %rax
	imulq	%rsi
	movq	%rdx, %rax
	ret
	.size	high_signed, .-high_signed
	.p2align 4
	.globl	high_unsigned
	.type	high_unsigned, @function
high_unsigned:
	movq	%rdi, %rax
	mulq	%rsi
	movq	%rdx, %rax
	ret
	.size	high_unsigned, .-high_unsigned
	.p2align 4
	.globl	halves
	.type	halves, @function
halves:
	movq	%rdi, %rax
	movl	%edx, %ecx
	imulq	%rsi
	movslq	%ecx, %rdi
	movq	%rax, %r8
	movq	%rdi, %rax
	movq	%rdx, %r9
	imulq	%rsi
	movq	%rdx, %rcx
	leaq	0(,%rdx,8), %rdx
	movq	%rax, %rsi
	movq	%r9, %rax
	subq	%rcx, %rdx
	movq	%r8, %rcx
	salq	$5, %rax
	subq	%rsi, %rcx
	subq	%r9, %rax
	addq	%rcx, %rdx
	addq	%rdx, %rax
	ret
	.size	halves, .-halves
	.p2align 4
	.globl	high_mixed
	.type	high_mixed, @function
high_mixed:
	movl	%esi, %esi
	movq	%rsi, %rax
	imulq	%rdi
	movq	%rdi, %rax
	movq	%rdx, %rsi
	imulq	%rdi
	movq	%rsi, %rax
	xorq	%rdx, %rax
	ret
	.size	high_mixed, .-high_mixed
	.p2align 4
	.globl	long7
	.type	long7, @function
long7:
	movabsq	$5270498306774157605, %rax
	imulq	%rdi
	movq	%rdi, %rax
	sarq	$63, %rax
	sarq	%rdx
	subq	%rax, %rdx
	imulq	$1000003, %rdx, %rax
	leaq	0(,%rdx,8), %rcx
	subq	%rdx, %rcx
	subq	%rcx, %rdi
	addq	%rdi, %rax
	ret
	.size	long7, .-long7
	.p2align 4
	.globl	long10
	.type	long10, @function
long10:
	movabsq	$7378697629483820647, %rax
	imulq	%rdi
	movq	%rdi, %rax
	sarq	$63, %rax
	sarq	$2, %rdx
	subq	%rax, %rdx
	imulq	$1000003, %rdx, %rax
	leaq	(%rdx,%rdx,4), %rdx
	addq	%rdx, %rdx
	subq	%rdx, %rdi
	addq	%rdi, %rax
	ret
	.size	long10, .-long10
	.p2align 4
	.globl	long1000
	.type	long1000, @function
long1000:
	movabsq	$2361183241434822607, %rax
	imulq	%rdi
	movq	%rdi, %rax
	sarq	$63, %rax
	sarq	$7, %rdx
	subq	%rax, %rdx
	imulq	$999003, %rdx, %rdx
	leaq	(%rdx,%rdi), %rax
	ret
	.size	long1000, .-long1000
	.p2align 4
	.globl	long_minus3
	.type	long_minus3, @function
long_minus3:
	movabsq	$6148914691236517206, %rax
	movq	%rdi, %rcx
	imulq	%rdi
	sarq	$63, %rcx
	movq	%rcx, %rax
	subq	%rdx, %rax
	subq	%rcx, %rdx
	imulq	$1000003, %rax, %rax
	leaq	(%rdx,%rdx,2), %rdx
	subq	%rdx, %rdi
	addq	%rdi, %rax
	ret
	.size	long_minus3, .-long_minus3
	.p2align 4
	.globl	long_powers
	.type	long_powers, @function
long_powers:
	movq	%rdi, %rcx
	movq	%rdi, %rsi
	movq	%rdi, %rdx
	shrq	$63, %rcx
	sarq	$63, %rsi
	leaq	(%rdi,%rcx), %rax
	andl	$1, %eax
	subq	%rcx, %rax
	movq	%rdi, %rcx
	shrq	$63, %rcx
	leaq	(%rax,%rax,2), %rax
	addq	%rdi, %rcx
	sarq	%rcx
	addq	%rax, %rcx
	testq	%rdi, %rdi
	leaq	7(%rdi), %rax
	cmovns	%rdi, %rax
	shrq	$54, %rsi
	sarq	$3, %rax
	leaq	(%rax,%rax,4), %rax
	addq	%rcx, %rax
	leaq	(%rdi,%rsi), %rcx
	andl	$1023, %ecx
	subq	%rsi, %rcx
	leaq	(%rax,%rcx,8), %rax
	subq	%rcx, %rax
	testq	%rdi, %rdi
	leaq	15(%rdi), %rcx
	cmovns	%rdi, %rcx
	sarq	$4, %rcx
	negq	%rcx
	leaq	(%rcx,%rcx,8), %rcx
	addq	%rcx, %rax
	movabsq	$1099511627775, %rcx
	addq	%rdi, %rcx
	testq	%rdi, %rdi
	cmovs	%rcx, %rdx
	sarq	$40, %rdx
	leaq	(%rdx,%rdx,4), %rcx
	leaq	(%rdx,%rcx,2), %rdx
	addq	%rdx, %rax
	ret
	.size	long_powers, .-long_powers
	.p2align 4
	.globl	long_big
	.type	long_big, @function
long_big:
	movabsq	$-8543223828751151131, %rax
	imulq	%rdi
	movabsq	$1026796995426418689, %rax
	leaq	(%rdx,%rdi), %rcx
	sarq	$63, %rdi
	imulq	%rsi
	movq	%rsi, %rax
	sarq	$29, %rcx
	sarq	$63, %rax
	subq	%rdi, %rcx
	sarq	$36, %rdx
	subq	%rax, %rdx
	movabsq	$1234567890123, %rax
	imulq	%rax, %rdx
	subq	%rdx, %rsi
	leaq	(%rcx,%rsi), %rax
	ret
	.size	long_big, .-long_big
	.p2align 4
	.globl	int_constants
	.type	int_constants, @function
int_constants:
	movslq	%edi, %rcx
	imulq	$-1840700269, %rcx, %rax
	movl	%ecx, %esi
	movl	%ecx, %edi
	movq	%rcx, %rdx
	sarl	$31, %esi
	shrq	$32, %rax
	addl	%ecx, %eax
	sarl	$2, %eax
	subl	%esi, %eax
	leal	0(,%rax,8), %r8d
	subl	%eax, %r8d
	cltq
	subl	%r8d, %edi
	movl	%ecx, %r8d
	movslq	%edi, %rdi
	leaq	(%rdi,%rdi,2), %rdi
	addq	%rax, %rdi
	imulq	$1717986919, %rcx, %rax
	sarq	$34, %rax
	subl	%esi, %eax
	cltq
	leaq	(%rax,%rax,4), %rax
	addq	%rax, %rdi
	imulq	$274877907, %rcx, %rax
	imulq	$1431655766, %rcx, %rcx
	sarq	$38, %rax
	subl	%esi, %eax
	shrq	$32, %rcx
	imull	$1000, %eax, %eax
	subl	%eax, %r8d
	movslq	%r8d, %r8
	leaq	(%rdi,%r8,8), %rax
	movl	%esi, %edi
	subl	%ecx, %edi
	subl	%esi, %ecx
	subq	%r8, %rax
	leal	(%rcx,%rcx,2), %ecx
	movslq	%edi, %rdi
	subl	%ecx, %edx
	leaq	(%rdi,%rdi,4), %r8
	movslq	%edx, %rdx
	leaq	(%rdi,%r8,2), %rdi
	leaq	(%rdx,%rdx,2), %rcx
	addq	%rdi, %rax
	leaq	(%rdx,%rcx,4), %rdx
	addq	%rdx, %rax
	ret
	.size	int_constants, .-int_constants
	.p2align 4
	.globl	int_powers
	.type	int_powers, @function
int_powers:
	movl	%edi, %esi
	movl	%edi, %ecx
	movl	%edi, %edx
	shrl	$31, %esi
	sarl	$31, %ecx
	leal	(%rdi,%rsi), %eax
	andl	$1, %eax
	subl	%esi, %eax
	cltq
	leaq	(%rax,%rax,2), %rsi
	movl	%edi, %eax
	shrl	$31, %eax
	addl	%edi, %eax
	sarl	%eax
	cltq
	addq	%rax, %rsi
	testl	%edi, %edi
	leal	7(%rdi), %eax
	cmovns	%edi, %eax
	sarl	$3, %eax
	cltq
	leaq	(%rax,%rax,4), %rax
	addq	%rsi, %rax
	movl	%ecx, %esi
	shrl	$22, %esi
	leal	(%rdi,%rsi), %ecx
	andl	$1023, %ecx
	subl	%esi, %ecx
	movslq	%ecx, %rcx
	leaq	(%rax,%rcx,8), %rax
	subq	%rcx, %rax
	testl	%edi, %edi
	leal	15(%rdi), %ecx
	cmovs	%ecx, %edx
	sarl	$4, %edx
	negl	%edx
	movslq	%edx, %rdx
	leaq	(%rdx,%rdx,8), %rdx
	addq	%rdx, %rax
	ret
	.size	int_powers, .-int_powers
	.p2align 4
	.globl	ulong_constants
	.type	ulong_constants, @function
ulong_constants:
	movabsq	$2361183241434822607, %rax
	movq	%rdi, %rdx
	movq	%rdi, %rcx
	shrq	$3, %rdx
	mulq	%rdx
	movabsq	$-3689348814741910323, %rax
	shrq	$4, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	mulq	%rdi
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%rdi, %rdx
	addq	%rax, %rax
	subq	%rax, %rdx
	leaq	(%rdx,%rdx,2), %rax
	addq	%rax, %rsi
	movabsq	$2635249153387078803, %rax
	mulq	%rdi
	movq	%rdi, %rax
	subq	%rdx, %rax
	shrq	%rax
	addq	%rax, %rdx
	movabsq	$-8543223828751151131, %rax
	shrq	$2, %rdx
	addq	%rdx, %rsi
	mulq	%rdi
	shrq	$29, %rdx
	imulq	$1000000007, %rdx, %rdx
	subq	%rdx, %rcx
	leaq	(%rsi,%rcx,8), %rax
	subq	%rcx, %rax
	ret
	.size	ulong_constants, .-ulong_constants
	.p2align 4
	.globl	digits
	.type	digits, @function
digits:
	xorl	%eax, %eax
	testq	%rdi, %rdi
	je	.Lwide_c_18
	movabsq	$7378697629483820647, %rsi
	.p2align 4,,10
	.p2align 3
.Lwide_c_17:
	leaq	(%rax,%rax,2), %rcx
	movq	%rdi, %rax
	imulq	%rsi
	movq	%rdi, %rax
	sarq	$63, %rax
	sarq	$2, %rdx
	subq	%rax, %rdx
	leaq	(%rdx,%rdx,4), %rax
	addq	%rax, %rax
	subq	%rax, %rdi
	leaq	(%rdi,%rcx), %rax
	movq	%rdx, %rdi
	testq	%rdx, %rdx
	jne	.Lwide_c_17
	ret
	.p2align 4,,10
	.p2align 3
.Lwide_c_18:
	ret
	.size	digits, .-digits
	.p2align 4
	.globl	year
	.type	year, @function
year:
	movq	%rdi, %rcx
	testq	%rdi, %rdi
	js	.Lwide_c_23
	movabsq	$4137408090565272301, %rax
	imulq	%rdi
	movq	%rdi, %rax
	sarq	$63, %rax
	sarq	$15, %rdx
	movq	%rdx, %rdi
	subq	%rax, %rdi
.Lwide_c_22:
	imulq	$-146097, %rdi, %r8
	addq	%rcx, %r8
	movabsq	$3234497591006606311, %rcx
	movq	%r8, %rax
	movq	%r8, %r9
	imulq	%rcx
	sarq	$63, %r9
	movabsq	$-1896998432287073591, %rax
	movq	%r9, %rsi
	sarq	$8, %rdx
	subq	%rdx, %rsi
	imulq	%r8
	addq	%r8, %rsi
	addq	%r8, %rdx
	movq	%rdx, %rax
	sarq	$17, %rdx
	sarq	$15, %rax
	subq	%r9, %rax
	subq	%rdx, %r9
	addq	%rax, %rsi
	addq	%r9, %rsi
	movq	%rsi, %rax
	sarq	$63, %rsi
	imulq	%rcx
	leaq	(%rdi,%rdi,4), %rax
	leaq	(%rax,%rax,4), %rax
	salq	$4, %rax
	movq	%rdx, %rcx
	sarq	$6, %rcx
	subq	%rsi, %rcx
	addq	%rcx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.Lwide_c_23:
	leaq	-146096(%rdi), %rsi
	movabsq	$4137408090565272301, %rax
	imulq	%rsi
	sarq	$63, %rsi
	sarq	$15, %rdx
	movq	%rdx, %rdi
	subq	%rsi, %rdi
	jmp	.Lwide_c_22
	.size	year, .-year
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

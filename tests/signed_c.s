	.file	"signed_c.c"
	.text
	.p2align 4
	.globl	quot64
	.type	quot64, @function
quot64:
	testq	%rsi, %rsi
	je	.L2
	movabsq	$-9223372036854775808, %rdx
	cmpq	%rdx, %rdi
	jne	.L5
	cmpq	$-1, %rsi
	jne	.L5
	xorl	%esi, %esi
.L2:
	movq	%rsi, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rdi, %rax
	cqto
	idivq	%rsi
	movq	%rax, %rsi
	movq	%rsi, %rax
	ret
	.size	quot64, .-quot64
	.p2align 4
	.globl	rem64
	.type	rem64, @function
rem64:
	testq	%rsi, %rsi
	je	.L11
	movabsq	$-9223372036854775808, %rcx
	cmpq	%rcx, %rdi
	jne	.L14
	cmpq	$-1, %rsi
	jne	.L14
	xorl	%esi, %esi
.L11:
	movq	%rsi, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	movq	%rdi, %rax
	cqto
	idivq	%rsi
	movq	%rdx, %rsi
	movq	%rsi, %rax
	ret
	.size	rem64, .-rem64
	.p2align 4
	.globl	quot32
	.type	quot32, @function
quot32:
	xorl	%edx, %edx
	testl	%esi, %esi
	je	.L18
	cmpl	$-2147483648, %edi
	jne	.L23
	cmpl	$-1, %esi
	jne	.L23
.L18:
	movq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L23:
	movl	%edi, %eax
	cltd
	idivl	%esi
	movslq	%eax, %rdx
	movq	%rdx, %rax
	ret
	.size	quot32, .-quot32
	.p2align 4
	.globl	rem32
	.type	rem32, @function
rem32:
	xorl	%edx, %edx
	testl	%esi, %esi
	je	.L26
	cmpl	$-2147483648, %edi
	jne	.L31
	cmpl	$-1, %esi
	jne	.L31
.L26:
	movq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L31:
	movl	%edi, %eax
	cltd
	idivl	%esi
	movslq	%edx, %rdx
	movq	%rdx, %rax
	ret
	.size	rem32, .-rem32
	.p2align 4
	.globl	both64
	.type	both64, @function
both64:
	xorl	%edx, %edx
	testl	%esi, %esi
	je	.L34
	movabsq	$-9223372036854775808, %rcx
	cmpq	%rcx, %rdi
	jne	.L39
	cmpl	$-1, %esi
	jne	.L39
.L34:
	movq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L39:
	movq	%rdi, %rax
	movslq	%esi, %rsi
	cqto
	idivq	%rsi
	imulq	$1000003, %rax, %rax
	addq	%rax, %rdx
	movq	%rdx, %rax
	ret
	.size	both64, .-both64
	.p2align 4
	.globl	both32
	.type	both32, @function
both32:
	movl	(%rsi), %ecx
	xorl	%edx, %edx
	testl	%ecx, %ecx
	je	.L42
	cmpl	$-1, %ecx
	jne	.L47
	cmpl	$-2147483648, %edi
	je	.L42
.L47:
	movl	%edi, %eax
	cltd
	idivl	%ecx
	cltq
	movslq	%edx, %rdx
	imulq	$1000003, %rax, %rax
	addq	%rax, %rdx
.L42:
	movq	%rdx, %rax
	ret
	.size	both32, .-both32
	.p2align 4
	.globl	floordiv
	.type	floordiv, @function
floordiv:
	xorl	%eax, %eax
	testq	%rsi, %rsi
	je	.L49
	movabsq	$-9223372036854775808, %rdx
	cmpq	%rdx, %rdi
	jne	.L54
	cmpq	$-1, %rsi
	je	.L49
.L54:
	movq	%rdi, %rax
	cqto
	idivq	%rsi
	movq	%rsi, %rdx
	imulq	%rax, %rdx
	cmpq	%rdi, %rdx
	je	.L49
	leaq	-1(%rax), %rdx
	xorq	%rdi, %rsi
	cmovs	%rdx, %rax
.L49:
	ret
	.size	floordiv, .-floordiv
	.p2align 4
	.globl	gcd_signed
	.type	gcd_signed, @function
gcd_signed:
	leaq	1(%rsi), %rcx
	movq	%rdi, %rax
	movq	%rsi, %rdx
	cmpq	$1, %rcx
	jbe	.L62
	.p2align 4,,10
	.p2align 3
.L61:
	movq	%rdx, %rcx
	cqto
	idivq	%rcx
	movq	%rcx, %rax
	leaq	1(%rdx), %rsi
	cmpq	$1, %rsi
	ja	.L61
	movq	%rcx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L62:
	movq	%rdi, %rcx
	movq	%rcx, %rax
	ret
	.size	gcd_signed, .-gcd_signed
	.p2align 4
	.globl	constants
	.type	constants, @function
constants:
	movslq	%edi, %r8
	movq	%rsi, %rcx
	imulq	$1717986919, %r8, %rax
	movl	%r8d, %edi
	movq	%r8, %rdx
	sarl	$31, %edi
	sarq	$34, %rax
	subl	%edi, %eax
	movslq	%eax, %rsi
	leaq	(%rsi,%rsi,4), %rsi
	leaq	(%rsi,%rsi,4), %r9
	leal	(%rax,%rax,4), %esi
	movl	%r8d, %eax
	addl	%esi, %esi
	subl	%esi, %eax
	testl	%r8d, %r8d
	leal	15(%r8), %esi
	cmovns	%r8d, %esi
	cltq
	leaq	(%rax,%r9,4), %rax
	sarl	$4, %esi
	movslq	%esi, %rsi
	addq	%rsi, %rax
	testq	%rcx, %rcx
	leaq	7(%rcx), %rsi
	cmovns	%rcx, %rsi
	imulq	$-1840700269, %r8, %r8
	sarq	$3, %rsi
	addq	%rsi, %rax
	movq	%rcx, %rsi
	shrq	$32, %r8
	sarq	$63, %rsi
	addl	%r8d, %edx
	shrq	$59, %rsi
	sarl	$2, %edx
	addq	%rsi, %rcx
	subl	%edx, %edi
	andl	$31, %ecx
	movslq	%edi, %rdi
	subq	%rsi, %rcx
	addq	%rcx, %rax
	addq	%rdi, %rax
	ret
	.size	constants, .-constants
	.p2align 4
	.globl	decimal
	.type	decimal, @function
decimal:
	cmpl	$1, %esi
	movl	$10, %edx
	movl	%edi, %eax
	cmovle	%edx, %esi
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L67:
	movq	%rdx, %rcx
	salq	$5, %rcx
	subq	%rdx, %rcx
	cltd
	idivl	%esi
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	testl	%eax, %eax
	jne	.L67
	movq	%rdx, %rax
	ret
	.size	decimal, .-decimal
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

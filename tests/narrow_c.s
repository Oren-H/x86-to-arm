	.file	"narrow_c.c"
	.text
	.p2align 4
	.globl	short_arith
	.type	short_arith, @function
short_arith:
	leal	(%rsi,%rdi), %ecx
	imull	%edi, %esi
	subl	%edx, %edi
	negl	%edx
	movswq	%di, %rdi
	movswq	%dx, %rdx
	leaq	(%rdi,%rdi,2), %rax
	movswq	%cx, %rdi
	addq	%rdi, %rax
	movswq	%si, %rdi
	subl	%ecx, %esi
	leaq	(%rdi,%rdi,4), %rdi
	movswq	%si, %rsi
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rdi, %rax
	leaq	(%rdx,%rcx,2), %rdx
	leaq	(%rax,%rsi,8), %rax
	subq	%rsi, %rax
	addq	%rdx, %rax
	ret
	.size	short_arith, .-short_arith
	.p2align 4
	.globl	char_arith
	.type	char_arith, @function
char_arith:
	movl	%esi, %eax
	leal	(%rsi,%rdi), %esi
	imull	%edi, %eax
	subl	%edx, %edi
	negl	%edx
	movsbq	%dil, %rdi
	movsbq	%dl, %rdx
	leaq	(%rdi,%rdi,2), %rcx
	movsbq	%sil, %rdi
	addq	%rdi, %rcx
	movsbq	%al, %rdi
	subl	%esi, %eax
	leaq	(%rdi,%rdi,4), %rdi
	movsbq	%al, %rsi
	addq	%rdi, %rcx
	leaq	(%rcx,%rsi,8), %rax
	leaq	(%rdx,%rdx,4), %rcx
	subq	%rsi, %rax
	leaq	(%rdx,%rcx,2), %rdx
	addq	%rdx, %rax
	ret
	.size	char_arith, .-char_arith
	.p2align 4
	.globl	short_const
	.type	short_const, @function
short_const:
	movswl	%di, %eax
	movl	%edi, %edx
	sarw	$15, %di
	imull	$21846, %eax, %ecx
	movl	%edi, %esi
	movl	%edx, %r8d
	shrl	$16, %ecx
	subl	%ecx, %esi
	imull	$18725, %eax, %ecx
	sarl	$17, %ecx
	subl	%edi, %ecx
	leal	0(,%rcx,8), %r9d
	subl	%ecx, %r9d
	movswq	%cx, %rcx
	subl	%r9d, %r8d
	movswq	%r8w, %r8
	leaq	(%r8,%r8,2), %r8
	addq	%rcx, %r8
	imull	$26215, %eax, %ecx
	imull	$-31981, %eax, %eax
	sarl	$18, %ecx
	shrl	$16, %eax
	subl	%edi, %ecx
	addl	%edx, %eax
	movswq	%cx, %rcx
	sarw	$9, %ax
	leaq	(%rcx,%rcx,4), %rcx
	subl	%edi, %eax
	addq	%r8, %rcx
	imulw	$1000, %ax, %ax
	subl	%eax, %edx
	movswq	%dx, %rdx
	leaq	(%rcx,%rdx,8), %rax
	subq	%rdx, %rax
	movswq	%si, %rdx
	negl	%esi
	leaq	(%rdx,%rdx,4), %rcx
	leaq	(%rdx,%rcx,2), %rdx
	addq	%rdx, %rax
	movswq	%si, %rdx
	leaq	(%rdx,%rdx,2), %rcx
	leaq	(%rdx,%rcx,4), %rdx
	addq	%rdx, %rax
	ret
	.size	short_const, .-short_const
	.p2align 4
	.globl	char_const
	.type	char_const, @function
char_const:
	movl	$103, %edx
	movl	%esi, %eax
	movl	%esi, %ecx
	imulb	%dl
	sarb	$7, %cl
	sarw	$10, %ax
	subl	%ecx, %eax
	leal	(%rax,%rax,4), %eax
	leal	(%rax,%rax), %ecx
	movl	%edx, %eax
	imulb	%dil
	subl	%ecx, %esi
	sarb	$7, %dil
	movsbq	%sil, %rsi
	leaq	(%rsi,%rsi,2), %rcx
	sarw	$10, %ax
	subl	%edi, %eax
	movsbq	%al, %rax
	addq	%rcx, %rax
	ret
	.size	char_const, .-char_const
	.p2align 4
	.globl	char_const2
	.type	char_const2, @function
char_const2:
	movl	$86, %eax
	movl	%edi, %ecx
	imulb	%sil
	sarb	$7, %sil
	movl	%eax, %edx
	movl	$41, %eax
	shrw	$8, %dx
	imulb	%dil
	subl	%esi, %edx
	movsbq	%dl, %rdx
	leaq	(%rdx,%rdx,2), %rsi
	movl	%edi, %edx
	sarw	$12, %ax
	sarb	$7, %dl
	subl	%edx, %eax
	movl	$100, %edx
	imull	%edx, %eax
	subl	%eax, %ecx
	movsbq	%cl, %rcx
	leaq	(%rsi,%rcx), %rax
	ret
	.size	char_const2, .-char_const2
	.p2align 4
	.globl	char_quot5
	.type	char_quot5, @function
char_quot5:
	movl	$103, %eax
	imulb	%dil
	sarb	$7, %dil
	sarw	$9, %ax
	subl	%edi, %eax
	ret
	.size	char_quot5, .-char_quot5
	.p2align 4
	.globl	short_quot3
	.type	short_quot3, @function
short_quot3:
	movswl	%di, %edx
	movl	%esi, %eax
	imull	$21846, %edx, %edx
	imull	%edi, %eax
	sarw	$15, %di
	shrl	$16, %edx
	subl	%edi, %edx
	subl	%edx, %eax
	ret
	.size	short_quot3, .-short_quot3
	.p2align 4
	.globl	short_quot10
	.type	short_quot10, @function
short_quot10:
	movswl	%di, %eax
	sarw	$15, %di
	imull	$26215, %eax, %eax
	sarl	$18, %eax
	subl	%edi, %eax
	ret
	.size	short_quot10, .-short_quot10
	.p2align 4
	.globl	char_quot3
	.type	char_quot3, @function
char_quot3:
	movl	%esi, %eax
	imull	%edi, %eax
	movl	%eax, %esi
	movl	$86, %eax
	imulb	%dil
	sarb	$7, %dil
	movl	%eax, %edx
	movl	%esi, %eax
	shrw	$8, %dx
	subl	%edi, %edx
	subl	%edx, %eax
	ret
	.size	char_quot3, .-char_quot3
	.p2align 4
	.globl	short_powers
	.type	short_powers, @function
short_powers:
	testw	%di, %di
	leal	15(%rdi), %eax
	movl	%edi, %esi
	movl	%edi, %edx
	cmovns	%edi, %eax
	sarw	$15, %si
	movl	%esi, %edi
	shrw	$6, %si
	shrw	$14, %di
	sarw	$4, %ax
	leal	(%rdi,%rdx), %ecx
	leal	(%rax,%rax,4), %eax
	andl	$3, %ecx
	subl	%edi, %ecx
	leal	(%rcx,%rcx,2), %ecx
	addl	%ecx, %eax
	movl	%edx, %ecx
	shrw	$15, %cx
	addl	%edx, %ecx
	sarw	%cx
	addl	%ecx, %eax
	movl	%esi, %ecx
	addl	%ecx, %edx
	andw	$1023, %dx
	subl	%ecx, %edx
	leal	(%rax,%rdx,8), %eax
	subl	%edx, %eax
	ret
	.size	short_powers, .-short_powers
	.p2align 4
	.globl	char_powers
	.type	char_powers, @function
char_powers:
	testb	%dil, %dil
	leal	15(%rdi), %eax
	movl	%edi, %ecx
	cmovns	%edi, %eax
	sarb	$7, %cl
	shrb	$6, %cl
	leal	(%rcx,%rdi), %edx
	sarb	$4, %al
	andl	$3, %edx
	leal	(%rax,%rax,4), %eax
	subl	%ecx, %edx
	leal	(%rdx,%rdx,2), %edx
	addl	%edx, %eax
	movl	%edi, %edx
	shrb	$7, %dl
	addl	%edi, %edx
	sarb	%dl
	addl	%edx, %eax
	ret
	.size	char_powers, .-char_powers
	.p2align 4
	.globl	short_shift
	.type	short_shift, @function
short_shift:
	movl	%edi, %edx
	movl	%esi, %ecx
	movswl	%di, %eax
	sarw	$4, %di
	sarw	$3, %dx
	andl	$15, %ecx
	sarl	%cl, %eax
	xorl	%edx, %edi
	addl	%edi, %eax
	sall	$2, %eax
	ret
	.size	short_shift, .-short_shift
	.p2align 4
	.globl	char_shift
	.type	char_shift, @function
char_shift:
	movl	%edi, %edx
	movl	%esi, %ecx
	movsbl	%dil, %eax
	sarb	$4, %dil
	sarb	$3, %dl
	andl	$7, %ecx
	sarl	%cl, %eax
	xorl	%edx, %edi
	addl	%edi, %eax
	sall	$2, %eax
	ret
	.size	char_shift, .-char_shift
	.p2align 4
	.globl	ushort_shift
	.type	ushort_shift, @function
ushort_shift:
	movl	%edi, %edx
	movl	%edi, %eax
	movl	%esi, %ecx
	movzwl	%di, %edi
	shrw	$3, %dx
	shrw	$4, %ax
	andl	$15, %ecx
	xorl	%edx, %eax
	sarl	%cl, %edi
	addl	%edi, %eax
	sall	$2, %eax
	ret
	.size	ushort_shift, .-ushort_shift
	.p2align 4
	.globl	uchar_shift
	.type	uchar_shift, @function
uchar_shift:
	movl	%edi, %edx
	movl	%edi, %eax
	movl	%esi, %ecx
	movzbl	%dil, %edi
	shrb	$3, %dl
	shrb	$4, %al
	andl	$7, %ecx
	xorl	%edx, %eax
	sarl	%cl, %edi
	addl	%edi, %eax
	sall	$2, %eax
	ret
	.size	uchar_shift, .-uchar_shift
	.p2align 4
	.globl	short_div
	.type	short_div, @function
short_div:
	movl	%esi, %eax
	testw	%si, %si
	je	.Lnarrow_c_18
	movswl	%di, %eax
	movswl	%si, %esi
	cltd
	idivl	%esi
.Lnarrow_c_18:
	ret
	.size	short_div, .-short_div
	.p2align 4
	.globl	short_compare
	.type	short_compare, @function
short_compare:
	xorl	%r8d, %r8d
	cmpw	%si, %di
	setle	%r8b
	setl	%al
	cmpw	%cx, %dx
	setb	%cl
	movzbl	%al, %eax
	cmpw	%di, %dx
	sete	%dl
	leal	(%rax,%r8,2), %eax
	movzbl	%cl, %ecx
	leal	(%rax,%rcx,4), %eax
	movzbl	%dl, %edx
	leal	(%rax,%rdx,8), %eax
	xorl	%edx, %edx
	cmpw	$1000, %di
	setg	%dl
	sall	$4, %edx
	addl	%edx, %eax
	xorl	%edx, %edx
	cmpw	$-5, %si
	setl	%dl
	sall	$5, %edx
	addl	%edx, %eax
	cmpw	%di, %si
	cmovl	%edi, %esi
	cltq
	movswq	%si, %rsi
	salq	$6, %rsi
	addq	%rsi, %rax
	ret
	.size	short_compare, .-short_compare
	.p2align 4
	.globl	char_compare
	.type	char_compare, @function
char_compare:
	xorl	%r8d, %r8d
	cmpb	%sil, %dil
	setle	%r8b
	setl	%al
	cmpb	%cl, %dl
	setb	%cl
	movzbl	%al, %eax
	cmpb	%dil, %dl
	sete	%dl
	leal	(%rax,%r8,2), %eax
	movzbl	%cl, %ecx
	leal	(%rax,%rcx,4), %eax
	movzbl	%dl, %edx
	leal	(%rax,%rdx,8), %eax
	xorl	%edx, %edx
	cmpb	$100, %dil
	setg	%dl
	sall	$4, %edx
	addl	%edx, %eax
	xorl	%edx, %edx
	cmpb	$-5, %sil
	setl	%dl
	sall	$5, %edx
	addl	%edx, %eax
	cmpb	%dil, %sil
	cmovl	%edi, %esi
	cltq
	movsbq	%sil, %rsi
	salq	$6, %rsi
	addq	%rsi, %rax
	ret
	.size	char_compare, .-char_compare
	.p2align 4
	.globl	widen
	.type	widen, @function
widen:
	movsbq	%sil, %rsi
	movswq	%di, %rax
	movswl	%di, %edi
	imulq	%rsi, %rax
	leal	(%rdi,%rdi,2), %edx
	salq	$20, %rsi
	movslq	%edx, %rdx
	addq	%rsi, %rax
	addq	%rdx, %rax
	ret
	.size	widen, .-widen
	.p2align 4
	.globl	char_to_short
	.type	char_to_short, @function
char_to_short:
	movl	%esi, %eax
	movsbw	%dil, %di
	cbtw
	addl	$1, %eax
	imull	%edi, %eax
	ret
	.size	char_to_short, .-char_to_short
	.p2align 4
	.globl	sum_short
	.type	sum_short, @function
sum_short:
	testq	%rsi, %rsi
	jle	.Lnarrow_c_26
	leaq	(%rdi,%rsi,2), %rcx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_25:
	leaq	(%rax,%rax,2), %rdx
	movswq	(%rdi), %rax
	addq	$2, %rdi
	addq	%rdx, %rax
	cmpq	%rcx, %rdi
	jne	.Lnarrow_c_25
	ret
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_26:
	xorl	%eax, %eax
	ret
	.size	sum_short, .-sum_short
	.p2align 4
	.globl	sum_char
	.type	sum_char, @function
sum_char:
	testl	%esi, %esi
	jle	.Lnarrow_c_31
	movslq	%esi, %rsi
	xorl	%eax, %eax
	leaq	(%rdi,%rsi), %rcx
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_30:
	leal	(%rax,%rax,2), %edx
	movsbl	(%rdi), %eax
	addq	$1, %rdi
	addl	%edx, %eax
	cmpq	%rcx, %rdi
	jne	.Lnarrow_c_30
	ret
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_31:
	xorl	%eax, %eax
	ret
	.size	sum_char, .-sum_char
	.p2align 4
	.globl	max_short
	.type	max_short, @function
max_short:
	testq	%rsi, %rsi
	jle	.Lnarrow_c_36
	leaq	(%rdi,%rsi,2), %rcx
	andl	$1, %esi
	movl	$-32768, %eax
	je	.Lnarrow_c_35
	movzwl	(%rdi), %edx
	cmpw	%dx, %ax
	cmovl	%edx, %eax
	addq	$2, %rdi
	cmpq	%rcx, %rdi
	je	.Lnarrow_c_43
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_35:
	movzwl	(%rdi), %edx
	cmpw	%dx, %ax
	cmovl	%edx, %eax
	movzwl	2(%rdi), %edx
	cmpw	%dx, %ax
	cmovl	%edx, %eax
	addq	$4, %rdi
	cmpq	%rcx, %rdi
	jne	.Lnarrow_c_35
	ret
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_36:
	movl	$-32768, %eax
	ret
.Lnarrow_c_43:
	ret
	.size	max_short, .-max_short
	.p2align 4
	.globl	dot
	.type	dot, @function
dot:
	testl	%edx, %edx
	jle	.Lnarrow_c_47
	movslq	%edx, %rdx
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_46:
	movswl	(%rdi,%rax,2), %ecx
	movsbl	(%rsi,%rax), %r9d
	addq	$1, %rax
	imull	%r9d, %ecx
	addl	%ecx, %r8d
	cmpq	%rax, %rdx
	jne	.Lnarrow_c_46
	movl	%r8d, %eax
	ret
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_47:
	xorl	%r8d, %r8d
	movl	%r8d, %eax
	ret
	.size	dot, .-dot
	.p2align 4
	.globl	scale
	.type	scale, @function
scale:
	movl	%edx, %r8d
	testq	%rsi, %rsi
	jle	.Lnarrow_c_49
	leaq	(%rdi,%rsi,2), %rsi
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_51:
	movswl	(%rdi), %edx
	addq	$2, %rdi
	movl	%edx, %ecx
	movl	%edx, %r9d
	imull	%r8d, %ecx
	sarw	$15, %r9w
	imull	$26215, %edx, %edx
	movslq	%ecx, %rax
	imulq	$-1840700269, %rax, %rax
	sarl	$17, %edx
	subl	%r9d, %edx
	shrq	$32, %rax
	addl	%ecx, %eax
	sarl	$31, %ecx
	sarl	$2, %eax
	subl	%ecx, %eax
	subl	%edx, %eax
	movw	%ax, -2(%rdi)
	cmpq	%rsi, %rdi
	jne	.Lnarrow_c_51
.Lnarrow_c_49:
	ret
	.size	scale, .-scale
	.p2align 4
	.globl	fade
	.type	fade, @function
fade:
	testq	%rsi, %rsi
	jle	.Lnarrow_c_53
	addq	%rdi, %rsi
	.p2align 4,,10
	.p2align 3
.Lnarrow_c_55:
	movzbl	(%rdi), %eax
	testb	%al, %al
	leal	3(%rax), %edx
	cmovns	%eax, %edx
	addq	$1, %rdi
	sarb	$2, %dl
	subl	%edx, %eax
	movb	%al, -1(%rdi)
	cmpq	%rdi, %rsi
	jne	.Lnarrow_c_55
.Lnarrow_c_53:
	ret
	.size	fade, .-fade
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

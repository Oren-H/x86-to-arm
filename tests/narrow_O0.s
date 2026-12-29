	.file	"narrow_c.c"
	.text
	.globl	short_arith_O0
	.type	short_arith_O0, @function
short_arith_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%esi, %ecx
	movl	%edx, %eax
	movl	%edi, %edx
	movw	%dx, -20(%rbp)
	movl	%ecx, %edx
	movw	%dx, -24(%rbp)
	movw	%ax, -28(%rbp)
	movzwl	-20(%rbp), %edx
	movzwl	-24(%rbp), %eax
	addl	%edx, %eax
	movw	%ax, -2(%rbp)
	movzwl	-20(%rbp), %eax
	movzwl	-28(%rbp), %edx
	subl	%edx, %eax
	movw	%ax, -4(%rbp)
	movzwl	-20(%rbp), %edx
	movzwl	-24(%rbp), %eax
	imull	%edx, %eax
	movw	%ax, -6(%rbp)
	movswq	-2(%rbp), %rcx
	movswq	-4(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movswq	-6(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movzwl	-6(%rbp), %eax
	movzwl	-2(%rbp), %edx
	subl	%edx, %eax
	movswq	%ax, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	addq	%rax, %rcx
	movzwl	-28(%rbp), %eax
	negl	%eax
	movswq	%ax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	short_arith_O0, .-short_arith_O0
	.globl	char_arith_O0
	.type	char_arith_O0, @function
char_arith_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%esi, %ecx
	movl	%edx, %eax
	movl	%edi, %edx
	movb	%dl, -20(%rbp)
	movl	%ecx, %edx
	movb	%dl, -24(%rbp)
	movb	%al, -28(%rbp)
	movzbl	-20(%rbp), %edx
	movzbl	-24(%rbp), %eax
	addl	%edx, %eax
	movb	%al, -1(%rbp)
	movzbl	-20(%rbp), %eax
	movzbl	-28(%rbp), %edx
	subl	%edx, %eax
	movb	%al, -2(%rbp)
	movzbl	-20(%rbp), %eax
	movzbl	-24(%rbp), %edx
	imull	%edx, %eax
	movb	%al, -3(%rbp)
	movsbq	-1(%rbp), %rcx
	movsbq	-2(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movsbq	-3(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movzbl	-3(%rbp), %eax
	movzbl	-1(%rbp), %edx
	subl	%edx, %eax
	movsbq	%al, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	addq	%rax, %rcx
	movzbl	-28(%rbp), %eax
	negl	%eax
	movsbq	%al, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	char_arith_O0, .-char_arith_O0
	.globl	short_const_O0
	.type	short_const_O0, @function
short_const_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movw	%ax, -4(%rbp)
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$18725, %edx, %edx
	shrl	$16, %edx
	sarw	%dx
	sarw	$15, %ax
	movl	%eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	movswq	%ax, %rsi
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$18725, %edx, %edx
	shrl	$16, %edx
	sarw	%dx
	movl	%eax, %edi
	sarw	$15, %di
	movl	%edx, %ecx
	subl	%edi, %ecx
	movl	%ecx, %edx
	sall	$3, %edx
	subl	%ecx, %edx
	subl	%edx, %eax
	movl	%eax, %ecx
	movswq	%cx, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	(%rsi,%rax), %rcx
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$26215, %edx, %edx
	shrl	$16, %edx
	sarw	$2, %dx
	sarw	$15, %ax
	movl	%eax, %esi
	movl	%edx, %eax
	subl	%esi, %eax
	movswq	%ax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$-31981, %edx, %edx
	shrl	$16, %edx
	addl	%eax, %edx
	sarw	$9, %dx
	movl	%eax, %esi
	sarw	$15, %si
	subl	%esi, %edx
	imulw	$1000, %dx, %si
	subl	%esi, %eax
	movl	%eax, %edx
	movswq	%dx, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	addq	%rax, %rcx
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$21846, %edx, %edx
	shrl	$16, %edx
	sarw	$15, %ax
	subl	%edx, %eax
	movswq	%ax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$21846, %edx, %edx
	shrl	$16, %edx
	sarw	$15, %ax
	movl	%eax, %esi
	movl	%edx, %eax
	subl	%esi, %eax
	movswq	%ax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	short_const_O0, .-short_const_O0
	.globl	char_const_O0
	.type	char_const_O0, @function
char_const_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	movzbl	-4(%rbp), %edx
	movl	$103, %ecx
	movl	%ecx, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$2, %al
	sarb	$7, %dl
	subl	%edx, %eax
	movsbq	%al, %rsi
	movzbl	-8(%rbp), %edx
	movl	$103, %ecx
	movl	%ecx, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$2, %al
	movl	%edx, %edi
	sarb	$7, %dil
	subl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, %eax
	sall	$2, %eax
	addl	%ecx, %eax
	addl	%eax, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movsbq	%cl, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rsi, %rax
	popq	%rbp
	ret
	.size	char_const_O0, .-char_const_O0
	.globl	char_const2_O0
	.type	char_const2_O0, @function
char_const2_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	movzbl	-4(%rbp), %edx
	movl	$41, %ecx
	movl	%ecx, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$4, %al
	movl	%edx, %ecx
	sarb	$7, %cl
	subl	%ecx, %eax
	movl	$100, %ecx
	imull	%ecx, %eax
	movl	%eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	movsbq	%al, %rcx
	movzbl	-8(%rbp), %edx
	movl	$86, %esi
	movl	%esi, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$7, %dl
	subl	%edx, %eax
	movsbq	%al, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	char_const2_O0, .-char_const2_O0
	.globl	char_quot5_O0
	.type	char_quot5_O0, @function
char_quot5_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %edx
	movl	$103, %ecx
	movl	%ecx, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	%al
	sarb	$7, %dl
	subl	%edx, %eax
	popq	%rbp
	ret
	.size	char_quot5_O0, .-char_quot5_O0
	.globl	short_quot3_O0
	.type	short_quot3_O0, @function
short_quot3_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -4(%rbp)
	movw	%ax, -8(%rbp)
	movzwl	-4(%rbp), %edx
	movzwl	-8(%rbp), %eax
	imull	%eax, %edx
	movzwl	-4(%rbp), %eax
	movswl	%ax, %ecx
	imull	$21846, %ecx, %ecx
	shrl	$16, %ecx
	sarw	$15, %ax
	movl	%eax, %esi
	movl	%ecx, %eax
	subl	%esi, %eax
	movl	%eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	popq	%rbp
	ret
	.size	short_quot3_O0, .-short_quot3_O0
	.globl	short_quot10_O0
	.type	short_quot10_O0, @function
short_quot10_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movw	%ax, -4(%rbp)
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$26215, %edx, %edx
	shrl	$16, %edx
	sarw	$2, %dx
	sarw	$15, %ax
	movl	%eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	popq	%rbp
	ret
	.size	short_quot10_O0, .-short_quot10_O0
	.globl	char_quot3_O0
	.type	char_quot3_O0, @function
char_quot3_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	movzbl	-4(%rbp), %eax
	movzbl	-8(%rbp), %edx
	imull	%edx, %eax
	movl	%eax, %ecx
	movzbl	-4(%rbp), %edx
	movl	$86, %esi
	movl	%esi, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$7, %dl
	subl	%edx, %eax
	movl	%eax, %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	popq	%rbp
	ret
	.size	char_quot3_O0, .-char_quot3_O0
	.globl	short_powers_O0
	.type	short_powers_O0, @function
short_powers_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movw	%ax, -4(%rbp)
	movzwl	-4(%rbp), %eax
	movl	%eax, %edx
	shrw	$15, %dx
	addl	%edx, %eax
	sarw	%ax
	movl	%eax, %esi
	movzwl	-4(%rbp), %eax
	leal	15(%rax), %edx
	testw	%ax, %ax
	cmovs	%edx, %eax
	sarw	$4, %ax
	movl	%eax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	leal	(%rax,%rdx), %ecx
	movzwl	-4(%rbp), %eax
	movl	%eax, %edx
	sarw	$15, %dx
	shrw	$14, %dx
	addl	%edx, %eax
	andl	$3, %eax
	subl	%edx, %eax
	movl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	leal	(%rsi,%rax), %ecx
	movzwl	-4(%rbp), %eax
	movl	%eax, %edx
	sarw	$15, %dx
	shrw	$6, %dx
	addl	%edx, %eax
	andw	$1023, %ax
	subl	%edx, %eax
	movl	%eax, %edx
	movl	%edx, %eax
	sall	$3, %eax
	subl	%edx, %eax
	addl	%ecx, %eax
	popq	%rbp
	ret
	.size	short_powers_O0, .-short_powers_O0
	.globl	char_powers_O0
	.type	char_powers_O0, @function
char_powers_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %eax
	movl	%eax, %edx
	shrb	$7, %dl
	addl	%edx, %eax
	sarb	%al
	movl	%eax, %esi
	movzbl	-4(%rbp), %eax
	leal	15(%rax), %edx
	testb	%al, %al
	cmovs	%edx, %eax
	sarb	$4, %al
	movl	%eax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	leal	(%rax,%rdx), %ecx
	movzbl	-4(%rbp), %eax
	movl	%eax, %edx
	sarb	$7, %dl
	shrb	$6, %dl
	addl	%edx, %eax
	andl	$3, %eax
	subl	%edx, %eax
	movl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	addl	%esi, %eax
	popq	%rbp
	ret
	.size	char_powers_O0, .-char_powers_O0
	.globl	short_shift_O0
	.type	short_shift_O0, @function
short_shift_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movl	%esi, -24(%rbp)
	movw	%ax, -20(%rbp)
	movzwl	-20(%rbp), %eax
	sarw	$3, %ax
	movw	%ax, -2(%rbp)
	movzwl	-2(%rbp), %eax
	sarw	%ax
	xorw	%ax, -2(%rbp)
	movswl	-20(%rbp), %edx
	movl	-24(%rbp), %eax
	andl	$15, %eax
	movl	%eax, %ecx
	sarl	%cl, %edx
	movl	%edx, %eax
	movl	%eax, %edx
	movzwl	-2(%rbp), %eax
	addl	%edx, %eax
	movw	%ax, -2(%rbp)
	movzwl	-2(%rbp), %eax
	sall	$2, %eax
	popq	%rbp
	ret
	.size	short_shift_O0, .-short_shift_O0
	.globl	char_shift_O0
	.type	char_shift_O0, @function
char_shift_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movl	%esi, -24(%rbp)
	movb	%al, -20(%rbp)
	movzbl	-20(%rbp), %eax
	sarb	$3, %al
	movb	%al, -1(%rbp)
	movzbl	-1(%rbp), %eax
	sarb	%al
	xorb	%al, -1(%rbp)
	movsbl	-20(%rbp), %edx
	movl	-24(%rbp), %eax
	andl	$7, %eax
	movl	%eax, %ecx
	sarl	%cl, %edx
	movl	%edx, %eax
	movl	%eax, %edx
	movzbl	-1(%rbp), %eax
	addl	%edx, %eax
	movb	%al, -1(%rbp)
	movzbl	-1(%rbp), %eax
	sall	$2, %eax
	popq	%rbp
	ret
	.size	char_shift_O0, .-char_shift_O0
	.globl	ushort_shift_O0
	.type	ushort_shift_O0, @function
ushort_shift_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movl	%esi, -24(%rbp)
	movw	%ax, -20(%rbp)
	movzwl	-20(%rbp), %eax
	shrw	$3, %ax
	movw	%ax, -2(%rbp)
	movzwl	-2(%rbp), %eax
	shrw	%ax
	xorw	%ax, -2(%rbp)
	movzwl	-20(%rbp), %edx
	movl	-24(%rbp), %eax
	andl	$15, %eax
	movl	%eax, %ecx
	sarl	%cl, %edx
	movl	%edx, %eax
	addw	%ax, -2(%rbp)
	movzwl	-2(%rbp), %eax
	sall	$2, %eax
	popq	%rbp
	ret
	.size	ushort_shift_O0, .-ushort_shift_O0
	.globl	uchar_shift_O0
	.type	uchar_shift_O0, @function
uchar_shift_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movl	%esi, -24(%rbp)
	movb	%al, -20(%rbp)
	movzbl	-20(%rbp), %eax
	shrb	$3, %al
	movb	%al, -1(%rbp)
	movzbl	-1(%rbp), %eax
	shrb	%al
	xorb	%al, -1(%rbp)
	movzbl	-20(%rbp), %edx
	movl	-24(%rbp), %eax
	andl	$7, %eax
	movl	%eax, %ecx
	sarl	%cl, %edx
	movl	%edx, %eax
	addb	%al, -1(%rbp)
	movzbl	-1(%rbp), %eax
	sall	$2, %eax
	popq	%rbp
	ret
	.size	uchar_shift_O0, .-uchar_shift_O0
	.globl	short_div_O0
	.type	short_div_O0, @function
short_div_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -4(%rbp)
	movw	%ax, -8(%rbp)
	cmpw	$0, -8(%rbp)
	je	.Lnarrow_O0_32
	movswl	-4(%rbp), %eax
	movswl	-8(%rbp), %ecx
	cltd
	idivl	%ecx
	jmp	.Lnarrow_O0_34
.Lnarrow_O0_32:
	movl	$0, %eax
.Lnarrow_O0_34:
	popq	%rbp
	ret
	.size	short_div_O0, .-short_div_O0
	.globl	short_compare_O0
	.type	short_compare_O0, @function
short_compare_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%ecx, %eax
	movl	%edi, %ecx
	movw	%cx, -4(%rbp)
	movl	%esi, %ecx
	movw	%cx, -8(%rbp)
	movw	%dx, -12(%rbp)
	movw	%ax, -16(%rbp)
	movzwl	-4(%rbp), %eax
	cmpw	-8(%rbp), %ax
	setl	%al
	movzbl	%al, %edx
	movzwl	-4(%rbp), %eax
	cmpw	-8(%rbp), %ax
	jg	.Lnarrow_O0_36
	movl	$2, %eax
	jmp	.Lnarrow_O0_37
.Lnarrow_O0_36:
	movl	$0, %eax
.Lnarrow_O0_37:
	addl	%eax, %edx
	movzwl	-12(%rbp), %eax
	cmpw	-16(%rbp), %ax
	jnb	.Lnarrow_O0_38
	movl	$4, %eax
	jmp	.Lnarrow_O0_39
.Lnarrow_O0_38:
	movl	$0, %eax
.Lnarrow_O0_39:
	addl	%eax, %edx
	movzwl	-12(%rbp), %eax
	cmpw	%ax, -4(%rbp)
	jne	.Lnarrow_O0_40
	movl	$8, %eax
	jmp	.Lnarrow_O0_41
.Lnarrow_O0_40:
	movl	$0, %eax
.Lnarrow_O0_41:
	addl	%edx, %eax
	cmpw	$1000, -4(%rbp)
	jle	.Lnarrow_O0_42
	movl	$16, %edx
	jmp	.Lnarrow_O0_43
.Lnarrow_O0_42:
	movl	$0, %edx
.Lnarrow_O0_43:
	addl	%edx, %eax
	cmpw	$-5, -8(%rbp)
	jge	.Lnarrow_O0_44
	movl	$32, %edx
	jmp	.Lnarrow_O0_45
.Lnarrow_O0_44:
	movl	$0, %edx
.Lnarrow_O0_45:
	addl	%edx, %eax
	movslq	%eax, %rcx
	movzwl	-8(%rbp), %edx
	movzwl	-4(%rbp), %eax
	cmpw	%ax, %dx
	cmovge	%edx, %eax
	movswq	%ax, %rax
	salq	$6, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	short_compare_O0, .-short_compare_O0
	.globl	char_compare_O0
	.type	char_compare_O0, @function
char_compare_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%ecx, %eax
	movl	%edi, %ecx
	movb	%cl, -4(%rbp)
	movl	%esi, %ecx
	movb	%cl, -8(%rbp)
	movb	%dl, -12(%rbp)
	movb	%al, -16(%rbp)
	movzbl	-4(%rbp), %eax
	cmpb	-8(%rbp), %al
	setl	%al
	movzbl	%al, %edx
	movzbl	-4(%rbp), %eax
	cmpb	-8(%rbp), %al
	jg	.Lnarrow_O0_48
	movl	$2, %eax
	jmp	.Lnarrow_O0_49
.Lnarrow_O0_48:
	movl	$0, %eax
.Lnarrow_O0_49:
	addl	%eax, %edx
	movzbl	-12(%rbp), %eax
	cmpb	-16(%rbp), %al
	jnb	.Lnarrow_O0_50
	movl	$4, %eax
	jmp	.Lnarrow_O0_51
.Lnarrow_O0_50:
	movl	$0, %eax
.Lnarrow_O0_51:
	addl	%eax, %edx
	movzbl	-12(%rbp), %eax
	cmpb	%al, -4(%rbp)
	jne	.Lnarrow_O0_52
	movl	$8, %eax
	jmp	.Lnarrow_O0_53
.Lnarrow_O0_52:
	movl	$0, %eax
.Lnarrow_O0_53:
	addl	%edx, %eax
	cmpb	$100, -4(%rbp)
	jle	.Lnarrow_O0_54
	movl	$16, %edx
	jmp	.Lnarrow_O0_55
.Lnarrow_O0_54:
	movl	$0, %edx
.Lnarrow_O0_55:
	addl	%edx, %eax
	cmpb	$-5, -8(%rbp)
	jge	.Lnarrow_O0_56
	movl	$32, %edx
	jmp	.Lnarrow_O0_57
.Lnarrow_O0_56:
	movl	$0, %edx
.Lnarrow_O0_57:
	addl	%edx, %eax
	movslq	%eax, %rcx
	movzbl	-8(%rbp), %edx
	movzbl	-4(%rbp), %eax
	cmpb	%al, %dl
	cmovge	%edx, %eax
	movsbq	%al, %rax
	salq	$6, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	char_compare_O0, .-char_compare_O0
	.globl	widen_O0
	.type	widen_O0, @function
widen_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -4(%rbp)
	movb	%al, -8(%rbp)
	movswq	-4(%rbp), %rdx
	movsbq	-8(%rbp), %rax
	imulq	%rdx, %rax
	movsbq	-8(%rbp), %rdx
	salq	$20, %rdx
	leaq	(%rax,%rdx), %rcx
	movswl	-4(%rbp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	cltq
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	widen_O0, .-widen_O0
	.globl	char_to_short_O0
	.type	char_to_short_O0, @function
char_to_short_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -20(%rbp)
	movb	%al, -24(%rbp)
	movsbw	-20(%rbp), %ax
	movw	%ax, -2(%rbp)
	movsbw	-24(%rbp), %ax
	leal	1(%rax), %edx
	movzwl	-2(%rbp), %eax
	imull	%edx, %eax
	popq	%rbp
	ret
	.size	char_to_short_O0, .-char_to_short_O0
	.globl	sum_short_O0
	.type	sum_short_O0, @function
sum_short_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	$0, -8(%rbp)
	movq	$0, -16(%rbp)
	jmp	.Lnarrow_O0_64
.Lnarrow_O0_65:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rax, %rdx
	movq	-16(%rbp), %rax
	leaq	(%rax,%rax), %rcx
	movq	-24(%rbp), %rax
	addq	%rcx, %rax
	movzwl	(%rax), %eax
	movswq	%ax, %rax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	addq	$1, -16(%rbp)
.Lnarrow_O0_64:
	movq	-16(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.Lnarrow_O0_65
	movq	-8(%rbp), %rax
	popq	%rbp
	ret
	.size	sum_short_O0, .-sum_short_O0
	.globl	sum_char_O0
	.type	sum_char_O0, @function
sum_char_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movl	$0, -4(%rbp)
	movl	$0, -8(%rbp)
	jmp	.Lnarrow_O0_68
.Lnarrow_O0_69:
	movl	-4(%rbp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	leal	(%rax,%rdx), %ecx
	movl	-8(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %eax
	addl	%ecx, %eax
	movl	%eax, -4(%rbp)
	addl	$1, -8(%rbp)
.Lnarrow_O0_68:
	movl	-8(%rbp), %eax
	cmpl	-28(%rbp), %eax
	jl	.Lnarrow_O0_69
	movl	-4(%rbp), %eax
	popq	%rbp
	ret
	.size	sum_char_O0, .-sum_char_O0
	.globl	max_short_O0
	.type	max_short_O0, @function
max_short_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movw	$-32768, -2(%rbp)
	movq	$0, -16(%rbp)
	jmp	.Lnarrow_O0_72
.Lnarrow_O0_74:
	movq	-16(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	cmpw	%ax, -2(%rbp)
	jge	.Lnarrow_O0_73
	movq	-16(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	movw	%ax, -2(%rbp)
.Lnarrow_O0_73:
	addq	$1, -16(%rbp)
.Lnarrow_O0_72:
	movq	-16(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.Lnarrow_O0_74
	movzwl	-2(%rbp), %eax
	popq	%rbp
	ret
	.size	max_short_O0, .-max_short_O0
	.globl	dot_O0
	.type	dot_O0, @function
dot_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movl	%edx, -36(%rbp)
	movl	$0, -4(%rbp)
	movl	$0, -8(%rbp)
	jmp	.Lnarrow_O0_77
.Lnarrow_O0_78:
	movl	-8(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	movswl	%ax, %edx
	movl	-8(%rbp), %eax
	movslq	%eax, %rcx
	movq	-32(%rbp), %rax
	addq	%rcx, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %eax
	imull	%edx, %eax
	addl	%eax, -4(%rbp)
	addl	$1, -8(%rbp)
.Lnarrow_O0_77:
	movl	-8(%rbp), %eax
	cmpl	-36(%rbp), %eax
	jl	.Lnarrow_O0_78
	movl	-4(%rbp), %eax
	popq	%rbp
	ret
	.size	dot_O0, .-dot_O0
	.globl	scale_O0
	.type	scale_O0, @function
scale_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movl	%edx, -36(%rbp)
	movq	$0, -8(%rbp)
	jmp	.Lnarrow_O0_81
.Lnarrow_O0_82:
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	cwtl
	imull	-36(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$-1840700269, %rdx, %rdx
	shrq	$32, %rdx
	addl	%eax, %edx
	sarl	$2, %edx
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %ecx
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	movswl	%ax, %edx
	imull	$26215, %edx, %edx
	shrl	$16, %edx
	sarw	%dx
	sarw	$15, %ax
	movl	%eax, %esi
	movl	%edx, %eax
	subl	%esi, %eax
	subl	%eax, %ecx
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movl	%ecx, %edx
	movw	%dx, (%rax)
	addq	$1, -8(%rbp)
.Lnarrow_O0_81:
	movq	-8(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.Lnarrow_O0_82
	nop
	nop
	popq	%rbp
	ret
	.size	scale_O0, .-scale_O0
	.globl	fade_O0
	.type	fade_O0, @function
fade_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	$0, -8(%rbp)
	jmp	.Lnarrow_O0_84
.Lnarrow_O0_85:
	movq	-8(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movl	%eax, %ecx
	movq	-8(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	leal	3(%rax), %edx
	testb	%al, %al
	cmovs	%edx, %eax
	sarb	$2, %al
	subl	%eax, %ecx
	movq	-8(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movl	%ecx, %edx
	movb	%dl, (%rax)
	addq	$1, -8(%rbp)
.Lnarrow_O0_84:
	movq	-8(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.Lnarrow_O0_85
	nop
	nop
	popq	%rbp
	ret
	.size	fade_O0, .-fade_O0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

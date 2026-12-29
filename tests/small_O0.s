	.file	"small_c.c"
	.text
	.globl	i8_divide_O0
	.type	i8_divide_O0, @function
i8_divide_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -20(%rbp)
	movb	%al, -24(%rbp)
	cmpb	$0, -24(%rbp)
	jne	.L2
	movb	$3, -24(%rbp)
.L2:
	movsbl	-20(%rbp), %eax
	movsbl	-24(%rbp), %esi
	cltd
	idivl	%esi
	movb	%al, -1(%rbp)
	movsbl	-20(%rbp), %eax
	movsbl	-24(%rbp), %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	movb	%al, -2(%rbp)
	movsbq	-1(%rbp), %rdx
	movsbq	-2(%rbp), %rax
	imulq	$1000003, %rax, %rax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	i8_divide_O0, .-i8_divide_O0
	.globl	i8_quotient_O0
	.type	i8_quotient_O0, @function
i8_quotient_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	movsbl	-4(%rbp), %eax
	movzbl	-8(%rbp), %edx
	orl	$1, %edx
	movsbl	%dl, %ecx
	cltd
	idivl	%ecx
	movsbq	%al, %rax
	popq	%rbp
	ret
	.size	i8_quotient_O0, .-i8_quotient_O0
	.globl	i8_remainder_O0
	.type	i8_remainder_O0, @function
i8_remainder_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	movsbl	-4(%rbp), %eax
	movzbl	-8(%rbp), %edx
	orl	$1, %edx
	movsbl	%dl, %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	movsbq	%al, %rax
	popq	%rbp
	ret
	.size	i8_remainder_O0, .-i8_remainder_O0
	.globl	i8_constants_O0
	.type	i8_constants_O0, @function
i8_constants_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %edx
	movl	$-109, %ecx
	movl	%ecx, %eax
	imulb	%dl
	shrw	$8, %ax
	addl	%edx, %eax
	sarb	$2, %al
	sarb	$7, %dl
	subl	%edx, %eax
	movsbq	%al, %rsi
	movzbl	-4(%rbp), %edx
	movl	$-109, %ecx
	movl	%ecx, %eax
	imulb	%dl
	shrw	$8, %ax
	addl	%edx, %eax
	sarb	$2, %al
	movl	%edx, %edi
	sarb	$7, %dil
	subl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, %eax
	sall	$3, %eax
	subl	%ecx, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movsbq	%cl, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	(%rsi,%rax), %rcx
	movzbl	-4(%rbp), %edx
	movl	$41, %esi
	movl	%esi, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$4, %al
	sarb	$7, %dl
	subl	%edx, %eax
	movsbq	%al, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movzbl	-4(%rbp), %edx
	movl	$41, %esi
	movl	%esi, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$4, %al
	movl	%edx, %esi
	sarb	$7, %sil
	subl	%esi, %eax
	movl	$100, %esi
	imull	%esi, %eax
	movl	%eax, %esi
	movl	%edx, %eax
	subl	%esi, %eax
	movsbq	%al, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	addq	%rax, %rcx
	movzbl	-4(%rbp), %edx
	movl	$79, %esi
	movl	%esi, %eax
	imulb	%dl
	shrw	$8, %ax
	sarb	$2, %al
	sarb	$7, %dl
	subl	%edx, %eax
	movsbq	%al, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	i8_constants_O0, .-i8_constants_O0
	.globl	u8_divide_O0
	.type	u8_divide_O0, @function
u8_divide_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -20(%rbp)
	movb	%al, -24(%rbp)
	cmpb	$0, -24(%rbp)
	jne	.L11
	movb	$3, -24(%rbp)
.L11:
	movzbl	-20(%rbp), %eax
	movzbl	%al, %eax
	divb	-24(%rbp)
	movb	%al, -1(%rbp)
	movzbl	-20(%rbp), %eax
	movzbl	%al, %eax
	divb	-24(%rbp)
	movzbl	%ah, %eax
	movb	%al, -2(%rbp)
	movzbl	-1(%rbp), %edx
	movzbl	-2(%rbp), %eax
	imulq	$1000003, %rax, %rax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	u8_divide_O0, .-u8_divide_O0
	.globl	u8_quotient_O0
	.type	u8_quotient_O0, @function
u8_quotient_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	movzbl	-8(%rbp), %eax
	orl	$1, %eax
	movl	%eax, %edx
	movzbl	-4(%rbp), %eax
	movzbl	%al, %eax
	divb	%dl
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	u8_quotient_O0, .-u8_quotient_O0
	.globl	u8_remainder_O0
	.type	u8_remainder_O0, @function
u8_remainder_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	movzbl	-8(%rbp), %eax
	orl	$1, %eax
	movl	%eax, %edx
	movzbl	-4(%rbp), %eax
	movzbl	%al, %eax
	divb	%dl
	movzbl	%ah, %eax
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	u8_remainder_O0, .-u8_remainder_O0
	.globl	u8_constants_O0
	.type	u8_constants_O0, @function
u8_constants_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %edx
	movl	$37, %ecx
	movl	%ecx, %eax
	mulb	%dl
	shrw	$8, %ax
	movl	%eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	shrb	%al
	addl	%ecx, %eax
	shrb	$2, %al
	movzbl	%al, %esi
	movzbl	-4(%rbp), %edx
	movl	$37, %ecx
	movl	%ecx, %eax
	mulb	%dl
	shrw	$8, %ax
	movl	%eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	shrb	%al
	addl	%ecx, %eax
	shrb	$2, %al
	movl	%eax, %ecx
	movl	%ecx, %eax
	sall	$3, %eax
	subl	%ecx, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movzbl	%cl, %edx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	(%rsi,%rax), %rcx
	movzbl	-4(%rbp), %eax
	movl	$41, %edx
	mulb	%dl
	shrw	$8, %ax
	shrb	$4, %al
	movzbl	%al, %edx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rcx
	movzbl	-4(%rbp), %edx
	movl	$41, %esi
	movl	%esi, %eax
	mulb	%dl
	shrw	$8, %ax
	shrb	$4, %al
	movl	$100, %esi
	imull	%esi, %eax
	movl	%eax, %esi
	movl	%edx, %eax
	subl	%esi, %eax
	movzbl	%al, %edx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	addq	%rax, %rcx
	movzbl	-4(%rbp), %eax
	movl	$79, %edx
	mulb	%dl
	shrw	$8, %ax
	shrb	$2, %al
	movzbl	%al, %edx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	u8_constants_O0, .-u8_constants_O0
	.globl	i16_divide_O0
	.type	i16_divide_O0, @function
i16_divide_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -20(%rbp)
	movw	%ax, -24(%rbp)
	cmpw	$0, -24(%rbp)
	jne	.L20
	movw	$3, -24(%rbp)
.L20:
	movswl	-20(%rbp), %eax
	movswl	-24(%rbp), %esi
	cltd
	idivl	%esi
	movw	%ax, -2(%rbp)
	movswl	-20(%rbp), %eax
	movswl	-24(%rbp), %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	movw	%ax, -4(%rbp)
	movswq	-2(%rbp), %rdx
	movswq	-4(%rbp), %rax
	imulq	$1000003, %rax, %rax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	i16_divide_O0, .-i16_divide_O0
	.globl	i16_quotient_O0
	.type	i16_quotient_O0, @function
i16_quotient_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -4(%rbp)
	movw	%ax, -8(%rbp)
	movswl	-4(%rbp), %eax
	movzwl	-8(%rbp), %edx
	orl	$1, %edx
	movswl	%dx, %ecx
	cltd
	idivl	%ecx
	movswq	%ax, %rax
	popq	%rbp
	ret
	.size	i16_quotient_O0, .-i16_quotient_O0
	.globl	i16_remainder_O0
	.type	i16_remainder_O0, @function
i16_remainder_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -4(%rbp)
	movw	%ax, -8(%rbp)
	movswl	-4(%rbp), %eax
	movzwl	-8(%rbp), %edx
	orl	$1, %edx
	movswl	%dx, %ecx
	cltd
	idivl	%ecx
	movl	%edx, %eax
	movswq	%ax, %rax
	popq	%rbp
	ret
	.size	i16_remainder_O0, .-i16_remainder_O0
	.globl	i16_constants_O0
	.type	i16_constants_O0, @function
i16_constants_O0:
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
	imull	$5243, %edx, %edx
	shrl	$16, %edx
	sarw	$3, %dx
	sarw	$15, %ax
	movl	%eax, %esi
	movl	%edx, %eax
	subl	%esi, %eax
	movswq	%ax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	leaq	(%rcx,%rax), %rsi
	movzwl	-4(%rbp), %edx
	movswl	%dx, %eax
	imull	$5243, %eax, %eax
	shrl	$16, %eax
	sarw	$3, %ax
	movl	%edx, %edi
	sarw	$15, %di
	subl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, %eax
	sall	$2, %eax
	addl	%ecx, %eax
	leal	0(,%rax,4), %ecx
	addl	%ecx, %eax
	sall	$2, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movswq	%cx, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	leaq	(%rsi,%rax), %rcx
	movzwl	-4(%rbp), %eax
	movswl	%ax, %edx
	imull	$20165, %edx, %edx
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
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	i16_constants_O0, .-i16_constants_O0
	.globl	u16_divide_O0
	.type	u16_divide_O0, @function
u16_divide_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -20(%rbp)
	movw	%ax, -24(%rbp)
	cmpw	$0, -24(%rbp)
	jne	.L29
	movw	$3, -24(%rbp)
.L29:
	movzwl	-20(%rbp), %eax
	movl	$0, %edx
	divw	-24(%rbp)
	movw	%ax, -2(%rbp)
	movzwl	-20(%rbp), %eax
	movl	$0, %edx
	divw	-24(%rbp)
	movw	%dx, -4(%rbp)
	movzwl	-2(%rbp), %edx
	movzwl	-4(%rbp), %eax
	imulq	$1000003, %rax, %rax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	u16_divide_O0, .-u16_divide_O0
	.globl	u16_quotient_O0
	.type	u16_quotient_O0, @function
u16_quotient_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -4(%rbp)
	movw	%ax, -8(%rbp)
	movzwl	-8(%rbp), %eax
	orl	$1, %eax
	movl	%eax, %ecx
	movzwl	-4(%rbp), %eax
	movl	$0, %edx
	divw	%cx
	movzwl	%ax, %eax
	popq	%rbp
	ret
	.size	u16_quotient_O0, .-u16_quotient_O0
	.globl	u16_remainder_O0
	.type	u16_remainder_O0, @function
u16_remainder_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -4(%rbp)
	movw	%ax, -8(%rbp)
	movzwl	-8(%rbp), %eax
	orl	$1, %eax
	movl	%eax, %esi
	movzwl	-4(%rbp), %eax
	movl	$0, %edx
	divw	%si
	movl	%edx, %ecx
	movl	%ecx, %eax
	movzwl	%ax, %eax
	popq	%rbp
	ret
	.size	u16_remainder_O0, .-u16_remainder_O0
	.globl	u16_constants_O0
	.type	u16_constants_O0, @function
u16_constants_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movw	%ax, -4(%rbp)
	movzwl	-4(%rbp), %eax
	movzwl	%ax, %edx
	imull	$9363, %edx, %edx
	shrl	$16, %edx
	subl	%edx, %eax
	shrw	%ax
	addl	%edx, %eax
	shrw	$2, %ax
	movzwl	%ax, %esi
	movzwl	-4(%rbp), %eax
	movzwl	%ax, %edx
	imull	$9363, %edx, %edx
	movl	%edx, %ecx
	shrl	$16, %ecx
	movl	%eax, %edx
	subl	%ecx, %edx
	shrw	%dx
	addl	%ecx, %edx
	movl	%edx, %ecx
	shrw	$2, %cx
	movl	%ecx, %edx
	sall	$3, %edx
	subl	%ecx, %edx
	subl	%edx, %eax
	movl	%eax, %ecx
	movzwl	%cx, %edx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	(%rsi,%rax), %rcx
	movzwl	-4(%rbp), %eax
	shrw	$2, %ax
	movzwl	%ax, %eax
	imull	$5243, %eax, %eax
	shrl	$16, %eax
	shrw	%ax
	movzwl	%ax, %edx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	leaq	(%rcx,%rax), %rsi
	movzwl	-4(%rbp), %ecx
	movl	%ecx, %eax
	shrw	$2, %ax
	movzwl	%ax, %eax
	imull	$5243, %eax, %eax
	shrl	$16, %eax
	movl	%eax, %edx
	shrw	%dx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	leal	0(,%rax,4), %edx
	addl	%edx, %eax
	sall	$2, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movzwl	%dx, %edx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	leaq	(%rsi,%rax), %rcx
	movzwl	-4(%rbp), %eax
	movzwl	%ax, %eax
	imull	$20165, %eax, %eax
	shrl	$16, %eax
	shrw	$2, %ax
	movzwl	%ax, %edx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rcx, %rax
	popq	%rbp
	ret
	.size	u16_constants_O0, .-u16_constants_O0
	.globl	date_O0
	.type	date_O0, @function
date_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -20(%rbp)
	movb	%al, -24(%rbp)
	movzwl	-20(%rbp), %eax
	movzwl	%ax, %eax
	imull	$45965, %eax, %eax
	shrl	$16, %eax
	shrw	$8, %ax
	movw	%ax, -2(%rbp)
	movzwl	-20(%rbp), %edx
	movzwl	%dx, %eax
	imull	$45965, %eax, %eax
	shrl	$16, %eax
	movl	%eax, %ecx
	shrw	$8, %cx
	movl	%ecx, %eax
	sall	$3, %eax
	addl	%ecx, %eax
	sall	$3, %eax
	addl	%ecx, %eax
	leal	0(,%rax,4), %ecx
	addl	%ecx, %eax
	subl	%eax, %edx
	movw	%dx, -4(%rbp)
	movzwl	-4(%rbp), %eax
	movzwl	%ax, %edx
	imull	$2115, %edx, %edx
	shrl	$16, %edx
	subl	%edx, %eax
	shrw	%ax
	addl	%edx, %eax
	shrw	$4, %ax
	movb	%al, -5(%rbp)
	movzwl	-4(%rbp), %eax
	movzwl	%ax, %edx
	imull	$2115, %edx, %edx
	movl	%edx, %ecx
	shrl	$16, %ecx
	movl	%eax, %edx
	subl	%ecx, %edx
	shrw	%dx
	addl	%ecx, %edx
	shrw	$4, %dx
	movl	%edx, %ecx
	sall	$5, %ecx
	subl	%edx, %ecx
	subl	%ecx, %eax
	movl	%eax, %edx
	movb	%dl, -6(%rbp)
	movzbl	-24(%rbp), %edx
	movl	$37, %ecx
	movl	%ecx, %eax
	mulb	%dl
	shrw	$8, %ax
	movl	%eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	shrb	%al
	addl	%ecx, %eax
	shrb	$2, %al
	movl	%eax, %ecx
	movl	%ecx, %eax
	sall	$3, %eax
	subl	%ecx, %eax
	subl	%eax, %edx
	movb	%dl, -24(%rbp)
	movzwl	-2(%rbp), %eax
	imull	$10000, %eax, %edx
	movzbl	-5(%rbp), %eax
	imull	$100, %eax, %eax
	addl	%eax, %edx
	movzbl	-6(%rbp), %eax
	addl	%eax, %edx
	movzbl	-24(%rbp), %eax
	addl	%edx, %eax
	cltq
	popq	%rbp
	ret
	.size	date_O0, .-date_O0
	.globl	gcd8_O0
	.type	gcd8_O0, @function
gcd8_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -20(%rbp)
	movb	%al, -24(%rbp)
	jmp	.L40
.L41:
	movzbl	-20(%rbp), %eax
	movzbl	%al, %eax
	divb	-24(%rbp)
	movzbl	%ah, %eax
	movb	%al, -1(%rbp)
	movzbl	-24(%rbp), %eax
	movb	%al, -20(%rbp)
	movzbl	-1(%rbp), %eax
	movb	%al, -24(%rbp)
.L40:
	cmpb	$0, -24(%rbp)
	jne	.L41
	movzbl	-20(%rbp), %eax
	popq	%rbp
	ret
	.size	gcd8_O0, .-gcd8_O0
	.globl	gcd16_O0
	.type	gcd16_O0, @function
gcd16_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %edx
	movl	%esi, %eax
	movw	%dx, -20(%rbp)
	movw	%ax, -24(%rbp)
	jmp	.L44
.L45:
	movzwl	-20(%rbp), %eax
	movl	$0, %edx
	divw	-24(%rbp)
	movw	%dx, -2(%rbp)
	movzwl	-24(%rbp), %eax
	movw	%ax, -20(%rbp)
	movzwl	-2(%rbp), %eax
	movw	%ax, -24(%rbp)
.L44:
	cmpw	$0, -24(%rbp)
	jne	.L45
	movzwl	-20(%rbp), %eax
	popq	%rbp
	ret
	.size	gcd16_O0, .-gcd16_O0
	.globl	second_O0
	.type	second_O0, @function
second_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	shrl	$8, %eax
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	second_O0, .-second_O0
	.globl	second_signed_O0
	.type	second_signed_O0, @function
second_signed_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	sarl	$8, %eax
	movsbl	%al, %eax
	popq	%rbp
	ret
	.size	second_signed_O0, .-second_signed_O0
	.globl	bytes_O0
	.type	bytes_O0, @function
bytes_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	shrl	$8, %eax
	movzbl	%al, %edx
	movl	-8(%rbp), %eax
	movzbl	%al, %eax
	movl	%edx, %ecx
	imull	%eax, %ecx
	movl	-8(%rbp), %eax
	shrl	$8, %eax
	movzbl	%al, %edx
	movl	-4(%rbp), %eax
	movzbl	%al, %eax
	imull	%edx, %eax
	leal	(%rcx,%rax), %edx
	movl	-4(%rbp), %eax
	shrl	$24, %eax
	movl	%eax, %ecx
	movl	-8(%rbp), %eax
	shrl	$16, %eax
	movzbl	%al, %eax
	xorl	%ecx, %eax
	addl	%edx, %eax
	popq	%rbp
	ret
	.size	bytes_O0, .-bytes_O0
	.globl	set_second_O0
	.type	set_second_O0, @function
set_second_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	xorb	%ah, %ah
	movl	%eax, %edx
	movl	-8(%rbp), %eax
	sall	$8, %eax
	movzwl	%ax, %eax
	orl	%edx, %eax
	popq	%rbp
	ret
	.size	set_second_O0, .-set_second_O0
	.globl	blend_O0
	.type	blend_O0, @function
blend_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -20(%rbp)
	movl	%esi, -24(%rbp)
	movl	$0, -4(%rbp)
	movl	$0, -8(%rbp)
	jmp	.L56
.L57:
	movl	-8(%rbp), %eax
	movl	-20(%rbp), %edx
	movl	%eax, %ecx
	shrl	%cl, %edx
	movl	%edx, %eax
	movzbl	%al, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	leal	(%rax,%rdx), %esi
	movl	-8(%rbp), %eax
	movl	-24(%rbp), %edx
	movl	%eax, %ecx
	shrl	%cl, %edx
	movl	%edx, %eax
	movzbl	%al, %eax
	addl	%esi, %eax
	shrl	$2, %eax
	movl	%eax, %edx
	movl	-8(%rbp), %eax
	movl	%eax, %ecx
	sall	%cl, %edx
	movl	%edx, %eax
	orl	%eax, -4(%rbp)
	addl	$8, -8(%rbp)
.L56:
	cmpl	$31, -8(%rbp)
	jle	.L57
	movl	-4(%rbp), %eax
	popq	%rbp
	ret
	.size	blend_O0, .-blend_O0
	.globl	flip_second_O0
	.type	flip_second_O0, @function
flip_second_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	xorl	$5376, -4(%rbp)
	movl	-4(%rbp), %eax
	andl	$16384, %eax
	testl	%eax, %eax
	jne	.L60
	orl	$8704, -4(%rbp)
.L60:
	movl	-4(%rbp), %eax
	andl	$2048, %eax
	testl	%eax, %eax
	je	.L61
	movl	-4(%rbp), %eax
	andb	$-49, %ah
	jmp	.L63
.L61:
	movl	-4(%rbp), %eax
.L63:
	popq	%rbp
	ret
	.size	flip_second_O0, .-flip_second_O0
	.globl	count_O0
	.type	count_O0, @function
count_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movl	%ecx, %eax
	movb	%dl, -20(%rbp)
	movw	%ax, -24(%rbp)
	movq	-8(%rbp), %rax
	cmpq	-16(%rbp), %rax
	setb	%al
	addb	%al, -20(%rbp)
	movzbl	-20(%rbp), %eax
	cmpq	%rax, -16(%rbp)
	setb	%al
	movzbl	%al, %eax
	subw	%ax, -24(%rbp)
	movq	-8(%rbp), %rdx
	movq	-16(%rbp), %rax
	addq	%rdx, %rax
	cmpq	-16(%rbp), %rax
	setb	%al
	subb	%al, -20(%rbp)
	movq	-8(%rbp), %rax
	shrq	$3, %rax
	cmpq	-16(%rbp), %rax
	setb	%al
	movzbl	%al, %eax
	addw	%ax, -24(%rbp)
	movzbl	-20(%rbp), %eax
	addl	$1, %eax
	movb	%al, -20(%rbp)
	movzwl	-24(%rbp), %eax
	subl	$1, %eax
	movw	%ax, -24(%rbp)
	movzbl	-20(%rbp), %eax
	sall	$16, %eax
	movl	%eax, %edx
	movzwl	-24(%rbp), %eax
	negl	%eax
	movzwl	%ax, %eax
	addl	%eax, %edx
	movzbl	-20(%rbp), %eax
	negl	%eax
	movzbl	%al, %eax
	addl	%edx, %eax
	popq	%rbp
	ret
	.size	count_O0, .-count_O0
	.globl	sizes_O0
	.type	sizes_O0, @function
sizes_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movl	%edx, -36(%rbp)
	movl	%ecx, -40(%rbp)
	movq	-32(%rbp), %rax
	andl	$31, %eax
	movl	%eax, %ecx
	shrq	%cl, -24(%rbp)
	movl	$0, %ecx
	movq	-24(%rbp), %rax
	mulq	-32(%rbp)
	jno	.L67
	movl	$1, %ecx
.L67:
	movq	%rax, -8(%rbp)
	movq	%rcx, %rax
	andl	$1, %eax
	testb	%al, %al
	je	.L69
	movq	$7, -8(%rbp)
.L69:
	movl	$0, %ecx
	movl	-36(%rbp), %eax
	mull	-40(%rbp)
	jno	.L70
	movl	$1, %ecx
.L70:
	movl	%eax, -12(%rbp)
	movl	%ecx, %eax
	andl	$1, %eax
	testb	%al, %al
	je	.L72
	movl	$9, -12(%rbp)
.L72:
	movl	-12(%rbp), %eax
	movl	%eax, %edx
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	popq	%rbp
	ret
	.size	sizes_O0, .-sizes_O0
	.globl	rotate_four_O0
	.type	rotate_four_O0, @function
rotate_four_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -20(%rbp)
	movl	%esi, %eax
	movb	%al, -24(%rbp)
	movzbl	-19(%rbp), %eax
	movb	%al, -4(%rbp)
	movzbl	-18(%rbp), %edx
	movzbl	-24(%rbp), %eax
	addl	%edx, %eax
	movb	%al, -3(%rbp)
	movzbl	-17(%rbp), %eax
	movb	%al, -2(%rbp)
	movzbl	-20(%rbp), %eax
	movb	%al, -1(%rbp)
	movzbl	-3(%rbp), %eax
	movzbl	-2(%rbp), %edx
	cmpb	%al, %dl
	jnb	.L75
	movzbl	-3(%rbp), %eax
	movzbl	-1(%rbp), %edx
	subl	%edx, %eax
	movb	%al, -3(%rbp)
.L75:
	movl	-4(%rbp), %eax
	popq	%rbp
	ret
	.size	rotate_four_O0, .-rotate_four_O0
	.globl	sum_four_O0
	.type	sum_four_O0, @function
sum_four_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movzbl	-4(%rbp), %edx
	movzbl	-7(%rbp), %eax
	cmpb	%al, %dl
	sete	%al
	movzbl	%al, %eax
	movzbl	-3(%rbp), %ecx
	movzbl	-8(%rbp), %edx
	cmpb	%dl, %cl
	jnb	.L78
	movl	$2, %edx
	jmp	.L79
.L78:
	movl	$0, %edx
.L79:
	leal	(%rdx,%rax), %ecx
	movzbl	-3(%rbp), %edx
	movzbl	-7(%rbp), %eax
	cmpb	%al, %dl
	jne	.L80
	movl	$4, %eax
	jmp	.L81
.L80:
	movl	$0, %eax
.L81:
	leal	(%rax,%rcx), %edx
	movzbl	-3(%rbp), %eax
	movzbl	%al, %eax
	andl	$1, %eax
	sall	$3, %eax
	leal	(%rdx,%rax), %ecx
	movzbl	-2(%rbp), %eax
	movzbl	%al, %edx
	movzbl	-5(%rbp), %eax
	movzbl	%al, %eax
	imull	%edx, %eax
	addl	%ecx, %eax
	popq	%rbp
	ret
	.size	sum_four_O0, .-sum_four_O0
	.globl	put_O0
	.type	put_O0, @function
put_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movl	%edx, -36(%rbp)
	movq	$0, -8(%rbp)
	jmp	.L84
.L85:
	movl	-36(%rbp), %eax
	shrl	$8, %eax
	movl	%eax, %ecx
	movq	-8(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movl	%ecx, %edx
	movb	%dl, (%rax)
	movq	-8(%rbp), %rax
	leaq	1(%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %ecx
	movl	-36(%rbp), %eax
	movl	%eax, %esi
	movq	-8(%rbp), %rax
	leaq	1(%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	xorl	%esi, %ecx
	movl	%ecx, %edx
	movb	%dl, (%rax)
	movl	-36(%rbp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%eax, %edx
	movq	-8(%rbp), %rax
	leaq	1(%rax), %rcx
	movq	-24(%rbp), %rax
	addq	%rcx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	addl	%edx, %eax
	movl	%eax, -36(%rbp)
	addq	$2, -8(%rbp)
.L84:
	movq	-8(%rbp), %rax
	addq	$1, %rax
	cmpq	%rax, -32(%rbp)
	jg	.L85
	nop
	nop
	popq	%rbp
	ret
	.size	put_O0, .-put_O0
	.globl	crc_step_O0
	.type	crc_step_O0, @function
crc_step_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movw	$-1, -2(%rbp)
	movq	$0, -16(%rbp)
	jmp	.L87
.L88:
	movzwl	-2(%rbp), %eax
	sall	$4, %eax
	movl	%eax, %esi
	movzwl	-2(%rbp), %eax
	shrw	$12, %ax
	movzwl	%ax, %edx
	movq	-16(%rbp), %rcx
	movq	-24(%rbp), %rax
	addq	%rcx, %rax
	movzbl	(%rax), %eax
	shrb	$4, %al
	movzbl	%al, %eax
	xorl	%edx, %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	t.0(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	xorl	%esi, %eax
	movw	%ax, -2(%rbp)
	movzwl	-2(%rbp), %eax
	sall	$4, %eax
	movl	%eax, %esi
	movzwl	-2(%rbp), %eax
	shrw	$12, %ax
	movzwl	%ax, %eax
	movq	-16(%rbp), %rcx
	movq	-24(%rbp), %rdx
	addq	%rcx, %rdx
	movzbl	(%rdx), %edx
	movzbl	%dl, %edx
	andl	$15, %edx
	xorl	%edx, %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	t.0(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	xorl	%esi, %eax
	movw	%ax, -2(%rbp)
	addq	$1, -16(%rbp)
.L87:
	movq	-16(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.L88
	movzwl	-2(%rbp), %eax
	popq	%rbp
	ret
	.size	crc_step_O0, .-crc_step_O0
	.globl	swap16_O0
	.type	swap16_O0, @function
swap16_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	$0, -8(%rbp)
	jmp	.L91
.L92:
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	sall	$8, %eax
	movl	%eax, %ecx
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	shrw	$8, %ax
	orl	%ecx, %eax
	movl	%eax, %esi
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzwl	(%rax), %eax
	shrw	$8, %ax
	movl	%eax, %ecx
	movq	-8(%rbp), %rax
	leaq	(%rax,%rax), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	leal	(%rsi,%rcx), %edx
	movw	%dx, (%rax)
	addq	$1, -8(%rbp)
.L91:
	movq	-8(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.L92
	nop
	nop
	popq	%rbp
	ret
	.size	swap16_O0, .-swap16_O0
	.section	.rodata
	.align 32
	.type	t.0, @object
	.size	t.0, 32
t.0:
	.value	0
	.value	4129
	.value	8258
	.value	12387
	.value	16516
	.value	20645
	.value	24774
	.value	28903
	.value	-32504
	.value	-28375
	.value	-24246
	.value	-20117
	.value	-15988
	.value	-11859
	.value	-7730
	.value	-3601
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

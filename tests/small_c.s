	.file	"small_c.c"
	.text
	.p2align 4
	.globl	i8_divide
	.type	i8_divide, @function
i8_divide:
	testb	%sil, %sil
	movl	$3, %eax
	cmove	%eax, %esi
	movsbl	%dil, %eax
	cltd
	movsbl	%sil, %esi
	idivl	%esi
	movslq	%edx, %rdx
	movsbq	%al, %rax
	imulq	$1000003, %rdx, %rdx
	addq	%rdx, %rax
	ret
	.size	i8_divide, .-i8_divide
	.p2align 4
	.globl	i8_quotient
	.type	i8_quotient, @function
i8_quotient:
	movsbl	%dil, %eax
	orl	$1, %esi
	movsbl	%sil, %esi
	cltd
	idivl	%esi
	movsbq	%al, %rax
	ret
	.size	i8_quotient, .-i8_quotient
	.p2align 4
	.globl	i8_remainder
	.type	i8_remainder, @function
i8_remainder:
	movsbl	%dil, %eax
	orl	$1, %esi
	movsbl	%sil, %esi
	cltd
	idivl	%esi
	movslq	%edx, %rax
	ret
	.size	i8_remainder, .-i8_remainder
	.p2align 4
	.globl	i8_constants
	.type	i8_constants, @function
i8_constants:
	movl	$-109, %eax
	movl	%edi, %ecx
	movl	%edi, %esi
	movl	%edi, %edx
	imulb	%dil
	sarb	$7, %sil
	addb	%ah, %cl
	movl	%ecx, %eax
	movl	%edx, %ecx
	sarb	$2, %al
	subl	%esi, %eax
	leal	0(,%rax,8), %edi
	subl	%eax, %edi
	movsbq	%al, %rax
	subl	%edi, %ecx
	movsbq	%cl, %rcx
	leaq	(%rcx,%rcx,2), %rcx
	leaq	(%rcx,%rax), %rdi
	movl	$41, %eax
	imulb	%dl
	sarw	$12, %ax
	subl	%esi, %eax
	movsbq	%al, %rcx
	leaq	(%rcx,%rcx,4), %rcx
	addq	%rdi, %rcx
	movl	$100, %edi
	imull	%edi, %eax
	movl	%edx, %edi
	subl	%eax, %edi
	movsbq	%dil, %rax
	movl	$79, %edi
	leaq	(%rcx,%rax,8), %rcx
	subq	%rax, %rcx
	movl	%edx, %eax
	imulb	%dil
	sarw	$10, %ax
	subl	%esi, %eax
	movsbq	%al, %rax
	leaq	(%rax,%rax,4), %rdx
	leaq	(%rax,%rdx,2), %rax
	addq	%rcx, %rax
	ret
	.size	i8_constants, .-i8_constants
	.p2align 4
	.globl	u8_divide
	.type	u8_divide, @function
u8_divide:
	testb	%sil, %sil
	movl	$3, %eax
	cmove	%eax, %esi
	movzbl	%dil, %eax
	divb	%sil
	movzbl	%ah, %edx
	movzbl	%al, %eax
	imulq	$1000003, %rdx, %rdx
	addq	%rdx, %rax
	ret
	.size	u8_divide, .-u8_divide
	.p2align 4
	.globl	u8_quotient
	.type	u8_quotient, @function
u8_quotient:
	orl	$1, %esi
	movzbl	%dil, %eax
	divb	%sil
	movzbl	%al, %eax
	ret
	.size	u8_quotient, .-u8_quotient
	.p2align 4
	.globl	u8_remainder
	.type	u8_remainder, @function
u8_remainder:
	orl	$1, %esi
	movzbl	%dil, %eax
	divb	%sil
	movzbl	%ah, %eax
	ret
	.size	u8_remainder, .-u8_remainder
	.p2align 4
	.globl	u8_constants
	.type	u8_constants, @function
u8_constants:
	movl	$37, %eax
	mulb	%dil
	movl	%eax, %esi
	movl	%edi, %eax
	shrw	$8, %si
	subl	%esi, %eax
	shrb	%al
	movl	%eax, %ecx
	leal	(%rcx,%rsi), %eax
	movl	%edi, %ecx
	shrb	$2, %al
	leal	0(,%rax,8), %esi
	subl	%eax, %esi
	movzbl	%al, %eax
	subl	%esi, %ecx
	movzbl	%cl, %ecx
	leaq	(%rcx,%rcx,2), %rcx
	leaq	(%rcx,%rax), %rsi
	movl	$41, %eax
	mulb	%dil
	shrw	$12, %ax
	movzbl	%al, %ecx
	leaq	(%rcx,%rcx,4), %rcx
	addq	%rsi, %rcx
	movl	$100, %esi
	imull	%esi, %eax
	movl	%edi, %esi
	subl	%eax, %esi
	movzbl	%sil, %eax
	movl	$79, %esi
	leaq	(%rcx,%rax,8), %rcx
	subq	%rax, %rcx
	movl	%edi, %eax
	mulb	%sil
	shrw	$10, %ax
	movzbl	%al, %eax
	leaq	(%rax,%rax,4), %rdx
	leaq	(%rax,%rdx,2), %rax
	addq	%rcx, %rax
	ret
	.size	u8_constants, .-u8_constants
	.p2align 4
	.globl	i16_divide
	.type	i16_divide, @function
i16_divide:
	testw	%si, %si
	movl	$3, %eax
	cmove	%eax, %esi
	movswl	%di, %eax
	cltd
	movswl	%si, %esi
	idivl	%esi
	movslq	%edx, %rdx
	movswq	%ax, %rax
	imulq	$1000003, %rdx, %rdx
	addq	%rdx, %rax
	ret
	.size	i16_divide, .-i16_divide
	.p2align 4
	.globl	i16_quotient
	.type	i16_quotient, @function
i16_quotient:
	movswl	%di, %eax
	orl	$1, %esi
	movswl	%si, %esi
	cltd
	idivl	%esi
	movswq	%ax, %rax
	ret
	.size	i16_quotient, .-i16_quotient
	.p2align 4
	.globl	i16_remainder
	.type	i16_remainder, @function
i16_remainder:
	movswl	%di, %eax
	orl	$1, %esi
	movswl	%si, %esi
	cltd
	idivl	%esi
	movslq	%edx, %rax
	ret
	.size	i16_remainder, .-i16_remainder
	.p2align 4
	.globl	i16_constants
	.type	i16_constants, @function
i16_constants:
	movswl	%di, %edx
	movl	%edi, %esi
	movl	%edi, %ecx
	imull	$18725, %edx, %eax
	sarw	$15, %si
	sarl	$17, %eax
	subl	%esi, %eax
	leal	0(,%rax,8), %r8d
	subl	%eax, %r8d
	movswq	%ax, %rax
	subl	%r8d, %edi
	movswq	%di, %rdi
	leaq	(%rdi,%rdi,2), %rdi
	addq	%rax, %rdi
	imull	$5243, %edx, %eax
	imull	$20165, %edx, %edx
	sarl	$19, %eax
	subl	%esi, %eax
	sarl	$18, %edx
	movswq	%ax, %r8
	leal	(%rax,%rax,4), %eax
	subl	%esi, %edx
	leal	(%rax,%rax,4), %eax
	leaq	(%r8,%r8,4), %r8
	movswq	%dx, %rdx
	sall	$2, %eax
	addq	%r8, %rdi
	subl	%eax, %ecx
	movswq	%cx, %rcx
	leaq	(%rdi,%rcx,8), %rax
	subq	%rcx, %rax
	leaq	(%rdx,%rdx,4), %rcx
	leaq	(%rdx,%rcx,2), %rdx
	addq	%rdx, %rax
	ret
	.size	i16_constants, .-i16_constants
	.p2align 4
	.globl	u16_divide
	.type	u16_divide, @function
u16_divide:
	testw	%si, %si
	movl	$3, %eax
	cmove	%eax, %esi
	movl	%edi, %eax
	xorl	%edx, %edx
	divw	%si
	movzwl	%dx, %edx
	movzwl	%ax, %edi
	imulq	$1000003, %rdx, %rdx
	leaq	(%rdx,%rdi), %rax
	ret
	.size	u16_divide, .-u16_divide
	.p2align 4
	.globl	u16_quotient
	.type	u16_quotient, @function
u16_quotient:
	movl	%edi, %eax
	orl	$1, %esi
	xorl	%edx, %edx
	divw	%si
	movzwl	%ax, %eax
	ret
	.size	u16_quotient, .-u16_quotient
	.p2align 4
	.globl	u16_remainder
	.type	u16_remainder, @function
u16_remainder:
	movl	%edi, %eax
	orl	$1, %esi
	xorl	%edx, %edx
	divw	%si
	movzwl	%dx, %eax
	ret
	.size	u16_remainder, .-u16_remainder
	.p2align 4
	.globl	u16_constants
	.type	u16_constants, @function
u16_constants:
	movzwl	%di, %esi
	movl	%edi, %eax
	movl	%edi, %edx
	imull	$9363, %esi, %ecx
	shrl	$16, %ecx
	subl	%ecx, %eax
	shrw	%ax
	addl	%ecx, %eax
	movl	%edx, %ecx
	shrw	$2, %ax
	leal	0(,%rax,8), %edi
	subl	%eax, %edi
	movzwl	%ax, %eax
	subl	%edi, %ecx
	movzwl	%cx, %ecx
	leaq	(%rcx,%rcx,2), %rdi
	addq	%rax, %rdi
	movl	%edx, %eax
	shrw	$2, %ax
	movzwl	%ax, %eax
	imull	$5243, %eax, %eax
	shrl	$17, %eax
	movzwl	%ax, %ecx
	leal	(%rax,%rax,4), %eax
	leal	(%rax,%rax,4), %eax
	leaq	(%rcx,%rcx,4), %rcx
	sall	$2, %eax
	addq	%rcx, %rdi
	subl	%eax, %edx
	movzwl	%dx, %ecx
	imull	$20165, %esi, %edx
	leaq	(%rdi,%rcx,8), %rax
	subq	%rcx, %rax
	shrl	$18, %edx
	movzwl	%dx, %edx
	leaq	(%rdx,%rdx,4), %rcx
	leaq	(%rdx,%rcx,2), %rdx
	addq	%rdx, %rax
	ret
	.size	u16_constants, .-u16_constants
	.p2align 4
	.globl	date
	.type	date, @function
date:
	movzwl	%di, %ecx
	imull	$45965, %ecx, %ecx
	shrl	$24, %ecx
	movzwl	%cx, %edx
	movl	%edi, %ecx
	leal	(%rdx,%rdx,8), %eax
	leal	(%rdx,%rax,8), %eax
	imull	$10000, %edx, %edx
	leal	(%rax,%rax,4), %eax
	subl	%eax, %ecx
	movswl	%cx, %eax
	movl	%ecx, %edi
	imull	$16913, %eax, %eax
	sarw	$15, %di
	sarl	$19, %eax
	subl	%edi, %eax
	movzwl	%ax, %edi
	imull	$100, %edi, %edi
	addl	%edi, %edx
	movl	%eax, %edi
	sall	$5, %edi
	subl	%eax, %edi
	movl	$37, %eax
	mulb	%sil
	subl	%edi, %ecx
	movzwl	%cx, %ecx
	addl	%ecx, %edx
	movl	%eax, %edi
	movl	%esi, %eax
	shrw	$8, %di
	subl	%edi, %eax
	shrb	%al
	movl	%eax, %ecx
	leal	(%rcx,%rdi), %eax
	shrb	$2, %al
	leal	0(,%rax,8), %ecx
	subl	%eax, %ecx
	subl	%ecx, %esi
	movzbl	%sil, %esi
	leal	(%rdx,%rsi), %eax
	cltq
	ret
	.size	date, .-date
	.p2align 4
	.globl	gcd8
	.type	gcd8, @function
gcd8:
	movl	%edi, %ecx
	movl	%esi, %edx
	testb	%sil, %sil
	je	.L26
	.p2align 4,,10
	.p2align 3
.L27:
	movzbl	%cl, %eax
	movl	%edx, %edi
	divb	%dl
	movl	%edi, %ecx
	movzbl	%ah, %edx
	testb	%ah, %ah
	jne	.L27
.L26:
	movzbl	%dil, %eax
	ret
	.size	gcd8, .-gcd8
	.p2align 4
	.globl	gcd16
	.type	gcd16, @function
gcd16:
	movl	%edi, %eax
	movl	%esi, %edx
	testw	%si, %si
	je	.L31
	.p2align 4,,10
	.p2align 3
.L32:
	movl	%edx, %edi
	xorl	%edx, %edx
	divw	%di
	movl	%edi, %eax
	testw	%dx, %dx
	jne	.L32
.L31:
	movzwl	%di, %eax
	ret
	.size	gcd16, .-gcd16
	.p2align 4
	.globl	second
	.type	second, @function
second:
	movl	%edi, %eax
	movzbl	%ah, %eax
	ret
	.size	second, .-second
	.p2align 4
	.globl	second_signed
	.type	second_signed, @function
second_signed:
	movl	%edi, %eax
	movsbl	%ah, %eax
	ret
	.size	second_signed, .-second_signed
	.p2align 4
	.globl	bytes
	.type	bytes, @function
bytes:
	movl	%esi, %ecx
	movzbl	%dil, %esi
	movl	%edi, %edx
	shrl	$24, %edi
	movzbl	%ch, %eax
	movzbl	%dh, %edx
	imull	%esi, %eax
	movl	%ecx, %esi
	movzbl	%cl, %ecx
	shrl	$16, %esi
	imull	%ecx, %edx
	movzbl	%sil, %esi
	xorl	%edi, %esi
	addl	%esi, %eax
	addl	%edx, %eax
	ret
	.size	bytes, .-bytes
	.p2align 4
	.globl	set_second
	.type	set_second, @function
set_second:
	sall	$8, %esi
	andl	$-65281, %edi
	movzwl	%si, %eax
	orl	%edi, %eax
	ret
	.size	set_second, .-set_second
	.p2align 4
	.globl	blend
	.type	blend, @function
blend:
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
.L40:
	movl	%edi, %eax
	movl	%esi, %edx
	shrl	%cl, %eax
	shrl	%cl, %edx
	movzbl	%al, %eax
	movzbl	%dl, %edx
	leal	(%rax,%rax,2), %eax
	addl	%edx, %eax
	shrl	$2, %eax
	sall	%cl, %eax
	addl	$8, %ecx
	orl	%eax, %r8d
	cmpl	$32, %ecx
	jne	.L40
	movl	%r8d, %eax
	ret
	.size	blend, .-blend
	.p2align 4
	.globl	flip_second
	.type	flip_second, @function
flip_second:
	movl	%edi, %eax
	xorb	$21, %ah
	movl	%eax, %edx
	orb	$34, %dh
	andl	$16384, %edi
	cmove	%edx, %eax
	movl	%eax, %edx
	andb	$-49, %dh
	testb	$8, %ah
	cmovne	%edx, %eax
	ret
	.size	flip_second, .-flip_second
	.p2align 4
	.globl	count
	.type	count, @function
count:
	cmpq	%rsi, %rdi
	movq	%rdi, %rax
	movl	%edx, %r8d
	movl	%ecx, %r9d
	adcb	$0, %r8b
	addq	%rsi, %rax
	movl	$1, %eax
	setc	%cl
	shrq	$3, %rdi
	leal	1(%r8), %edx
	cmpq	%rsi, %rdi
	movzbl	%r8b, %edi
	sbbw	%r9w, %ax
	cmpq	%rdi, %rsi
	adcw	$0, %ax
	subl	%ecx, %edx
	subl	$1, %ecx
	subl	%r8d, %ecx
	movzbl	%dl, %edx
	movzwl	%ax, %eax
	sall	$16, %edx
	movzbl	%cl, %ecx
	addl	%ecx, %edx
	addl	%edx, %eax
	ret
	.size	count, .-count
	.p2align 4
	.globl	sizes
	.type	sizes, @function
sizes:
	movl	%ecx, %r9d
	movl	%esi, %ecx
	movq	%rsi, %rax
	movl	%edx, %r8d
	andl	$31, %ecx
	shrq	%cl, %rdi
	mulq	%rdi
	movq	%rax, %rsi
	jo	.L57
.L51:
	movl	%r8d, %eax
	mull	%r9d
	jo	.L53
	movl	%eax, %eax
.L54:
	addq	%rsi, %rax
	ret
.L57:
	movl	$7, %esi
	jmp	.L51
.L53:
	movl	$9, %eax
	jmp	.L54
	.size	sizes, .-sizes
	.p2align 4
	.globl	rotate_four
	.type	rotate_four, @function
rotate_four:
	movl	%edi, %ecx
	movl	%ecx, %eax
	movzbl	%ch, %edi
	shrl	$16, %eax
	addl	%esi, %eax
	movl	%ecx, %esi
	shrl	$24, %esi
	movl	%eax, %edx
	subl	%ecx, %edx
	cmpb	%al, %sil
	cmovb	%edx, %eax
	movzbl	%dil, %edx
	sall	$16, %esi
	sall	$24, %ecx
	movb	%al, %dh
	movzwl	%dx, %eax
	orl	%esi, %eax
	orl	%ecx, %eax
	ret
	.size	rotate_four, .-rotate_four
	.p2align 4
	.globl	sum_four
	.type	sum_four, @function
sum_four:
	movl	%edi, %edx
	movl	%esi, %ecx
	xorl	%r8d, %r8d
	movzbl	%dh, %eax
	movzbl	%ch, %esi
	cmpb	%cl, %al
	setb	%r8b
	xorl	%edi, %edi
	cmpb	%dl, %sil
	sete	%dil
	cmpb	%sil, %al
	sete	%sil
	shrl	$16, %edx
	leal	(%rdi,%r8,2), %edi
	andl	$1, %eax
	shrl	$24, %ecx
	movzbl	%dl, %edx
	movzbl	%sil, %esi
	imull	%ecx, %edx
	leal	(%rdi,%rsi,4), %esi
	leal	(%rsi,%rax,8), %eax
	addl	%edx, %eax
	ret
	.size	sum_four, .-sum_four
	.p2align 4
	.globl	put
	.type	put, @function
put:
	cmpq	$1, %rsi
	jle	.L61
	subq	$2, %rsi
	leaq	1(%rdi), %rax
	andq	$-2, %rsi
	leaq	3(%rdi,%rsi), %rsi
	.p2align 4,,10
	.p2align 3
.L63:
	movzbl	(%rax), %ecx
	movb	%dh, -1(%rax)
	addq	$2, %rax
	xorl	%edx, %ecx
	leal	(%rdx,%rdx,4), %edx
	movb	%cl, -2(%rax)
	movzbl	%cl, %ecx
	addl	%ecx, %edx
	cmpq	%rsi, %rax
	jne	.L63
.L61:
	ret
	.size	put, .-put
	.p2align 4
	.globl	crc_step
	.type	crc_step, @function
crc_step:
	testq	%rsi, %rsi
	jle	.L68
	addq	%rdi, %rsi
	movl	$-1, %eax
	leaq	t.0(%rip), %r8
	.p2align 4,,10
	.p2align 3
.L67:
	movzbl	(%rdi), %edx
	movl	%eax, %r9d
	sall	$4, %eax
	addq	$1, %rdi
	shrw	$12, %r9w
	movl	%edx, %ecx
	shrb	$4, %cl
	xorl	%r9d, %ecx
	andl	$15, %ecx
	xorw	(%r8,%rcx,2), %ax
	movl	%eax, %ecx
	sall	$4, %eax
	shrw	$12, %cx
	xorl	%ecx, %edx
	andl	$15, %edx
	xorw	(%r8,%rdx,2), %ax
	cmpq	%rdi, %rsi
	jne	.L67
	movzwl	%ax, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L68:
	movl	$65535, %eax
	ret
	.size	crc_step, .-crc_step
	.p2align 4
	.globl	swap16
	.type	swap16, @function
swap16:
	leaq	(%rdi,%rsi,2), %rcx
	testq	%rsi, %rsi
	jle	.L70
	.p2align 4,,10
	.p2align 3
.L72:
	movzwl	(%rdi), %eax
	addq	$2, %rdi
	movl	%eax, %edx
	rolw	$8, %ax
	shrw	$8, %dx
	addl	%edx, %eax
	movw	%ax, -2(%rdi)
	cmpq	%rdi, %rcx
	jne	.L72
.L70:
	ret
	.size	swap16, .-swap16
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

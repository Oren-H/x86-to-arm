	.file	"small_c.c"
	.text
	.globl	i8_divide_Os
	.type	i8_divide_Os, @function
i8_divide_Os:
	testb	%sil, %sil
	movb	$3, %al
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
	.size	i8_divide_Os, .-i8_divide_Os
	.globl	i8_quotient_Os
	.type	i8_quotient_Os, @function
i8_quotient_Os:
	movsbl	%dil, %eax
	orl	$1, %esi
	movsbl	%sil, %esi
	cltd
	idivl	%esi
	movsbq	%al, %rax
	ret
	.size	i8_quotient_Os, .-i8_quotient_Os
	.globl	i8_remainder_Os
	.type	i8_remainder_Os, @function
i8_remainder_Os:
	movsbl	%dil, %eax
	orl	$1, %esi
	movsbl	%sil, %esi
	cltd
	idivl	%esi
	movslq	%edx, %rax
	ret
	.size	i8_remainder_Os, .-i8_remainder_Os
	.globl	i8_constants_Os
	.type	i8_constants_Os, @function
i8_constants_Os:
	movsbw	%dil, %di
	movb	$7, %dl
	movb	$100, %cl
	movl	%edi, %eax
	idivb	%dl
	movzbl	%ah, %edx
	movsbq	%al, %rax
	movsbq	%dl, %rdx
	leaq	(%rdx,%rdx,2), %rdx
	addq	%rax, %rdx
	movl	%edi, %eax
	idivb	%cl
	movsbq	%al, %rcx
	movzbl	%ah, %eax
	movsbq	%al, %rax
	leaq	(%rcx,%rcx,4), %rcx
	imulq	$7, %rax, %rax
	addq	%rcx, %rdx
	movb	$13, %cl
	addq	%rax, %rdx
	movl	%edi, %eax
	idivb	%cl
	movsbq	%al, %rax
	imulq	$11, %rax, %rax
	addq	%rdx, %rax
	ret
	.size	i8_constants_Os, .-i8_constants_Os
	.globl	u8_divide_Os
	.type	u8_divide_Os, @function
u8_divide_Os:
	testb	%sil, %sil
	movb	$3, %al
	cmove	%eax, %esi
	movzbl	%dil, %eax
	divb	%sil
	movzbl	%ah, %edx
	movzbl	%al, %eax
	imulq	$1000003, %rdx, %rdx
	addq	%rdx, %rax
	ret
	.size	u8_divide_Os, .-u8_divide_Os
	.globl	u8_quotient_Os
	.type	u8_quotient_Os, @function
u8_quotient_Os:
	orl	$1, %esi
	movzbl	%dil, %eax
	divb	%sil
	movzbl	%al, %eax
	ret
	.size	u8_quotient_Os, .-u8_quotient_Os
	.globl	u8_remainder_Os
	.type	u8_remainder_Os, @function
u8_remainder_Os:
	orl	$1, %esi
	movzbl	%dil, %eax
	divb	%sil
	movzbl	%ah, %eax
	ret
	.size	u8_remainder_Os, .-u8_remainder_Os
	.globl	u8_constants_Os
	.type	u8_constants_Os, @function
u8_constants_Os:
	movzbl	%dil, %edi
	movb	$7, %cl
	movb	$100, %sil
	movl	%edi, %eax
	divb	%cl
	movzbl	%ah, %ecx
	movzbl	%al, %eax
	movzbl	%cl, %ecx
	leaq	(%rcx,%rcx,2), %rcx
	addq	%rax, %rcx
	movl	%edi, %eax
	divb	%sil
	movzbl	%al, %esi
	movzbl	%ah, %eax
	movzbl	%al, %eax
	leaq	(%rsi,%rsi,4), %rsi
	imulq	$7, %rax, %rax
	addq	%rsi, %rcx
	movb	$13, %sil
	addq	%rax, %rcx
	movl	%edi, %eax
	divb	%sil
	movzbl	%al, %eax
	imulq	$11, %rax, %rax
	addq	%rcx, %rax
	ret
	.size	u8_constants_Os, .-u8_constants_Os
	.globl	i16_divide_Os
	.type	i16_divide_Os, @function
i16_divide_Os:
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
	.size	i16_divide_Os, .-i16_divide_Os
	.globl	i16_quotient_Os
	.type	i16_quotient_Os, @function
i16_quotient_Os:
	movswl	%di, %eax
	orl	$1, %esi
	movswl	%si, %esi
	cltd
	idivl	%esi
	movswq	%ax, %rax
	ret
	.size	i16_quotient_Os, .-i16_quotient_Os
	.globl	i16_remainder_Os
	.type	i16_remainder_Os, @function
i16_remainder_Os:
	movswl	%di, %eax
	orl	$1, %esi
	movswl	%si, %esi
	cltd
	idivl	%esi
	movslq	%edx, %rax
	ret
	.size	i16_remainder_Os, .-i16_remainder_Os
	.globl	i16_constants_Os
	.type	i16_constants_Os, @function
i16_constants_Os:
	movl	%edi, %edx
	movl	$7, %esi
	movl	%edi, %eax
	movl	%edi, %ecx
	sarw	$15, %dx
	movl	$100, %edi
	idivw	%si
	movswq	%dx, %rsi
	movswq	%ax, %rax
	movl	%ecx, %edx
	leaq	(%rsi,%rsi,2), %rsi
	sarw	$15, %dx
	addq	%rax, %rsi
	movl	%ecx, %eax
	idivw	%di
	movl	$13, %edi
	movswq	%dx, %rdx
	movswq	%ax, %rax
	imulq	$7, %rdx, %rdx
	leaq	(%rax,%rax,4), %rax
	addq	%rax, %rsi
	movl	%ecx, %eax
	addq	%rdx, %rsi
	movl	%ecx, %edx
	sarw	$15, %dx
	idivw	%di
	movswq	%ax, %rax
	imulq	$11, %rax, %rax
	addq	%rsi, %rax
	ret
	.size	i16_constants_Os, .-i16_constants_Os
	.globl	u16_divide_Os
	.type	u16_divide_Os, @function
u16_divide_Os:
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
	.size	u16_divide_Os, .-u16_divide_Os
	.globl	u16_quotient_Os
	.type	u16_quotient_Os, @function
u16_quotient_Os:
	movl	%edi, %eax
	orl	$1, %esi
	xorl	%edx, %edx
	divw	%si
	movzwl	%ax, %eax
	ret
	.size	u16_quotient_Os, .-u16_quotient_Os
	.globl	u16_remainder_Os
	.type	u16_remainder_Os, @function
u16_remainder_Os:
	movl	%edi, %eax
	orl	$1, %esi
	xorl	%edx, %edx
	divw	%si
	movzwl	%dx, %eax
	ret
	.size	u16_remainder_Os, .-u16_remainder_Os
	.globl	u16_constants_Os
	.type	u16_constants_Os, @function
u16_constants_Os:
	movl	$7, %esi
	movl	%edi, %eax
	xorl	%edx, %edx
	movl	%edi, %ecx
	divw	%si
	movl	$100, %edi
	movzwl	%dx, %esi
	movzwl	%ax, %eax
	xorl	%edx, %edx
	leaq	(%rsi,%rsi,2), %rsi
	addq	%rax, %rsi
	movl	%ecx, %eax
	divw	%di
	movl	$13, %edi
	movzwl	%dx, %edx
	movzwl	%ax, %eax
	imulq	$7, %rdx, %rdx
	leaq	(%rax,%rax,4), %rax
	addq	%rax, %rsi
	movl	%ecx, %eax
	addq	%rdx, %rsi
	xorl	%edx, %edx
	divw	%di
	movzwl	%ax, %eax
	imulq	$11, %rax, %rax
	addq	%rsi, %rax
	ret
	.size	u16_constants_Os, .-u16_constants_Os
	.globl	date_Os
	.type	date_Os, @function
date_Os:
	movl	$365, %ecx
	movl	%edi, %eax
	xorl	%edx, %edx
	divw	%cx
	movl	$31, %ecx
	movzwl	%ax, %edi
	movl	%edx, %eax
	xorl	%edx, %edx
	divw	%cx
	imull	$10000, %edi, %edi
	movzwl	%ax, %eax
	movzwl	%dx, %edx
	imull	$100, %eax, %eax
	addl	%eax, %edi
	movzbl	%sil, %eax
	addl	%edx, %edi
	movb	$7, %dl
	divb	%dl
	movzbl	%ah, %eax
	movzbl	%al, %eax
	addl	%eax, %edi
	movslq	%edi, %rax
	ret
	.size	date_Os, .-date_Os
	.globl	gcd8_Os
	.type	gcd8_Os, @function
gcd8_Os:
.L27:
	testb	%sil, %sil
	je	.L30
	movzbl	%dil, %eax
	movl	%esi, %edi
	divb	%sil
	movzbl	%ah, %esi
	jmp	.L27
.L30:
	movzbl	%dil, %eax
	ret
	.size	gcd8_Os, .-gcd8_Os
	.globl	gcd16_Os
	.type	gcd16_Os, @function
gcd16_Os:
	movzwl	%di, %eax
.L32:
	testw	%si, %si
	je	.L34
	xorl	%edx, %edx
	divw	%si
	movzwl	%si, %eax
	movl	%edx, %esi
	jmp	.L32
.L34:
	ret
	.size	gcd16_Os, .-gcd16_Os
	.globl	second_Os
	.type	second_Os, @function
second_Os:
	movl	%edi, %eax
	movzbl	%ah, %eax
	ret
	.size	second_Os, .-second_Os
	.globl	second_signed_Os
	.type	second_signed_Os, @function
second_signed_Os:
	movl	%edi, %eax
	movsbl	%ah, %eax
	ret
	.size	second_signed_Os, .-second_signed_Os
	.globl	bytes_Os
	.type	bytes_Os, @function
bytes_Os:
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
	.size	bytes_Os, .-bytes_Os
	.globl	set_second_Os
	.type	set_second_Os, @function
set_second_Os:
	sall	$8, %esi
	andl	$-65281, %edi
	movzwl	%si, %eax
	orl	%edi, %eax
	ret
	.size	set_second_Os, .-set_second_Os
	.globl	blend_Os
	.type	blend_Os, @function
blend_Os:
	xorl	%ecx, %ecx
	xorl	%edx, %edx
.L40:
	movl	%edi, %eax
	movl	%esi, %r8d
	shrl	%cl, %eax
	shrl	%cl, %r8d
	movzbl	%al, %eax
	movzbl	%r8b, %r8d
	leal	(%rax,%rax,2), %eax
	addl	%r8d, %eax
	shrl	$2, %eax
	sall	%cl, %eax
	addl	$8, %ecx
	orl	%eax, %edx
	cmpl	$32, %ecx
	jne	.L40
	movl	%edx, %eax
	ret
	.size	blend_Os, .-blend_Os
	.globl	flip_second_Os
	.type	flip_second_Os, @function
flip_second_Os:
	movl	%edi, %eax
	xorb	$21, %ah
	btl	$14, %edi
	jc	.L43
	orb	$34, %ah
.L43:
	btl	$11, %eax
	jnc	.L42
	andb	$-49, %ah
.L42:
	ret
	.size	flip_second_Os, .-flip_second_Os
	.globl	count_Os
	.type	count_Os, @function
count_Os:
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
	decl	%ecx
	subl	%r8d, %ecx
	movzbl	%dl, %edx
	movzwl	%ax, %eax
	sall	$16, %edx
	movzbl	%cl, %ecx
	addl	%ecx, %edx
	addl	%edx, %eax
	ret
	.size	count_Os, .-count_Os
	.globl	sizes_Os
	.type	sizes_Os, @function
sizes_Os:
	movl	%ecx, %r9d
	movl	%esi, %ecx
	movq	%rsi, %rax
	movl	%edx, %r8d
	andl	$31, %ecx
	shrq	%cl, %rdi
	movl	$7, %ecx
	mulq	%rdi
	jo	.L52
	movq	%rax, %rcx
.L52:
	movl	%r8d, %eax
	movl	$9, %esi
	mull	%r9d
	jo	.L55
	movl	%eax, %esi
.L55:
	movl	%esi, %eax
	addq	%rcx, %rax
	ret
	.size	sizes_Os, .-sizes_Os
	.globl	rotate_four_Os
	.type	rotate_four_Os, @function
rotate_four_Os:
	movl	%edi, %ecx
	movl	%ecx, %eax
	movzbl	%ch, %edi
	shrl	$16, %eax
	addl	%esi, %eax
	movl	%ecx, %esi
	shrl	$24, %esi
	cmpb	%al, %sil
	jnb	.L59
	subl	%ecx, %eax
.L59:
	sall	$16, %esi
	movzbl	%dil, %edx
	sall	$24, %ecx
	movb	%al, %dh
	movzwl	%dx, %eax
	orl	%esi, %eax
	orl	%ecx, %eax
	ret
	.size	rotate_four_Os, .-rotate_four_Os
	.globl	sum_four_Os
	.type	sum_four_Os, @function
sum_four_Os:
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
	.size	sum_four_Os, .-sum_four_Os
	.globl	put_Os
	.type	put_Os, @function
put_Os:
	movl	$1, %eax
.L62:
	cmpq	%rax, %rsi
	jle	.L64
	movb	(%rdi,%rax), %cl
	movb	%dh, -1(%rdi,%rax)
	xorl	%edx, %ecx
	leal	(%rdx,%rdx,4), %edx
	movb	%cl, (%rdi,%rax)
	movzbl	%cl, %ecx
	addq	$2, %rax
	addl	%ecx, %edx
	jmp	.L62
.L64:
	ret
	.size	put_Os, .-put_Os
	.globl	crc_step_Os
	.type	crc_step_Os, @function
crc_step_Os:
	movq	%rdi, %r8
	orl	$-1, %eax
	leaq	t.0(%rip), %r9
	movq	%rsi, %rdi
	xorl	%esi, %esi
.L66:
	cmpq	%rdi, %rsi
	jge	.L68
	movb	(%r8,%rsi), %dl
	movl	%eax, %r10d
	sall	$4, %eax
	incq	%rsi
	shrw	$12, %r10w
	movl	%edx, %ecx
	shrb	$4, %cl
	xorl	%r10d, %ecx
	andl	$15, %ecx
	xorw	(%r9,%rcx,2), %ax
	movl	%eax, %ecx
	sall	$4, %eax
	shrw	$12, %cx
	xorl	%ecx, %edx
	andl	$15, %edx
	xorw	(%r9,%rdx,2), %ax
	jmp	.L66
.L68:
	movzwl	%ax, %eax
	ret
	.size	crc_step_Os, .-crc_step_Os
	.globl	swap16_Os
	.type	swap16_Os, @function
swap16_Os:
	xorl	%eax, %eax
.L70:
	cmpq	%rsi, %rax
	jge	.L72
	movw	(%rdi,%rax,2), %dx
	movl	%edx, %ecx
	xchgb	%dh, %dl
	shrw	$8, %cx
	addl	%ecx, %edx
	movw	%dx, (%rdi,%rax,2)
	incq	%rax
	jmp	.L70
.L72:
	ret
	.size	swap16_Os, .-swap16_Os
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

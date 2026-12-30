	.file	"floats_c.c"
	.text
	.type	d, @function
d:
	movq	%rdi, %xmm0
	ret
	.size	d, .-d
	.type	bits, @function
bits:
	movq	%xmm0, %rax
	ret
	.size	bits, .-bits
	.type	f, @function
f:
	movd	%edi, %xmm0
	ret
	.size	f, .-f
	.type	fbits, @function
fbits:
	movd	%xmm0, %eax
	ret
	.size	fbits, .-fbits
	.type	turn, @function
turn:
	movaps	%xmm0, %xmm5
	movaps	%xmm1, %xmm4
	mulsd	%xmm2, %xmm0
	mulsd	%xmm3, %xmm1
	mulsd	%xmm3, %xmm5
	mulsd	%xmm2, %xmm4
	subsd	%xmm1, %xmm0
	movaps	%xmm5, %xmm1
	addsd	%xmm4, %xmm1
	ret
	.size	turn, .-turn
	.type	twice, @function
twice:
	addsd	%xmm0, %xmm0
	ret
	.size	twice, .-twice
	.type	inverse, @function
inverse:
	movaps	%xmm0, %xmm1
	movsd	.LC0(%rip), %xmm0
	divsd	%xmm1, %xmm0
	ret
	.size	inverse, .-inverse
	.type	less, @function
less:
	subsd	.LC0(%rip), %xmm0
	ret
	.size	less, .-less
	.type	sum, @function
sum:
	subq	$96, %rsp
	movl	%edi, %r10d
	movq	%rsi, -80(%rsp)
	movq	%rdx, -72(%rsp)
	movq	%rcx, -64(%rsp)
	movq	%r8, -56(%rsp)
	movq	%r9, -48(%rsp)
	testb	%al, %al
	je	.L18
	movaps	%xmm0, -40(%rsp)
	movaps	%xmm1, -24(%rsp)
	movaps	%xmm2, -8(%rsp)
	movaps	%xmm3, 8(%rsp)
	movaps	%xmm4, 24(%rsp)
	movaps	%xmm5, 40(%rsp)
	movaps	%xmm6, 56(%rsp)
	movaps	%xmm7, 72(%rsp)
.L18:
	leaq	104(%rsp), %rax
	leaq	-88(%rsp), %r11
	xorps	%xmm0, %xmm0
	xorl	%esi, %esi
	movq	%rax, -104(%rsp)
	movl	$48, %r8d
	movl	$8, %edi
	movsd	.LC2(%rip), %xmm1
	movq	%r11, -96(%rsp)
	leaq	104(%rsp), %rcx
	movl	$3, %r9d
	movl	$8, -112(%rsp)
	movl	$48, -108(%rsp)
.L17:
	movl	%esi, %eax
	cltd
	idivl	%r9d
	cmpl	$2, %edx
	jne	.L11
	leaq	8(%rcx), %rax
	cmpl	$47, %edi
	ja	.L13
	movl	%edi, %edx
	movq	%rcx, %rax
	addl	$8, %edi
	leaq	(%r11,%rdx), %rcx
.L13:
	cvtsi2sdl	(%rcx), %xmm2
	addsd	%xmm2, %xmm0
	jmp	.L21
.L11:
	mulsd	%xmm1, %xmm0
	leaq	8(%rcx), %rax
	cmpl	$175, %r8d
	ja	.L16
	movl	%r8d, %edx
	movq	%rcx, %rax
	addl	$16, %r8d
	leaq	(%r11,%rdx), %rcx
.L16:
	addsd	(%rcx), %xmm0
.L21:
	incl	%esi
	movq	%rax, %rcx
	cmpl	%esi, %r10d
	jne	.L17
	addq	$96, %rsp
	ret
	.size	sum, .-sum
	.type	many.constprop.0, @function
many.constprop.0:
	cvtsi2sdl	%edi, %xmm8
	addsd	%xmm3, %xmm3
	cvtss2sd	%xmm2, %xmm2
	cvtss2sd	%xmm5, %xmm5
	mulsd	%xmm1, %xmm8
	cvtsi2sdq	%rsi, %xmm1
	divsd	%xmm1, %xmm4
	cvtss2sd	8(%rsp), %xmm1
	subsd	%xmm8, %xmm0
	mulsd	.LC3(%rip), %xmm1
	addsd	%xmm2, %xmm0
	subsd	%xmm3, %xmm0
	addsd	%xmm4, %xmm0
	subsd	%xmm5, %xmm0
	addsd	%xmm6, %xmm0
	subsd	%xmm7, %xmm0
	addsd	%xmm1, %xmm0
	subsd	16(%rsp), %xmm0
	ret
	.size	many.constprop.0, .-many.constprop.0
	.type	change.constprop.0, @function
change.constprop.0:
	cvtsi2ssl	12(%rsp), %xmm1
	addss	8(%rsp), %xmm1
	movq	%rdi, %rax
	movb	24(%rsp), %dl
	cvtss2sd	%xmm1, %xmm0
	mulsd	16(%rsp), %xmm0
	andl	$1, %edx
	movss	%xmm1, 8(%rsp)
	cvtsd2ss	%xmm0, %xmm2
	movss	%xmm2, 28(%rsp,%rdx,4)
	xorl	%edx, %edx
	movss	32(%rsp), %xmm2
	comiss	28(%rsp), %xmm2
	movups	24(%rsp), %xmm4
	movsd	%xmm0, 16(%rsp)
	movups	%xmm4, 16(%rdi)
	seta	%dl
	movl	%edx, 12(%rsp)
	movups	8(%rsp), %xmm3
	movups	%xmm3, (%rdi)
	ret
	.size	change.constprop.0, .-change.constprop.0
	.globl	f_poly_Os
	.type	f_poly_Os, @function
f_poly_Os:
	call	d
	movsd	.LC4(%rip), %xmm1
	movq	%rsi, %rdi
	movaps	%xmm0, %xmm2
	mulsd	%xmm0, %xmm1
	call	d
	movq	%rdx, %rdi
	subsd	%xmm0, %xmm1
	call	d
	mulsd	%xmm2, %xmm1
	subsd	%xmm0, %xmm2
	addsd	.LC5(%rip), %xmm1
	divsd	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
	jmp	bits
	.size	f_poly_Os, .-f_poly_Os
	.globl	f_polyf_Os
	.type	f_polyf_Os, @function
f_polyf_Os:
	call	f
	movss	.LC6(%rip), %xmm1
	movq	%rsi, %rdi
	movaps	%xmm0, %xmm2
	mulss	%xmm0, %xmm1
	call	f
	movq	%rdx, %rdi
	subss	%xmm0, %xmm1
	call	f
	mulss	%xmm2, %xmm1
	subss	%xmm0, %xmm2
	addss	.LC7(%rip), %xmm1
	divss	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
	jmp	fbits
	.size	f_polyf_Os, .-f_polyf_Os
	.globl	f_mixed_Os
	.type	f_mixed_Os, @function
f_mixed_Os:
	call	f
	movq	%rdi, %rcx
	movq	%rsi, %rdi
	cvtss2sd	%xmm0, %xmm1
	call	d
	movq	%rdx, %rdi
	mulsd	%xmm0, %xmm1
	call	d
	movq	%rcx, %rdi
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	call	bits
	call	d
	movq	%rsi, %rdi
	movq	%rax, %rdx
	movaps	%xmm0, %xmm1
	call	f
	cvtss2sd	%xmm0, %xmm0
	subsd	%xmm0, %xmm1
	cvtsd2ss	%xmm1, %xmm0
	call	fbits
	xorq	%rdx, %rax
	ret
	.size	f_mixed_Os, .-f_mixed_Os
	.globl	f_compare_Os
	.type	f_compare_Os, @function
f_compare_Os:
	call	d
	movq	%rsi, %rdi
	movl	$0, %esi
	xorps	%xmm2, %xmm2
	movaps	%xmm0, %xmm1
	movl	$1, %r8d
	call	d
	comisd	%xmm1, %xmm0
	seta	%cl
	comisd	%xmm0, %xmm1
	setnb	%dl
	xorl	%eax, %eax
	ucomisd	%xmm0, %xmm1
	setnp	%al
	cmovne	%esi, %eax
	xorl	%esi, %esi
	sall	$2, %eax
	comisd	%xmm1, %xmm0
	setnb	%sil
	addl	%esi, %esi
	orl	%esi, %eax
	movzbl	%cl, %esi
	orl	%esi, %eax
	ucomisd	%xmm0, %xmm1
	setp	%dil
	setp	%sil
	movzbl	%dil, %edi
	movzbl	%sil, %esi
	cmovne	%r8d, %edi
	sall	$3, %edi
	orl	%edi, %eax
	xorl	%edi, %edi
	comisd	%xmm0, %xmm1
	seta	%dil
	xorl	$1, %ecx
	sall	$4, %edi
	movzbl	%cl, %ecx
	orl	%edi, %eax
	movzbl	%dl, %edi
	xorl	$1, %edx
	sall	$6, %ecx
	sall	$5, %edi
	movzbl	%dl, %edx
	orl	%edi, %eax
	sall	$7, %edx
	movl	$0, %edi
	orl	%ecx, %eax
	orl	%edx, %eax
	xorl	%edx, %edx
	comisd	%xmm1, %xmm2
	cltq
	seta	%dl
	xorl	%ecx, %ecx
	salq	$9, %rdx
	ucomisd	%xmm2, %xmm1
	setnp	%cl
	cmovne	%rdi, %rcx
	salq	$10, %rsi
	salq	$8, %rcx
	orq	%rcx, %rdx
	xorl	%ecx, %ecx
	orq	%rsi, %rdx
	ucomisd	%xmm1, %xmm1
	setp	%cl
	salq	$12, %rcx
	orq	%rcx, %rdx
	xorl	%ecx, %ecx
	ucomisd	%xmm0, %xmm1
	setne	%cl
	salq	$11, %rcx
	orq	%rcx, %rdx
	orq	%rdx, %rax
	ret
	.size	f_compare_Os, .-f_compare_Os
	.globl	f_comparef_Os
	.type	f_comparef_Os, @function
f_comparef_Os:
	call	f
	movq	%rsi, %rdi
	movl	$1, %eax
	movaps	%xmm0, %xmm1
	call	f
	comiss	%xmm1, %xmm0
	ja	.L31
	xorl	%eax, %eax
	ucomiss	%xmm0, %xmm1
	movl	$0, %edx
	setnp	%al
	cmovne	%edx, %eax
	addl	%eax, %eax
	comiss	%xmm0, %xmm1
	jb	.L31
	addl	$4, %eax
.L31:
	ucomiss	.LC8(%rip), %xmm1
	jp	.L43
	je	.L33
.L43:
	addl	$8, %eax
	comiss	%xmm0, %xmm1
	ja	.L35
.L40:
	addl	$16, %eax
	ucomiss	%xmm0, %xmm1
	jp	.L35
	je	.L36
.L35:
	comiss	.LC9(%rip), %xmm1
	jbe	.L38
.L36:
	addl	$32, %eax
	jmp	.L38
.L33:
	movss	.LC8(%rip), %xmm2
	comiss	%xmm0, %xmm2
	jbe	.L40
.L38:
	cltq
	ret
	.size	f_comparef_Os, .-f_comparef_Os
	.globl	f_choose_Os
	.type	f_choose_Os, @function
f_choose_Os:
	call	d
	movq	%rsi, %rdi
	movaps	%xmm0, %xmm1
	call	d
	movq	%rdx, %rdi
	movaps	%xmm1, %xmm4
	movaps	%xmm0, %xmm3
	call	d
	movaps	%xmm0, %xmm2
	movaps	%xmm1, %xmm0
	minsd	%xmm3, %xmm0
	maxsd	%xmm2, %xmm4
	addsd	%xmm4, %xmm0
	call	bits
	ucomisd	%xmm3, %xmm1
	movq	%rax, %rdx
	jp	.L55
	je	.L50
.L55:
	movaps	%xmm1, %xmm2
.L50:
	movaps	%xmm2, %xmm0
	call	bits
	xorps	%xmm0, %xmm0
	xorq	%rax, %rdx
	comisd	%xmm0, %xmm1
	jnb	.L52
	xorps	.LC10(%rip), %xmm1
.L52:
	movaps	%xmm1, %xmm0
	call	bits
	xorq	%rdx, %rax
	ret
	.size	f_choose_Os, .-f_choose_Os
	.globl	f_sign_Os
	.type	f_sign_Os, @function
f_sign_Os:
	call	d
	movq	%rdi, %rcx
	movq	%rsi, %rdi
	movaps	%xmm0, %xmm3
	call	d
	movq	%rcx, %rdi
	movaps	%xmm0, %xmm1
	movaps	%xmm3, %xmm0
	andps	.LC11(%rip), %xmm0
	movmskpd	%xmm1, %ecx
	addsd	%xmm1, %xmm0
	andl	$1, %ecx
	call	bits
	movq	.LC10(%rip), %xmm2
	movq	%rax, %rdx
	movaps	%xmm2, %xmm0
	andps	%xmm1, %xmm2
	andnps	%xmm3, %xmm0
	orps	%xmm2, %xmm0
	call	bits
	call	f
	orps	.LC13(%rip), %xmm0
	addq	%rax, %rdx
	call	fbits
	addq	%rdx, %rax
	addq	%rcx, %rax
	ret
	.size	f_sign_Os, .-f_sign_Os
	.globl	f_root_Os
	.type	f_root_Os, @function
f_root_Os:
	pushq	%rbp
	movq	%rsi, %rbp
	pushq	%rbx
	pushq	%rax
	call	d
	andps	.LC11(%rip), %xmm0
	call	sqrt@PLT
	movq	%rbp, %rdi
	call	bits
	call	f
	andps	.LC12(%rip), %xmm0
	movq	%rax, %rbx
	call	sqrtf@PLT
	call	fbits
	popq	%rdx
	addq	%rbx, %rax
	popq	%rbx
	popq	%rbp
	ret
	.size	f_root_Os, .-f_root_Os
	.globl	f_from_Os
	.type	f_from_Os, @function
f_from_Os:
	cvtsi2sdl	%edi, %xmm0
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	cvtsi2sdq	%rcx, %xmm1
	call	bits
	testq	%rcx, %rcx
	movq	%rax, %rdi
	js	.L62
	movaps	%xmm1, %xmm0
	jmp	.L63
.L62:
	movq	%rcx, %rax
	movq	%rcx, %rsi
	shrq	%rax
	andl	$1, %esi
	orq	%rsi, %rax
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
.L63:
	call	bits
	movaps	%xmm1, %xmm0
	cvtsi2ssq	%rdx, %xmm1
	movq	%rax, %rsi
	call	bits
	cvtsi2ssl	%edx, %xmm0
	leaq	(%rsi,%rsi,4), %rsi
	leaq	(%rax,%rax,2), %rax
	addq	%rax, %rsi
	addq	%rdi, %rsi
	call	fbits
	movq	%rax, %rdi
	movl	%ecx, %eax
	cvtsi2sdq	%rax, %xmm0
	imulq	$11, %rdi, %rdi
	call	bits
	addq	%rsi, %rdi
	imulq	$7, %rax, %rax
	addq	%rax, %rdi
	testq	%rdx, %rdx
	js	.L66
	movaps	%xmm1, %xmm0
	jmp	.L67
.L66:
	movq	%rdx, %rax
	movq	%rdx, %rsi
	shrq	%rax
	andl	$1, %esi
	orq	%rsi, %rax
	cvtsi2ssq	%rax, %xmm0
	addss	%xmm0, %xmm0
.L67:
	call	fbits
	movswl	%cx, %ecx
	movaps	%xmm1, %xmm0
	movq	%rax, %rsi
	call	fbits
	imulq	$17, %rsi, %rsi
	cvtsi2sdl	%ecx, %xmm0
	imulq	$13, %rax, %rax
	addq	%rdi, %rsi
	addq	%rax, %rsi
	call	bits
	movq	%rax, %rcx
	movl	%edx, %eax
	movzbl	%dl, %edx
	cvtsi2ssq	%rax, %xmm0
	imulq	$23, %rcx, %rcx
	call	fbits
	cvtsi2sdl	%edx, %xmm0
	addq	%rsi, %rcx
	imulq	$19, %rax, %rax
	addq	%rax, %rcx
	call	bits
	imulq	$29, %rax, %rax
	addq	%rcx, %rax
	ret
	.size	f_from_Os, .-f_from_Os
	.globl	f_to_Os
	.type	f_to_Os, @function
f_to_Os:
	call	d
	comisd	.LC14(%rip), %xmm0
	jbe	.L102
	movsd	.LC15(%rip), %xmm1
	comisd	%xmm0, %xmm1
	jbe	.L103
	cvttsd2sil	%xmm0, %eax
	movslq	%eax, %rdx
	movswq	%ax, %rax
	leaq	(%rdx,%rdx,2), %rdx
	addq	%rax, %rdx
	jmp	.L92
.L102:
	xorl	%eax, %eax
	comisd	.LC16(%rip), %xmm0
	jb	.L76
	jmp	.L107
.L103:
	movsd	.LC17(%rip), %xmm1
	comisd	%xmm0, %xmm1
	jbe	.L104
.L107:
	xorl	%edx, %edx
.L92:
	cvttsd2siq	%xmm0, %rax
	leaq	(%rax,%rax,4), %rax
	addq	%rdx, %rax
	comisd	.LC18(%rip), %xmm0
	jmp	.L111
.L104:
	movsd	.LC19(%rip), %xmm1
	xorl	%eax, %eax
	comisd	%xmm0, %xmm1
.L111:
	jbe	.L76
	movsd	.LC17(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jnb	.L81
	cvttsd2siq	%xmm0, %rdx
	jmp	.L82
.L81:
	movaps	%xmm0, %xmm2
	subsd	%xmm1, %xmm2
	cvttsd2siq	%xmm2, %rdx
	btcq	$63, %rdx
.L82:
	imulq	$7, %rdx, %rdx
	movsd	.LC20(%rip), %xmm1
	addq	%rdx, %rax
	comisd	%xmm0, %xmm1
	jbe	.L76
	cvttsd2siq	%xmm0, %rdx
	movl	%edx, %edx
	imulq	$11, %rdx, %rdx
	addq	%rdx, %rax
.L76:
	call	f
	comiss	.LC21(%rip), %xmm0
	jb	.L70
	movss	.LC22(%rip), %xmm1
	comiss	%xmm0, %xmm1
	jbe	.L106
	cvttss2sil	%xmm0, %edx
	movslq	%edx, %rdx
	imulq	$13, %rdx, %rdx
	addq	%rdx, %rax
	comiss	.LC23(%rip), %xmm0
	jmp	.L109
.L106:
	movss	.LC24(%rip), %xmm1
	comiss	%xmm0, %xmm1
.L109:
	jbe	.L70
	comiss	.LC25(%rip), %xmm0
	jnb	.L90
	cvttss2siq	%xmm0, %rdx
	jmp	.L91
.L90:
	subss	.LC25(%rip), %xmm0
	cvttss2siq	%xmm0, %rdx
	btcq	$63, %rdx
.L91:
	imulq	$17, %rdx, %rdx
	addq	%rdx, %rax
	ret
.L70:
	ret
	.size	f_to_Os, .-f_to_Os
	.globl	f_newton_Os
	.type	f_newton_Os, @function
f_newton_Os:
	call	d
	movq	.LC11(%rip), %xmm4
	xorl	%edx, %edx
	movaps	%xmm0, %xmm2
	movsd	.LC26(%rip), %xmm0
	andps	%xmm4, %xmm2
	comisd	%xmm2, %xmm0
	movaps	%xmm2, %xmm1
	maxsd	.LC0(%rip), %xmm1
	jbe	.L127
	movsd	.LC2(%rip), %xmm5
	movsd	.LC27(%rip), %xmm6
.L119:
	movaps	%xmm1, %xmm0
	movaps	%xmm2, %xmm1
	divsd	%xmm0, %xmm1
	addsd	%xmm0, %xmm1
	mulsd	%xmm5, %xmm1
	ucomisd	%xmm0, %xmm1
	jp	.L124
	je	.L117
.L124:
	movaps	%xmm0, %xmm7
	movaps	%xmm1, %xmm3
	mulsd	%xmm6, %xmm7
	subsd	%xmm0, %xmm3
	andps	%xmm4, %xmm3
	comisd	%xmm3, %xmm7
	ja	.L117
	incl	%edx
	cmpl	$700, %edx
	jne	.L119
	movaps	%xmm1, %xmm0
.L117:
	call	bits
	movq	%rax, %rcx
	movslq	%edx, %rax
	addq	%rcx, %rax
	ret
.L127:
	movl	$7, %eax
	ret
	.size	f_newton_Os, .-f_newton_Os
	.globl	f_mandel_Os
	.type	f_mandel_Os, @function
f_mandel_Os:
	movl	$3000, %ecx
	movq	%rdi, %rax
	xorps	%xmm2, %xmm2
	xorl	%edx, %edx
	divq	%rcx
	movsd	.LC28(%rip), %xmm0
	movsd	.LC31(%rip), %xmm7
	movl	$2400, %ecx
	movq	%rsi, %rax
	movaps	%xmm2, %xmm1
	cvtsi2sdq	%rdx, %xmm3
	xorl	%edx, %edx
	divq	%rcx
	divsd	%xmm0, %xmm3
	xorl	%ecx, %ecx
	cvtsi2sdq	%rdx, %xmm4
	divsd	%xmm0, %xmm4
	subsd	.LC29(%rip), %xmm3
	subsd	.LC30(%rip), %xmm4
.L129:
	movaps	%xmm1, %xmm0
	movaps	%xmm2, %xmm5
	mulsd	%xmm1, %xmm0
	mulsd	%xmm2, %xmm5
	movaps	%xmm0, %xmm6
	addsd	%xmm5, %xmm6
	comisd	%xmm6, %xmm7
	jb	.L135
	addsd	%xmm1, %xmm1
	subsd	%xmm5, %xmm0
	incl	%ecx
	mulsd	%xmm1, %xmm2
	addsd	%xmm3, %xmm0
	addsd	%xmm4, %xmm2
	cmpl	$200, %ecx
	je	.L130
	movaps	%xmm0, %xmm1
	jmp	.L129
.L135:
	movaps	%xmm1, %xmm0
.L130:
	call	bits
	movaps	%xmm2, %xmm0
	movslq	%ecx, %rcx
	movq	%rax, %rdx
	call	bits
	xorq	%rdx, %rax
	xorq	%rcx, %rax
	ret
	.size	f_mandel_Os, .-f_mandel_Os
	.globl	f_struct_Os
	.type	f_struct_Os, @function
f_struct_Os:
	subq	$72, %rsp
	movq	%rdi, %r8
	movq	%rdx, %rdi
	call	d
	movq	%rcx, %rdi
	movaps	%xmm0, %xmm6
	call	d
	movq	%r8, %rdi
	movaps	%xmm6, %xmm2
	movaps	%xmm0, %xmm3
	call	d
	movq	%rsi, %rdi
	movaps	%xmm0, %xmm4
	call	d
	movq	%r8, %rdi
	movaps	%xmm0, %xmm1
	movaps	%xmm4, %xmm0
	call	turn
	movaps	%xmm0, %xmm2
	movaps	%xmm1, %xmm3
	call	turn
	movaps	%xmm0, %xmm7
	movaps	%xmm1, %xmm5
	call	f
	movq	%rsi, %rdi
	movl	%esi, 36(%rsp)
	movb	%cl, 48(%rsp)
	movss	%xmm0, 32(%rsp)
	movsd	%xmm6, 40(%rsp)
	call	f
	movq	%rdx, %rdi
	movss	%xmm0, 52(%rsp)
	call	f
	movl	$0x3f800000, 60(%rsp)
	movq	%rsp, %rdi
	subq	$32, %rsp
	movss	%xmm0, 88(%rsp)
	movups	64(%rsp), %xmm4
	movups	80(%rsp), %xmm6
	movups	%xmm4, (%rsp)
	movups	%xmm6, 16(%rsp)
	call	change.constprop.0
	movq	%rdi, %rsp
	movaps	%xmm7, %xmm0
	call	bits
	movss	(%rsp), %xmm0
	movq	%rax, %rsi
	call	fbits
	movaps	%xmm5, %xmm0
	movq	%rax, %rdx
	call	bits
	imull	$7, 4(%rsp), %ecx
	leaq	(%rdx,%rdx,4), %rdx
	movss	20(%rsp), %xmm0
	leaq	(%rax,%rax,2), %rax
	movslq	%ecx, %rcx
	addq	%rsi, %rcx
	addq	%rdx, %rcx
	addq	%rax, %rcx
	call	fbits
	movsd	8(%rsp), %xmm0
	movq	%rax, %rdx
	call	bits
	imulq	$13, %rdx, %rdx
	movss	24(%rsp), %xmm0
	imulq	$11, %rax, %rax
	addq	%rcx, %rdx
	addq	%rax, %rdx
	call	fbits
	addq	$72, %rsp
	imulq	$17, %rax, %rax
	addq	%rdx, %rax
	ret
	.size	f_struct_Os, .-f_struct_Os
	.globl	f_matrix_Os
	.type	f_matrix_Os, @function
f_matrix_Os:
	pushq	%r14
	movq	%rcx, %rax
	pushq	%r12
	pushq	%rbp
	movq	%rsi, %rbp
	xorl	%esi, %esi
	pushq	%rbx
	movq	%rdi, %rbx
	subq	$384, %rsp
	movsd	.LC2(%rip), %xmm1
	movsd	.LC4(%rip), %xmm2
	movq	%rsp, %r8
	leaq	128(%rsp), %r9
.L139:
	movq	%rsi, %r10
	leal	0(,%rsi,4), %r11d
	leal	16(%rsi), %r12d
	movl	%esi, %edi
	salq	$5, %r10
.L140:
	movl	%r11d, %ecx
	movq	%rbx, %r14
	incl	%r11d
	addq	$8, %r10
	shrq	%cl, %r14
	movl	%edi, %ecx
	addl	$4, %edi
	cvtsi2sdl	%r14d, %xmm0
	movq	%rbp, %r14
	shrq	%cl, %r14
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%r10,%r8)
	cvtsi2sdl	%r14d, %xmm0
	divsd	%xmm2, %xmm0
	movsd	%xmm0, -8(%r10,%r9)
	cmpl	%r12d, %edi
	jne	.L140
	incq	%rsi
	cmpq	$4, %rsi
	jne	.L139
	movq	%rdx, %rsi
	movq	%rax, %rcx
	movq	%rdx, %rdi
	shrq	$2, %rdx
	call	d
	andl	$3, %esi
	andl	$3, %ecx
	movq	%rax, %rdi
	leaq	(%rcx,%rsi,4), %rcx
	andl	$3, %edx
	andl	$12, %eax
	addq	%rdx, %rax
	movsd	%xmm0, (%rsp,%rcx,8)
	call	d
	movsd	%xmm0, 128(%rsp,%rax,8)
	xorl	%eax, %eax
.L142:
	xorl	%ecx, %ecx
	leaq	(%r8,%rax), %rdi
.L146:
	leaq	(%r9,%rcx), %rsi
	xorl	%edx, %edx
	xorps	%xmm0, %xmm0
.L143:
	movsd	(%rdi,%rdx,8), %xmm1
	mulsd	(%rsi), %xmm1
	incq	%rdx
	addq	$32, %rsi
	addsd	%xmm1, %xmm0
	cmpq	$4, %rdx
	jne	.L143
	leaq	256(%rsp), %rdx
	leaq	(%rdx,%rax), %rsi
	movsd	%xmm0, (%rsi,%rcx)
	addq	$8, %rcx
	cmpq	$32, %rcx
	jne	.L146
	addq	$32, %rax
	cmpq	$128, %rax
	jne	.L142
	leaq	288(%rsp), %r9
	movq	%rdx, %r8
	xorps	%xmm1, %xmm1
	xorl	%ecx, %ecx
.L145:
	movq	%rdx, %rdi
	xorl	%esi, %esi
.L147:
	movsd	(%r8,%rsi,8), %xmm0
	imulq	$31, %rcx, %rcx
	incq	%rsi
	addq	$32, %rdi
	call	bits
	cvtsd2ss	-32(%rdi), %xmm0
	addss	%xmm0, %xmm1
	addq	%rax, %rcx
	cmpq	$4, %rsi
	jne	.L147
	addq	$8, %rdx
	addq	$32, %r8
	cmpq	%rdx, %r9
	jne	.L145
	movaps	%xmm1, %xmm0
	call	fbits
	addq	$384, %rsp
	popq	%rbx
	xorq	%rcx, %rax
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.size	f_matrix_Os, .-f_matrix_Os
	.globl	f_many_Os
	.type	f_many_Os, @function
f_many_Os:
	pushq	%rbx
	movq	%rdi, %r11
	movq	%rsi, %r10
	movq	%rcx, %r9
	movl	$9, %r8d
	call	d
	movq	%rsi, %rdi
	movaps	%xmm0, %xmm9
	call	d
	movq	%rdx, %rdi
	movaps	%xmm9, %xmm4
	movaps	%xmm0, %xmm6
	call	d
	movq	%rcx, %rdi
	movaps	%xmm0, %xmm7
	call	f
	movq	%rdx, %rdi
	movaps	%xmm7, %xmm3
	movaps	%xmm0, %xmm1
	call	f
	movq	%rsi, %rdi
	movq	%rcx, %rsi
	movaps	%xmm0, %xmm5
	orq	$1, %rsi
	call	f
	pushq	%rax
	movl	%ecx, %edi
	pushq	%rax
	movaps	%xmm0, %xmm2
	movaps	%xmm9, %xmm0
	movss	%xmm1, (%rsp)
	movaps	%xmm6, %xmm1
	movsd	%xmm9, 8(%rsp)
	call	many.constprop.0
	popq	%rdx
	popq	%rcx
	movl	%r10d, %edx
	call	bits
	subq	$24, %rsp
	movaps	%xmm7, %xmm2
	movaps	%xmm6, %xmm1
	movsd	%xmm9, 8(%rsp)
	movq	%rax, %rbx
	movb	$8, %al
	movabsq	$4598175219545276416, %rsi
	movsd	%xmm6, (%rsp)
	movl	$7, %ecx
	movl	$16, %edi
	movsd	.LC29(%rip), %xmm4
	pushq	%rsi
	movaps	%xmm9, %xmm5
	movl	%r11d, %esi
	movaps	%xmm9, %xmm0
	movsd	.LC0(%rip), %xmm3
	call	sum
	addq	$32, %rsp
	movaps	%xmm7, %xmm1
	movl	$2, %edi
	call	bits
	movaps	%xmm6, %xmm0
	addq	%rax, %rbx
	movb	$2, %al
	call	sum
	call	bits
	addq	%rbx, %rax
	popq	%rbx
	ret
	.size	f_many_Os, .-f_many_Os
	.globl	f_table_Os
	.type	f_table_Os, @function
f_table_Os:
	pushq	%r12
	leaq	table(%rip), %r12
	pushq	%rbp
	movl	$8, %ebp
	pushq	%rbx
	movq	%rsi, %rbx
	call	d
.L157:
	movq	%rbx, %rax
	andl	$3, %eax
	call	*(%r12,%rax,8)
	movq	%rbx, %rax
	leaq	steps.0(%rip), %rdx
	movsd	.LC2(%rip), %xmm1
	mulsd	counter(%rip), %xmm1
	shrq	$2, %rax
	andl	$3, %eax
	addsd	(%rdx,%rax,8), %xmm0
	movq	%rbx, %rax
	shrq	$4, %rbx
	andl	$7, %eax
	cvtsi2sdq	%rax, %xmm2
	addsd	%xmm2, %xmm1
	movsd	%xmm1, counter(%rip)
	decl	%ebp
	jne	.L157
	call	bits
	movaps	%xmm1, %xmm0
	movq	%rax, %rdx
	call	bits
	popq	%rbx
	popq	%rbp
	addq	%rdx, %rax
	popq	%r12
	ret
	.size	f_table_Os, .-f_table_Os
	.globl	f_exponent_Os
	.type	f_exponent_Os, @function
f_exponent_Os:
	call	d
	xorl	%edx, %edx
	movl	$2046, %edi
	call	bits
	shrq	$52, %rax
	movq	%rax, %rcx
	movq	%rsi, %rax
	divq	%rdi
	andl	$2047, %ecx
	subl	$1023, %ecx
	incq	%rdx
	salq	$52, %rdx
	movq	%rdx, %xmm1
	mulsd	%xmm1, %xmm0
	call	bits
	cvtsi2sdl	%ecx, %xmm0
	movslq	%ecx, %rcx
	mulsd	.LC35(%rip), %xmm0
	movq	%rax, %rdx
	addq	%rdx, %rcx
	cvttsd2sil	%xmm0, %eax
	cltq
	addq	%rcx, %rax
	ret
	.size	f_exponent_Os, .-f_exponent_Os
	.globl	f_constants_Os
	.type	f_constants_Os, @function
f_constants_Os:
	call	d
	movsd	.LC36(%rip), %xmm1
	movq	%rsi, %rdi
	mulsd	%xmm0, %xmm1
	call	f
	mulss	.LC37(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	jmp	bits
	.size	f_constants_Os, .-f_constants_Os
	.globl	f_direct_Os
	.type	f_direct_Os, @function
f_direct_Os:
	cvtss2sd	%xmm1, %xmm1
	mulsd	%xmm0, %xmm1
	cvtsi2sdq	%rdi, %xmm0
	cvtss2sd	%xmm3, %xmm3
	divsd	%xmm0, %xmm2
	subsd	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
	addsd	%xmm3, %xmm0
	ret
	.size	f_direct_Os, .-f_direct_Os
	.section	.rodata
	.align 32
	.type	steps.0, @object
	.size	steps.0, 32
steps.0:
	.long	-1717986918
	.long	1069128089
	.long	0
	.long	-1073479680
	.long	-1955535317
	.long	4712
	.long	1136857991
	.long	1771002533
	.section	.data.rel.ro,"aw"
	.align 32
	.type	table, @object
	.size	table, 32
table:
	.quad	twice
	.quad	inverse
	.quad	less
	.quad	fabs
	.data
	.align 8
	.type	counter, @object
	.size	counter, 8
counter:
	.long	0
	.long	1071644672
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	1071644672
	.align 8
.LC3:
	.long	0
	.long	1073217536
	.align 8
.LC4:
	.long	0
	.long	1074266112
	.align 8
.LC5:
	.long	-1717986918
	.long	1069128089
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC6:
	.long	1077936128
	.align 4
.LC7:
	.long	1036831949
	.align 4
.LC8:
	.long	1069547520
	.align 4
.LC9:
	.long	1088421888
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC10:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC11:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 16
.LC12:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.align 16
.LC13:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC14:
	.long	2097152
	.long	-1042284544
	.align 8
.LC15:
	.long	0
	.long	1105199104
	.align 8
.LC16:
	.long	0
	.long	-1008730112
	.align 8
.LC17:
	.long	0
	.long	1138753536
	.align 8
.LC18:
	.long	0
	.long	-1074790400
	.align 8
.LC19:
	.long	0
	.long	1139802112
	.align 8
.LC20:
	.long	0
	.long	1106247680
	.section	.rodata.cst4
	.align 4
.LC21:
	.long	-822083584
	.align 4
.LC22:
	.long	1325400064
	.align 4
.LC23:
	.long	-1082130432
	.align 4
.LC24:
	.long	1602224128
	.align 4
.LC25:
	.long	1593835520
	.section	.rodata.cst8
	.align 8
.LC26:
	.long	-2013235812
	.long	2117592124
	.align 8
.LC27:
	.long	-1629006314
	.long	1020396463
	.align 8
.LC28:
	.long	0
	.long	1083129856
	.align 8
.LC29:
	.long	0
	.long	1073741824
	.align 8
.LC30:
	.long	858993459
	.long	1072902963
	.align 8
.LC31:
	.long	0
	.long	1074790400
	.align 8
.LC35:
	.long	1352628735
	.long	1070810131
	.align 8
.LC36:
	.long	0
	.long	1075838976
	.set	.LC37,.LC36+4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

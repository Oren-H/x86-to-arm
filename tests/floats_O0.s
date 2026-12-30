	.file	"floats_c.c"
	.text
	.type	d, @function
d:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, -8(%rbp)
	movsd	-8(%rbp), %xmm0
	popq	%rbp
	ret
	.size	d, .-d
	.type	bits, @function
bits:
	pushq	%rbp
	movq	%rsp, %rbp
	movsd	%xmm0, -24(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	ret
	.size	bits, .-bits
	.type	f, @function
f:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	-24(%rbp), %rax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, -8(%rbp)
	movss	-8(%rbp), %xmm0
	popq	%rbp
	ret
	.size	f, .-f
	.type	fbits, @function
fbits:
	pushq	%rbp
	movq	%rsp, %rbp
	movss	%xmm0, -20(%rbp)
	movl	-20(%rbp), %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %eax
	popq	%rbp
	ret
	.size	fbits, .-fbits
	.globl	f_poly_O0
	.type	f_poly_O0, @function
f_poly_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -8(%rbp)
	movsd	-8(%rbp), %xmm1
	movsd	.LC0(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movsd	%xmm1, -48(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movapd	%xmm0, %xmm1
	movsd	-48(%rbp), %xmm0
	subsd	%xmm1, %xmm0
	movapd	%xmm0, %xmm1
	mulsd	-8(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	addsd	%xmm0, %xmm1
	movsd	%xmm1, -48(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movsd	-8(%rbp), %xmm1
	subsd	%xmm0, %xmm1
	movsd	-48(%rbp), %xmm2
	divsd	%xmm1, %xmm2
	movq	%xmm2, %rax
	movq	%rax, %xmm0
	call	bits
	leave
	ret
	.size	f_poly_O0, .-f_poly_O0
	.globl	f_polyf_O0
	.type	f_polyf_O0, @function
f_polyf_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movl	%eax, -4(%rbp)
	movss	-4(%rbp), %xmm1
	movss	.LC2(%rip), %xmm0
	mulss	%xmm0, %xmm1
	movss	%xmm1, -44(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movaps	%xmm0, %xmm1
	movss	-44(%rbp), %xmm0
	subss	%xmm1, %xmm0
	movaps	%xmm0, %xmm1
	mulss	-4(%rbp), %xmm1
	movss	.LC3(%rip), %xmm0
	addss	%xmm0, %xmm1
	movss	%xmm1, -44(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movss	-4(%rbp), %xmm1
	subss	%xmm0, %xmm1
	movss	-44(%rbp), %xmm2
	divss	%xmm1, %xmm2
	movd	%xmm2, %eax
	movd	%eax, %xmm0
	call	fbits
	leave
	ret
	.size	f_polyf_O0, .-f_polyf_O0
	.globl	f_mixed_O0
	.type	f_mixed_O0, @function
f_mixed_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r12
	pushq	%rbx
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	f
	pxor	%xmm4, %xmm4
	cvtss2sd	%xmm0, %xmm4
	movsd	%xmm4, -48(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	d
	mulsd	-48(%rbp), %xmm0
	movsd	%xmm0, -48(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	d
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movapd	%xmm0, %xmm3
	addsd	-48(%rbp), %xmm3
	movq	%xmm3, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %r12
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rbx
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	f
	cvtss2sd	%xmm0, %xmm0
	movq	%rbx, %xmm1
	subsd	%xmm0, %xmm1
	pxor	%xmm5, %xmm5
	cvtsd2ss	%xmm1, %xmm5
	movd	%xmm5, %eax
	movd	%eax, %xmm0
	call	fbits
	xorq	%r12, %rax
	addq	$32, %rsp
	popq	%rbx
	popq	%r12
	popq	%rbp
	ret
	.size	f_mixed_O0, .-f_mixed_O0
	.globl	f_compare_O0
	.type	f_compare_O0, @function
f_compare_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -8(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -16(%rbp)
	movsd	-16(%rbp), %xmm0
	comisd	-8(%rbp), %xmm0
	seta	%al
	movzbl	%al, %eax
	movsd	-16(%rbp), %xmm0
	comisd	-8(%rbp), %xmm0
	jb	.L51
	movl	$2, %edx
	jmp	.L18
.L51:
	movl	$0, %edx
.L18:
	orl	%edx, %eax
	movsd	-8(%rbp), %xmm0
	ucomisd	-16(%rbp), %xmm0
	jp	.L19
	movsd	-8(%rbp), %xmm0
	ucomisd	-16(%rbp), %xmm0
	jne	.L19
	movl	$4, %edx
	jmp	.L21
.L19:
	movl	$0, %edx
.L21:
	orl	%edx, %eax
	movsd	-8(%rbp), %xmm0
	ucomisd	-16(%rbp), %xmm0
	jp	.L45
	movsd	-8(%rbp), %xmm0
	ucomisd	-16(%rbp), %xmm0
	je	.L22
.L45:
	movl	$8, %edx
	jmp	.L24
.L22:
	movl	$0, %edx
.L24:
	orl	%edx, %eax
	movsd	-8(%rbp), %xmm0
	comisd	-16(%rbp), %xmm0
	jbe	.L52
	movl	$16, %edx
	jmp	.L27
.L52:
	movl	$0, %edx
.L27:
	orl	%edx, %eax
	movsd	-8(%rbp), %xmm0
	comisd	-16(%rbp), %xmm0
	jb	.L53
	movl	$32, %edx
	jmp	.L30
.L53:
	movl	$0, %edx
.L30:
	orl	%eax, %edx
	movsd	-16(%rbp), %xmm0
	comisd	-8(%rbp), %xmm0
	seta	%al
	xorl	$1, %eax
	movzbl	%al, %eax
	sall	$6, %eax
	orl	%eax, %edx
	movsd	-8(%rbp), %xmm0
	comisd	-16(%rbp), %xmm0
	setnb	%al
	xorl	$1, %eax
	movzbl	%al, %eax
	sall	$7, %eax
	orl	%edx, %eax
	cltq
	pxor	%xmm0, %xmm0
	ucomisd	-8(%rbp), %xmm0
	jp	.L31
	pxor	%xmm0, %xmm0
	ucomisd	-8(%rbp), %xmm0
	jne	.L31
	movl	$256, %edx
	jmp	.L33
.L31:
	movl	$0, %edx
.L33:
	orq	%rdx, %rax
	pxor	%xmm0, %xmm0
	comisd	-8(%rbp), %xmm0
	jbe	.L54
	movl	$512, %edx
	jmp	.L36
.L54:
	movl	$0, %edx
.L36:
	orq	%rdx, %rax
	movsd	-8(%rbp), %xmm0
	ucomisd	-16(%rbp), %xmm0
	jnp	.L37
	movl	$1024, %edx
	jmp	.L38
.L37:
	movl	$0, %edx
.L38:
	orq	%rax, %rdx
	movsd	-8(%rbp), %xmm0
	ucomisd	-16(%rbp), %xmm0
	sete	%al
	xorl	$1, %eax
	movzbl	%al, %eax
	cltq
	salq	$11, %rax
	orq	%rdx, %rax
	movsd	-8(%rbp), %xmm0
	ucomisd	-8(%rbp), %xmm0
	jnp	.L55
	movl	$4096, %edx
	jmp	.L41
.L55:
	movl	$0, %edx
.L41:
	orq	%rdx, %rax
	leave
	ret
	.size	f_compare_O0, .-f_compare_O0
	.globl	f_comparef_O0
	.type	f_comparef_O0, @function
f_comparef_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movl	%eax, -8(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movl	%eax, -12(%rbp)
	movl	$0, -4(%rbp)
	movss	-12(%rbp), %xmm0
	comiss	-8(%rbp), %xmm0
	jbe	.L57
	addl	$1, -4(%rbp)
.L57:
	movss	-8(%rbp), %xmm0
	ucomiss	-12(%rbp), %xmm0
	jp	.L59
	movss	-8(%rbp), %xmm0
	ucomiss	-12(%rbp), %xmm0
	jne	.L59
	addl	$2, -4(%rbp)
.L59:
	movss	-8(%rbp), %xmm0
	comiss	-12(%rbp), %xmm0
	jb	.L61
	addl	$4, -4(%rbp)
.L61:
	movss	-8(%rbp), %xmm0
	ucomiss	.LC5(%rip), %xmm0
	jp	.L74
	movss	-8(%rbp), %xmm0
	ucomiss	.LC5(%rip), %xmm0
	je	.L63
.L74:
	addl	$8, -4(%rbp)
.L63:
	movss	-8(%rbp), %xmm0
	comiss	-12(%rbp), %xmm0
	seta	%al
	xorl	$1, %eax
	testb	%al, %al
	je	.L65
	addl	$16, -4(%rbp)
.L65:
	movss	-8(%rbp), %xmm0
	ucomiss	-12(%rbp), %xmm0
	jp	.L75
	movss	-8(%rbp), %xmm0
	ucomiss	-12(%rbp), %xmm0
	je	.L66
.L75:
	movss	-8(%rbp), %xmm0
	comiss	.LC6(%rip), %xmm0
	jbe	.L68
.L66:
	addl	$32, -4(%rbp)
.L68:
	movl	-4(%rbp), %eax
	cltq
	leave
	ret
	.size	f_comparef_O0, .-f_comparef_O0
	.globl	f_choose_O0
	.type	f_choose_O0, @function
f_choose_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$56, %rsp
	movq	%rdi, -48(%rbp)
	movq	%rsi, -56(%rbp)
	movq	%rdx, -64(%rbp)
	movq	-48(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -16(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -24(%rbp)
	movq	-64(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -32(%rbp)
	movsd	-24(%rbp), %xmm0
	comisd	-16(%rbp), %xmm0
	jbe	.L94
	movsd	-16(%rbp), %xmm1
	jmp	.L79
.L94:
	movsd	-24(%rbp), %xmm1
.L79:
	movsd	-16(%rbp), %xmm0
	comisd	-32(%rbp), %xmm0
	jbe	.L95
	movsd	-16(%rbp), %xmm0
	jmp	.L82
.L95:
	movsd	-32(%rbp), %xmm0
.L82:
	addsd	%xmm0, %xmm1
	movq	%xmm1, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movsd	-16(%rbp), %xmm0
	ucomisd	-24(%rbp), %xmm0
	jp	.L83
	movsd	-16(%rbp), %xmm0
	ucomisd	-24(%rbp), %xmm0
	jne	.L83
	movq	-32(%rbp), %rax
	jmp	.L85
.L83:
	movq	-16(%rbp), %rax
.L85:
	movq	%rax, %xmm0
	call	bits
	xorq	%rax, %rbx
	movsd	-16(%rbp), %xmm0
	pxor	%xmm1, %xmm1
	comisd	%xmm1, %xmm0
	jb	.L96
	movq	-16(%rbp), %rax
	jmp	.L88
.L96:
	movsd	-16(%rbp), %xmm0
	movq	.LC7(%rip), %xmm1
	xorpd	%xmm1, %xmm0
	movq	%xmm0, %rax
.L88:
	movq	%rax, %xmm0
	call	bits
	xorq	%rbx, %rax
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	f_choose_O0, .-f_choose_O0
	.globl	f_sign_O0
	.type	f_sign_O0, @function
f_sign_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r12
	pushq	%rbx
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	.LC8(%rip), %xmm0
	movq	%rax, %xmm2
	andpd	%xmm0, %xmm2
	movsd	%xmm2, -40(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	d
	addsd	-40(%rbp), %xmm0
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %r12
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%r12, %xmm1
	movq	%rax, %xmm0
	call	copysign@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	addq	%rax, %rbx
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movss	.LC9(%rip), %xmm0
	movd	%eax, %xmm3
	andps	%xmm0, %xmm3
	movaps	%xmm3, %xmm0
	movss	.LC10(%rip), %xmm1
	xorps	%xmm1, %xmm0
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	addq	%rax, %rbx
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, %xmm4
	movmskpd	%xmm4, %eax
	andl	$1, %eax
	testl	%eax, %eax
	setne	%al
	movzbl	%al, %eax
	addq	%rbx, %rax
	addq	$32, %rsp
	popq	%rbx
	popq	%r12
	popq	%rbp
	ret
	.size	f_sign_O0, .-f_sign_O0
	.globl	f_root_O0
	.type	f_root_O0, @function
f_root_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$24, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	.LC8(%rip), %xmm0
	movq	%rax, %xmm1
	andpd	%xmm0, %xmm1
	movq	%xmm1, %rax
	movq	%rax, %xmm0
	call	sqrt@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movss	.LC9(%rip), %xmm0
	movd	%eax, %xmm2
	andps	%xmm0, %xmm2
	movd	%xmm2, %eax
	movd	%eax, %xmm0
	call	sqrtf@PLT
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	addq	%rbx, %rax
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	f_root_O0, .-f_root_O0
	.globl	f_from_O0
	.type	f_from_O0, @function
f_from_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r12
	pushq	%rbx
	subq	$16, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	movq	%xmm1, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	js	.L102
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
	movq	%xmm2, %rax
	jmp	.L103
.L102:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rdx, %xmm0
	addsd	%xmm0, %xmm0
	movq	%xmm0, %rax
.L103:
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	leaq	(%rax,%rdx), %r12
	movq	-24(%rbp), %rax
	pxor	%xmm3, %xmm3
	cvtsi2sdq	%rax, %xmm3
	movq	%xmm3, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%r12, %rax
	addq	%rax, %rbx
	movq	-32(%rbp), %rax
	pxor	%xmm4, %xmm4
	cvtsi2ssl	%eax, %xmm4
	movd	%xmm4, %eax
	movd	%eax, %xmm0
	call	fbits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	leaq	(%rax,%rdx), %r12
	movq	-24(%rbp), %rax
	movl	%eax, %eax
	testq	%rax, %rax
	js	.L104
	pxor	%xmm5, %xmm5
	cvtsi2sdq	%rax, %xmm5
	movq	%xmm5, %rax
	jmp	.L105
.L104:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rdx, %xmm0
	addsd	%xmm0, %xmm0
	movq	%xmm0, %rax
.L105:
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	addq	%r12, %rax
	addq	%rax, %rbx
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	js	.L106
	pxor	%xmm6, %xmm6
	cvtsi2ssq	%rax, %xmm6
	movd	%xmm6, %eax
	jmp	.L107
.L106:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rdx, %xmm0
	addss	%xmm0, %xmm0
	movd	%xmm0, %eax
.L107:
	movd	%eax, %xmm0
	call	fbits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$4, %rax
	leaq	(%rax,%rdx), %r12
	movq	-32(%rbp), %rax
	pxor	%xmm7, %xmm7
	cvtsi2ssq	%rax, %xmm7
	movd	%xmm7, %eax
	movd	%eax, %xmm0
	call	fbits
	movq	%rax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%r12, %rax
	addq	%rax, %rbx
	movq	-24(%rbp), %rax
	cwtl
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	movq	%xmm1, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	movq	%rax, %r12
	movq	-32(%rbp), %rax
	movl	%eax, %eax
	testq	%rax, %rax
	js	.L108
	pxor	%xmm2, %xmm2
	cvtsi2ssq	%rax, %xmm2
	movd	%xmm2, %eax
	jmp	.L109
.L108:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rdx, %xmm0
	addss	%xmm0, %xmm0
	movd	%xmm0, %eax
.L109:
	movd	%eax, %xmm0
	call	fbits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%r12, %rax
	addq	%rax, %rbx
	movq	-32(%rbp), %rax
	movzbl	%al, %eax
	pxor	%xmm3, %xmm3
	cvtsi2sdl	%eax, %xmm3
	movq	%xmm3, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rbx, %rax
	addq	$16, %rsp
	popq	%rbx
	popq	%r12
	popq	%rbp
	ret
	.size	f_from_O0, .-f_from_O0
	.globl	f_to_O0
	.type	f_to_O0, @function
f_to_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$40, %rsp
	movq	%rdi, -40(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -16(%rbp)
	movq	$0, -8(%rbp)
	movsd	-16(%rbp), %xmm0
	comisd	.LC11(%rip), %xmm0
	jbe	.L112
	movsd	.LC12(%rip), %xmm0
	comisd	-16(%rbp), %xmm0
	jbe	.L112
	movsd	-16(%rbp), %xmm0
	cvttsd2sil	%xmm0, %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rax, %rdx
	movsd	-16(%rbp), %xmm0
	cvttsd2sil	%xmm0, %eax
	movswq	%ax, %rax
	addq	%rdx, %rax
	addq	%rax, -8(%rbp)
.L112:
	movsd	-16(%rbp), %xmm0
	comisd	.LC13(%rip), %xmm0
	jb	.L115
	movsd	.LC14(%rip), %xmm0
	comisd	-16(%rbp), %xmm0
	jbe	.L115
	movsd	-16(%rbp), %xmm0
	cvttsd2siq	%xmm0, %rax
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, -8(%rbp)
.L115:
	movsd	-16(%rbp), %xmm0
	movsd	.LC15(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jbe	.L118
	movsd	.LC16(%rip), %xmm0
	comisd	-16(%rbp), %xmm0
	jbe	.L118
	movsd	-16(%rbp), %xmm0
	comisd	.LC14(%rip), %xmm0
	jnb	.L121
	movsd	-16(%rbp), %xmm0
	cvttsd2siq	%xmm0, %rax
	jmp	.L122
.L121:
	movsd	-16(%rbp), %xmm0
	movsd	.LC14(%rip), %xmm1
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movabsq	$-9223372036854775808, %rdx
	xorq	%rdx, %rax
.L122:
	movq	%rax, %rdx
	salq	$3, %rdx
	subq	%rax, %rdx
	addq	%rdx, -8(%rbp)
.L118:
	movsd	-16(%rbp), %xmm0
	movsd	.LC15(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jbe	.L123
	movsd	.LC17(%rip), %xmm0
	comisd	-16(%rbp), %xmm0
	jbe	.L123
	movsd	-16(%rbp), %xmm0
	cvttsd2siq	%xmm0, %rax
	movl	%eax, %edx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%rax, -8(%rbp)
.L123:
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movl	%eax, -20(%rbp)
	movss	-20(%rbp), %xmm0
	comiss	.LC18(%rip), %xmm0
	jb	.L126
	movss	.LC19(%rip), %xmm0
	comiss	-20(%rbp), %xmm0
	jbe	.L126
	movss	-20(%rbp), %xmm0
	cvttss2sil	%xmm0, %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, -8(%rbp)
.L126:
	movss	-20(%rbp), %xmm0
	movss	.LC20(%rip), %xmm1
	comiss	%xmm1, %xmm0
	jbe	.L129
	movss	.LC21(%rip), %xmm0
	comiss	-20(%rbp), %xmm0
	jbe	.L129
	movss	-20(%rbp), %xmm0
	comiss	.LC22(%rip), %xmm0
	jnb	.L132
	movss	-20(%rbp), %xmm0
	cvttss2siq	%xmm0, %rax
	jmp	.L133
.L132:
	movss	-20(%rbp), %xmm0
	movss	.LC22(%rip), %xmm1
	subss	%xmm1, %xmm0
	cvttss2siq	%xmm0, %rax
	movabsq	$-9223372036854775808, %rdx
	xorq	%rdx, %rax
.L133:
	movq	%rax, %rdx
	salq	$4, %rdx
	addq	%rdx, %rax
	addq	%rax, -8(%rbp)
.L129:
	movq	-8(%rbp), %rax
	leave
	ret
	.size	f_to_O0, .-f_to_O0
	.globl	f_newton_O0
	.type	f_newton_O0, @function
f_newton_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$40, %rsp
	movq	%rdi, -40(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	.LC8(%rip), %xmm0
	movq	%rax, %xmm3
	andpd	%xmm0, %xmm3
	movapd	%xmm3, %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	-24(%rbp), %xmm0
	movsd	.LC23(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jbe	.L159
	movsd	-24(%rbp), %xmm0
	jmp	.L150
.L159:
	movsd	.LC23(%rip), %xmm0
.L150:
	movsd	%xmm0, -8(%rbp)
	movl	$0, -12(%rbp)
	movsd	.LC24(%rip), %xmm0
	comisd	-24(%rbp), %xmm0
	seta	%al
	xorl	$1, %eax
	testb	%al, %al
	je	.L153
	movl	$7, %eax
	jmp	.L152
.L156:
	movsd	-24(%rbp), %xmm0
	divsd	-8(%rbp), %xmm0
	movapd	%xmm0, %xmm1
	addsd	-8(%rbp), %xmm1
	movsd	.LC25(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, -32(%rbp)
	movsd	-32(%rbp), %xmm0
	ucomisd	-8(%rbp), %xmm0
	jp	.L158
	movsd	-32(%rbp), %xmm0
	ucomisd	-8(%rbp), %xmm0
	je	.L154
.L158:
	movsd	-32(%rbp), %xmm0
	subsd	-8(%rbp), %xmm0
	movq	.LC8(%rip), %xmm1
	andpd	%xmm0, %xmm1
	movsd	-8(%rbp), %xmm2
	movsd	.LC26(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	comisd	%xmm1, %xmm0
	ja	.L154
	movsd	-32(%rbp), %xmm0
	movsd	%xmm0, -8(%rbp)
	addl	$1, -12(%rbp)
.L153:
	cmpl	$699, -12(%rbp)
	jle	.L156
.L154:
	movq	-8(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movl	-12(%rbp), %edx
	movslq	%edx, %rdx
	addq	%rdx, %rax
.L152:
	leave
	ret
	.size	f_newton_O0, .-f_newton_O0
	.globl	f_mandel_O0
	.type	f_mandel_O0, @function
f_mandel_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$64, %rsp
	movq	%rdi, -64(%rbp)
	movq	%rsi, -72(%rbp)
	movq	-64(%rbp), %rcx
	movabsq	$-5853766786057164379, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$11, %rax
	imulq	$3000, %rax, %rdx
	movq	%rcx, %rax
	subq	%rdx, %rax
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	movsd	.LC27(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	.LC28(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movsd	%xmm0, -40(%rbp)
	movq	-72(%rbp), %rcx
	movabsq	$7870610804782742023, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$10, %rax
	imulq	$2400, %rax, %rdx
	movq	%rcx, %rax
	subq	%rdx, %rax
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	movsd	.LC27(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	.LC29(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movsd	%xmm0, -48(%rbp)
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -16(%rbp)
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -24(%rbp)
	movl	$0, -28(%rbp)
	jmp	.L161
.L163:
	movsd	-16(%rbp), %xmm0
	movapd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm1
	movsd	-24(%rbp), %xmm0
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm2
	subsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
	movsd	-40(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -56(%rbp)
	movsd	-16(%rbp), %xmm0
	addsd	%xmm0, %xmm0
	mulsd	-24(%rbp), %xmm0
	movsd	-48(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	-56(%rbp), %xmm0
	movsd	%xmm0, -16(%rbp)
	addl	$1, -28(%rbp)
.L161:
	cmpl	$199, -28(%rbp)
	jg	.L162
	movsd	-16(%rbp), %xmm0
	movapd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm1
	movsd	-24(%rbp), %xmm0
	mulsd	%xmm0, %xmm0
	addsd	%xmm0, %xmm1
	movsd	.LC30(%rip), %xmm0
	comisd	%xmm1, %xmm0
	jnb	.L163
.L162:
	movq	-16(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	-24(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	xorq	%rax, %rbx
	movq	%rbx, %rdx
	movl	-28(%rbp), %eax
	cltq
	xorq	%rdx, %rax
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	f_mandel_O0, .-f_mandel_O0
	.type	turn, @function
turn:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	movl	$0, %ecx
	movl	$0, %ebx
	movq	%xmm0, %rcx
	movq	%xmm1, %rbx
	movq	%rcx, -32(%rbp)
	movq	%rbx, -24(%rbp)
	movapd	%xmm2, %xmm1
	movapd	%xmm3, %xmm0
	movl	$0, %ecx
	movl	$0, %ebx
	movq	%xmm1, %rcx
	movq	%xmm0, %rbx
	movq	%rcx, -48(%rbp)
	movq	%rbx, -40(%rbp)
	movsd	-32(%rbp), %xmm1
	movsd	-48(%rbp), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	-24(%rbp), %xmm2
	movsd	-40(%rbp), %xmm1
	mulsd	%xmm2, %xmm1
	movapd	%xmm0, %xmm3
	subsd	%xmm1, %xmm3
	movsd	-32(%rbp), %xmm1
	movsd	-40(%rbp), %xmm0
	mulsd	%xmm0, %xmm1
	movsd	-24(%rbp), %xmm2
	movsd	-48(%rbp), %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movq	%xmm3, %rax
	movq	%xmm0, %rdx
	movq	%rax, -64(%rbp)
	movq	%rdx, -56(%rbp)
	movdqa	-64(%rbp), %xmm0
	movq	%rdx, %xmm1
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	turn, .-turn
	.type	change, @function
change:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movss	16(%rbp), %xmm1
	movl	20(%rbp), %eax
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%eax, %xmm0
	addss	%xmm1, %xmm0
	movss	%xmm0, 16(%rbp)
	movsd	24(%rbp), %xmm1
	movss	16(%rbp), %xmm0
	cvtss2sd	%xmm0, %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, 24(%rbp)
	movsd	24(%rbp), %xmm0
	movzbl	32(%rbp), %eax
	movsbl	%al, %eax
	andl	$1, %eax
	cvtsd2ss	%xmm0, %xmm0
	cltq
	addq	$4, %rax
	movss	%xmm0, 20(%rbp,%rax,4)
	movss	36(%rbp), %xmm1
	movss	40(%rbp), %xmm0
	comiss	%xmm1, %xmm0
	seta	%al
	movzbl	%al, %eax
	movl	%eax, 20(%rbp)
	movq	-8(%rbp), %rcx
	movq	16(%rbp), %rax
	movq	24(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	32(%rbp), %rax
	movq	40(%rbp), %rdx
	movq	%rax, 16(%rcx)
	movq	%rdx, 24(%rcx)
	movq	-8(%rbp), %rax
	popq	%rbp
	ret
	.size	change, .-change
	.globl	f_struct_O0
	.type	f_struct_O0, @function
f_struct_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$136, %rsp
	movq	%rdi, -136(%rbp)
	movq	%rsi, -144(%rbp)
	movq	%rdx, -152(%rbp)
	movq	%rcx, -160(%rbp)
	movq	-152(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %r12
	movq	-160(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %r13
	movq	-136(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %r14
	movq	-144(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %r15
	movq	%r12, -176(%rbp)
	movq	%r13, -168(%rbp)
	movdqa	-176(%rbp), %xmm0
	movq	%r12, %rax
	movq	%r13, %rdx
	movapd	%xmm0, %xmm2
	movq	%rdx, %xmm3
	movq	%r14, -176(%rbp)
	movq	%r15, -168(%rbp)
	movdqa	-176(%rbp), %xmm0
	movq	%r14, %rax
	movq	%r15, %rdx
	movq	%rdx, %xmm1
	call	turn
	movq	%xmm0, %rax
	movapd	%xmm1, %xmm0
	movq	%rax, -64(%rbp)
	movsd	%xmm0, -56(%rbp)
	movsd	-64(%rbp), %xmm2
	movsd	-56(%rbp), %xmm0
	movq	-64(%rbp), %rax
	movsd	-56(%rbp), %xmm1
	movapd	%xmm0, %xmm3
	movq	%rax, %xmm0
	call	turn
	movq	%xmm0, %rax
	movapd	%xmm1, %xmm0
	movq	%rax, -64(%rbp)
	movsd	%xmm0, -56(%rbp)
	movq	-136(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movl	%eax, -128(%rbp)
	movq	-144(%rbp), %rax
	movl	%eax, -124(%rbp)
	movq	-152(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -120(%rbp)
	movq	-160(%rbp), %rax
	movb	%al, -112(%rbp)
	movq	-144(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movl	%eax, -108(%rbp)
	movq	-152(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %eax
	movl	%eax, -104(%rbp)
	movss	.LC31(%rip), %xmm0
	movss	%xmm0, -100(%rbp)
	leaq	-96(%rbp), %rsi
	subq	$32, %rsp
	movq	%rsp, %rcx
	movq	-128(%rbp), %rax
	movq	-120(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	-112(%rbp), %rax
	movq	-104(%rbp), %rdx
	movq	%rax, 16(%rcx)
	movq	%rdx, 24(%rcx)
	movq	%rsi, %rdi
	call	change
	addq	$32, %rsp
	movq	-64(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movl	-96(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	leaq	(%rax,%rdx), %r12
	movq	-56(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%r12, %rax
	leaq	(%rbx,%rax), %rcx
	movl	-92(%rbp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	subl	%edx, %eax
	cltq
	leaq	(%rcx,%rax), %rbx
	movl	-76(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	movq	%rax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	leaq	(%rax,%rdx), %r12
	movq	-88(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	addq	%r12, %rax
	addq	%rax, %rbx
	movl	-72(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	movq	%rax, %rdx
	movq	%rdx, %rax
	salq	$4, %rax
	addq	%rdx, %rax
	addq	%rbx, %rax
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	ret
	.size	f_struct_O0, .-f_struct_O0
	.globl	f_matrix_O0
	.type	f_matrix_O0, @function
f_matrix_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r12
	pushq	%rbx
	subq	$480, %rsp
	movq	%rdi, -472(%rbp)
	movq	%rsi, -480(%rbp)
	movq	%rdx, -488(%rbp)
	movq	%rcx, -496(%rbp)
	pxor	%xmm0, %xmm0
	movss	%xmm0, -20(%rbp)
	movl	$0, -24(%rbp)
	jmp	.L172
.L175:
	movl	$0, -28(%rbp)
	jmp	.L173
.L174:
	movl	-24(%rbp), %eax
	leal	0(,%rax,4), %edx
	movl	-28(%rbp), %eax
	addl	%edx, %eax
	movq	-472(%rbp), %rdx
	movl	%eax, %ecx
	shrq	%cl, %rdx
	movq	%rdx, %rax
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	movsd	.LC25(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movl	-28(%rbp), %eax
	cltq
	movl	-24(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movsd	%xmm0, -208(%rbp,%rax,8)
	movl	-28(%rbp), %eax
	leal	0(,%rax,4), %edx
	movl	-24(%rbp), %eax
	addl	%edx, %eax
	movq	-480(%rbp), %rdx
	movl	%eax, %ecx
	shrq	%cl, %rdx
	movq	%rdx, %rax
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movl	-28(%rbp), %eax
	cltq
	movl	-24(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movsd	%xmm0, -336(%rbp,%rax,8)
	addl	$1, -28(%rbp)
.L173:
	cmpl	$3, -28(%rbp)
	jle	.L174
	addl	$1, -24(%rbp)
.L172:
	cmpl	$3, -24(%rbp)
	jle	.L175
	movq	-488(%rbp), %rax
	andl	$3, %eax
	movq	%rax, %r12
	movq	-496(%rbp), %rax
	andl	$3, %eax
	movq	%rax, %rbx
	movq	-488(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	leaq	0(,%r12,4), %rdx
	addq	%rbx, %rdx
	movq	%rax, -208(%rbp,%rdx,8)
	movq	-496(%rbp), %rax
	shrq	$2, %rax
	andl	$3, %eax
	movq	%rax, %r12
	movq	-488(%rbp), %rax
	shrq	$2, %rax
	andl	$3, %eax
	movq	%rax, %rbx
	movq	-496(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	leaq	0(,%r12,4), %rdx
	addq	%rbx, %rdx
	movq	%rax, -336(%rbp,%rdx,8)
	movl	$0, -32(%rbp)
	jmp	.L176
.L181:
	movl	$0, -36(%rbp)
	jmp	.L177
.L180:
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -48(%rbp)
	movl	$0, -52(%rbp)
	jmp	.L178
.L179:
	movl	-52(%rbp), %eax
	cltq
	movl	-32(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movsd	-208(%rbp,%rax,8), %xmm1
	movl	-36(%rbp), %eax
	cltq
	movl	-52(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movsd	-336(%rbp,%rax,8), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	-48(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -48(%rbp)
	addl	$1, -52(%rbp)
.L178:
	cmpl	$3, -52(%rbp)
	jle	.L179
	movl	-36(%rbp), %eax
	cltq
	movl	-32(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movsd	-48(%rbp), %xmm0
	movsd	%xmm0, -464(%rbp,%rax,8)
	addl	$1, -36(%rbp)
.L177:
	cmpl	$3, -36(%rbp)
	jle	.L180
	addl	$1, -32(%rbp)
.L176:
	cmpl	$3, -32(%rbp)
	jle	.L181
	movq	$0, -64(%rbp)
	movl	$0, -68(%rbp)
	jmp	.L182
.L185:
	movl	$0, -72(%rbp)
	jmp	.L183
.L184:
	movq	-64(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rbx
	movl	-72(%rbp), %eax
	cltq
	movl	-68(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movq	-464(%rbp,%rax,8), %rax
	movq	%rax, %xmm0
	call	bits
	addq	%rbx, %rax
	movq	%rax, -64(%rbp)
	movl	-68(%rbp), %eax
	cltq
	movl	-72(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movsd	-464(%rbp,%rax,8), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	-20(%rbp), %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, -20(%rbp)
	addl	$1, -72(%rbp)
.L183:
	cmpl	$3, -72(%rbp)
	jle	.L184
	addl	$1, -68(%rbp)
.L182:
	cmpl	$3, -68(%rbp)
	jle	.L185
	movl	-20(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	xorq	-64(%rbp), %rax
	addq	$480, %rsp
	popq	%rbx
	popq	%r12
	popq	%rbp
	ret
	.size	f_matrix_O0, .-f_matrix_O0
	.type	many, @function
many:
	pushq	%rbp
	movq	%rsp, %rbp
	movsd	%xmm0, -8(%rbp)
	movl	%edi, -12(%rbp)
	movsd	%xmm1, -24(%rbp)
	movss	%xmm2, -16(%rbp)
	movsd	%xmm3, -32(%rbp)
	movq	%rsi, -40(%rbp)
	movsd	%xmm4, -48(%rbp)
	movss	%xmm5, -52(%rbp)
	movsd	%xmm6, -64(%rbp)
	movsd	%xmm7, -72(%rbp)
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-12(%rbp), %xmm0
	movapd	%xmm0, %xmm2
	mulsd	-24(%rbp), %xmm2
	movsd	-8(%rbp), %xmm0
	movapd	%xmm0, %xmm1
	subsd	%xmm2, %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	-16(%rbp), %xmm0
	addsd	%xmm0, %xmm1
	movsd	-32(%rbp), %xmm0
	addsd	%xmm0, %xmm0
	subsd	%xmm0, %xmm1
	pxor	%xmm2, %xmm2
	cvtsi2sdq	-40(%rbp), %xmm2
	movsd	-48(%rbp), %xmm0
	divsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	cvtss2sd	-52(%rbp), %xmm1
	subsd	%xmm1, %xmm0
	addsd	-64(%rbp), %xmm0
	movapd	%xmm0, %xmm1
	subsd	-72(%rbp), %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	24(%rbp), %xmm0
	mulsd	16(%rbp), %xmm0
	addsd	%xmm1, %xmm0
	subsd	32(%rbp), %xmm0
	popq	%rbp
	ret
	.size	many, .-many
	.type	sum, @function
sum:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$120, %rsp
	movl	%edi, -228(%rbp)
	movq	%rsi, -168(%rbp)
	movq	%rdx, -160(%rbp)
	movq	%rcx, -152(%rbp)
	movq	%r8, -144(%rbp)
	movq	%r9, -136(%rbp)
	testb	%al, %al
	je	.L200
	movaps	%xmm0, -128(%rbp)
	movaps	%xmm1, -112(%rbp)
	movaps	%xmm2, -96(%rbp)
	movaps	%xmm3, -80(%rbp)
	movaps	%xmm4, -64(%rbp)
	movaps	%xmm5, -48(%rbp)
	movaps	%xmm6, -32(%rbp)
	movaps	%xmm7, -16(%rbp)
.L200:
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -184(%rbp)
	movl	$8, -216(%rbp)
	movl	$48, -212(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -208(%rbp)
	leaq	-176(%rbp), %rax
	movq	%rax, -200(%rbp)
	movl	$0, -188(%rbp)
	jmp	.L191
.L198:
	movl	-188(%rbp), %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	cmpl	$2, %edx
	jne	.L192
	movl	-216(%rbp), %eax
	cmpl	$47, %eax
	ja	.L193
	movq	-200(%rbp), %rax
	movl	-216(%rbp), %edx
	movl	%edx, %edx
	addq	%rdx, %rax
	movl	-216(%rbp), %edx
	addl	$8, %edx
	movl	%edx, -216(%rbp)
	jmp	.L194
.L193:
	movq	-208(%rbp), %rax
	leaq	8(%rax), %rdx
	movq	%rdx, -208(%rbp)
.L194:
	movl	(%rax), %eax
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	addsd	-184(%rbp), %xmm0
	jmp	.L195
.L192:
	movsd	-184(%rbp), %xmm1
	movsd	.LC25(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movl	-212(%rbp), %eax
	cmpl	$175, %eax
	ja	.L196
	movq	-200(%rbp), %rax
	movl	-212(%rbp), %edx
	movl	%edx, %edx
	addq	%rdx, %rax
	movl	-212(%rbp), %edx
	addl	$16, %edx
	movl	%edx, -212(%rbp)
	jmp	.L197
.L196:
	movq	-208(%rbp), %rax
	leaq	8(%rax), %rdx
	movq	%rdx, -208(%rbp)
.L197:
	movsd	(%rax), %xmm0
	addsd	%xmm1, %xmm0
.L195:
	movsd	%xmm0, -184(%rbp)
	addl	$1, -188(%rbp)
.L191:
	movl	-188(%rbp), %eax
	cmpl	-228(%rbp), %eax
	jl	.L198
	movsd	-184(%rbp), %xmm0
	leave
	ret
	.size	sum, .-sum
	.globl	f_many_O0
	.type	f_many_O0, @function
f_many_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$72, %rsp
	movq	%rdi, -72(%rbp)
	movq	%rsi, -80(%rbp)
	movq	%rdx, -88(%rbp)
	movq	%rcx, -96(%rbp)
	movq	-72(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -40(%rbp)
	movq	-80(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -48(%rbp)
	movq	-88(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -56(%rbp)
	movq	-96(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %ebx
	movq	-88(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %r13d
	movq	-96(%rbp), %rax
	orq	$1, %rax
	movq	%rax, %r12
	movq	-80(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movd	%xmm0, %edx
	movq	-96(%rbp), %rax
	movl	%eax, %ecx
	movsd	-56(%rbp), %xmm5
	movsd	-48(%rbp), %xmm4
	movsd	-40(%rbp), %xmm3
	movsd	-56(%rbp), %xmm2
	movsd	-48(%rbp), %xmm1
	movq	-40(%rbp), %rax
	pushq	-40(%rbp)
	pushq	%rbx
	movsd	.LC33(%rip), %xmm0
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	movapd	%xmm5, %xmm7
	movapd	%xmm4, %xmm6
	movd	%r13d, %xmm5
	movapd	%xmm3, %xmm4
	movq	%r12, %rsi
	movapd	%xmm2, %xmm3
	movd	%edx, %xmm2
	movl	%ecx, %edi
	movq	%rax, %xmm0
	call	many
	addq	$24, %rsp
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	-96(%rbp), %rax
	movl	%eax, %ecx
	movq	-80(%rbp), %rax
	movl	%eax, %edx
	movq	-72(%rbp), %rax
	movl	%eax, %esi
	movsd	-56(%rbp), %xmm7
	movsd	-48(%rbp), %xmm6
	movsd	-40(%rbp), %xmm5
	movsd	.LC28(%rip), %xmm4
	movsd	.LC23(%rip), %xmm3
	movsd	-56(%rbp), %xmm2
	movsd	-48(%rbp), %xmm1
	movq	-40(%rbp), %rax
	subq	$8, %rsp
	pushq	-40(%rbp)
	pushq	-48(%rbp)
	movsd	.LC34(%rip), %xmm0
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	movl	%ecx, %r9d
	movl	$9, %r8d
	movl	$7, %ecx
	movq	%rax, %xmm0
	movl	$16, %edi
	movl	$8, %eax
	call	sum
	addq	$32, %rsp
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	addq	%rax, %rbx
	movsd	-56(%rbp), %xmm0
	movq	-48(%rbp), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	movl	$2, %edi
	movl	$2, %eax
	call	sum
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	addq	%rbx, %rax
	leaq	-24(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	ret
	.size	f_many_O0, .-f_many_O0
	.data
	.align 8
	.type	counter, @object
	.size	counter, 8
counter:
	.long	0
	.long	1071644672
	.text
	.type	twice, @function
twice:
	pushq	%rbp
	movq	%rsp, %rbp
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm0
	addsd	%xmm0, %xmm0
	popq	%rbp
	ret
	.size	twice, .-twice
	.type	inverse, @function
inverse:
	pushq	%rbp
	movq	%rsp, %rbp
	movsd	%xmm0, -8(%rbp)
	movsd	.LC23(%rip), %xmm0
	divsd	-8(%rbp), %xmm0
	popq	%rbp
	ret
	.size	inverse, .-inverse
	.type	less, @function
less:
	pushq	%rbp
	movq	%rsp, %rbp
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm0
	movsd	.LC23(%rip), %xmm1
	subsd	%xmm1, %xmm0
	popq	%rbp
	ret
	.size	less, .-less
	.section	.data.rel.ro,"aw"
	.align 32
	.type	table, @object
	.size	table, 32
table:
	.quad	twice
	.quad	inverse
	.quad	less
	.quad	fabs
	.text
	.globl	f_table_O0
	.type	f_table_O0, @function
f_table_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$40, %rsp
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -24(%rbp)
	movl	$0, -28(%rbp)
	jmp	.L210
.L213:
	movq	-48(%rbp), %rax
	andl	$3, %eax
	leaq	0(,%rax,8), %rdx
	leaq	table(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-24(%rbp), %rax
	movq	%rax, %xmm0
	call	*%rdx
	movq	-48(%rbp), %rax
	shrq	$2, %rax
	andl	$3, %eax
	leaq	0(,%rax,8), %rdx
	leaq	steps.0(%rip), %rax
	movsd	(%rdx,%rax), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	counter(%rip), %xmm1
	movsd	.LC25(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movq	-48(%rbp), %rax
	andl	$7, %eax
	testq	%rax, %rax
	js	.L211
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	jmp	.L212
.L211:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rdx, %xmm0
	addsd	%xmm0, %xmm0
.L212:
	addsd	%xmm1, %xmm0
	movsd	%xmm0, counter(%rip)
	addl	$1, -28(%rbp)
	shrq	$4, -48(%rbp)
.L210:
	cmpl	$7, -28(%rbp)
	jle	.L213
	movq	-24(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	counter(%rip), %rax
	movq	%rax, %xmm0
	call	bits
	addq	%rbx, %rax
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	f_table_O0, .-f_table_O0
	.globl	f_exponent_O0
	.type	f_exponent_O0, @function
f_exponent_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movq	%xmm0, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	shrq	$52, %rax
	andl	$2047, %eax
	subl	$1023, %eax
	movl	%eax, -20(%rbp)
	movq	-48(%rbp), %rcx
	movq	%rcx, %rax
	shrq	%rax
	movabsq	$-9214356032908681207, %rdx
	mulq	%rdx
	shrq	$9, %rdx
	movq	%rdx, %rax
	salq	$10, %rax
	subq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	leaq	1(%rdx), %rax
	salq	$52, %rax
	movq	%rax, -32(%rbp)
	movsd	-32(%rbp), %xmm0
	mulsd	-8(%rbp), %xmm0
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movl	-20(%rbp), %edx
	movslq	%edx, %rdx
	addq	%rax, %rdx
	pxor	%xmm1, %xmm1
	cvtsi2sdl	-20(%rbp), %xmm1
	movsd	.LC35(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	cvttsd2sil	%xmm0, %eax
	cltq
	addq	%rdx, %rax
	leave
	ret
	.size	f_exponent_O0, .-f_exponent_O0
	.globl	f_constants_O0
	.type	f_constants_O0, @function
f_constants_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$24, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	d
	movsd	.LC36(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, -24(%rbp)
	movq	-16(%rbp), %rax
	movq	%rax, %rdi
	call	f
	movss	.LC37(%rip), %xmm1
	mulss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movapd	%xmm0, %xmm3
	addsd	-24(%rbp), %xmm3
	movq	%xmm3, %rax
	movq	%rax, %xmm0
	call	bits
	leave
	ret
	.size	f_constants_O0, .-f_constants_O0
	.globl	f_direct_O0
	.type	f_direct_O0, @function
f_direct_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movsd	%xmm0, -8(%rbp)
	movss	%xmm1, -12(%rbp)
	movq	%rdi, -24(%rbp)
	movsd	%xmm2, -32(%rbp)
	movss	%xmm3, -16(%rbp)
	pxor	%xmm0, %xmm0
	cvtss2sd	-12(%rbp), %xmm0
	mulsd	-8(%rbp), %xmm0
	pxor	%xmm3, %xmm3
	cvtsi2sdq	-24(%rbp), %xmm3
	movsd	-32(%rbp), %xmm1
	movapd	%xmm1, %xmm2
	divsd	%xmm3, %xmm2
	movapd	%xmm0, %xmm1
	subsd	%xmm2, %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	-16(%rbp), %xmm0
	addsd	%xmm1, %xmm0
	popq	%rbp
	ret
	.size	f_direct_O0, .-f_direct_O0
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
	.align 8
.LC0:
	.long	0
	.long	1074266112
	.align 8
.LC1:
	.long	-1717986918
	.long	1069128089
	.align 4
.LC2:
	.long	1077936128
	.align 4
.LC3:
	.long	1036831949
	.align 4
.LC5:
	.long	1069547520
	.align 4
.LC6:
	.long	1088421888
	.align 16
.LC7:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC8:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 16
.LC9:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.align 16
.LC10:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 8
.LC11:
	.long	2097152
	.long	-1042284544
	.align 8
.LC12:
	.long	0
	.long	1105199104
	.align 8
.LC13:
	.long	0
	.long	-1008730112
	.align 8
.LC14:
	.long	0
	.long	1138753536
	.align 8
.LC15:
	.long	0
	.long	-1074790400
	.align 8
.LC16:
	.long	0
	.long	1139802112
	.align 8
.LC17:
	.long	0
	.long	1106247680
	.align 4
.LC18:
	.long	-822083584
	.align 4
.LC19:
	.long	1325400064
	.align 4
.LC20:
	.long	-1082130432
	.align 4
.LC21:
	.long	1602224128
	.align 4
.LC22:
	.long	1593835520
	.align 8
.LC23:
	.long	0
	.long	1072693248
	.align 8
.LC24:
	.long	-2013235812
	.long	2117592124
	.align 8
.LC25:
	.long	0
	.long	1071644672
	.align 8
.LC26:
	.long	-1629006314
	.long	1020396463
	.align 8
.LC27:
	.long	0
	.long	1083129856
	.align 8
.LC28:
	.long	0
	.long	1073741824
	.align 8
.LC29:
	.long	858993459
	.long	1072902963
	.align 8
.LC30:
	.long	0
	.long	1074790400
	.align 4
.LC31:
	.long	1065353216
	.align 8
.LC33:
	.long	0
	.long	1073217536
	.align 8
.LC34:
	.long	0
	.long	1070596096
	.align 8
.LC35:
	.long	1352628735
	.long	1070810131
	.align 8
.LC36:
	.long	0
	.long	1075838976
	.align 4
.LC37:
	.long	1075838976
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

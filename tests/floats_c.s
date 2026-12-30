	.file	"floats_c.c"
	.text
	.p2align 4
	.type	d, @function
d:
	movq	%rdi, %xmm0
	ret
	.size	d, .-d
	.p2align 4
	.type	bits, @function
bits:
	movq	%xmm0, %rax
	ret
	.size	bits, .-bits
	.p2align 4
	.type	f, @function
f:
	movd	%edi, %xmm0
	ret
	.size	f, .-f
	.p2align 4
	.type	fbits, @function
fbits:
	movd	%xmm0, %eax
	ret
	.size	fbits, .-fbits
	.p2align 4
	.type	turn, @function
turn:
	movq	%xmm1, -32(%rsp)
	movq	%xmm0, -40(%rsp)
	movapd	-40(%rsp), %xmm0
	movq	%xmm2, -24(%rsp)
	movapd	-40(%rsp), %xmm2
	movq	%xmm3, -16(%rsp)
	movapd	-24(%rsp), %xmm1
	unpckhpd	%xmm0, %xmm0
	unpcklpd	%xmm2, %xmm2
	mulpd	-24(%rsp), %xmm2
	shufpd	$1, %xmm1, %xmm1
	mulpd	%xmm1, %xmm0
	movapd	%xmm2, %xmm1
	subpd	%xmm0, %xmm1
	addpd	%xmm0, %xmm2
	movsd	%xmm1, %xmm2
	movaps	%xmm2, -40(%rsp)
	movsd	-32(%rsp), %xmm1
	movsd	-40(%rsp), %xmm0
	ret
	.size	turn, .-turn
	.p2align 4
	.type	twice, @function
twice:
	addsd	%xmm0, %xmm0
	ret
	.size	twice, .-twice
	.p2align 4
	.type	inverse, @function
inverse:
	movapd	%xmm0, %xmm1
	movsd	.LC0(%rip), %xmm0
	divsd	%xmm1, %xmm0
	ret
	.size	inverse, .-inverse
	.p2align 4
	.type	less, @function
less:
	subsd	.LC0(%rip), %xmm0
	ret
	.size	less, .-less
	.p2align 4
	.type	sum, @function
sum:
	subq	$96, %rsp
	movq	%rsi, -80(%rsp)
	movq	%rdx, -72(%rsp)
	movq	%rcx, -64(%rsp)
	movq	%r8, -56(%rsp)
	movq	%r9, -48(%rsp)
	testb	%al, %al
	je	.L19
	movaps	%xmm0, -40(%rsp)
	movaps	%xmm1, -24(%rsp)
	movaps	%xmm2, -8(%rsp)
	movaps	%xmm3, 8(%rsp)
	movaps	%xmm4, 24(%rsp)
	movaps	%xmm5, 40(%rsp)
	movaps	%xmm6, 56(%rsp)
	movaps	%xmm7, 72(%rsp)
.L19:
	leaq	104(%rsp), %rax
	leaq	-88(%rsp), %r9
	movl	$8, -112(%rsp)
	movsd	.LC2(%rip), %xmm1
	movq	%rax, -104(%rsp)
	movl	$48, %ecx
	xorl	%eax, %eax
	pxor	%xmm0, %xmm0
	movq	%r9, -96(%rsp)
	movl	$8, %r8d
	leaq	104(%rsp), %rsi
	movl	$48, -108(%rsp)
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L12:
	mulsd	%xmm1, %xmm0
	cmpl	$175, %ecx
	ja	.L16
	movl	%ecx, %edx
	addl	$16, %ecx
	addq	%r9, %rdx
.L17:
	addl	$1, %eax
	addsd	(%rdx), %xmm0
	cmpl	%eax, %edi
	je	.L22
.L18:
	imull	$-1431655765, %eax, %edx
	subl	$1431655766, %edx
	cmpl	$1431655764, %edx
	ja	.L12
	cmpl	$47, %r8d
	ja	.L13
	movl	%r8d, %edx
	addl	$8, %r8d
	addq	%r9, %rdx
.L14:
	pxor	%xmm2, %xmm2
	addl	$1, %eax
	cvtsi2sdl	(%rdx), %xmm2
	addsd	%xmm2, %xmm0
	cmpl	%eax, %edi
	jne	.L18
.L22:
	addq	$96, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	movq	%rsi, %rdx
	addq	$8, %rsi
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L13:
	movq	%rsi, %rdx
	addq	$8, %rsi
	jmp	.L14
	.size	sum, .-sum
	.p2align 4
	.type	many.constprop.0, @function
many.constprop.0:
	pxor	%xmm8, %xmm8
	addsd	%xmm3, %xmm3
	cvtss2sd	%xmm2, %xmm2
	cvtss2sd	%xmm5, %xmm5
	cvtsi2sdl	%edi, %xmm8
	mulsd	%xmm1, %xmm8
	pxor	%xmm1, %xmm1
	cvtsi2sdq	%rsi, %xmm1
	divsd	%xmm1, %xmm4
	subsd	%xmm8, %xmm0
	pxor	%xmm1, %xmm1
	cvtss2sd	8(%rsp), %xmm1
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
	.p2align 4
	.type	change.constprop.0, @function
change.constprop.0:
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	movzbl	24(%rsp), %edx
	movq	%rdi, %rax
	cvtsi2ssl	12(%rsp), %xmm1
	addss	8(%rsp), %xmm1
	pxor	%xmm2, %xmm2
	andl	$1, %edx
	cvtss2sd	%xmm1, %xmm0
	mulsd	16(%rsp), %xmm0
	movss	%xmm1, 8(%rsp)
	cvtsd2ss	%xmm0, %xmm2
	movss	%xmm2, 28(%rsp,%rdx,4)
	xorl	%edx, %edx
	movss	32(%rsp), %xmm2
	comiss	28(%rsp), %xmm2
	movdqu	24(%rsp), %xmm4
	movsd	%xmm0, 16(%rsp)
	movups	%xmm4, 16(%rdi)
	seta	%dl
	movl	%edx, 12(%rsp)
	movdqu	8(%rsp), %xmm3
	movups	%xmm3, (%rdi)
	ret
	.size	change.constprop.0, .-change.constprop.0
	.p2align 4
	.globl	f_poly
	.type	f_poly, @function
f_poly:
	call	d
	movsd	.LC4(%rip), %xmm1
	movq	%rsi, %rdi
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm1
	call	d
	movq	%rdx, %rdi
	subsd	%xmm0, %xmm1
	call	d
	mulsd	%xmm2, %xmm1
	subsd	%xmm0, %xmm2
	addsd	.LC5(%rip), %xmm1
	divsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
	jmp	bits
	.size	f_poly, .-f_poly
	.p2align 4
	.globl	f_polyf
	.type	f_polyf, @function
f_polyf:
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
	.size	f_polyf, .-f_polyf
	.p2align 4
	.globl	f_mixed
	.type	f_mixed, @function
f_mixed:
	call	f
	movq	%rdi, %rcx
	pxor	%xmm1, %xmm1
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
	movapd	%xmm0, %xmm1
	call	f
	cvtss2sd	%xmm0, %xmm0
	subsd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	call	fbits
	xorq	%rdx, %rax
	ret
	.size	f_mixed, .-f_mixed
	.p2align 4
	.globl	f_compare
	.type	f_compare, @function
f_compare:
	call	d
	movq	%rsi, %rdi
	movapd	%xmm0, %xmm1
	call	d
	comisd	%xmm1, %xmm0
	seta	%sil
	seta	%al
	movzbl	%sil, %esi
	jb	.L52
	ucomisd	%xmm0, %xmm1
	jp	.L33
	jne	.L33
	orl	$6, %esi
.L39:
	comisd	%xmm0, %xmm1
	setnb	%cl
	setnb	%dl
	movzbl	%cl, %ecx
	sall	$5, %ecx
.L42:
	xorl	$1, %eax
	xorl	$1, %edx
	pxor	%xmm2, %xmm2
	orl	%esi, %ecx
	movzbl	%al, %eax
	movzbl	%dl, %edx
	sall	$6, %eax
	sall	$7, %edx
	orl	%ecx, %eax
	orl	%edx, %eax
	ucomisd	%xmm2, %xmm1
	jp	.L43
	jne	.L43
	orb	$1, %ah
	ucomisd	%xmm0, %xmm1
	movslq	%eax, %rdx
	jp	.L46
.L53:
	setne	%al
	movzbl	%al, %eax
	salq	$11, %rax
	orq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L52:
	comisd	%xmm0, %xmm1
	jp	.L51
	je	.L34
	jbe	.L51
	orl	$24, %esi
	movl	$1, %edx
	movl	$32, %ecx
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L33:
	orl	$10, %esi
	jmp	.L39
	.p2align 4,,10
	.p2align 3
.L43:
	pxor	%xmm2, %xmm2
	xorl	%edx, %edx
	cltq
	comisd	%xmm1, %xmm2
	seta	%dl
	salq	$9, %rdx
	orq	%rax, %rdx
	ucomisd	%xmm0, %xmm1
	jnp	.L53
.L46:
	xorl	%eax, %eax
	ucomisd	%xmm1, %xmm1
	setp	%al
	salq	$12, %rax
	orq	%rdx, %rax
	orb	$4, %ah
	ret
	.p2align 4,,10
	.p2align 3
.L34:
	orl	$4, %esi
	jmp	.L39
	.p2align 4,,10
	.p2align 3
.L51:
	orl	$8, %esi
	jmp	.L39
	.size	f_compare, .-f_compare
	.p2align 4
	.globl	f_comparef
	.type	f_comparef, @function
f_comparef:
	call	f
	movq	%rsi, %rdi
	movaps	%xmm0, %xmm1
	call	f
	comiss	%xmm1, %xmm0
	ja	.L55
	comiss	%xmm0, %xmm1
	jp	.L64
	je	.L56
	ja	.L57
.L64:
	ucomiss	.LC8(%rip), %xmm1
	jp	.L67
	movl	$0, %eax
	je	.L63
.L67:
	xorl	%eax, %eax
	comiss	%xmm0, %xmm1
	ja	.L65
	ucomiss	%xmm0, %xmm1
	jp	.L86
	movl	$24, %eax
	je	.L61
.L86:
	movl	$24, %eax
	jmp	.L73
	.p2align 4,,10
	.p2align 3
.L55:
	ucomiss	.LC8(%rip), %xmm1
	jp	.L81
	movl	$1, %eax
	je	.L63
.L81:
	movl	$25, %eax
.L73:
	comiss	.LC9(%rip), %xmm1
	jbe	.L69
.L61:
	addl	$32, %eax
.L69:
	cltq
	ret
	.p2align 4,,10
	.p2align 3
.L57:
	ucomiss	.LC8(%rip), %xmm1
	jp	.L79
	movl	$4, %eax
	jne	.L79
	.p2align 4,,10
	.p2align 3
.L63:
	movss	.LC8(%rip), %xmm1
	comiss	%xmm0, %xmm1
	ja	.L69
	addl	$16, %eax
	ucomiss	.LC8(%rip), %xmm0
	jp	.L69
	je	.L61
	jmp	.L69
	.p2align 4,,10
	.p2align 3
.L79:
	movl	$4, %eax
.L65:
	addl	$8, %eax
	jmp	.L73
	.p2align 4,,10
	.p2align 3
.L56:
	ucomiss	.LC8(%rip), %xmm1
	jp	.L78
	movl	$6, %eax
	je	.L63
.L78:
	movl	$30, %eax
	jmp	.L61
	.size	f_comparef, .-f_comparef
	.p2align 4
	.globl	f_choose
	.type	f_choose, @function
f_choose:
	call	d
	movq	%rsi, %rdi
	movapd	%xmm0, %xmm1
	call	d
	movq	%rdx, %rdi
	movapd	%xmm0, %xmm3
	call	d
	comisd	%xmm1, %xmm3
	movapd	%xmm0, %xmm2
	ja	.L94
	movapd	%xmm1, %xmm0
	maxsd	%xmm2, %xmm0
	addsd	%xmm3, %xmm0
	call	bits
	ucomisd	%xmm3, %xmm1
	movq	%rax, %rdx
	jp	.L101
	jne	.L101
.L96:
	movapd	%xmm2, %xmm0
	call	bits
	pxor	%xmm0, %xmm0
	xorq	%rax, %rdx
	comisd	%xmm0, %xmm1
	jnb	.L98
	xorpd	.LC10(%rip), %xmm1
.L98:
	movapd	%xmm1, %xmm0
	call	bits
	xorq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L94:
	comisd	%xmm0, %xmm1
	jbe	.L103
	movapd	%xmm1, %xmm0
	movapd	%xmm1, %xmm2
	addsd	%xmm1, %xmm0
	call	bits
	movq	%rax, %rdx
	jmp	.L96
	.p2align 4,,10
	.p2align 3
.L103:
	addsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm0
	movapd	%xmm1, %xmm2
	call	bits
	movq	%rax, %rdx
	jmp	.L96
.L101:
	movapd	%xmm1, %xmm2
	jmp	.L96
	.size	f_choose, .-f_choose
	.p2align 4
	.globl	f_sign
	.type	f_sign, @function
f_sign:
	call	d
	movq	%rdi, %rcx
	movq	%rsi, %rdi
	movapd	%xmm0, %xmm3
	call	d
	movq	%rcx, %rdi
	movapd	%xmm0, %xmm1
	movapd	%xmm3, %xmm0
	andpd	.LC11(%rip), %xmm0
	movmskpd	%xmm1, %ecx
	addsd	%xmm1, %xmm0
	andl	$1, %ecx
	call	bits
	movq	.LC10(%rip), %xmm2
	movq	%rax, %rdx
	movapd	%xmm2, %xmm0
	andpd	%xmm1, %xmm2
	andnpd	%xmm3, %xmm0
	orpd	%xmm2, %xmm0
	call	bits
	call	f
	orps	.LC13(%rip), %xmm0
	addq	%rax, %rdx
	call	fbits
	addq	%rdx, %rax
	addq	%rcx, %rax
	ret
	.size	f_sign, .-f_sign
	.p2align 4
	.globl	f_root
	.type	f_root, @function
f_root:
	call	d
	andpd	.LC11(%rip), %xmm0
	movq	%rsi, %rdi
	sqrtsd	%xmm0, %xmm0
	call	bits
	call	f
	andps	.LC12(%rip), %xmm0
	movq	%rax, %rdx
	sqrtss	%xmm0, %xmm0
	call	fbits
	addq	%rdx, %rax
	ret
	.size	f_root, .-f_root
	.p2align 4
	.globl	f_from
	.type	f_from, @function
f_from:
	pxor	%xmm0, %xmm0
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	cvtsi2sdl	%edi, %xmm0
	call	bits
	movq	%rax, %rdi
	testq	%rcx, %rcx
	js	.L107
	pxor	%xmm1, %xmm1
	cvtsi2sdq	%rcx, %xmm1
	movapd	%xmm1, %xmm0
.L108:
	call	bits
	movapd	%xmm1, %xmm0
	movq	%rax, %rsi
	call	bits
	pxor	%xmm0, %xmm0
	leaq	(%rsi,%rsi,4), %rsi
	cvtsi2ssl	%edx, %xmm0
	leaq	(%rax,%rax,2), %rax
	addq	%rax, %rsi
	addq	%rdi, %rsi
	call	fbits
	pxor	%xmm0, %xmm0
	movq	%rax, %rdi
	movl	%ecx, %eax
	cvtsi2sdq	%rax, %xmm0
	call	bits
	movq	%rax, %r9
	leaq	(%rdi,%rdi,4), %rax
	leaq	(%rdi,%rax,2), %rax
	addq	%rsi, %rax
	leaq	(%rax,%r9,8), %r8
	subq	%r9, %r8
	testq	%rdx, %rdx
	js	.L111
	pxor	%xmm1, %xmm1
	cvtsi2ssq	%rdx, %xmm1
	movaps	%xmm1, %xmm0
.L112:
	call	fbits
	movaps	%xmm1, %xmm0
	movswl	%cx, %ecx
	movq	%rax, %rdi
	call	fbits
	pxor	%xmm0, %xmm0
	movq	%rdi, %rsi
	cvtsi2sdl	%ecx, %xmm0
	salq	$4, %rsi
	addq	%rdi, %rsi
	leaq	(%rax,%rax,2), %rdi
	leaq	(%rax,%rdi,4), %rax
	addq	%r8, %rsi
	addq	%rax, %rsi
	call	bits
	pxor	%xmm0, %xmm0
	movq	%rax, %rdi
	movl	%edx, %eax
	movzbl	%dl, %edx
	cvtsi2ssq	%rax, %xmm0
	leaq	(%rdi,%rdi,2), %rcx
	salq	$3, %rcx
	subq	%rdi, %rcx
	addq	%rsi, %rcx
	call	fbits
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%edx, %xmm0
	leaq	(%rax,%rax,8), %rsi
	leaq	(%rax,%rsi,2), %rax
	addq	%rax, %rcx
	call	bits
	leaq	0(,%rax,8), %rdx
	subq	%rax, %rdx
	leaq	(%rax,%rdx,4), %rax
	addq	%rcx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L107:
	movq	%rcx, %rax
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movq	%rcx, %rsi
	shrq	%rax
	cvtsi2sdq	%rcx, %xmm1
	andl	$1, %esi
	orq	%rsi, %rax
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	jmp	.L108
	.p2align 4,,10
	.p2align 3
.L111:
	movq	%rdx, %rax
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movq	%rdx, %rsi
	shrq	%rax
	cvtsi2ssq	%rdx, %xmm1
	andl	$1, %esi
	orq	%rsi, %rax
	cvtsi2ssq	%rax, %xmm0
	addss	%xmm0, %xmm0
	jmp	.L112
	.size	f_from, .-f_from
	.p2align 4
	.globl	f_to
	.type	f_to, @function
f_to:
	call	d
	comisd	.LC14(%rip), %xmm0
	ja	.L116
	comisd	.LC15(%rip), %xmm0
	jnb	.L147
.L144:
	xorl	%eax, %eax
.L117:
	call	f
	comiss	.LC21(%rip), %xmm0
	jb	.L115
	movss	.LC22(%rip), %xmm1
	comiss	%xmm0, %xmm1
	jbe	.L146
	cvttss2sil	%xmm0, %edx
	movslq	%edx, %rdx
	leaq	(%rdx,%rdx,2), %rcx
	leaq	(%rdx,%rcx,4), %rdx
	addq	%rdx, %rax
	comiss	.LC23(%rip), %xmm0
	jbe	.L148
.L131:
	comiss	.LC25(%rip), %xmm0
	jnb	.L133
	cvttss2siq	%xmm0, %rcx
.L134:
	movq	%rcx, %rdx
	salq	$4, %rdx
	addq	%rcx, %rdx
	addq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L146:
	movss	.LC24(%rip), %xmm1
	comiss	%xmm0, %xmm1
	ja	.L131
.L115:
	ret
	.p2align 4,,10
	.p2align 3
.L116:
	movsd	.LC16(%rip), %xmm1
	comisd	%xmm0, %xmm1
	ja	.L119
	movsd	.LC17(%rip), %xmm1
	comisd	%xmm0, %xmm1
	ja	.L149
	movsd	.LC20(%rip), %xmm2
	comisd	%xmm0, %xmm2
	jbe	.L144
	comisd	%xmm1, %xmm0
	jnb	.L137
	cvttsd2siq	%xmm0, %rdx
.L138:
	leaq	0(,%rdx,8), %rax
	subq	%rdx, %rax
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L119:
	cvttsd2sil	%xmm0, %edx
	movslq	%edx, %rax
	movswq	%dx, %rdx
	leaq	(%rax,%rax,2), %rax
	addq	%rdx, %rax
	cvttsd2siq	%xmm0, %rdx
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rcx, %rax
	comisd	.LC19(%rip), %xmm0
	jbe	.L117
	movsd	.LC17(%rip), %xmm1
	movq	%rdx, %rcx
	comisd	%xmm1, %xmm0
	jnb	.L150
.L136:
	leaq	(%rax,%rcx,8), %rax
	subq	%rcx, %rax
.L124:
	movl	%edx, %edx
	leaq	(%rdx,%rdx,4), %rcx
	leaq	(%rdx,%rcx,2), %rdx
	addq	%rdx, %rax
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L147:
	cvttsd2siq	%xmm0, %rax
	leaq	(%rax,%rax,4), %rax
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L150:
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rcx
	btcq	$63, %rcx
	jmp	.L136
	.p2align 4,,10
	.p2align 3
.L148:
	ret
	.p2align 4,,10
	.p2align 3
.L149:
	comisd	%xmm1, %xmm0
	jnb	.L122
	cvttsd2siq	%xmm0, %rdx
	movq	%rdx, %rcx
.L123:
	leaq	0(,%rcx,8), %rax
	movsd	.LC18(%rip), %xmm1
	subq	%rcx, %rax
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rcx, %rax
	comisd	%xmm0, %xmm1
	jbe	.L117
	jmp	.L124
	.p2align 4,,10
	.p2align 3
.L133:
	subss	.LC25(%rip), %xmm0
	cvttss2siq	%xmm0, %rcx
	btcq	$63, %rcx
	jmp	.L134
	.p2align 4,,10
	.p2align 3
.L122:
	movapd	%xmm0, %xmm2
	cvttsd2siq	%xmm0, %rdx
	subsd	%xmm1, %xmm2
	cvttsd2siq	%xmm2, %rcx
	btcq	$63, %rcx
	jmp	.L123
	.p2align 4,,10
	.p2align 3
.L137:
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rdx
	btcq	$63, %rdx
	jmp	.L138
	.size	f_to, .-f_to
	.p2align 4
	.globl	f_newton
	.type	f_newton, @function
f_newton:
	call	d
	movq	.LC11(%rip), %xmm5
	xorl	%eax, %eax
	movsd	.LC2(%rip), %xmm6
	movapd	%xmm0, %xmm4
	movsd	.LC26(%rip), %xmm0
	movsd	.LC27(%rip), %xmm7
	andpd	%xmm5, %xmm4
	comisd	%xmm4, %xmm0
	movapd	%xmm4, %xmm1
	maxsd	.LC0(%rip), %xmm1
	ja	.L161
	jmp	.L170
	.p2align 4,,10
	.p2align 3
.L166:
	movapd	%xmm0, %xmm3
	movapd	%xmm1, %xmm2
	mulsd	%xmm7, %xmm3
	subsd	%xmm0, %xmm2
	andpd	%xmm5, %xmm2
	comisd	%xmm2, %xmm3
	ja	.L156
	addl	$1, %eax
	cmpl	$700, %eax
	je	.L172
.L161:
	movapd	%xmm1, %xmm0
	movapd	%xmm4, %xmm1
	divsd	%xmm0, %xmm1
	addsd	%xmm0, %xmm1
	mulsd	%xmm6, %xmm1
	ucomisd	%xmm0, %xmm1
	jp	.L166
	jne	.L166
.L156:
	movslq	%eax, %rdx
.L160:
	call	bits
	addq	%rdx, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L170:
	movl	$7, %eax
	ret
.L172:
	movapd	%xmm1, %xmm0
	movl	$700, %edx
	jmp	.L160
	.size	f_newton, .-f_newton
	.p2align 4
	.globl	f_mandel
	.type	f_mandel, @function
f_mandel:
	pxor	%xmm6, %xmm6
	pxor	%xmm5, %xmm5
	pxor	%xmm2, %xmm2
	movq	%rsi, %rcx
	movsd	.LC28(%rip), %xmm0
	movsd	.LC31(%rip), %xmm7
	movabsq	$-5853766786057164379, %rax
	mulq	%rdi
	movabsq	$7870610804782742023, %rax
	shrq	$11, %rdx
	imulq	$3000, %rdx, %rdx
	subq	%rdx, %rdi
	mulq	%rsi
	xorl	%eax, %eax
	cvtsi2sdq	%rdi, %xmm6
	shrq	$10, %rdx
	imulq	$2400, %rdx, %rdx
	divsd	%xmm0, %xmm6
	subq	%rdx, %rcx
	cvtsi2sdq	%rcx, %xmm5
	divsd	%xmm0, %xmm5
	movapd	%xmm2, %xmm0
	subsd	.LC29(%rip), %xmm6
	subsd	.LC30(%rip), %xmm5
	jmp	.L174
	.p2align 4,,10
	.p2align 3
.L176:
	addsd	%xmm0, %xmm0
	subsd	%xmm3, %xmm1
	addl	$1, %eax
	mulsd	%xmm0, %xmm2
	addsd	%xmm6, %xmm1
	movapd	%xmm1, %xmm0
	addsd	%xmm5, %xmm2
	cmpl	$200, %eax
	je	.L177
.L174:
	movapd	%xmm0, %xmm1
	movapd	%xmm2, %xmm3
	mulsd	%xmm0, %xmm1
	mulsd	%xmm2, %xmm3
	movapd	%xmm1, %xmm4
	addsd	%xmm3, %xmm4
	comisd	%xmm4, %xmm7
	jnb	.L176
	movslq	%eax, %rdx
.L175:
	call	bits
	movapd	%xmm2, %xmm0
	movq	%rax, %rcx
	call	bits
	xorq	%rdx, %rcx
	xorq	%rcx, %rax
	ret
.L177:
	movl	$200, %edx
	jmp	.L175
	.size	f_mandel, .-f_mandel
	.p2align 4
	.globl	f_struct
	.type	f_struct, @function
f_struct:
	subq	$72, %rsp
	movq	%rdi, %r8
	movq	%rdx, %rdi
	call	d
	movq	%rcx, %rdi
	movapd	%xmm0, %xmm4
	call	d
	movq	%r8, %rdi
	movapd	%xmm4, %xmm2
	movapd	%xmm0, %xmm3
	call	d
	movq	%rsi, %rdi
	movapd	%xmm0, %xmm5
	call	d
	movq	%r8, %rdi
	movapd	%xmm0, %xmm1
	movapd	%xmm5, %xmm0
	call	turn
	movapd	%xmm0, %xmm2
	movapd	%xmm1, %xmm3
	call	turn
	movapd	%xmm0, %xmm6
	movapd	%xmm1, %xmm5
	call	f
	movq	%rsi, %rdi
	movl	%esi, 36(%rsp)
	movb	%cl, 48(%rsp)
	movss	%xmm0, 32(%rsp)
	movsd	%xmm4, 40(%rsp)
	call	f
	movq	%rdx, %rdi
	movaps	%xmm0, %xmm2
	call	f
	movl	$0x3f800000, 60(%rsp)
	movq	%rsp, %rdi
	subq	$32, %rsp
	unpcklps	%xmm0, %xmm2
	movlps	%xmm2, 84(%rsp)
	movdqa	64(%rsp), %xmm7
	movups	%xmm7, (%rsp)
	movdqa	80(%rsp), %xmm7
	movups	%xmm7, 16(%rsp)
	call	change.constprop.0
	movq	%rdi, %rsp
	movapd	%xmm6, %xmm0
	call	bits
	movss	(%rsp), %xmm0
	movq	%rax, %rsi
	call	fbits
	movapd	%xmm5, %xmm0
	movq	%rax, %rcx
	call	bits
	movl	4(%rsp), %edi
	leaq	(%rcx,%rcx,4), %rcx
	movss	20(%rsp), %xmm0
	leaq	(%rax,%rax,2), %rax
	leal	0(,%rdi,8), %edx
	subl	%edi, %edx
	movslq	%edx, %rdx
	addq	%rsi, %rdx
	addq	%rcx, %rdx
	addq	%rax, %rdx
	call	fbits
	movsd	8(%rsp), %xmm0
	movq	%rax, %rcx
	call	bits
	movss	24(%rsp), %xmm0
	movq	%rax, %rsi
	leaq	(%rcx,%rcx,2), %rax
	leaq	(%rcx,%rax,4), %rax
	addq	%rax, %rdx
	leaq	(%rsi,%rsi,4), %rax
	leaq	(%rsi,%rax,2), %rax
	addq	%rax, %rdx
	call	fbits
	addq	$72, %rsp
	movq	%rax, %rcx
	salq	$4, %rcx
	addq	%rcx, %rax
	addq	%rdx, %rax
	ret
	.size	f_struct, .-f_struct
	.p2align 4
	.globl	f_matrix
	.type	f_matrix, @function
f_matrix:
	pushq	%r14
	movq	%rdi, %r11
	movq	%rsi, %r10
	xorl	%edi, %edi
	pushq	%r12
	movl	$16, %r12d
	pushq	%rbp
	movq	%rdx, %rbp
	pushq	%rbx
	movq	%rcx, %rbx
	subq	$392, %rsp
	movsd	.LC2(%rip), %xmm2
	movsd	.LC4(%rip), %xmm1
	movq	%rsp, %r8
	leaq	128(%rsp), %r9
.L181:
	movq	%rdi, %rdx
	movl	%edi, %eax
	leal	0(,%rdi,4), %esi
	salq	$5, %rdx
.L182:
	movl	%esi, %ecx
	movq	%r11, %r14
	pxor	%xmm0, %xmm0
	addl	$1, %esi
	shrq	%cl, %r14
	movl	%eax, %ecx
	addl	$4, %eax
	cvtsi2sdl	%r14d, %xmm0
	movq	%r10, %r14
	shrq	%cl, %r14
	mulsd	%xmm2, %xmm0
	movsd	%xmm0, (%r8,%rdx)
	pxor	%xmm0, %xmm0
	addq	$8, %rdx
	cvtsi2sdl	%r14d, %xmm0
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%rdx,%r9)
	cmpl	%r12d, %eax
	jne	.L182
	addq	$1, %rdi
	leal	1(%rax), %r12d
	cmpq	$4, %rdi
	jne	.L181
	movq	%rbp, %rdx
	movq	%rbx, %rax
	movq	%rbp, %rdi
	shrq	$2, %rbp
	call	d
	andl	$3, %edx
	andl	$3, %eax
	movq	%rbx, %rdi
	leaq	(%rax,%rdx,4), %rax
	andl	$12, %ebx
	andl	$3, %ebp
	movsd	%xmm0, (%rsp,%rax,8)
	leaq	(%rbx,%rbp), %rax
	call	d
	leaq	256(%rsp), %rdi
	movsd	%xmm0, 128(%rsp,%rax,8)
	movq	%rdi, %r10
	movq	%rdi, %rbx
.L184:
	movq	%r9, %rsi
	movq	%rdi, %rcx
	xorl	%r11d, %r11d
.L188:
	movq	%r8, %rdx
	movq	%rsi, %rax
	pxor	%xmm1, %xmm1
.L185:
	movsd	(%rdx), %xmm0
	addq	$32, %rax
	addq	$8, %rdx
	unpcklpd	%xmm0, %xmm0
	mulpd	-32(%rax), %xmm0
	addpd	%xmm0, %xmm1
	cmpq	%rax, %rcx
	jne	.L185
	movaps	%xmm1, (%rbx,%r11)
	addq	$16, %rsi
	addq	$16, %rcx
	cmpq	$16, %r11
	je	.L186
	movl	$16, %r11d
	jmp	.L188
	.p2align 4,,10
	.p2align 3
.L186:
	addq	$32, %r8
	addq	$32, %rbx
	cmpq	%r9, %r8
	jne	.L184
	leaq	32(%rdi), %r8
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	movq	%r8, %r9
.L187:
	xorl	%edx, %edx
.L189:
	movsd	(%r10,%rdx,8), %xmm0
	movq	%rcx, %rsi
	salq	$5, %rsi
	call	bits
	subq	%rcx, %rsi
	pxor	%xmm0, %xmm0
	leaq	(%rsi,%rax), %rcx
	movq	%rdx, %rax
	addq	$1, %rdx
	salq	$5, %rax
	cvtsd2ss	(%rdi,%rax), %xmm0
	addss	%xmm0, %xmm1
	cmpq	$4, %rdx
	jne	.L189
	addq	$8, %rdi
	movq	%r8, %r10
	cmpq	%rdi, %r9
	je	.L190
	addq	$32, %r8
	jmp	.L187
	.p2align 4,,10
	.p2align 3
.L190:
	movaps	%xmm1, %xmm0
	call	fbits
	addq	$392, %rsp
	popq	%rbx
	xorq	%rcx, %rax
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.size	f_matrix, .-f_matrix
	.p2align 4
	.globl	f_many
	.type	f_many, @function
f_many:
	pushq	%rbx
	movq	%rdi, %rbx
	movq	%rsi, %r11
	movq	%rcx, %r9
	movl	$9, %r8d
	call	d
	movq	%rsi, %rdi
	movapd	%xmm0, %xmm9
	call	d
	movq	%rdx, %rdi
	movapd	%xmm9, %xmm4
	movapd	%xmm0, %xmm6
	call	d
	movq	%rcx, %rdi
	movapd	%xmm0, %xmm7
	call	f
	movq	%rdx, %rdi
	movapd	%xmm7, %xmm3
	movaps	%xmm0, %xmm1
	call	f
	movq	%rsi, %rdi
	movq	%rcx, %rsi
	movaps	%xmm0, %xmm5
	orq	$1, %rsi
	call	f
	subq	$16, %rsp
	movl	%ecx, %edi
	movabsq	$4598175219545276416, %rcx
	movss	%xmm1, (%rsp)
	movaps	%xmm0, %xmm2
	movapd	%xmm6, %xmm1
	movapd	%xmm9, %xmm0
	movsd	%xmm9, 8(%rsp)
	call	many.constprop.0
	popq	%rax
	popq	%rdx
	movl	%ebx, %esi
	call	bits
	subq	$24, %rsp
	movl	%r11d, %edx
	movapd	%xmm7, %xmm2
	movsd	%xmm9, 8(%rsp)
	movq	%rax, %r10
	movapd	%xmm6, %xmm1
	movsd	.LC29(%rip), %xmm4
	movsd	%xmm6, (%rsp)
	movl	$16, %edi
	movl	$8, %eax
	movsd	.LC0(%rip), %xmm3
	pushq	%rcx
	movapd	%xmm9, %xmm5
	movl	$7, %ecx
	movapd	%xmm9, %xmm0
	call	sum
	addq	$32, %rsp
	movapd	%xmm7, %xmm1
	movl	$2, %edi
	call	bits
	movapd	%xmm6, %xmm0
	addq	%rax, %r10
	movl	$2, %eax
	call	sum
	call	bits
	popq	%rbx
	addq	%r10, %rax
	ret
	.size	f_many, .-f_many
	.p2align 4
	.globl	f_table
	.type	f_table, @function
f_table:
	pushq	%r13
	leaq	table(%rip), %r13
	pushq	%r12
	leaq	steps.0(%rip), %r12
	pushq	%rbp
	movl	$8, %ebp
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$8, %rsp
	call	d
	.p2align 4,,10
	.p2align 3
.L199:
	movq	%rbx, %rax
	andl	$3, %eax
	call	*0(%r13,%rax,8)
	movq	%rbx, %rax
	pxor	%xmm2, %xmm2
	movsd	.LC2(%rip), %xmm1
	mulsd	counter(%rip), %xmm1
	shrq	$2, %rax
	andl	$3, %eax
	addsd	(%r12,%rax,8), %xmm0
	movq	%rbx, %rax
	shrq	$4, %rbx
	andl	$7, %eax
	cvtsi2sdq	%rax, %xmm2
	addsd	%xmm2, %xmm1
	movsd	%xmm1, counter(%rip)
	subl	$1, %ebp
	jne	.L199
	call	bits
	movapd	%xmm1, %xmm0
	movq	%rax, %rdx
	call	bits
	addq	$8, %rsp
	popq	%rbx
	addq	%rdx, %rax
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	f_table, .-f_table
	.p2align 4
	.globl	f_exponent
	.type	f_exponent, @function
f_exponent:
	call	d
	movq	%rsi, %rdx
	call	bits
	shrq	%rdx
	shrq	$52, %rax
	movq	%rax, %rcx
	movabsq	$-9214356032908681207, %rax
	mulq	%rdx
	andl	$2047, %ecx
	subl	$1023, %ecx
	shrq	$9, %rdx
	movq	%rdx, %rax
	salq	$10, %rax
	subq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rsi
	addq	$1, %rsi
	salq	$52, %rsi
	movq	%rsi, %xmm1
	mulsd	%xmm1, %xmm0
	call	bits
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%ecx, %xmm0
	mulsd	.LC35(%rip), %xmm0
	movq	%rax, %rdx
	movslq	%ecx, %rcx
	addq	%rdx, %rcx
	cvttsd2sil	%xmm0, %eax
	cltq
	addq	%rcx, %rax
	ret
	.size	f_exponent, .-f_exponent
	.p2align 4
	.globl	f_constants
	.type	f_constants, @function
f_constants:
	call	d
	movsd	.LC36(%rip), %xmm1
	movq	%rsi, %rdi
	mulsd	%xmm0, %xmm1
	call	f
	mulss	.LC37(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	jmp	bits
	.size	f_constants, .-f_constants
	.p2align 4
	.globl	f_direct
	.type	f_direct, @function
f_direct:
	cvtss2sd	%xmm1, %xmm1
	mulsd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	%xmm3, %xmm3
	cvtsi2sdq	%rdi, %xmm0
	divsd	%xmm0, %xmm2
	subsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
	addsd	%xmm3, %xmm0
	ret
	.size	f_direct, .-f_direct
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
	.long	-1008730112
	.align 8
.LC16:
	.long	0
	.long	1105199104
	.align 8
.LC17:
	.long	0
	.long	1138753536
	.align 8
.LC18:
	.long	0
	.long	1106247680
	.align 8
.LC19:
	.long	0
	.long	-1074790400
	.align 8
.LC20:
	.long	0
	.long	1139802112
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

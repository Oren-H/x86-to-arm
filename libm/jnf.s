	.file	"jnf.c"
	.text
	.p2align 4
	.globl	jnf
	.type	jnf, @function
jnf:
	movd	%xmm0, %eax
	movl	%eax, %edx
	andl	$2147483647, %edx
	cmpl	$2139095040, %edx
	ja	.L50
	testl	%edi, %edi
	je	.L53
	pushq	%rbp
	shrl	$31, %eax
	leal	-1(%rdi), %ebp
	pushq	%rbx
	subq	$40, %rsp
	testl	%edi, %edi
	jns	.L5
	movl	%edi, %ebp
	xorps	.LC2(%rip), %xmm0
	xorl	$1, %eax
	notl	%ebp
.L5:
	testl	%ebp, %ebp
	je	.L54
	andl	%edi, %eax
	movl	%eax, %ebx
	testl	%edx, %edx
	je	.L26
	cmpl	$2139095040, %edx
	je	.L26
	pxor	%xmm2, %xmm2
	movss	.LC3(%rip), %xmm5
	movaps	%xmm0, %xmm3
	cvtsi2ssl	%ebp, %xmm2
	andps	%xmm5, %xmm3
	comiss	%xmm2, %xmm3
	jbe	.L45
	movaps	%xmm3, %xmm0
	movss	%xmm3, 12(%rsp)
	call	j0f@PLT
	movss	12(%rsp), %xmm3
	movss	%xmm0, 16(%rsp)
	movaps	%xmm3, %xmm0
	call	j1f@PLT
	movss	12(%rsp), %xmm3
	movss	16(%rsp), %xmm2
	xorl	%eax, %eax
	movaps	%xmm0, %xmm1
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L27:
	movaps	%xmm0, %xmm1
.L10:
	addl	$1, %eax
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%eax, %xmm0
	addss	%xmm0, %xmm0
	divss	%xmm3, %xmm0
	mulss	%xmm1, %xmm0
	subss	%xmm2, %xmm0
	movaps	%xmm1, %xmm2
	cmpl	%eax, %ebp
	jne	.L27
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L53:
	jmp	j0f@PLT
	.p2align 4,,10
	.p2align 3
.L50:
	ret
	.p2align 4,,10
	.p2align 3
.L26:
	pxor	%xmm0, %xmm0
.L7:
	testl	%ebx, %ebx
	je	.L1
	xorps	.LC2(%rip), %xmm0
.L1:
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	jmp	j1f@PLT
	.p2align 4,,10
	.p2align 3
.L45:
	cmpl	$897581055, %edx
	ja	.L11
	mulss	.LC4(%rip), %xmm3
	movl	$8, %edx
	movl	$2, %eax
	movss	.LC0(%rip), %xmm1
	cmpl	%edx, %ebp
	cmovle	%ebp, %edx
	addl	$2, %edx
	movaps	%xmm3, %xmm0
	.p2align 4,,10
	.p2align 3
.L12:
	mulss	%xmm3, %xmm0
	pxor	%xmm2, %xmm2
	cvtsi2ssl	%eax, %xmm2
	addl	$1, %eax
	mulss	%xmm2, %xmm1
	cmpl	%edx, %eax
	jne	.L12
	divss	%xmm1, %xmm0
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L11:
	movss	.LC0(%rip), %xmm6
	movaps	%xmm2, %xmm8
	movss	.LC5(%rip), %xmm10
	movl	$1, %eax
	movss	.LC6(%rip), %xmm11
	addss	%xmm6, %xmm8
	divss	%xmm3, %xmm10
	movaps	%xmm8, %xmm0
	addss	%xmm8, %xmm0
	divss	%xmm3, %xmm0
	movaps	%xmm0, %xmm4
	movaps	%xmm0, %xmm1
	movaps	%xmm0, %xmm9
	addss	%xmm10, %xmm4
	mulss	%xmm4, %xmm1
	subss	%xmm6, %xmm1
	comiss	%xmm1, %xmm11
	jbe	.L13
	.p2align 4,,10
	.p2align 3
.L15:
	addss	%xmm10, %xmm4
	movaps	%xmm1, %xmm7
	addl	$1, %eax
	movaps	%xmm4, %xmm1
	mulss	%xmm7, %xmm1
	subss	%xmm9, %xmm1
	movaps	%xmm7, %xmm9
	comiss	%xmm1, %xmm11
	ja	.L15
.L13:
	pxor	%xmm7, %xmm7
	.p2align 4,,10
	.p2align 3
.L16:
	pxor	%xmm1, %xmm1
	cvtsi2ssl	%eax, %xmm1
	addss	%xmm8, %xmm1
	addss	%xmm1, %xmm1
	divss	%xmm3, %xmm1
	subss	%xmm7, %xmm1
	movaps	%xmm6, %xmm7
	divss	%xmm1, %xmm7
	subl	$1, %eax
	jnb	.L16
	andps	%xmm5, %xmm0
	movss	%xmm2, 24(%rsp)
	movss	%xmm8, 20(%rsp)
	movss	%xmm3, 16(%rsp)
	movss	%xmm7, 12(%rsp)
	call	logf@PLT
	movss	20(%rsp), %xmm8
	movss	.LC7(%rip), %xmm1
	movss	12(%rsp), %xmm7
	movss	16(%rsp), %xmm3
	mulss	%xmm8, %xmm0
	movss	.LC0(%rip), %xmm6
	movss	24(%rsp), %xmm2
	comiss	%xmm0, %xmm1
	jbe	.L46
	movaps	%xmm7, %xmm0
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L30:
	pxor	%xmm2, %xmm2
	movaps	%xmm4, %xmm6
	cvtsi2ssl	%ebp, %xmm2
.L19:
	addss	%xmm2, %xmm2
	movaps	%xmm2, %xmm4
	mulss	%xmm6, %xmm4
	divss	%xmm3, %xmm4
	subss	%xmm0, %xmm4
	movaps	%xmm6, %xmm0
	subl	$1, %ebp
	jne	.L30
	movaps	%xmm7, %xmm1
	movaps	%xmm6, %xmm7
.L20:
	movaps	%xmm3, %xmm0
	movss	%xmm1, 24(%rsp)
	movss	%xmm7, 20(%rsp)
	movss	%xmm4, 28(%rsp)
	movss	%xmm3, 16(%rsp)
	call	j0f@PLT
	movss	16(%rsp), %xmm3
	movss	%xmm0, 12(%rsp)
	movaps	%xmm3, %xmm0
	call	j1f@PLT
	movss	12(%rsp), %xmm2
	movss	.LC3(%rip), %xmm5
	movss	20(%rsp), %xmm7
	movss	24(%rsp), %xmm1
	movaps	%xmm2, %xmm3
	andps	%xmm5, %xmm3
	andps	%xmm0, %xmm5
	comiss	%xmm5, %xmm3
	jb	.L48
	mulss	%xmm1, %xmm2
	movss	28(%rsp), %xmm4
	divss	%xmm4, %xmm2
	movaps	%xmm2, %xmm0
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L46:
	movaps	%xmm7, %xmm1
	movaps	%xmm6, %xmm4
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L55:
	divss	%xmm2, %xmm4
	divss	%xmm2, %xmm1
	movaps	%xmm4, %xmm7
	movaps	%xmm6, %xmm4
.L21:
	subl	$1, %ebp
	je	.L20
	pxor	%xmm2, %xmm2
	cvtsi2ssl	%ebp, %xmm2
.L17:
	addss	%xmm2, %xmm2
	mulss	%xmm4, %xmm2
	divss	%xmm3, %xmm2
	subss	%xmm7, %xmm2
	comiss	.LC8(%rip), %xmm2
	ja	.L55
	movaps	%xmm4, %xmm7
	movaps	%xmm2, %xmm4
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L48:
	mulss	%xmm1, %xmm0
	divss	%xmm7, %xmm0
	jmp	.L7
	.size	jnf, .-jnf
	.p2align 4
	.globl	ynf
	.type	ynf, @function
ynf:
	movd	%xmm0, %edx
	movaps	%xmm0, %xmm2
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$2139095040, %eax
	ja	.L67
	pushq	%rbp
	pushq	%rbx
	movl	%edi, %ebx
	subq	$24, %rsp
	testl	%edx, %edx
	jns	.L58
	testl	%eax, %eax
	je	.L58
	pxor	%xmm1, %xmm1
	divss	%xmm1, %xmm1
.L56:
	addq	$24, %rsp
	movaps	%xmm1, %xmm0
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L58:
	cmpl	$2139095040, %eax
	je	.L68
	movaps	%xmm2, %xmm0
	testl	%ebx, %ebx
	je	.L91
	movss	%xmm2, 4(%rsp)
	call	y1f@PLT
	testl	%ebx, %ebx
	movss	4(%rsp), %xmm2
	movaps	%xmm0, %xmm1
	js	.L92
	subl	$1, %ebx
	movss	%xmm0, 4(%rsp)
	movl	%ebx, %ebp
	je	.L56
	movss	%xmm0, 12(%rsp)
	movaps	%xmm2, %xmm0
	xorl	%ebx, %ebx
	movss	%xmm2, 8(%rsp)
	call	y0f@PLT
	movss	12(%rsp), %xmm1
	movss	8(%rsp), %xmm2
	movd	%xmm1, %eax
	movaps	%xmm1, %xmm3
	cmpl	$-8388608, %eax
	je	.L56
.L63:
	xorl	%eax, %eax
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L72:
	movaps	%xmm1, %xmm3
.L65:
	addl	$1, %eax
	pxor	%xmm1, %xmm1
	cvtsi2ssl	%eax, %xmm1
	addss	%xmm1, %xmm1
	divss	%xmm2, %xmm1
	mulss	%xmm3, %xmm1
	subss	%xmm0, %xmm1
	movaps	%xmm3, %xmm0
	cmpl	%eax, %ebp
	jle	.L64
	movd	%xmm1, %ecx
	cmpl	$-8388608, %ecx
	jne	.L72
.L64:
	testl	%ebx, %ebx
	je	.L56
	xorps	.LC2(%rip), %xmm1
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L67:
	ret
	.p2align 4,,10
	.p2align 3
.L92:
	movl	%ebx, %ebp
	xorps	.LC2(%rip), %xmm1
	xorl	$-1, %ebp
	je	.L56
	movss	%xmm0, 8(%rsp)
	movaps	%xmm2, %xmm0
	andl	$1, %ebx
	movss	%xmm2, 4(%rsp)
	call	y0f@PLT
	movss	8(%rsp), %xmm3
	movss	4(%rsp), %xmm2
	movd	%xmm3, %eax
	cmpl	$-8388608, %eax
	jne	.L63
	movaps	%xmm3, %xmm1
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L91:
	addq	$24, %rsp
	popq	%rbx
	popq	%rbp
	jmp	y0f@PLT
	.p2align 4,,10
	.p2align 3
.L68:
	pxor	%xmm1, %xmm1
	jmp	.L56
	.size	ynf, .-ynf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353216
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 16
.LC3:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC4:
	.long	1056964608
	.align 4
.LC5:
	.long	1073741824
	.align 4
.LC6:
	.long	1176256512
	.align 4
.LC7:
	.long	1118925184
	.align 4
.LC8:
	.long	1568669696
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

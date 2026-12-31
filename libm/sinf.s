	.file	"sinf.c"
	.text
	.p2align 4
	.globl	sinf
	.type	sinf, @function
sinf:
	movd	%xmm0, %edx
	subq	$24, %rsp
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$1061752794, %eax
	ja	.L2
	cmpl	$964689919, %eax
	ja	.L3
	andl	$2139095040, %edx
	movaps	%xmm0, %xmm1
	je	.L24
	addss	.LC1(%rip), %xmm1
.L5:
	movss	%xmm1, 8(%rsp)
.L1:
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	shrl	$31, %edx
	cmpl	$1081824209, %eax
	ja	.L7
	cvtss2sd	%xmm0, %xmm0
	cmpl	$1075235811, %eax
	ja	.L8
	testl	%edx, %edx
	je	.L9
	addsd	.LC2(%rip), %xmm0
	call	__musl_cosdf
	xorps	.LC3(%rip), %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L7:
	cmpl	$1088565717, %eax
	ja	.L12
	cvtss2sd	%xmm0, %xmm0
	cmpl	$1085271519, %eax
	ja	.L13
	testl	%edx, %edx
	je	.L14
	addsd	.LC6(%rip), %xmm0
	addq	$24, %rsp
	jmp	__musl_cosdf
	.p2align 4,,10
	.p2align 3
.L24:
	mulss	.LC0(%rip), %xmm1
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L3:
	addq	$24, %rsp
	cvtss2sd	%xmm0, %xmm0
	jmp	__musl_sindf
	.p2align 4,,10
	.p2align 3
.L12:
	cmpl	$2139095039, %eax
	jbe	.L17
	subss	%xmm0, %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L8:
	testl	%edx, %edx
	jne	.L25
	subsd	.LC4(%rip), %xmm0
	xorpd	.LC5(%rip), %xmm0
.L16:
	addq	$24, %rsp
	jmp	__musl_sindf
	.p2align 4,,10
	.p2align 3
.L9:
	subsd	.LC2(%rip), %xmm0
	addq	$24, %rsp
	jmp	__musl_cosdf
	.p2align 4,,10
	.p2align 3
.L17:
	leaq	8(%rsp), %rdi
	call	__musl_rem_pio2f
	movsd	8(%rsp), %xmm0
	andl	$3, %eax
	cmpl	$1, %eax
	je	.L18
	cmpl	$2, %eax
	je	.L19
	testl	%eax, %eax
	je	.L22
	call	__musl_cosdf
	xorps	.LC3(%rip), %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L25:
	addsd	.LC4(%rip), %xmm0
	xorpd	.LC5(%rip), %xmm0
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L14:
	subsd	.LC6(%rip), %xmm0
	call	__musl_cosdf
	xorps	.LC3(%rip), %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L18:
	call	__musl_cosdf
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L13:
	testl	%edx, %edx
	je	.L15
	addsd	.LC7(%rip), %xmm0
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L19:
	xorpd	.LC5(%rip), %xmm0
.L22:
	call	__musl_sindf
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L15:
	subsd	.LC7(%rip), %xmm0
	jmp	.L16
	.size	sinf, .-sinf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	58720256
	.align 4
.LC1:
	.long	2071986176
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	1413754136
	.long	1073291771
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC4:
	.long	1413754136
	.long	1074340347
	.section	.rodata.cst16
	.align 16
.LC5:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC6:
	.long	2134057426
	.long	1074977148
	.align 8
.LC7:
	.long	1413754136
	.long	1075388923
	.hidden	__musl_rem_pio2f
	.hidden	__musl_sindf
	.hidden	__musl_cosdf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

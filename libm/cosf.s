	.file	"cosf.c"
	.text
	.p2align 4
	.globl	cosf
	.type	cosf, @function
cosf:
	movd	%xmm0, %edx
	subq	$24, %rsp
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$1061752794, %eax
	ja	.L2
	cmpl	$964689919, %eax
	ja	.L3
	addss	.LC1(%rip), %xmm0
	movss	%xmm0, 8(%rsp)
	movss	.LC0(%rip), %xmm0
.L1:
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	shrl	$31, %edx
	cmpl	$1081824209, %eax
	ja	.L5
	cvtss2sd	%xmm0, %xmm0
	cmpl	$1075235811, %eax
	ja	.L22
	testl	%edx, %edx
	je	.L9
	addsd	.LC4(%rip), %xmm0
	addq	$24, %rsp
	jmp	__musl_sindf
	.p2align 4,,10
	.p2align 3
.L5:
	cmpl	$1088565717, %eax
	ja	.L10
	cmpl	$1085271519, %eax
	ja	.L23
	testl	%edx, %edx
	je	.L14
	xorps	.LC3(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	subsd	.LC6(%rip), %xmm0
	addq	$24, %rsp
	jmp	__musl_sindf
	.p2align 4,,10
	.p2align 3
.L3:
	addq	$24, %rsp
	cvtss2sd	%xmm0, %xmm0
	jmp	__musl_cosdf
	.p2align 4,,10
	.p2align 3
.L10:
	cmpl	$2139095039, %eax
	jbe	.L15
	subss	%xmm0, %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L22:
	testl	%edx, %edx
	jne	.L24
	subsd	.LC2(%rip), %xmm0
.L20:
	call	__musl_cosdf
	xorps	.LC3(%rip), %xmm0
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	movsd	.LC4(%rip), %xmm1
	addq	$24, %rsp
	subsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	jmp	__musl_sindf
	.p2align 4,,10
	.p2align 3
.L15:
	leaq	8(%rsp), %rdi
	call	__musl_rem_pio2f
	movsd	8(%rsp), %xmm0
	andl	$3, %eax
	cmpl	$1, %eax
	je	.L16
	cmpl	$2, %eax
	je	.L20
	testl	%eax, %eax
	jne	.L18
	call	__musl_cosdf
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L24:
	addsd	.LC2(%rip), %xmm0
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L14:
	cvtss2sd	%xmm0, %xmm0
	subsd	.LC6(%rip), %xmm0
	addq	$24, %rsp
	jmp	__musl_sindf
	.p2align 4,,10
	.p2align 3
.L16:
	xorpd	.LC7(%rip), %xmm0
	call	__musl_sindf
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L23:
	cvtss2sd	%xmm0, %xmm0
	testl	%edx, %edx
	je	.L12
	addsd	.LC5(%rip), %xmm0
.L13:
	addq	$24, %rsp
	jmp	__musl_cosdf
	.p2align 4,,10
	.p2align 3
.L12:
	subsd	.LC5(%rip), %xmm0
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L18:
	call	__musl_sindf
	jmp	.L1
	.size	cosf, .-cosf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353216
	.align 4
.LC1:
	.long	2071986176
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	1413754136
	.long	1074340347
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
	.long	1073291771
	.align 8
.LC5:
	.long	1413754136
	.long	1075388923
	.align 8
.LC6:
	.long	2134057426
	.long	1074977148
	.section	.rodata.cst16
	.align 16
.LC7:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.hidden	__musl_rem_pio2f
	.hidden	__musl_cosdf
	.hidden	__musl_sindf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

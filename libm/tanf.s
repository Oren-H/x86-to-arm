	.file	"tanf.c"
	.text
	.p2align 4
	.globl	tanf
	.type	tanf, @function
tanf:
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
	je	.L22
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
.L16:
	movl	$1, %edi
	addq	$24, %rsp
	jmp	__musl_tandf
	.p2align 4,,10
	.p2align 3
.L7:
	cmpl	$1088565717, %eax
	ja	.L13
	cvtss2sd	%xmm0, %xmm0
	cmpl	$1085271519, %eax
	ja	.L14
	testl	%edx, %edx
	je	.L15
	addsd	.LC4(%rip), %xmm0
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L22:
	mulss	.LC0(%rip), %xmm1
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L3:
	xorl	%edi, %edi
	addq	$24, %rsp
	cvtss2sd	%xmm0, %xmm0
	jmp	__musl_tandf
	.p2align 4,,10
	.p2align 3
.L8:
	testl	%edx, %edx
	je	.L11
	addsd	.LC3(%rip), %xmm0
.L18:
	xorl	%edi, %edi
	addq	$24, %rsp
	jmp	__musl_tandf
	.p2align 4,,10
	.p2align 3
.L13:
	cmpl	$2139095039, %eax
	jbe	.L19
	subss	%xmm0, %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L11:
	subsd	.LC3(%rip), %xmm0
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L14:
	testl	%edx, %edx
	je	.L17
	addsd	.LC5(%rip), %xmm0
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L9:
	subsd	.LC2(%rip), %xmm0
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L19:
	leaq	8(%rsp), %rdi
	call	__musl_rem_pio2f
	movsd	8(%rsp), %xmm0
	andl	$1, %eax
	movl	%eax, %edi
	call	__musl_tandf
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L17:
	subsd	.LC5(%rip), %xmm0
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L15:
	subsd	.LC4(%rip), %xmm0
	jmp	.L16
	.size	tanf, .-tanf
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
	.align 8
.LC3:
	.long	1413754136
	.long	1074340347
	.align 8
.LC4:
	.long	2134057426
	.long	1074977148
	.align 8
.LC5:
	.long	1413754136
	.long	1075388923
	.hidden	__musl_rem_pio2f
	.hidden	__musl_tandf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

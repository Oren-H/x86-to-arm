	.file	"asinf.c"
	.text
	.p2align 4
	.globl	asinf
	.type	asinf, @function
asinf:
	movd	%xmm0, %edx
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$1065353215, %eax
	jbe	.L2
	cmpl	$1065353216, %eax
	je	.L8
	movaps	%xmm0, %xmm1
	subss	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1056964607, %eax
	ja	.L5
	subl	$8388608, %eax
	cmpl	$956301311, %eax
	ja	.L9
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	movss	.LC7(%rip), %xmm3
	andps	.LC8(%rip), %xmm0
	pxor	%xmm2, %xmm2
	movaps	%xmm3, %xmm1
	subss	%xmm0, %xmm1
	mulss	.LC9(%rip), %xmm1
	movss	.LC3(%rip), %xmm0
	mulss	%xmm1, %xmm0
	cvtss2sd	%xmm1, %xmm2
	sqrtsd	%xmm2, %xmm2
	subss	.LC4(%rip), %xmm0
	mulss	%xmm1, %xmm0
	addss	.LC5(%rip), %xmm0
	mulss	%xmm1, %xmm0
	mulss	.LC6(%rip), %xmm1
	addss	%xmm3, %xmm1
	divss	%xmm1, %xmm0
	movsd	.LC0(%rip), %xmm1
	cvtss2sd	%xmm0, %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm2, %xmm0
	addsd	%xmm0, %xmm0
	subsd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	testl	%edx, %edx
	jns	.L1
	xorps	.LC10(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	cvtss2sd	%xmm0, %xmm0
	mulsd	.LC0(%rip), %xmm0
	addsd	.LC1(%rip), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	movaps	%xmm0, %xmm2
	movss	.LC3(%rip), %xmm1
	mulss	%xmm0, %xmm2
	mulss	%xmm2, %xmm1
	subss	.LC4(%rip), %xmm1
	mulss	%xmm2, %xmm1
	addss	.LC5(%rip), %xmm1
	mulss	%xmm2, %xmm1
	mulss	.LC6(%rip), %xmm2
	addss	.LC7(%rip), %xmm2
	divss	%xmm2, %xmm1
	mulss	%xmm0, %xmm1
	addss	%xmm1, %xmm0
	ret
	.size	asinf, .-asinf
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	1413754136
	.long	1073291771
	.align 8
.LC1:
	.long	0
	.long	946864128
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC3:
	.long	-1139944597
	.align 4
.LC4:
	.long	1026495418
	.align 4
.LC5:
	.long	1042983541
	.align 4
.LC6:
	.long	-1087052370
	.align 4
.LC7:
	.long	1065353216
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC8:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC9:
	.long	1056964608
	.section	.rodata.cst16
	.align 16
.LC10:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"hypotf.c"
	.text
	.p2align 4
	.globl	hypotf
	.type	hypotf, @function
hypotf:
	movd	%xmm0, %eax
	movd	%xmm1, %edx
	andl	$2147483647, %eax
	andl	$2147483647, %edx
	cmpl	%edx, %eax
	jb	.L2
	movl	%edx, %ecx
	movl	%eax, %edx
	movl	%ecx, %eax
.L2:
	movd	%edx, %xmm1
	movd	%eax, %xmm0
	cmpl	$2139095040, %eax
	je	.L1
	testl	%eax, %eax
	je	.L4
	cmpl	$2139095039, %edx
	ja	.L4
	movl	%edx, %ecx
	subl	%eax, %ecx
	cmpl	$209715199, %ecx
	ja	.L4
	cmpl	$1568669695, %edx
	ja	.L13
	movss	.LC1(%rip), %xmm2
	cmpl	$562036735, %eax
	ja	.L7
	movss	.LC0(%rip), %xmm2
	mulss	%xmm2, %xmm1
	mulss	%xmm2, %xmm0
	movss	.LC2(%rip), %xmm2
.L7:
	cvtss2sd	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm0
	mulsd	%xmm1, %xmm1
	mulsd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	sqrtss	%xmm0, %xmm0
	mulss	%xmm2, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	addss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	movss	.LC2(%rip), %xmm2
	mulss	%xmm2, %xmm1
	mulss	%xmm2, %xmm0
	movss	.LC0(%rip), %xmm2
	jmp	.L7
	.size	hypotf, .-hypotf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1820327936
	.align 4
.LC1:
	.long	1065353216
	.align 4
.LC2:
	.long	310378496
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

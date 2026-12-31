	.file	"cbrtf.c"
	.text
	.p2align 4
	.globl	cbrtf
	.type	cbrtf, @function
cbrtf:
	movd	%xmm0, %eax
	movl	%eax, %edx
	andl	$2147483647, %edx
	cmpl	$2139095039, %edx
	ja	.L9
	testl	$2139095040, %eax
	je	.L10
	movl	$2863311531, %ecx
	imulq	%rcx, %rdx
	shrq	$33, %rdx
	addl	$709958130, %edx
.L5:
	andl	$-2147483648, %eax
	pxor	%xmm2, %xmm2
	pxor	%xmm1, %xmm1
	orl	%edx, %eax
	cvtss2sd	%xmm0, %xmm1
	movapd	%xmm1, %xmm3
	movd	%eax, %xmm5
	addsd	%xmm1, %xmm3
	cvtss2sd	%xmm5, %xmm2
	movapd	%xmm2, %xmm4
	mulsd	%xmm2, %xmm4
	movapd	%xmm3, %xmm0
	mulsd	%xmm2, %xmm4
	addsd	%xmm4, %xmm0
	mulsd	%xmm2, %xmm0
	movapd	%xmm1, %xmm2
	addsd	%xmm4, %xmm2
	addsd	%xmm4, %xmm2
	divsd	%xmm2, %xmm0
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm2
	addsd	%xmm2, %xmm3
	addsd	%xmm2, %xmm1
	mulsd	%xmm0, %xmm3
	addsd	%xmm2, %xmm1
	divsd	%xmm1, %xmm3
	cvtsd2ss	%xmm3, %xmm3
.L1:
	movaps	%xmm3, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	movaps	%xmm0, %xmm3
	testl	%edx, %edx
	je	.L1
	movss	.LC0(%rip), %xmm6
	movl	$2863311531, %ecx
	mulss	%xmm0, %xmm6
	movd	%xmm6, %eax
	movl	%eax, %edx
	andl	$2147483647, %edx
	imulq	%rcx, %rdx
	shrq	$33, %rdx
	addl	$642849266, %edx
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L9:
	movaps	%xmm0, %xmm3
	addss	%xmm0, %xmm3
	movaps	%xmm3, %xmm0
	ret
	.size	cbrtf, .-cbrtf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1266679808
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

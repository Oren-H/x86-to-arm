	.file	"exp2f.c"
	.text
	.p2align 4
	.globl	exp2f
	.type	exp2f, @function
exp2f:
	movd	%xmm0, %edx
	pxor	%xmm1, %xmm1
	movl	%edx, %eax
	cvtss2sd	%xmm0, %xmm1
	shrl	$20, %eax
	andl	$2047, %eax
	cmpl	$1071, %eax
	ja	.L13
.L2:
	movsd	256+__musl_exp2f_data(%rip), %xmm2
	leaq	__musl_exp2f_data(%rip), %rdx
	movapd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movq	%xmm0, %rax
	subsd	%xmm2, %xmm0
	movsd	280+__musl_exp2f_data(%rip), %xmm2
	movq	%rax, %rcx
	salq	$47, %rax
	andl	$31, %ecx
	subsd	%xmm0, %xmm1
	movsd	264+__musl_exp2f_data(%rip), %xmm0
	addq	(%rdx,%rcx,8), %rax
	movq	%rax, %xmm3
	mulsd	%xmm1, %xmm2
	mulsd	%xmm1, %xmm0
	addsd	.LC2(%rip), %xmm2
	mulsd	%xmm1, %xmm1
	addsd	272+__musl_exp2f_data(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	mulsd	%xmm3, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	cmpl	$-8388608, %edx
	je	.L8
	cmpl	$2039, %eax
	ja	.L14
	pxor	%xmm2, %xmm2
	comiss	%xmm2, %xmm0
	ja	.L15
	movss	.LC1(%rip), %xmm2
	comiss	%xmm0, %xmm2
	jb	.L2
	xorl	%edi, %edi
	jmp	__musl_math_uflowf
	.p2align 4,,10
	.p2align 3
.L15:
	xorl	%edi, %edi
	jmp	__musl_math_oflowf
	.p2align 4,,10
	.p2align 3
.L14:
	addss	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	pxor	%xmm0, %xmm0
	ret
	.size	exp2f, .-exp2f
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	-1021968384
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.hidden	__musl_math_oflowf
	.hidden	__musl_math_uflowf
	.hidden	__musl_exp2f_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

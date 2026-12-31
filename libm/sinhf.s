	.file	"sinhf.c"
	.text
	.p2align 4
	.globl	sinhf
	.type	sinhf, @function
sinhf:
	pushq	%rbx
	movd	%xmm0, %ebx
	movaps	%xmm0, %xmm2
	subq	$16, %rsp
	movss	.LC1(%rip), %xmm1
	testl	%ebx, %ebx
	js	.L2
	movss	.LC0(%rip), %xmm1
.L2:
	andl	$2147483647, %ebx
	movss	%xmm2, 8(%rsp)
	movd	%ebx, %xmm0
	cmpl	$1118925334, %ebx
	ja	.L3
	movss	%xmm1, 12(%rsp)
	call	expm1f@PLT
	cmpl	$1065353215, %ebx
	movss	12(%rsp), %xmm1
	ja	.L4
	movss	8(%rsp), %xmm2
	cmpl	$964689919, %ebx
	jbe	.L1
	movaps	%xmm0, %xmm3
	movaps	%xmm0, %xmm2
	mulss	%xmm0, %xmm3
	addss	%xmm0, %xmm2
	addss	.LC2(%rip), %xmm0
	divss	%xmm0, %xmm3
	subss	%xmm3, %xmm2
	mulss	%xmm1, %xmm2
.L1:
	addq	$16, %rsp
	movaps	%xmm2, %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	movss	.LC2(%rip), %xmm3
	movaps	%xmm0, %xmm2
	addq	$16, %rsp
	popq	%rbx
	addss	%xmm0, %xmm3
	divss	%xmm3, %xmm2
	addss	%xmm0, %xmm2
	mulss	%xmm1, %xmm2
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	addss	%xmm1, %xmm1
	addq	$16, %rsp
	popq	%rbx
	jmp	__musl_expo2f
	.size	sinhf, .-sinhf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1056964608
	.align 4
.LC1:
	.long	-1090519040
	.align 4
.LC2:
	.long	1065353216
	.hidden	__musl_expo2f
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

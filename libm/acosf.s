	.file	"acosf.c"
	.text
	.p2align 4
	.globl	acosf
	.type	acosf, @function
acosf:
	movd	%xmm0, %edx
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$1065353215, %eax
	jbe	.L2
	cmpl	$1065353216, %eax
	je	.L10
	movaps	%xmm0, %xmm1
	pxor	%xmm2, %xmm2
	subss	%xmm0, %xmm1
	divss	%xmm1, %xmm2
.L1:
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1056964607, %eax
	ja	.L5
	movss	.LC2(%rip), %xmm2
	cmpl	$847249408, %eax
	jbe	.L1
	movaps	%xmm0, %xmm3
	movss	.LC3(%rip), %xmm1
	mulss	%xmm0, %xmm3
	mulss	%xmm3, %xmm1
	subss	.LC4(%rip), %xmm1
	mulss	%xmm3, %xmm1
	addss	.LC5(%rip), %xmm1
	mulss	%xmm3, %xmm1
	mulss	.LC6(%rip), %xmm3
	addss	.LC7(%rip), %xmm3
	divss	%xmm3, %xmm1
	movss	.LC8(%rip), %xmm3
	mulss	%xmm0, %xmm1
	subss	%xmm1, %xmm3
	subss	%xmm3, %xmm0
	subss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	testl	%edx, %edx
	js	.L11
	movss	.LC7(%rip), %xmm5
	movss	.LC3(%rip), %xmm2
	movss	.LC6(%rip), %xmm4
	movaps	%xmm5, %xmm1
	subss	%xmm0, %xmm1
	mulss	.LC9(%rip), %xmm1
	movaps	%xmm1, %xmm0
	sqrtss	%xmm1, %xmm1
	mulss	%xmm0, %xmm2
	subss	.LC4(%rip), %xmm2
	mulss	%xmm0, %xmm4
	movd	%xmm1, %eax
	andl	$-4096, %eax
	mulss	%xmm0, %xmm2
	movd	%eax, %xmm3
	addss	.LC5(%rip), %xmm2
	addss	%xmm5, %xmm4
	mulss	%xmm0, %xmm2
	divss	%xmm4, %xmm2
	movaps	%xmm3, %xmm4
	mulss	%xmm3, %xmm4
	subss	%xmm4, %xmm0
	mulss	%xmm1, %xmm2
	addss	%xmm3, %xmm1
	divss	%xmm1, %xmm0
	addss	%xmm0, %xmm2
	addss	%xmm3, %xmm2
	addss	%xmm2, %xmm2
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	pxor	%xmm2, %xmm2
	testl	%edx, %edx
	jns	.L1
	movss	.LC0(%rip), %xmm2
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movss	.LC7(%rip), %xmm3
	movss	.LC3(%rip), %xmm1
	addss	%xmm3, %xmm0
	mulss	.LC9(%rip), %xmm0
	mulss	%xmm0, %xmm1
	movaps	%xmm0, %xmm2
	subss	.LC4(%rip), %xmm1
	sqrtss	%xmm2, %xmm2
	mulss	%xmm0, %xmm1
	addss	.LC5(%rip), %xmm1
	mulss	%xmm0, %xmm1
	mulss	.LC6(%rip), %xmm0
	addss	%xmm3, %xmm0
	divss	%xmm0, %xmm1
	mulss	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
	subss	.LC8(%rip), %xmm0
	addss	%xmm2, %xmm0
	movss	.LC2(%rip), %xmm2
	subss	%xmm0, %xmm2
	addss	%xmm2, %xmm2
	jmp	.L1
	.size	acosf, .-acosf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1078530010
	.align 4
.LC2:
	.long	1070141402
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
	.align 4
.LC8:
	.long	866263400
	.align 4
.LC9:
	.long	1056964608
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

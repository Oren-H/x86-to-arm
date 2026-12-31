	.file	"log1pf.c"
	.text
	.p2align 4
	.globl	log1pf
	.type	log1pf, @function
log1pf:
	movd	%xmm0, %eax
	movaps	%xmm0, %xmm2
	leal	-1054086096(%rax), %edx
	cmpl	$1093397551, %edx
	jbe	.L2
	cmpl	$-1082130433, %eax
	jbe	.L3
	movss	.LC1(%rip), %xmm0
	ucomiss	%xmm0, %xmm2
	jp	.L4
	jne	.L4
	pxor	%xmm1, %xmm1
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$2139095039, %eax
	ja	.L8
.L10:
	movss	.LC2(%rip), %xmm1
	movaps	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	addss	%xmm1, %xmm3
	movd	%xmm3, %eax
	addl	$4913933, %eax
	movl	%eax, %edx
	shrl	$23, %edx
	subl	$127, %edx
	cmpl	$24, %edx
	jg	.L11
	movaps	%xmm3, %xmm4
	cmpl	$1, %edx
	jle	.L12
	subss	%xmm2, %xmm4
	movaps	%xmm1, %xmm0
	subss	%xmm4, %xmm0
.L13:
	divss	%xmm3, %xmm0
.L11:
	pxor	%xmm4, %xmm4
	movss	.LC3(%rip), %xmm7
	andl	$8388607, %eax
	cvtsi2ssl	%edx, %xmm4
	addl	$1060439283, %eax
	movd	%eax, %xmm2
	subss	%xmm1, %xmm2
	mulss	%xmm4, %xmm7
	mulss	.LC4(%rip), %xmm4
	addss	%xmm0, %xmm7
.L9:
	movss	.LC5(%rip), %xmm0
	movaps	%xmm2, %xmm5
	movss	.LC7(%rip), %xmm1
	movss	.LC6(%rip), %xmm3
	addss	%xmm2, %xmm0
	mulss	%xmm2, %xmm3
	divss	%xmm0, %xmm5
	mulss	%xmm2, %xmm3
	movaps	%xmm5, %xmm6
	mulss	%xmm5, %xmm6
	movaps	%xmm6, %xmm0
	mulss	%xmm6, %xmm0
	mulss	%xmm0, %xmm1
	addss	.LC8(%rip), %xmm1
	mulss	%xmm0, %xmm1
	mulss	.LC9(%rip), %xmm0
	addss	.LC10(%rip), %xmm0
	mulss	%xmm6, %xmm0
	addss	%xmm0, %xmm1
	addss	%xmm3, %xmm1
	mulss	%xmm5, %xmm1
	movaps	%xmm1, %xmm0
	addss	%xmm7, %xmm0
	subss	%xmm3, %xmm0
	addss	%xmm2, %xmm0
	addss	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	leal	(%rax,%rax), %edx
	cmpl	$1728053247, %edx
	jbe	.L19
	cmpl	$-1097468391, %eax
	ja	.L10
	pxor	%xmm4, %xmm4
	movaps	%xmm4, %xmm7
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L19:
	testl	$2139095040, %eax
	jne	.L8
	mulss	%xmm0, %xmm0
	movss	%xmm0, -4(%rsp)
.L8:
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	subss	%xmm2, %xmm2
	pxor	%xmm1, %xmm1
	movaps	%xmm2, %xmm0
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	subss	%xmm1, %xmm4
	subss	%xmm4, %xmm2
	movaps	%xmm2, %xmm0
	jmp	.L13
	.size	log1pf, .-log1pf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	-1082130432
	.align 4
.LC2:
	.long	1065353216
	.align 4
.LC3:
	.long	924317649
	.align 4
.LC4:
	.long	1060204928
	.align 4
.LC5:
	.long	1073741824
	.align 4
.LC6:
	.long	1056964608
	.align 4
.LC7:
	.long	1048092198
	.align 4
.LC8:
	.long	1053609491
	.align 4
.LC9:
	.long	1049749998
	.align 4
.LC10:
	.long	1059760810
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"log10f.c"
	.text
	.p2align 4
	.globl	log10f
	.type	log10f, @function
log10f:
	movd	%xmm0, %eax
	leal	-8388608(%rax), %edx
	cmpl	$2139095039, %edx
	jbe	.L2
	movl	%eax, %ecx
	addl	%ecx, %ecx
	je	.L11
	testl	%eax, %eax
	js	.L12
	mulss	.LC2(%rip), %xmm0
	movl	$-25, %ecx
	movd	%xmm0, %eax
.L6:
	addl	$4913933, %eax
	movss	.LC4(%rip), %xmm1
	movss	.LC5(%rip), %xmm4
	movl	%eax, %edx
	shrl	$23, %eax
	andl	$8388607, %edx
	leal	-127(%rcx,%rax), %eax
	leal	1060439283(%rdx), %edi
	movd	%edi, %xmm0
	subss	.LC3(%rip), %xmm0
	addss	%xmm0, %xmm1
	movaps	%xmm0, %xmm5
	movaps	%xmm0, %xmm3
	mulss	%xmm0, %xmm4
	divss	%xmm1, %xmm5
	movss	.LC6(%rip), %xmm1
	mulss	%xmm0, %xmm4
	subss	%xmm4, %xmm3
	movd	%xmm3, %esi
	andl	$-4096, %esi
	movd	%esi, %xmm3
	subss	%xmm3, %xmm0
	subss	%xmm4, %xmm0
	movaps	%xmm5, %xmm6
	mulss	%xmm5, %xmm6
	movaps	%xmm6, %xmm2
	mulss	%xmm6, %xmm2
	mulss	%xmm2, %xmm1
	addss	.LC7(%rip), %xmm1
	mulss	%xmm2, %xmm1
	mulss	.LC8(%rip), %xmm2
	addss	.LC9(%rip), %xmm2
	mulss	%xmm6, %xmm2
	addss	%xmm2, %xmm1
	pxor	%xmm2, %xmm2
	cvtsi2ssl	%eax, %xmm2
	addss	%xmm4, %xmm1
	movss	.LC11(%rip), %xmm4
	mulss	%xmm2, %xmm4
	mulss	%xmm5, %xmm1
	mulss	.LC13(%rip), %xmm2
	addss	%xmm0, %xmm1
	movaps	%xmm3, %xmm0
	addss	%xmm1, %xmm0
	mulss	.LC10(%rip), %xmm0
	addss	%xmm4, %xmm0
	movss	.LC12(%rip), %xmm4
	mulss	%xmm4, %xmm1
	mulss	%xmm4, %xmm3
	addss	%xmm1, %xmm0
	addss	%xmm3, %xmm0
	addss	%xmm2, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$2139095039, %eax
	ja	.L1
	pxor	%xmm0, %xmm0
	cmpl	$1065353216, %eax
	je	.L1
	xorl	%ecx, %ecx
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L11:
	movaps	%xmm0, %xmm1
	mulss	%xmm0, %xmm1
	movss	.LC1(%rip), %xmm0
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	subss	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	divss	%xmm1, %xmm0
	ret
	.size	log10f, .-log10f
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	-1082130432
	.align 4
.LC2:
	.long	1275068416
	.align 4
.LC3:
	.long	1065353216
	.align 4
.LC4:
	.long	1073741824
	.align 4
.LC5:
	.long	1056964608
	.align 4
.LC6:
	.long	1048092198
	.align 4
.LC7:
	.long	1053609491
	.align 4
.LC8:
	.long	1049749998
	.align 4
.LC9:
	.long	1059760810
	.align 4
.LC10:
	.long	-1207637287
	.align 4
.LC11:
	.long	894707675
	.align 4
.LC12:
	.long	1054760960
	.align 4
.LC13:
	.long	1050288256
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

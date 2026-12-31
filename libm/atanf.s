	.file	"atanf.c"
	.text
	.p2align 4
	.globl	atanf
	.type	atanf, @function
atanf:
	movd	%xmm0, %edx
	movl	%edx, %eax
	movl	%edx, %ecx
	andl	$2147483647, %eax
	shrl	$31, %ecx
	cmpl	$1283457023, %eax
	jbe	.L2
	ucomiss	%xmm0, %xmm0
	jp	.L1
	movss	.LC0(%rip), %xmm0
	testl	%ecx, %ecx
	je	.L1
	movss	.LC1(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1054867455, %eax
	ja	.L5
	cmpl	$964689919, %eax
	ja	.L6
	andl	$2139095040, %edx
	je	.L15
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	andps	.LC9(%rip), %xmm0
	cmpl	$1066926079, %eax
	jbe	.L16
	cmpl	$1075576831, %eax
	ja	.L10
	movss	.LC12(%rip), %xmm1
	movaps	%xmm0, %xmm2
	movss	.LC5(%rip), %xmm5
	mulss	%xmm1, %xmm0
	subss	%xmm1, %xmm2
	addss	.LC10(%rip), %xmm0
	divss	%xmm0, %xmm2
	movss	.LC6(%rip), %xmm0
.L9:
	movaps	%xmm2, %xmm3
	movss	.LC15(%rip), %xmm1
	mulss	%xmm2, %xmm3
	movaps	%xmm3, %xmm4
	mulss	%xmm3, %xmm4
	mulss	%xmm4, %xmm1
	addss	.LC16(%rip), %xmm1
	mulss	%xmm4, %xmm1
	addss	.LC17(%rip), %xmm1
	mulss	%xmm3, %xmm1
	movss	.LC18(%rip), %xmm3
	mulss	%xmm4, %xmm3
	subss	.LC19(%rip), %xmm3
	mulss	%xmm4, %xmm3
	addss	%xmm3, %xmm1
	mulss	%xmm2, %xmm1
	subss	%xmm5, %xmm1
	subss	%xmm2, %xmm1
	subss	%xmm1, %xmm0
	testl	%ecx, %ecx
	je	.L1
	xorps	.LC14(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	movaps	%xmm0, %xmm2
	movss	.LC15(%rip), %xmm1
	mulss	%xmm0, %xmm2
	movaps	%xmm2, %xmm3
	mulss	%xmm2, %xmm3
	mulss	%xmm3, %xmm1
	addss	.LC16(%rip), %xmm1
	mulss	%xmm3, %xmm1
	addss	.LC17(%rip), %xmm1
	mulss	%xmm2, %xmm1
	movss	.LC18(%rip), %xmm2
	mulss	%xmm3, %xmm2
	subss	.LC19(%rip), %xmm2
	mulss	%xmm3, %xmm2
	addss	%xmm2, %xmm1
	mulss	%xmm0, %xmm1
	subss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	cmpl	$1060110335, %eax
	ja	.L8
	movaps	%xmm0, %xmm2
	movss	.LC2(%rip), %xmm5
	addss	%xmm0, %xmm2
	addss	.LC11(%rip), %xmm0
	subss	.LC10(%rip), %xmm2
	divss	%xmm0, %xmm2
	movss	.LC3(%rip), %xmm0
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L10:
	movss	.LC13(%rip), %xmm2
	movss	.LC4(%rip), %xmm5
	divss	%xmm0, %xmm2
	movss	.LC0(%rip), %xmm0
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L8:
	movss	.LC10(%rip), %xmm1
	movaps	%xmm0, %xmm2
	movss	.LC7(%rip), %xmm5
	addss	%xmm1, %xmm0
	subss	%xmm1, %xmm2
	divss	%xmm0, %xmm2
	movss	.LC8(%rip), %xmm0
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L15:
	movaps	%xmm0, %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, -4(%rsp)
	ret
	.size	atanf, .-atanf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1070141402
	.align 4
.LC1:
	.long	-1077342246
	.align 4
.LC2:
	.long	833369961
	.align 4
.LC3:
	.long	1055744824
	.align 4
.LC4:
	.long	866263400
	.align 4
.LC5:
	.long	856952756
	.align 4
.LC6:
	.long	1065064542
	.align 4
.LC7:
	.long	857874792
	.align 4
.LC8:
	.long	1061752794
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC9:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC10:
	.long	1065353216
	.align 4
.LC11:
	.long	1073741824
	.align 4
.LC12:
	.long	1069547520
	.align 4
.LC13:
	.long	-1082130432
	.section	.rodata.cst16
	.align 16
.LC14:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC15:
	.long	1031580709
	.align 4
.LC16:
	.long	1041364237
	.align 4
.LC17:
	.long	1051372201
	.align 4
.LC18:
	.long	-1109781945
	.align 4
.LC19:
	.long	1045219992
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

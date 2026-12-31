	.file	"asin.c"
	.text
	.p2align 4
	.type	R, @function
R:
	movapd	%xmm0, %xmm2
	movsd	.LC0(%rip), %xmm0
	movsd	.LC6(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC1(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC7(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	subsd	.LC2(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	addsd	.LC8(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC3(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC9(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	subsd	.LC4(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	addsd	.LC10(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC5(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	divsd	%xmm1, %xmm0
	ret
	.size	R, .-R
	.p2align 4
	.globl	asin
	.type	asin, @function
asin:
	movq	%xmm0, %rdx
	movq	%rdx, %rcx
	shrq	$32, %rcx
	movl	%ecx, %eax
	andl	$2147483647, %eax
	cmpl	$1072693247, %eax
	jbe	.L4
	subl	$1072693248, %eax
	orl	%edx, %eax
	je	.L11
	movapd	%xmm0, %xmm1
	pxor	%xmm3, %xmm3
	subsd	%xmm0, %xmm1
	divsd	%xmm1, %xmm3
.L3:
	movapd	%xmm3, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	cmpl	$1071644671, %eax
	ja	.L7
	subl	$1048576, %eax
	movapd	%xmm0, %xmm3
	cmpl	$1044381695, %eax
	jbe	.L3
	mulsd	%xmm0, %xmm0
	call	R
	mulsd	%xmm3, %xmm0
	addsd	%xmm0, %xmm3
	movapd	%xmm3, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	andpd	.LC14(%rip), %xmm0
	movsd	.LC10(%rip), %xmm3
	subsd	%xmm0, %xmm3
	mulsd	.LC15(%rip), %xmm3
	movapd	%xmm3, %xmm4
	movapd	%xmm3, %xmm0
	sqrtsd	%xmm4, %xmm4
	call	R
	cmpl	$1072640818, %eax
	ja	.L12
	movapd	%xmm4, %xmm2
	movq	%xmm4, %rsi
	movabsq	$-4294967296, %rax
	addsd	%xmm4, %xmm2
	andq	%rsi, %rax
	movq	%rax, %xmm1
	addsd	%xmm1, %xmm4
	mulsd	%xmm0, %xmm2
	movapd	%xmm1, %xmm0
	mulsd	%xmm1, %xmm0
	addsd	%xmm1, %xmm1
	subsd	%xmm0, %xmm3
	movsd	.LC16(%rip), %xmm0
	divsd	%xmm4, %xmm3
	addsd	%xmm3, %xmm3
	subsd	%xmm3, %xmm0
	subsd	%xmm0, %xmm2
	movsd	.LC17(%rip), %xmm0
	movapd	%xmm0, %xmm3
	subsd	%xmm1, %xmm3
	subsd	%xmm3, %xmm2
	movapd	%xmm0, %xmm3
	subsd	%xmm2, %xmm3
.L9:
	testl	%ecx, %ecx
	jns	.L3
	xorpd	.LC18(%rip), %xmm3
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L11:
	mulsd	.LC11(%rip), %xmm0
	movsd	.LC12(%rip), %xmm3
	addsd	%xmm0, %xmm3
	movapd	%xmm3, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	mulsd	%xmm4, %xmm0
	addsd	%xmm4, %xmm0
	addsd	%xmm0, %xmm0
	movapd	%xmm0, %xmm1
	movsd	.LC11(%rip), %xmm0
	subsd	.LC16(%rip), %xmm1
	movapd	%xmm0, %xmm3
	subsd	%xmm1, %xmm3
	jmp	.L9
	.size	asin, .-asin
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	234747657
	.long	1057111521
	.align 8
.LC1:
	.long	1963045512
	.long	1061810144
	.align 8
.LC2:
	.long	-1251438789
	.long	1067745832
	.align 8
.LC3:
	.long	243811413
	.long	1070186837
	.align 8
.LC4:
	.long	65761149
	.long	1070913042
	.align 8
.LC5:
	.long	1431655765
	.long	1069897045
	.align 8
.LC6:
	.long	-1322347902
	.long	1068742853
	.align 8
.LC7:
	.long	462225753
	.long	1072039532
	.align 8
.LC8:
	.long	-1671853368
	.long	1073752805
	.align 8
.LC9:
	.long	478817611
	.long	1073953319
	.align 8
.LC10:
	.long	0
	.long	1072693248
	.align 8
.LC11:
	.long	1413754136
	.long	1073291771
	.align 8
.LC12:
	.long	0
	.long	946864128
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC14:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC15:
	.long	0
	.long	1071644672
	.align 8
.LC16:
	.long	856972295
	.long	1016178214
	.align 8
.LC17:
	.long	1413754136
	.long	1072243195
	.section	.rodata.cst16
	.align 16
.LC18:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

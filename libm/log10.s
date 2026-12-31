	.file	"log10.c"
	.text
	.p2align 4
	.globl	log10
	.type	log10, @function
log10:
	movq	%xmm0, %rax
	movq	%rax, %rdx
	shrq	$32, %rdx
	leal	-1048576(%rdx), %ecx
	cmpl	$2146435071, %ecx
	jbe	.L2
	addq	%rax, %rax
	je	.L12
	testl	%edx, %edx
	js	.L13
	mulsd	.LC2(%rip), %xmm0
	pxor	%xmm2, %xmm2
	movsd	.LC3(%rip), %xmm4
	movq	%xmm0, %rax
	movq	%rax, %rdx
	shrq	$32, %rdx
	addl	$614242, %edx
	movl	%edx, %ecx
	shrl	$20, %edx
	subl	$1077, %edx
	andl	$1048575, %ecx
	cvtsi2sdl	%edx, %xmm2
	addq	$1072079006, %rcx
	salq	$32, %rcx
	mulsd	%xmm2, %xmm4
	mulsd	.LC4(%rip), %xmm2
.L6:
	movl	%eax, %eax
	movsd	.LC7(%rip), %xmm1
	movsd	.LC6(%rip), %xmm5
	orq	%rcx, %rax
	movq	%rax, %xmm0
	subsd	.LC5(%rip), %xmm0
	movabsq	$-4294967296, %rax
	addsd	%xmm0, %xmm1
	movapd	%xmm0, %xmm7
	movapd	%xmm0, %xmm3
	mulsd	%xmm0, %xmm5
	divsd	%xmm1, %xmm7
	movsd	.LC8(%rip), %xmm1
	mulsd	%xmm0, %xmm5
	subsd	%xmm5, %xmm3
	movq	%xmm3, %rdx
	andq	%rdx, %rax
	movq	%rax, %xmm3
	subsd	%xmm3, %xmm0
	subsd	%xmm5, %xmm0
	movapd	%xmm7, %xmm6
	mulsd	%xmm7, %xmm6
	movapd	%xmm6, %xmm8
	mulsd	%xmm6, %xmm8
	mulsd	%xmm8, %xmm1
	addsd	.LC9(%rip), %xmm1
	mulsd	%xmm8, %xmm1
	addsd	.LC10(%rip), %xmm1
	mulsd	%xmm8, %xmm1
	addsd	.LC11(%rip), %xmm1
	mulsd	%xmm6, %xmm1
	movsd	.LC12(%rip), %xmm6
	mulsd	%xmm8, %xmm6
	addsd	.LC13(%rip), %xmm6
	mulsd	%xmm8, %xmm6
	addsd	.LC14(%rip), %xmm6
	mulsd	%xmm8, %xmm6
	addsd	%xmm6, %xmm1
	addsd	%xmm5, %xmm1
	movapd	%xmm3, %xmm5
	mulsd	%xmm7, %xmm1
	addsd	%xmm0, %xmm1
	movsd	.LC15(%rip), %xmm0
	mulsd	%xmm0, %xmm5
	addsd	%xmm1, %xmm3
	mulsd	.LC16(%rip), %xmm3
	mulsd	%xmm0, %xmm1
	addsd	%xmm4, %xmm3
	addsd	%xmm1, %xmm3
	movapd	%xmm5, %xmm1
	addsd	%xmm2, %xmm1
	subsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm0
	addsd	%xmm5, %xmm0
	addsd	%xmm3, %xmm0
	addsd	%xmm1, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpq	$2146435071, %rdx
	ja	.L1
	cmpq	$1072693248, %rdx
	je	.L7
	addl	$614242, %edx
	pxor	%xmm2, %xmm2
	movsd	.LC3(%rip), %xmm4
	movl	%edx, %ecx
	shrl	$20, %edx
	subl	$1023, %edx
	andl	$1048575, %ecx
	cvtsi2sdl	%edx, %xmm2
	addq	$1072079006, %rcx
	salq	$32, %rcx
	mulsd	%xmm2, %xmm4
	mulsd	.LC4(%rip), %xmm2
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L12:
	movapd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm1
	movsd	.LC1(%rip), %xmm0
	divsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	movq	%rax, %rsi
	pxor	%xmm0, %xmm0
	salq	$32, %rsi
	je	.L1
	movapd	%xmm0, %xmm2
	movapd	%xmm0, %xmm4
	movabsq	$4607182418800017408, %rcx
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L13:
	subsd	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	divsd	%xmm1, %xmm0
	ret
	.size	log10, .-log10
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	-1074790400
	.align 8
.LC2:
	.long	0
	.long	1129316352
	.align 8
.LC3:
	.long	301017910
	.long	1029308147
	.align 8
.LC4:
	.long	1352622080
	.long	1070810131
	.align 8
.LC5:
	.long	0
	.long	1072693248
	.align 8
.LC6:
	.long	0
	.long	1071644672
	.align 8
.LC7:
	.long	0
	.long	1073741824
	.align 8
.LC8:
	.long	-549563836
	.long	1069740306
	.align 8
.LC9:
	.long	-1765080098
	.long	1070024292
	.align 8
.LC10:
	.long	-1809673383
	.long	1070745892
	.align 8
.LC11:
	.long	1431655827
	.long	1071994197
	.align 8
.LC12:
	.long	-797391201
	.long	1069783561
	.align 8
.LC13:
	.long	495876271
	.long	1070363077
	.align 8
.LC14:
	.long	-1718093308
	.long	1071225241
	.align 8
.LC15:
	.long	354418688
	.long	1071369083
	.align 8
.LC16:
	.long	-895832619
	.long	1035703352
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

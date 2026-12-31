	.file	"acos.c"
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
	.globl	acos
	.type	acos, @function
acos:
	movq	%xmm0, %rcx
	movapd	%xmm0, %xmm3
	movq	%rcx, %rdx
	shrq	$32, %rdx
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$1072693247, %eax
	jbe	.L4
	subl	$1072693248, %eax
	orl	%ecx, %eax
	jne	.L5
	pxor	%xmm4, %xmm4
	testl	%edx, %edx
	js	.L11
.L3:
	movapd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	cmpl	$1071644671, %eax
	ja	.L7
	movsd	.LC13(%rip), %xmm4
	cmpl	$1012924416, %eax
	jbe	.L3
	mulsd	%xmm0, %xmm0
	call	R
	movsd	.LC14(%rip), %xmm1
	mulsd	%xmm3, %xmm0
	subsd	%xmm0, %xmm1
	subsd	%xmm1, %xmm3
	subsd	%xmm3, %xmm4
	movapd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	testl	%edx, %edx
	js	.L12
	movsd	.LC10(%rip), %xmm0
	movabsq	$-4294967296, %rax
	subsd	%xmm3, %xmm0
	mulsd	.LC15(%rip), %xmm0
	movapd	%xmm0, %xmm6
	movapd	%xmm0, %xmm5
	sqrtsd	%xmm6, %xmm6
	movq	%xmm6, %rsi
	andq	%rsi, %rax
	movq	%rax, %xmm3
	movapd	%xmm3, %xmm1
	mulsd	%xmm3, %xmm1
	subsd	%xmm1, %xmm5
	movapd	%xmm6, %xmm1
	addsd	%xmm3, %xmm1
	divsd	%xmm1, %xmm5
	call	R
	movapd	%xmm0, %xmm4
	mulsd	%xmm6, %xmm4
	addsd	%xmm5, %xmm4
	addsd	%xmm3, %xmm4
	addsd	%xmm4, %xmm4
	movapd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	subsd	%xmm0, %xmm3
	pxor	%xmm4, %xmm4
	divsd	%xmm3, %xmm4
	movapd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movsd	.LC11(%rip), %xmm4
	movapd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	addsd	.LC10(%rip), %xmm3
	mulsd	.LC15(%rip), %xmm3
	movapd	%xmm3, %xmm4
	movapd	%xmm3, %xmm0
	call	R
	sqrtsd	%xmm4, %xmm4
	mulsd	%xmm4, %xmm0
	subsd	.LC14(%rip), %xmm0
	addsd	%xmm4, %xmm0
	movsd	.LC13(%rip), %xmm4
	subsd	%xmm0, %xmm4
	addsd	%xmm4, %xmm4
	jmp	.L3
	.size	acos, .-acos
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
	.long	1074340347
	.align 8
.LC13:
	.long	1413754136
	.long	1073291771
	.align 8
.LC14:
	.long	856972295
	.long	1016178214
	.align 8
.LC15:
	.long	0
	.long	1071644672
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

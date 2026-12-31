	.file	"hypot.c"
	.text
	.p2align 4
	.globl	hypot
	.type	hypot, @function
hypot:
	movabsq	$9223372036854775807, %rax
	movq	%xmm0, %rdx
	movq	%xmm1, %rcx
	andq	%rax, %rdx
	andq	%rcx, %rax
	cmpq	%rax, %rdx
	jb	.L2
	movq	%rax, %rcx
	movq	%rdx, %rax
	movq	%rcx, %rdx
.L2:
	movq	%rdx, %rcx
	movq	%rax, %xmm0
	movq	%rdx, %xmm1
	movq	%rax, %rsi
	shrq	$52, %rcx
	shrq	$52, %rsi
	cmpq	$2047, %rcx
	je	.L7
	cmpq	$2047, %rsi
	je	.L1
	testq	%rdx, %rdx
	je	.L1
	movl	%esi, %eax
	subl	%ecx, %eax
	cmpl	$64, %eax
	jg	.L10
	cmpq	$1533, %rsi
	ja	.L11
	movsd	.LC1(%rip), %xmm5
	cmpq	$572, %rcx
	ja	.L6
	movsd	.LC0(%rip), %xmm2
	movsd	.LC2(%rip), %xmm5
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm1
.L6:
	movsd	.LC3(%rip), %xmm2
	movapd	%xmm0, %xmm4
	movapd	%xmm0, %xmm3
	movapd	%xmm1, %xmm7
	movapd	%xmm0, %xmm6
	mulsd	%xmm2, %xmm4
	mulsd	%xmm1, %xmm2
	mulsd	%xmm0, %xmm0
	subsd	%xmm4, %xmm3
	addsd	%xmm4, %xmm3
	movapd	%xmm1, %xmm4
	subsd	%xmm2, %xmm4
	subsd	%xmm3, %xmm6
	addsd	%xmm2, %xmm4
	movapd	%xmm1, %xmm2
	mulsd	%xmm1, %xmm2
	movapd	%xmm4, %xmm1
	subsd	%xmm4, %xmm7
	mulsd	%xmm4, %xmm1
	addsd	%xmm4, %xmm4
	mulsd	%xmm7, %xmm4
	mulsd	%xmm7, %xmm7
	subsd	%xmm2, %xmm1
	addsd	%xmm4, %xmm1
	movapd	%xmm3, %xmm4
	mulsd	%xmm3, %xmm4
	addsd	%xmm3, %xmm3
	addsd	%xmm7, %xmm1
	mulsd	%xmm6, %xmm3
	mulsd	%xmm6, %xmm6
	subsd	%xmm0, %xmm4
	addsd	%xmm4, %xmm3
	addsd	%xmm3, %xmm6
	addsd	%xmm6, %xmm1
	addsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	sqrtsd	%xmm0, %xmm0
	mulsd	%xmm5, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	movapd	%xmm1, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movsd	.LC2(%rip), %xmm2
	movsd	.LC0(%rip), %xmm5
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm1
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L10:
	addsd	%xmm1, %xmm0
	ret
	.size	hypot, .-hypot
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1806696448
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	338690048
	.align 8
.LC3:
	.long	33554432
	.long	1101004800
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

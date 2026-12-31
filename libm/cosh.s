	.file	"cosh.c"
	.text
	.p2align 4
	.globl	cosh
	.type	cosh, @function
cosh:
	movq	%xmm0, %rax
	subq	$24, %rsp
	btrq	$63, %rax
	movq	%rax, %xmm0
	shrq	$32, %rax
	cmpq	$1072049729, %rax
	ja	.L2
	cmpq	$1045430271, %rax
	ja	.L3
	addsd	.LC1(%rip), %xmm0
	movsd	%xmm0, 8(%rsp)
	movsd	.LC0(%rip), %xmm0
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpq	$1082535489, %rax
	ja	.L5
	call	exp@PLT
	movsd	.LC0(%rip), %xmm1
	movapd	%xmm0, %xmm2
	divsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	mulsd	.LC2(%rip), %xmm0
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	call	expm1@PLT
	movsd	.LC0(%rip), %xmm2
	addq	$24, %rsp
	movapd	%xmm0, %xmm1
	addsd	%xmm2, %xmm1
	mulsd	%xmm0, %xmm0
	addsd	%xmm1, %xmm1
	divsd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	movsd	.LC0(%rip), %xmm1
	addq	$24, %rsp
	jmp	__musl_expo2
	.size	cosh, .-cosh
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
	.align 8
.LC1:
	.long	0
	.long	1198522368
	.align 8
.LC2:
	.long	0
	.long	1071644672
	.hidden	__musl_expo2
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

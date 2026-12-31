	.file	"sinh.c"
	.text
	.p2align 4
	.globl	sinh
	.type	sinh, @function
sinh:
	pushq	%rbx
	movq	%xmm0, %rbx
	movapd	%xmm0, %xmm2
	subq	$16, %rsp
	movsd	.LC1(%rip), %xmm1
	testq	%rbx, %rbx
	js	.L2
	movsd	.LC0(%rip), %xmm1
.L2:
	btrq	$63, %rbx
	movsd	%xmm2, (%rsp)
	movq	%rbx, %xmm0
	shrq	$32, %rbx
	cmpq	$1082535489, %rbx
	ja	.L3
	movsd	%xmm1, 8(%rsp)
	call	expm1@PLT
	cmpq	$1072693247, %rbx
	movsd	8(%rsp), %xmm1
	ja	.L4
	movsd	(%rsp), %xmm2
	cmpq	$1045430271, %rbx
	jbe	.L1
	movapd	%xmm0, %xmm3
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm3
	addsd	%xmm0, %xmm2
	addsd	.LC2(%rip), %xmm0
	divsd	%xmm0, %xmm3
	subsd	%xmm3, %xmm2
	mulsd	%xmm1, %xmm2
.L1:
	addq	$16, %rsp
	movapd	%xmm2, %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	movsd	.LC2(%rip), %xmm3
	movapd	%xmm0, %xmm2
	addq	$16, %rsp
	popq	%rbx
	addsd	%xmm0, %xmm3
	divsd	%xmm3, %xmm2
	addsd	%xmm0, %xmm2
	mulsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	addsd	%xmm1, %xmm1
	addq	$16, %rsp
	popq	%rbx
	jmp	__musl_expo2
	.size	sinh, .-sinh
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1071644672
	.align 8
.LC1:
	.long	0
	.long	-1075838976
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.hidden	__musl_expo2
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

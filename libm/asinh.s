	.file	"asinh.c"
	.text
	.p2align 4
	.globl	asinh
	.type	asinh, @function
asinh:
	movq	%xmm0, %rax
	pushq	%rbx
	movq	%rax, %rdx
	movq	%rax, %rbx
	btrq	$63, %rax
	shrq	$52, %rdx
	shrq	$63, %rbx
	movq	%rax, %xmm0
	movl	%edx, %ecx
	subq	$16, %rsp
	andl	$2047, %ecx
	cmpl	$1048, %ecx
	jbe	.L2
	call	log@PLT
	addsd	.LC0(%rip), %xmm0
.L3:
	testq	%rbx, %rbx
	je	.L1
	xorpd	.LC3(%rip), %xmm0
.L1:
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	movapd	%xmm0, %xmm1
	andb	$4, %dh
	je	.L4
	mulsd	%xmm0, %xmm1
	movsd	.LC1(%rip), %xmm2
	addsd	%xmm2, %xmm1
	sqrtsd	%xmm1, %xmm1
	addsd	%xmm0, %xmm1
	addsd	%xmm0, %xmm0
	divsd	%xmm1, %xmm2
	addsd	%xmm2, %xmm0
	call	log@PLT
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L4:
	cmpl	$996, %ecx
	jbe	.L5
	mulsd	%xmm0, %xmm1
	movsd	.LC1(%rip), %xmm3
	movapd	%xmm1, %xmm2
	addsd	%xmm3, %xmm2
	sqrtsd	%xmm2, %xmm2
	addsd	%xmm3, %xmm2
	divsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	call	log1p@PLT
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L5:
	addsd	.LC2(%rip), %xmm1
	movsd	%xmm1, 8(%rsp)
	jmp	.L3
	.size	asinh, .-asinh
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	-17155601
	.long	1072049730
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	1198522368
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

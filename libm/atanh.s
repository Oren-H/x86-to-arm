	.file	"atanh.c"
	.text
	.p2align 4
	.globl	atanh
	.type	atanh, @function
atanh:
	movq	%xmm0, %rax
	pushq	%rbx
	movq	%rax, %rdx
	movq	%rax, %rbx
	btrq	$63, %rax
	shrq	$52, %rdx
	shrq	$63, %rbx
	movq	%rax, %xmm0
	andl	$2047, %edx
	subq	$16, %rsp
	cmpl	$1021, %edx
	ja	.L2
	cmpl	$990, %edx
	ja	.L3
	testl	%edx, %edx
	jne	.L5
	pxor	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsp)
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L2:
	movsd	.LC0(%rip), %xmm1
	subsd	%xmm0, %xmm1
	divsd	%xmm1, %xmm0
	addsd	%xmm0, %xmm0
	call	log1p@PLT
	mulsd	.LC1(%rip), %xmm0
.L5:
	testq	%rbx, %rbx
	je	.L1
	xorpd	.LC2(%rip), %xmm0
.L1:
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	movapd	%xmm0, %xmm3
	movsd	.LC0(%rip), %xmm2
	addsd	%xmm0, %xmm3
	subsd	%xmm0, %xmm2
	movapd	%xmm3, %xmm1
	mulsd	%xmm0, %xmm1
	divsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
	addsd	%xmm3, %xmm0
	call	log1p@PLT
	mulsd	.LC1(%rip), %xmm0
	jmp	.L5
	.size	atanh, .-atanh
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
	.align 8
.LC1:
	.long	0
	.long	1071644672
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

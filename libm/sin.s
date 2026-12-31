	.file	"sin.c"
	.text
	.p2align 4
	.globl	sin
	.type	sin, @function
sin:
	movq	%xmm0, %rdx
	subq	$24, %rsp
	shrq	$32, %rdx
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$1072243195, %eax
	ja	.L2
	cmpl	$1045430271, %eax
	ja	.L3
	movapd	%xmm0, %xmm1
	testl	$2146435072, %edx
	je	.L13
	addsd	.LC1(%rip), %xmm1
.L5:
	movsd	%xmm1, (%rsp)
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$2146435071, %eax
	jbe	.L7
	subsd	%xmm0, %xmm0
.L1:
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	movq	%rsp, %rdi
	call	__musl_rem_pio2
	andl	$3, %eax
	cmpl	$1, %eax
	je	.L8
	cmpl	$2, %eax
	je	.L9
	testl	%eax, %eax
	jne	.L10
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	movl	$1, %edi
	call	__musl_sin
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L13:
	mulsd	.LC0(%rip), %xmm1
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L3:
	xorl	%edi, %edi
	pxor	%xmm1, %xmm1
	addq	$24, %rsp
	jmp	__musl_sin
	.p2align 4,,10
	.p2align 3
.L8:
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	call	__musl_cos
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L10:
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	call	__musl_cos
	xorpd	.LC3(%rip), %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L9:
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	movl	$1, %edi
	call	__musl_sin
	xorpd	.LC3(%rip), %xmm0
	jmp	.L1
	.size	sin, .-sin
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	946864128
	.align 8
.LC1:
	.long	0
	.long	1198522368
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.hidden	__musl_cos
	.hidden	__musl_sin
	.hidden	__musl_rem_pio2
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

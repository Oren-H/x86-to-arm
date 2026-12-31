	.file	"cos.c"
	.text
	.p2align 4
	.globl	cos
	.type	cos, @function
cos:
	movq	%xmm0, %rax
	subq	$24, %rsp
	shrq	$32, %rax
	andl	$2147483647, %eax
	cmpl	$1072243195, %eax
	ja	.L2
	cmpl	$1044816029, %eax
	ja	.L3
	addsd	.LC1(%rip), %xmm0
	movsd	%xmm0, (%rsp)
	movsd	.LC0(%rip), %xmm0
.L1:
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$2146435071, %eax
	jbe	.L5
	subsd	%xmm0, %xmm0
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rsp, %rdi
	call	__musl_rem_pio2
	andl	$3, %eax
	cmpl	$1, %eax
	je	.L6
	cmpl	$2, %eax
	je	.L7
	testl	%eax, %eax
	jne	.L8
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	call	__musl_cos
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L3:
	pxor	%xmm1, %xmm1
	addq	$24, %rsp
	jmp	__musl_cos
	.p2align 4,,10
	.p2align 3
.L6:
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	movl	$1, %edi
	call	__musl_sin
	xorpd	.LC3(%rip), %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L8:
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	movl	$1, %edi
	call	__musl_sin
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L7:
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	call	__musl_cos
	xorpd	.LC3(%rip), %xmm0
	jmp	.L1
	.size	cos, .-cos
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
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
	.hidden	__musl_sin
	.hidden	__musl_cos
	.hidden	__musl_rem_pio2
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

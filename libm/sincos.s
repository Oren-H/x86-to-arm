	.file	"sincos.c"
	.text
	.p2align 4
	.globl	sincos
	.type	sincos, @function
sincos:
	movq	%xmm0, %rdx
	pushq	%r12
	movapd	%xmm0, %xmm2
	pushq	%rbp
	shrq	$32, %rdx
	movq	%rdi, %rbp
	pushq	%rbx
	movl	%edx, %eax
	movq	%rsi, %rbx
	andl	$2147483647, %eax
	subq	$32, %rsp
	cmpl	$1072243195, %eax
	ja	.L2
	cmpl	$1044816029, %eax
	ja	.L3
	testl	$2146435072, %edx
	je	.L13
	addsd	.LC1(%rip), %xmm0
.L5:
	movq	.LC2(%rip), %rax
	movsd	%xmm2, 0(%rbp)
	movsd	%xmm0, 16(%rsp)
	movq	%rax, (%rbx)
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$2146435071, %eax
	jbe	.L7
	subsd	%xmm0, %xmm2
	movsd	%xmm2, (%rsi)
	movsd	%xmm2, (%rdi)
.L1:
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	leaq	16(%rsp), %rdi
	call	__musl_rem_pio2
	movsd	24(%rsp), %xmm1
	movsd	16(%rsp), %xmm0
	movl	$1, %edi
	movl	%eax, %r12d
	call	__musl_sin
	movsd	24(%rsp), %xmm1
	movsd	%xmm0, 8(%rsp)
	movsd	16(%rsp), %xmm0
	call	__musl_cos
	movl	%r12d, %eax
	movsd	8(%rsp), %xmm2
	andl	$3, %eax
	cmpl	$1, %eax
	je	.L8
	cmpl	$2, %eax
	je	.L9
	testl	%eax, %eax
	jne	.L10
	movsd	%xmm2, 0(%rbp)
	movsd	%xmm0, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L13:
	mulsd	.LC0(%rip), %xmm0
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L3:
	xorl	%edi, %edi
	pxor	%xmm1, %xmm1
	movsd	%xmm0, 8(%rsp)
	call	__musl_sin
	movsd	8(%rsp), %xmm2
	pxor	%xmm1, %xmm1
	movsd	%xmm0, 0(%rbp)
	movapd	%xmm2, %xmm0
	call	__musl_cos
	movsd	%xmm0, (%rbx)
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	xorpd	.LC4(%rip), %xmm2
	movsd	%xmm0, 0(%rbp)
	movsd	%xmm2, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L10:
	xorpd	.LC4(%rip), %xmm0
	movsd	%xmm0, 0(%rbp)
	movsd	%xmm2, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L9:
	movq	.LC4(%rip), %xmm1
	xorpd	%xmm1, %xmm2
	xorpd	%xmm1, %xmm0
	movsd	%xmm2, 0(%rbp)
	movsd	%xmm0, (%rbx)
	jmp	.L1
	.size	sincos, .-sincos
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	946864128
	.align 8
.LC1:
	.long	0
	.long	1198522368
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.hidden	__musl_cos
	.hidden	__musl_sin
	.hidden	__musl_rem_pio2
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

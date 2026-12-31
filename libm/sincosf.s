	.file	"sincosf.c"
	.text
	.p2align 4
	.globl	sincosf
	.type	sincosf, @function
sincosf:
	pushq	%r14
	movd	%xmm0, %edx
	pushq	%r12
	movl	%edx, %eax
	pushq	%rbp
	andl	$2147483647, %eax
	movq	%rdi, %rbp
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$40, %rsp
	cmpl	$1061752794, %eax
	ja	.L2
	cmpl	$964689919, %eax
	ja	.L3
	andl	$2146435072, %edx
	movaps	%xmm0, %xmm1
	je	.L24
	addss	.LC1(%rip), %xmm1
.L5:
	movss	%xmm0, 0(%rbp)
	movl	$0x3f800000, (%rbx)
	movss	%xmm1, 24(%rsp)
.L1:
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	shrl	$31, %edx
	cmpl	$1081824209, %eax
	ja	.L7
	cvtss2sd	%xmm0, %xmm0
	cmpl	$1075235811, %eax
	ja	.L8
	testl	%edx, %edx
	je	.L9
	movsd	.LC3(%rip), %xmm1
	addsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	movsd	%xmm1, 8(%rsp)
	call	__musl_cosdf
	xorps	.LC4(%rip), %xmm0
.L22:
	movsd	8(%rsp), %xmm1
	movss	%xmm0, 0(%rbp)
	movapd	%xmm1, %xmm0
	call	__musl_sindf
	movss	%xmm0, (%rbx)
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	cmpl	$1088565717, %eax
	ja	.L12
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	cmpl	$1085271519, %eax
	ja	.L13
	testl	%edx, %edx
	je	.L14
	addsd	.LC6(%rip), %xmm1
	movapd	%xmm1, %xmm0
	movsd	%xmm1, 8(%rsp)
	call	__musl_cosdf
	movsd	8(%rsp), %xmm1
	movss	%xmm0, 0(%rbp)
	movapd	%xmm1, %xmm0
	call	__musl_sindf
	xorps	.LC4(%rip), %xmm0
	movss	%xmm0, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L24:
	mulss	.LC0(%rip), %xmm1
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L3:
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
.L16:
	movapd	%xmm1, %xmm0
	movsd	%xmm1, 8(%rsp)
	call	__musl_sindf
	movsd	8(%rsp), %xmm1
	movss	%xmm0, 0(%rbp)
	movapd	%xmm1, %xmm0
	call	__musl_cosdf
	movss	%xmm0, (%rbx)
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	movapd	%xmm0, %xmm1
	testl	%edx, %edx
	je	.L10
	addsd	.LC5(%rip), %xmm1
.L11:
	movapd	%xmm1, %xmm0
	movsd	%xmm1, 8(%rsp)
	call	__musl_sindf
	movsd	8(%rsp), %xmm1
	movss	.LC4(%rip), %xmm2
	xorps	%xmm2, %xmm0
	movss	%xmm0, 0(%rbp)
	movapd	%xmm1, %xmm0
	call	__musl_cosdf
	movss	.LC4(%rip), %xmm2
	xorps	%xmm2, %xmm0
	movss	%xmm0, (%rbx)
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	cmpl	$2139095039, %eax
	jbe	.L17
	subss	%xmm0, %xmm0
	movss	%xmm0, (%rsi)
	movss	%xmm0, (%rdi)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L10:
	subsd	.LC5(%rip), %xmm1
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L13:
	testl	%edx, %edx
	je	.L15
	addsd	.LC7(%rip), %xmm1
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L9:
	movsd	.LC3(%rip), %xmm1
	subsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	movsd	%xmm1, 8(%rsp)
	call	__musl_cosdf
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L17:
	leaq	24(%rsp), %rdi
	call	__musl_rem_pio2f
	movsd	24(%rsp), %xmm0
	movl	%eax, %r12d
	call	__musl_sindf
	movd	%xmm0, %r14d
	movsd	24(%rsp), %xmm0
	call	__musl_cosdf
	movl	%r12d, %eax
	andl	$3, %eax
	cmpl	$1, %eax
	je	.L18
	cmpl	$2, %eax
	je	.L19
	testl	%eax, %eax
	jne	.L20
	movl	%r14d, 0(%rbp)
	movss	%xmm0, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L15:
	subsd	.LC7(%rip), %xmm1
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L14:
	subsd	.LC6(%rip), %xmm1
	movapd	%xmm1, %xmm0
	movsd	%xmm1, 8(%rsp)
	call	__musl_cosdf
	xorps	.LC4(%rip), %xmm0
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L18:
	movss	%xmm0, 0(%rbp)
	movd	%r14d, %xmm0
	xorps	.LC4(%rip), %xmm0
	movss	%xmm0, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L20:
	xorps	.LC4(%rip), %xmm0
	movss	%xmm0, 0(%rbp)
	movl	%r14d, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L19:
	movss	.LC4(%rip), %xmm1
	movd	%r14d, %xmm2
	xorps	%xmm1, %xmm2
	xorps	%xmm1, %xmm0
	movss	%xmm2, 0(%rbp)
	movss	%xmm0, (%rbx)
	jmp	.L1
	.size	sincosf, .-sincosf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	58720256
	.align 4
.LC1:
	.long	2071986176
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	1413754136
	.long	1073291771
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC5:
	.long	1413754136
	.long	1074340347
	.align 8
.LC6:
	.long	2134057426
	.long	1074977148
	.align 8
.LC7:
	.long	1413754136
	.long	1075388923
	.hidden	__musl_rem_pio2f
	.hidden	__musl_sindf
	.hidden	__musl_cosdf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

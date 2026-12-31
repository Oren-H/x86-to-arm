	.file	"__rem_pio2f.c"
	.text
	.p2align 4
	.globl	__musl_rem_pio2f
	.hidden	__musl_rem_pio2f
	.type	__musl_rem_pio2f, @function
__musl_rem_pio2f:
	pushq	%rbp
	movd	%xmm0, %ebp
	pushq	%rbx
	movl	%ebp, %eax
	movq	%rdi, %rbx
	andl	$2147483647, %eax
	subq	$24, %rsp
	cmpl	$1305022426, %eax
	jbe	.L16
	cmpl	$2139095039, %eax
	jbe	.L7
	subss	%xmm0, %xmm0
	xorl	%eax, %eax
	cvtss2sd	%xmm0, %xmm0
.L5:
	movsd	%xmm0, (%rbx)
	addq	$24, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	movl	%eax, %edx
	pxor	%xmm0, %xmm0
	leaq	8(%rsp), %rsi
	movq	%rsp, %rdi
	shrl	$23, %edx
	xorl	%r8d, %r8d
	subl	$150, %edx
	movl	%edx, %ecx
	sall	$23, %ecx
	subl	%ecx, %eax
	movl	$1, %ecx
	movd	%eax, %xmm5
	cvtss2sd	%xmm5, %xmm0
	movsd	%xmm0, (%rsp)
	call	__musl_rem_pio2_large
	movsd	8(%rsp), %xmm0
	testl	%ebp, %ebp
	jns	.L5
	xorpd	.LC7(%rip), %xmm0
	negl	%eax
	movsd	%xmm0, (%rbx)
	addq	$24, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	movsd	.LC0(%rip), %xmm1
	pxor	%xmm2, %xmm2
	movsd	.LC2(%rip), %xmm3
	cvtss2sd	%xmm0, %xmm2
	movsd	.LC1(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	addsd	%xmm0, %xmm1
	subsd	%xmm0, %xmm1
	movapd	%xmm2, %xmm0
	movapd	%xmm1, %xmm4
	cvttsd2sil	%xmm1, %eax
	mulsd	%xmm3, %xmm4
	subsd	%xmm4, %xmm0
	movsd	.LC3(%rip), %xmm4
	mulsd	%xmm1, %xmm4
	subsd	%xmm4, %xmm0
	movsd	.LC4(%rip), %xmm4
	comisd	%xmm0, %xmm4
	ja	.L17
	comisd	.LC6(%rip), %xmm0
	jbe	.L5
	addsd	.LC5(%rip), %xmm1
	addl	$1, %eax
.L14:
	mulsd	%xmm1, %xmm3
	mulsd	.LC3(%rip), %xmm1
	subsd	%xmm3, %xmm2
	subsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm0
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L17:
	subsd	.LC5(%rip), %xmm1
	subl	$1, %eax
	jmp	.L14
	.size	__musl_rem_pio2f, .-__musl_rem_pio2f
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	1841940611
	.long	1071931184
	.align 8
.LC1:
	.long	0
	.long	1127743488
	.align 8
.LC2:
	.long	1342177280
	.long	1073291771
	.align 8
.LC3:
	.long	1629119075
	.long	1045500084
	.align 8
.LC4:
	.long	1610612736
	.long	-1075240453
	.align 8
.LC5:
	.long	0
	.long	1072693248
	.align 8
.LC6:
	.long	1610612736
	.long	1072243195
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC7:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.hidden	__musl_rem_pio2_large
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

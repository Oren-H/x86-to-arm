	.file	"exp.c"
	.text
	.p2align 4
	.globl	exp
	.type	exp, @function
exp:
	movq	%xmm0, %rcx
	movq	%rcx, %rdx
	shrq	$52, %rdx
	andl	$2047, %edx
	leal	-969(%rdx), %eax
	cmpl	$62, %eax
	ja	.L21
.L2:
	movsd	__musl_exp_data(%rip), %xmm2
	movsd	8+__musl_exp_data(%rip), %xmm1
	leaq	__musl_exp_data(%rip), %rdi
	mulsd	%xmm0, %xmm2
	addsd	%xmm1, %xmm2
	movq	%xmm2, %rsi
	subsd	%xmm1, %xmm2
	movsd	16+__musl_exp_data(%rip), %xmm1
	movq	%rsi, %rcx
	movq	%rsi, %rax
	andl	$127, %ecx
	salq	$45, %rax
	mulsd	%xmm2, %xmm1
	addq	%rcx, %rcx
	mulsd	24+__musl_exp_data(%rip), %xmm2
	movsd	112(%rdi,%rcx,8), %xmm3
	addq	120(%rdi,%rcx,8), %rax
	addsd	%xmm0, %xmm1
	movsd	40+__musl_exp_data(%rip), %xmm0
	addsd	%xmm2, %xmm1
	mulsd	%xmm1, %xmm0
	movapd	%xmm1, %xmm2
	addsd	%xmm1, %xmm3
	mulsd	%xmm1, %xmm2
	addsd	32+__musl_exp_data(%rip), %xmm0
	mulsd	56+__musl_exp_data(%rip), %xmm1
	addsd	48+__musl_exp_data(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm2
	addsd	%xmm3, %xmm0
	mulsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	testl	%edx, %edx
	je	.L22
	movq	%rax, %xmm1
	mulsd	%xmm1, %xmm0
	addsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	testl	%eax, %eax
	js	.L5
	cmpl	$1032, %edx
	jbe	.L13
	movabsq	$-4503599627370496, %rax
	cmpq	%rax, %rcx
	je	.L14
	cmpl	$2047, %edx
	je	.L5
	xorl	%edi, %edi
	testq	%rcx, %rcx
	js	.L23
	jmp	__musl_math_oflow
	.p2align 4,,10
	.p2align 3
.L22:
	testl	$2147483648, %esi
	je	.L24
	movabsq	$4602678819172646912, %rdx
	movsd	.LC1(%rip), %xmm3
	addq	%rdx, %rax
	movq	%rax, %xmm1
	mulsd	%xmm1, %xmm0
	movapd	%xmm1, %xmm2
	addsd	%xmm0, %xmm2
	comisd	%xmm2, %xmm3
	ja	.L9
	mulsd	.LC3(%rip), %xmm2
	movapd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	xorl	%edx, %edx
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L9:
	subsd	%xmm2, %xmm1
	movapd	%xmm2, %xmm4
	addsd	%xmm3, %xmm4
	addsd	%xmm1, %xmm0
	movapd	%xmm3, %xmm1
	subsd	%xmm4, %xmm1
	addsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	addsd	%xmm4, %xmm0
	subsd	%xmm3, %xmm0
	ucomisd	%xmm1, %xmm0
	jp	.L16
	je	.L15
.L16:
	movsd	.LC3(%rip), %xmm2
	mulsd	%xmm2, %xmm0
.L11:
	movsd	%xmm2, -24(%rsp)
	movsd	-24(%rsp), %xmm1
	mulsd	%xmm2, %xmm1
	movsd	%xmm1, -16(%rsp)
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	addsd	.LC1(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L24:
	movabsq	$-4544132024016830464, %rdx
	addq	%rdx, %rax
	movq	%rax, %xmm1
	mulsd	%xmm1, %xmm0
	addsd	%xmm1, %xmm0
	mulsd	.LC2(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	movsd	.LC3(%rip), %xmm2
	pxor	%xmm0, %xmm0
	jmp	.L11
.L23:
	jmp	__musl_math_uflow
.L14:
	pxor	%xmm0, %xmm0
	ret
	.size	exp, .-exp
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	2130706432
	.align 8
.LC3:
	.long	0
	.long	1048576
	.hidden	__musl_math_uflow
	.hidden	__musl_math_oflow
	.hidden	__musl_exp_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

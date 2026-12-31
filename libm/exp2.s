	.file	"exp2.c"
	.text
	.p2align 4
	.globl	exp2
	.type	exp2, @function
exp2:
	movq	%xmm0, %rax
	movq	%rax, %rdx
	shrq	$52, %rdx
	andl	$2047, %edx
	leal	-969(%rdx), %ecx
	cmpl	$62, %ecx
	ja	.L22
.L2:
	movsd	64+__musl_exp_data(%rip), %xmm2
	movsd	72+__musl_exp_data(%rip), %xmm3
	leaq	__musl_exp_data(%rip), %rdi
	movapd	%xmm2, %xmm1
	addsd	%xmm0, %xmm1
	movq	%xmm1, %rsi
	subsd	%xmm2, %xmm1
	movq	%rsi, %rcx
	movq	%rsi, %rax
	andl	$127, %ecx
	salq	$45, %rax
	subsd	%xmm1, %xmm0
	movsd	88+__musl_exp_data(%rip), %xmm1
	addq	%rcx, %rcx
	addq	120(%rdi,%rcx,8), %rax
	mulsd	%xmm0, %xmm1
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm2
	addsd	80+__musl_exp_data(%rip), %xmm1
	mulsd	%xmm0, %xmm3
	mulsd	104+__musl_exp_data(%rip), %xmm0
	addsd	112(%rdi,%rcx,8), %xmm3
	addsd	96+__musl_exp_data(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	mulsd	%xmm2, %xmm2
	addsd	%xmm3, %xmm1
	mulsd	%xmm2, %xmm0
	addsd	%xmm0, %xmm1
	testl	%edx, %edx
	je	.L23
	movq	%rax, %xmm0
	mulsd	%xmm0, %xmm1
	addsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	testl	%ecx, %ecx
	js	.L6
	cmpl	$1032, %edx
	jbe	.L5
	movabsq	$-4503599627370496, %rcx
	cmpq	%rcx, %rax
	je	.L14
	cmpl	$2047, %edx
	je	.L6
	testq	%rax, %rax
	jns	.L24
	movabsq	$-4570929321408987137, %rcx
	cmpq	%rax, %rcx
	jnb	.L5
	xorl	%edi, %edi
	jmp	__musl_math_uflow
	.p2align 4,,10
	.p2align 3
.L5:
	movabsq	$-9143996093422370816, %rcx
	addq	%rax, %rax
	cmpq	%rax, %rcx
	movl	$0, %eax
	cmovb	%eax, %edx
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L23:
	testl	$2147483648, %esi
	je	.L25
	movabsq	$4602678819172646912, %rdx
	movsd	.LC1(%rip), %xmm3
	addq	%rdx, %rax
	movq	%rax, %xmm0
	mulsd	%xmm0, %xmm1
	movapd	%xmm0, %xmm2
	addsd	%xmm1, %xmm2
	comisd	%xmm2, %xmm3
	ja	.L10
	mulsd	.LC2(%rip), %xmm2
	movapd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	subsd	%xmm2, %xmm0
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
	jp	.L17
	je	.L16
.L17:
	movsd	.LC2(%rip), %xmm2
	mulsd	%xmm2, %xmm0
.L12:
	movsd	%xmm2, -24(%rsp)
	movsd	-24(%rsp), %xmm1
	mulsd	%xmm2, %xmm1
	movsd	%xmm1, -16(%rsp)
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	addsd	.LC1(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L25:
	movabsq	$-4503599627370496, %rdx
	addq	%rdx, %rax
	movq	%rax, %xmm2
	mulsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	addsd	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	movsd	.LC2(%rip), %xmm2
	pxor	%xmm0, %xmm0
	jmp	.L12
.L14:
	pxor	%xmm0, %xmm0
	ret
.L24:
	xorl	%edi, %edi
	jmp	__musl_math_oflow
	.size	exp2, .-exp2
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	1048576
	.hidden	__musl_math_oflow
	.hidden	__musl_math_uflow
	.hidden	__musl_exp_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

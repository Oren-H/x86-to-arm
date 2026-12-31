	.file	"acosh.c"
	.text
	.p2align 4
	.globl	acosh
	.type	acosh, @function
acosh:
	movq	%xmm0, %rax
	shrq	$52, %rax
	testb	$4, %ah
	je	.L7
	andl	$2047, %eax
	cmpl	$1048, %eax
	jbe	.L8
	subq	$8, %rsp
	call	log@PLT
	addsd	.LC1(%rip), %xmm0
	addq	$8, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	movapd	%xmm0, %xmm1
	movsd	.LC0(%rip), %xmm2
	movapd	%xmm0, %xmm3
	mulsd	%xmm0, %xmm1
	addsd	%xmm0, %xmm3
	subsd	%xmm2, %xmm1
	sqrtsd	%xmm1, %xmm1
	addsd	%xmm0, %xmm1
	divsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm3
	movapd	%xmm3, %xmm0
	jmp	log@PLT
	.p2align 4,,10
	.p2align 3
.L7:
	subsd	.LC0(%rip), %xmm0
	movapd	%xmm0, %xmm1
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm1
	addsd	%xmm0, %xmm2
	addsd	%xmm2, %xmm1
	sqrtsd	%xmm1, %xmm1
	addsd	%xmm1, %xmm0
	jmp	log1p@PLT
	.size	acosh, .-acosh
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
	.align 8
.LC1:
	.long	-17155601
	.long	1072049730
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

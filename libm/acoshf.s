	.file	"acoshf.c"
	.text
	.p2align 4
	.globl	acoshf
	.type	acoshf, @function
acoshf:
	movd	%xmm0, %eax
	testl	$1073741824, %eax
	je	.L7
	cmpl	$1166016511, %eax
	jbe	.L8
	subq	$8, %rsp
	call	logf@PLT
	addss	.LC1(%rip), %xmm0
	addq	$8, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	movaps	%xmm0, %xmm1
	movss	.LC0(%rip), %xmm2
	movaps	%xmm0, %xmm3
	mulss	%xmm0, %xmm1
	addss	%xmm0, %xmm3
	subss	%xmm2, %xmm1
	sqrtss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	divss	%xmm1, %xmm2
	subss	%xmm2, %xmm3
	movaps	%xmm3, %xmm0
	jmp	logf@PLT
	.p2align 4,,10
	.p2align 3
.L7:
	subss	.LC0(%rip), %xmm0
	movaps	%xmm0, %xmm1
	movaps	%xmm0, %xmm2
	mulss	%xmm0, %xmm1
	addss	%xmm0, %xmm2
	addss	%xmm2, %xmm1
	sqrtss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	jmp	log1pf@PLT
	.size	acoshf, .-acoshf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353216
	.align 4
.LC1:
	.long	1060205080
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"__math_xflow.c"
	.text
	.p2align 4
	.globl	__musl_math_xflow
	.hidden	__musl_math_xflow
	.type	__musl_math_xflow, @function
__musl_math_xflow:
	movapd	%xmm0, %xmm1
	testl	%edi, %edi
	je	.L2
	xorpd	.LC0(%rip), %xmm1
.L2:
	movsd	%xmm1, -8(%rsp)
	movsd	-8(%rsp), %xmm1
	mulsd	%xmm1, %xmm0
	ret
	.size	__musl_math_xflow, .-__musl_math_xflow
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

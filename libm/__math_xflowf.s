	.file	"__math_xflowf.c"
	.text
	.p2align 4
	.globl	__musl_math_xflowf
	.hidden	__musl_math_xflowf
	.type	__musl_math_xflowf, @function
__musl_math_xflowf:
	movaps	%xmm0, %xmm1
	testl	%edi, %edi
	je	.L2
	xorps	.LC0(%rip), %xmm1
.L2:
	movss	%xmm1, -4(%rsp)
	movss	-4(%rsp), %xmm1
	mulss	%xmm1, %xmm0
	ret
	.size	__musl_math_xflowf, .-__musl_math_xflowf
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

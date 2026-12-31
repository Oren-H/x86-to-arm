	.file	"__math_uflowf.c"
	.text
	.p2align 4
	.globl	__musl_math_uflowf
	.hidden	__musl_math_uflowf
	.type	__musl_math_uflowf, @function
__musl_math_uflowf:
	movss	.LC0(%rip), %xmm0
	jmp	__musl_math_xflowf
	.size	__musl_math_uflowf, .-__musl_math_uflowf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	268435456
	.hidden	__musl_math_xflowf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

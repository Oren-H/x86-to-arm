	.file	"__math_oflowf.c"
	.text
	.p2align 4
	.globl	__musl_math_oflowf
	.hidden	__musl_math_oflowf
	.type	__musl_math_oflowf, @function
__musl_math_oflowf:
	movss	.LC0(%rip), %xmm0
	jmp	__musl_math_xflowf
	.size	__musl_math_oflowf, .-__musl_math_oflowf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1879048192
	.hidden	__musl_math_xflowf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

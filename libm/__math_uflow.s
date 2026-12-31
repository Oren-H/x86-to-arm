	.file	"__math_uflow.c"
	.text
	.p2align 4
	.globl	__musl_math_uflow
	.hidden	__musl_math_uflow
	.type	__musl_math_uflow, @function
__musl_math_uflow:
	movsd	.LC0(%rip), %xmm0
	jmp	__musl_math_xflow
	.size	__musl_math_uflow, .-__musl_math_uflow
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	268435456
	.hidden	__musl_math_xflow
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

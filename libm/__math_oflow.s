	.file	"__math_oflow.c"
	.text
	.p2align 4
	.globl	__musl_math_oflow
	.hidden	__musl_math_oflow
	.type	__musl_math_oflow, @function
__musl_math_oflow:
	movsd	.LC0(%rip), %xmm0
	jmp	__musl_math_xflow
	.size	__musl_math_oflow, .-__musl_math_oflow
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1879048192
	.hidden	__musl_math_xflow
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

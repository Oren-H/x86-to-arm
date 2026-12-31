	.file	"__math_invalid.c"
	.text
	.p2align 4
	.globl	__musl_math_invalid
	.hidden	__musl_math_invalid
	.type	__musl_math_invalid, @function
__musl_math_invalid:
	subsd	%xmm0, %xmm0
	divsd	%xmm0, %xmm0
	ret
	.size	__musl_math_invalid, .-__musl_math_invalid
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

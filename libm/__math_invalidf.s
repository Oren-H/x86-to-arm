	.file	"__math_invalidf.c"
	.text
	.p2align 4
	.globl	__musl_math_invalidf
	.hidden	__musl_math_invalidf
	.type	__musl_math_invalidf, @function
__musl_math_invalidf:
	subss	%xmm0, %xmm0
	divss	%xmm0, %xmm0
	ret
	.size	__musl_math_invalidf, .-__musl_math_invalidf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

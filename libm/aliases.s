	.file	"aliases.c"
	.text
	.p2align 4
	.globl	lgamma_r
	.type	lgamma_r, @function
lgamma_r:
	jmp	__musl_lgamma_r
	.size	lgamma_r, .-lgamma_r
	.p2align 4
	.globl	lgammaf_r
	.type	lgammaf_r, @function
lgammaf_r:
	jmp	__musl_lgammaf_r
	.size	lgammaf_r, .-lgammaf_r
	.hidden	__musl_lgammaf_r
	.hidden	__musl_lgamma_r
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

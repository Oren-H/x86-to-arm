	.file	"lgamma.c"
	.text
	.p2align 4
	.globl	lgamma
	.type	lgamma, @function
lgamma:
	leaq	signgam(%rip), %rdi
	jmp	__musl_lgamma_r
	.size	lgamma, .-lgamma
	.hidden	__musl_lgamma_r
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

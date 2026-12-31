	.file	"lgammaf.c"
	.text
	.p2align 4
	.globl	lgammaf
	.type	lgammaf, @function
lgammaf:
	leaq	signgam(%rip), %rdi
	jmp	__musl_lgammaf_r
	.size	lgammaf, .-lgammaf
	.hidden	__musl_lgammaf_r
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

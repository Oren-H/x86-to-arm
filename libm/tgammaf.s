	.file	"tgammaf.c"
	.text
	.p2align 4
	.globl	tgammaf
	.type	tgammaf, @function
tgammaf:
	subq	$8, %rsp
	cvtss2sd	%xmm0, %xmm0
	call	tgamma@PLT
	addq	$8, %rsp
	cvtsd2ss	%xmm0, %xmm0
	ret
	.size	tgammaf, .-tgammaf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

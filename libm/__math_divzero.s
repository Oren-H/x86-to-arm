	.file	"__math_divzero.c"
	.text
	.p2align 4
	.globl	__musl_math_divzero
	.hidden	__musl_math_divzero
	.type	__musl_math_divzero, @function
__musl_math_divzero:
	movsd	.LC1(%rip), %xmm0
	testl	%edi, %edi
	je	.L2
	movsd	.LC0(%rip), %xmm0
.L2:
	movsd	%xmm0, -8(%rsp)
	movsd	-8(%rsp), %xmm0
	pxor	%xmm1, %xmm1
	divsd	%xmm1, %xmm0
	ret
	.size	__musl_math_divzero, .-__musl_math_divzero
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	-1074790400
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

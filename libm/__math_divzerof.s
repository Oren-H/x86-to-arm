	.file	"__math_divzerof.c"
	.text
	.p2align 4
	.globl	__musl_math_divzerof
	.hidden	__musl_math_divzerof
	.type	__musl_math_divzerof, @function
__musl_math_divzerof:
	movss	.LC1(%rip), %xmm0
	testl	%edi, %edi
	je	.L2
	movss	.LC0(%rip), %xmm0
.L2:
	movss	%xmm0, -4(%rsp)
	movss	-4(%rsp), %xmm0
	pxor	%xmm1, %xmm1
	divss	%xmm1, %xmm0
	ret
	.size	__musl_math_divzerof, .-__musl_math_divzerof
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	-1082130432
	.align 4
.LC1:
	.long	1065353216
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

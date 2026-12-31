	.file	"__expo2f.c"
	.text
	.p2align 4
	.globl	__musl_expo2f
	.hidden	__musl_expo2f
	.type	__musl_expo2f, @function
__musl_expo2f:
	subq	$24, %rsp
	subss	.LC0(%rip), %xmm0
	movss	%xmm1, 12(%rsp)
	call	expf@PLT
	movss	12(%rsp), %xmm1
	movaps	%xmm0, %xmm2
	movss	.LC1(%rip), %xmm0
	addq	$24, %rsp
	mulss	%xmm0, %xmm1
	mulss	%xmm2, %xmm1
	mulss	%xmm1, %xmm0
	ret
	.size	__musl_expo2f, .-__musl_expo2f
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1126359996
	.align 4
.LC1:
	.long	2046820352
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

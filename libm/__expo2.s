	.file	"__expo2.c"
	.text
	.p2align 4
	.globl	__musl_expo2
	.hidden	__musl_expo2
	.type	__musl_expo2, @function
__musl_expo2:
	subq	$24, %rsp
	subsd	.LC0(%rip), %xmm0
	movsd	%xmm1, 8(%rsp)
	call	exp@PLT
	movsd	8(%rsp), %xmm1
	movapd	%xmm0, %xmm2
	movsd	.LC1(%rip), %xmm0
	addq	$24, %rsp
	mulsd	%xmm0, %xmm1
	mulsd	%xmm2, %xmm1
	mulsd	%xmm1, %xmm0
	ret
	.size	__musl_expo2, .-__musl_expo2
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	354082187
	.long	1083580518
	.align 8
.LC1:
	.long	0
	.long	2143289344
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

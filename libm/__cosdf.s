	.file	"__cosdf.c"
	.text
	.p2align 4
	.globl	__musl_cosdf
	.hidden	__musl_cosdf
	.type	__musl_cosdf, @function
__musl_cosdf:
	mulsd	%xmm0, %xmm0
	movsd	.LC2(%rip), %xmm2
	movsd	.LC0(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	movapd	%xmm0, %xmm3
	mulsd	%xmm0, %xmm3
	addsd	.LC1(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	%xmm2, %xmm1
	movsd	.LC3(%rip), %xmm2
	mulsd	%xmm0, %xmm2
	mulsd	%xmm3, %xmm0
	subsd	.LC4(%rip), %xmm2
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	ret
	.size	__musl_cosdf, .-__musl_cosdf
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	-49521023
	.long	-1075838977
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	-519751102
	.long	1067799891
	.align 8
.LC3:
	.long	-521252759
	.long	1056543554
	.align 8
.LC4:
	.long	-401662425
	.long	1062649991
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

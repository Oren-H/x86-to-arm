	.file	"__sindf.c"
	.text
	.p2align 4
	.globl	__musl_sindf
	.hidden	__musl_sindf
	.type	__musl_sindf, @function
__musl_sindf:
	movapd	%xmm0, %xmm1
	movapd	%xmm0, %xmm4
	movsd	.LC0(%rip), %xmm3
	mulsd	%xmm0, %xmm1
	mulsd	%xmm1, %xmm4
	movapd	%xmm1, %xmm2
	mulsd	%xmm1, %xmm2
	mulsd	%xmm1, %xmm3
	mulsd	.LC2(%rip), %xmm1
	subsd	.LC1(%rip), %xmm3
	subsd	.LC3(%rip), %xmm1
	mulsd	%xmm4, %xmm2
	mulsd	%xmm4, %xmm1
	mulsd	%xmm3, %xmm2
	addsd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	addsd	%xmm1, %xmm2
	cvtsd2ss	%xmm2, %xmm0
	ret
	.size	__musl_sindf, .-__musl_sindf
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	-1942272345
	.long	1053216135
	.align 8
.LC1:
	.long	-490018956
	.long	1059717369
	.align 8
.LC2:
	.long	-1989215310
	.long	1065423120
	.align 8
.LC3:
	.long	1422634103
	.long	1069897045
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

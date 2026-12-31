	.file	"__sin.c"
	.text
	.p2align 4
	.globl	__musl_sin
	.hidden	__musl_sin
	.type	__musl_sin, @function
__musl_sin:
	movapd	%xmm0, %xmm3
	movsd	.LC0(%rip), %xmm4
	movapd	%xmm0, %xmm5
	mulsd	%xmm0, %xmm3
	mulsd	%xmm3, %xmm4
	movapd	%xmm3, %xmm2
	mulsd	%xmm3, %xmm2
	subsd	.LC1(%rip), %xmm4
	mulsd	%xmm3, %xmm5
	mulsd	%xmm3, %xmm2
	mulsd	%xmm4, %xmm2
	movsd	.LC2(%rip), %xmm4
	mulsd	%xmm3, %xmm4
	subsd	.LC3(%rip), %xmm4
	mulsd	%xmm3, %xmm4
	addsd	.LC4(%rip), %xmm4
	addsd	%xmm4, %xmm2
	testl	%edi, %edi
	jne	.L2
	mulsd	%xmm3, %xmm2
	subsd	.LC5(%rip), %xmm2
	mulsd	%xmm5, %xmm2
	addsd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	movsd	.LC6(%rip), %xmm4
	mulsd	%xmm5, %xmm2
	mulsd	.LC5(%rip), %xmm5
	mulsd	%xmm1, %xmm4
	subsd	%xmm2, %xmm4
	movapd	%xmm4, %xmm2
	mulsd	%xmm3, %xmm2
	subsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm1
	addsd	%xmm5, %xmm1
	subsd	%xmm1, %xmm0
	ret
	.size	__musl_sin, .-__musl_sin
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	1523570044
	.long	1038473530
	.align 8
.LC1:
	.long	-1976853269
	.long	1046144486
	.align 8
.LC2:
	.long	1471282813
	.long	1053236707
	.align 8
.LC3:
	.long	432103893
	.long	1059717536
	.align 8
.LC4:
	.long	286324902
	.long	1065423121
	.align 8
.LC5:
	.long	1431655753
	.long	1069897045
	.align 8
.LC6:
	.long	0
	.long	1071644672
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

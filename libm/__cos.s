	.file	"__cos.c"
	.text
	.p2align 4
	.globl	__musl_cos
	.hidden	__musl_cos
	.type	__musl_cos, @function
__musl_cos:
	movapd	%xmm0, %xmm2
	movapd	%xmm0, %xmm4
	movsd	.LC0(%rip), %xmm7
	movsd	.LC1(%rip), %xmm5
	mulsd	%xmm0, %xmm2
	movsd	.LC2(%rip), %xmm0
	mulsd	%xmm1, %xmm4
	movapd	%xmm5, %xmm6
	mulsd	%xmm2, %xmm0
	movapd	%xmm2, %xmm3
	mulsd	%xmm2, %xmm3
	addsd	.LC3(%rip), %xmm0
	mulsd	%xmm2, %xmm7
	mulsd	%xmm2, %xmm0
	subsd	.LC4(%rip), %xmm0
	mulsd	%xmm3, %xmm3
	subsd	%xmm7, %xmm6
	subsd	%xmm6, %xmm5
	mulsd	%xmm3, %xmm0
	movsd	.LC5(%rip), %xmm3
	mulsd	%xmm2, %xmm3
	subsd	%xmm7, %xmm5
	subsd	.LC6(%rip), %xmm3
	mulsd	%xmm2, %xmm3
	addsd	.LC7(%rip), %xmm3
	mulsd	%xmm2, %xmm3
	addsd	%xmm3, %xmm0
	mulsd	%xmm2, %xmm0
	subsd	%xmm4, %xmm0
	addsd	%xmm5, %xmm0
	addsd	%xmm6, %xmm0
	ret
	.size	__musl_cos, .-__musl_cos
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1071644672
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	-1098368812
	.long	-1112999191
	.align 8
.LC3:
	.long	-1112231484
	.long	1042411166
	.align 8
.LC4:
	.long	-2137238867
	.long	1049787983
	.align 8
.LC5:
	.long	432739728
	.long	1056571808
	.align 8
.LC6:
	.long	381768055
	.long	1062650220
	.align 8
.LC7:
	.long	1431655756
	.long	1067799893
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

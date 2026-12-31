	.file	"__tandf.c"
	.text
	.p2align 4
	.globl	__musl_tandf
	.hidden	__musl_tandf
	.type	__musl_tandf, @function
__musl_tandf:
	movapd	%xmm0, %xmm1
	movapd	%xmm0, %xmm3
	movsd	.LC0(%rip), %xmm2
	movsd	.LC2(%rip), %xmm4
	mulsd	%xmm0, %xmm1
	movapd	%xmm3, %xmm5
	mulsd	%xmm1, %xmm2
	movapd	%xmm1, %xmm0
	mulsd	%xmm1, %xmm0
	addsd	.LC1(%rip), %xmm2
	mulsd	%xmm1, %xmm5
	mulsd	%xmm1, %xmm4
	addsd	.LC3(%rip), %xmm4
	mulsd	.LC4(%rip), %xmm1
	mulsd	%xmm0, %xmm2
	mulsd	%xmm5, %xmm0
	addsd	%xmm4, %xmm2
	mulsd	%xmm0, %xmm2
	movsd	.LC5(%rip), %xmm0
	addsd	%xmm1, %xmm0
	mulsd	%xmm5, %xmm0
	addsd	%xmm3, %xmm0
	addsd	%xmm2, %xmm0
	testl	%edi, %edi
	je	.L2
	movsd	.LC6(%rip), %xmm1
	divsd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cvtsd2ss	%xmm0, %xmm0
	ret
	.size	__musl_tandf, .-__musl_tandf
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	-1080615987
	.long	1065575097
	.align 8
.LC1:
	.long	-51579826
	.long	1063804333
	.align 8
.LC2:
	.long	-1869859890
	.long	1066999283
	.align 8
.LC3:
	.long	495344382
	.long	1068192969
	.align 8
.LC4:
	.long	949591922
	.long	1069617917
	.align 8
.LC5:
	.long	874039711
	.long	1070945613
	.align 8
.LC6:
	.long	0
	.long	-1074790400
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

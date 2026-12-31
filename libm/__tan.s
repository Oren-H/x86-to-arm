	.file	"__tan.c"
	.text
	.p2align 4
	.globl	__musl_tan
	.hidden	__musl_tan
	.type	__musl_tan, @function
__musl_tan:
	movq	%xmm0, %rsi
	movapd	%xmm0, %xmm2
	movl	%edi, %eax
	shrq	$32, %rsi
	movl	%esi, %ecx
	andl	$2147483647, %ecx
	cmpl	$1072010279, %ecx
	jbe	.L2
	movl	%esi, %edx
	shrl	$31, %edx
	je	.L3
	movq	.LC1(%rip), %xmm0
	xorpd	%xmm0, %xmm2
	xorpd	%xmm0, %xmm1
.L3:
	movsd	.LC2(%rip), %xmm0
	subsd	%xmm2, %xmm0
	movsd	.LC3(%rip), %xmm2
	subsd	%xmm1, %xmm2
	pxor	%xmm1, %xmm1
	addsd	%xmm0, %xmm2
.L2:
	movapd	%xmm2, %xmm4
	movsd	.LC4(%rip), %xmm0
	movsd	.LC10(%rip), %xmm5
	movapd	%xmm2, %xmm3
	mulsd	%xmm2, %xmm4
	mulsd	%xmm4, %xmm3
	movapd	%xmm4, %xmm6
	mulsd	%xmm4, %xmm6
	mulsd	%xmm6, %xmm0
	addsd	.LC5(%rip), %xmm0
	mulsd	%xmm6, %xmm5
	addsd	.LC11(%rip), %xmm5
	mulsd	%xmm6, %xmm0
	addsd	.LC6(%rip), %xmm0
	mulsd	%xmm6, %xmm5
	addsd	.LC12(%rip), %xmm5
	mulsd	%xmm6, %xmm0
	addsd	.LC7(%rip), %xmm0
	mulsd	%xmm6, %xmm5
	addsd	.LC13(%rip), %xmm5
	mulsd	%xmm6, %xmm0
	addsd	.LC8(%rip), %xmm0
	mulsd	%xmm6, %xmm5
	addsd	.LC14(%rip), %xmm5
	mulsd	%xmm6, %xmm0
	addsd	.LC9(%rip), %xmm0
	mulsd	%xmm6, %xmm5
	addsd	.LC15(%rip), %xmm5
	mulsd	%xmm4, %xmm0
	addsd	%xmm5, %xmm0
	mulsd	%xmm3, %xmm0
	mulsd	.LC16(%rip), %xmm3
	addsd	%xmm1, %xmm0
	mulsd	%xmm4, %xmm0
	addsd	%xmm0, %xmm1
	movapd	%xmm2, %xmm0
	addsd	%xmm1, %xmm3
	addsd	%xmm3, %xmm0
	cmpl	$1072010279, %ecx
	ja	.L16
	testl	%eax, %eax
	je	.L1
	movsd	.LC17(%rip), %xmm4
	movq	%xmm0, %rdx
	movabsq	$-4294967296, %rax
	andq	%rax, %rdx
	divsd	%xmm0, %xmm4
	movq	%rdx, %xmm1
	movapd	%xmm1, %xmm5
	subsd	%xmm2, %xmm5
	subsd	%xmm5, %xmm3
	movq	%xmm4, %rdi
	andq	%rdi, %rax
	movq	%rax, %xmm0
	mulsd	%xmm0, %xmm3
	mulsd	%xmm0, %xmm1
	addsd	.LC18(%rip), %xmm1
	addsd	%xmm1, %xmm3
	mulsd	%xmm4, %xmm3
	addsd	%xmm3, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	addl	%eax, %eax
	pxor	%xmm4, %xmm4
	movapd	%xmm0, %xmm1
	movl	$1, %ecx
	mulsd	%xmm0, %xmm1
	subl	%eax, %ecx
	cvtsi2sdl	%ecx, %xmm4
	addsd	%xmm4, %xmm0
	divsd	%xmm0, %xmm1
	subsd	%xmm1, %xmm3
	addsd	%xmm2, %xmm3
	addsd	%xmm3, %xmm3
	subsd	%xmm3, %xmm4
	movapd	%xmm4, %xmm0
	testl	%edx, %edx
	je	.L1
	xorpd	.LC1(%rip), %xmm0
	ret
	.size	__musl_tan, .-__musl_tan
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	1413754136
	.long	1072243195
	.align 8
.LC3:
	.long	856972295
	.long	1015129638
	.align 8
.LC4:
	.long	1958705876
	.long	1056647792
	.align 8
.LC5:
	.long	854632425
	.long	1058191375
	.align 8
.LC6:
	.long	445452392
	.long	1060120311
	.align 8
.LC7:
	.long	-18840811
	.long	1062722504
	.align 8
.LC8:
	.long	-378633069
	.long	1065494243
	.align 8
.LC9:
	.long	464732670
	.long	1068212666
	.align 8
.LC10:
	.long	-614444173
	.long	-1091340853
	.align 8
.LC11:
	.long	-1606970714
	.long	1058307720
	.align 8
.LC12:
	.long	-218995455
	.long	1061373144
	.align 8
.LC13:
	.long	-917109976
	.long	1064135970
	.align 8
.LC14:
	.long	-2079926729
	.long	1066820852
	.align 8
.LC15:
	.long	286326394
	.long	1069617425
	.align 8
.LC16:
	.long	1431655779
	.long	1070945621
	.align 8
.LC17:
	.long	0
	.long	-1074790400
	.align 8
.LC18:
	.long	0
	.long	1072693248
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

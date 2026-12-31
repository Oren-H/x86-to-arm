	.file	"atan.c"
	.text
	.p2align 4
	.globl	atan
	.type	atan, @function
atan:
	movq	%xmm0, %rsi
	shrq	$32, %rsi
	movl	%esi, %ecx
	movl	%esi, %eax
	andl	$2147483647, %ecx
	shrl	$31, %eax
	cmpl	$1141899263, %ecx
	jbe	.L2
	ucomisd	%xmm0, %xmm0
	jp	.L1
	movsd	.LC0(%rip), %xmm0
	testl	%eax, %eax
	je	.L1
	movsd	.LC1(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1071382527, %ecx
	ja	.L5
	movq	$-1, %rdx
	cmpl	$1044381695, %ecx
	jbe	.L18
.L6:
	movapd	%xmm0, %xmm2
	movsd	.LC7(%rip), %xmm1
	mulsd	%xmm0, %xmm2
	movapd	%xmm2, %xmm3
	mulsd	%xmm2, %xmm3
	mulsd	%xmm3, %xmm1
	addsd	.LC8(%rip), %xmm1
	mulsd	%xmm3, %xmm1
	addsd	.LC9(%rip), %xmm1
	mulsd	%xmm3, %xmm1
	addsd	.LC10(%rip), %xmm1
	mulsd	%xmm3, %xmm1
	addsd	.LC11(%rip), %xmm1
	mulsd	%xmm3, %xmm1
	addsd	.LC12(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	movsd	.LC13(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	subsd	.LC14(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	subsd	.LC15(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	subsd	.LC16(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	subsd	.LC17(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	addsd	%xmm2, %xmm1
	mulsd	%xmm0, %xmm1
	cmpl	$-1, %edx
	je	.L19
	leaq	atanlo(%rip), %rcx
	subsd	(%rcx,%rdx,8), %xmm1
	leaq	atanhi(%rip), %rcx
	subsd	%xmm0, %xmm1
	movsd	(%rcx,%rdx,8), %xmm0
	subsd	%xmm1, %xmm0
	testl	%eax, %eax
	je	.L1
	xorpd	.LC18(%rip), %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	andpd	.LC2(%rip), %xmm0
	movapd	%xmm0, %xmm1
	cmpl	$1072889855, %ecx
	ja	.L7
	cmpl	$1072037887, %ecx
	ja	.L8
	addsd	%xmm0, %xmm0
	addsd	.LC4(%rip), %xmm1
	xorl	%edx, %edx
	subsd	.LC3(%rip), %xmm0
	divsd	%xmm1, %xmm0
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L7:
	cmpl	$1073971199, %ecx
	ja	.L9
	movsd	.LC5(%rip), %xmm2
	movl	$2, %edx
	mulsd	%xmm2, %xmm1
	subsd	%xmm2, %xmm0
	addsd	.LC3(%rip), %xmm1
	divsd	%xmm1, %xmm0
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L18:
	testl	$2146435072, %esi
	jne	.L1
	pxor	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm1
	movss	%xmm1, -4(%rsp)
	ret
	.p2align 4,,10
	.p2align 3
.L19:
	subsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	movsd	.LC6(%rip), %xmm0
	movl	$3, %edx
	divsd	%xmm1, %xmm0
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L8:
	movsd	.LC3(%rip), %xmm2
	movl	$1, %edx
	subsd	%xmm2, %xmm0
	addsd	%xmm2, %xmm1
	divsd	%xmm1, %xmm0
	jmp	.L6
	.size	atan, .-atan
	.section	.rodata
	.align 32
	.type	atanlo, @object
	.size	atanlo, 32
atanlo:
	.long	573531618
	.long	1014639487
	.long	856972295
	.long	1015129638
	.long	2062601149
	.long	1013974920
	.long	856972295
	.long	1016178214
	.align 32
	.type	atanhi, @object
	.size	atanhi, 32
atanhi:
	.long	90291023
	.long	1071492199
	.long	1413754136
	.long	1072243195
	.long	-763234661
	.long	1072657163
	.long	1413754136
	.long	1073291771
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	1413754136
	.long	1073291771
	.align 8
.LC1:
	.long	1413754136
	.long	-1074191877
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC4:
	.long	0
	.long	1073741824
	.align 8
.LC5:
	.long	0
	.long	1073217536
	.align 8
.LC6:
	.long	0
	.long	-1074790400
	.align 8
.LC7:
	.long	-484255215
	.long	1066446138
	.align 8
.LC8:
	.long	611716587
	.long	1068071755
	.align 8
.LC9:
	.long	-1596965551
	.long	1068567910
	.align 8
.LC10:
	.long	-984866706
	.long	1068975565
	.align 8
.LC11:
	.long	-1845459969
	.long	1069697316
	.align 8
.LC12:
	.long	1431655693
	.long	1070945621
	.align 8
.LC13:
	.long	745172015
	.long	-1079856060
	.align 8
.LC14:
	.long	1390345626
	.long	1068359213
	.align 8
.LC15:
	.long	-1351312787
	.long	1068740850
	.align 8
.LC16:
	.long	-31254927
	.long	1069314502
	.align 8
.LC17:
	.long	-1718031420
	.long	1070176665
	.section	.rodata.cst16
	.align 16
.LC18:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"expm1.c"
	.text
	.p2align 4
	.globl	expm1
	.type	expm1, @function
expm1:
	movq	%xmm0, %rax
	movq	%rax, %rcx
	shrq	$63, %rax
	shrq	$32, %rcx
	movl	%ecx, %edx
	andl	$2147483647, %edx
	cmpl	$1078159481, %edx
	jbe	.L2
	ucomisd	%xmm0, %xmm0
	jp	.L1
	testq	%rax, %rax
	jne	.L22
	comisd	.LC5(%rip), %xmm0
	ja	.L30
	movsd	.LC8(%rip), %xmm2
	movsd	.LC1(%rip), %xmm4
	mulsd	%xmm0, %xmm2
	movapd	%xmm4, %xmm1
.L11:
	addsd	%xmm2, %xmm1
	movsd	.LC7(%rip), %xmm2
	movapd	%xmm0, %xmm3
	cvttsd2sil	%xmm1, %eax
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	mulsd	%xmm1, %xmm2
	mulsd	.LC3(%rip), %xmm1
	subsd	%xmm2, %xmm3
.L10:
	movapd	%xmm3, %xmm0
	subsd	%xmm1, %xmm0
	subsd	%xmm0, %xmm3
	subsd	%xmm1, %xmm3
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1071001154, %edx
	ja	.L31
	cmpl	$1016070143, %edx
	jbe	.L32
	movsd	.LC1(%rip), %xmm4
	xorl	%eax, %eax
.L12:
	movapd	%xmm0, %xmm6
	movapd	%xmm0, %xmm2
	movsd	.LC9(%rip), %xmm1
	movsd	.LC14(%rip), %xmm5
	mulsd	%xmm4, %xmm6
	mulsd	%xmm6, %xmm2
	movapd	%xmm6, %xmm7
	movsd	.LC15(%rip), %xmm6
	mulsd	%xmm2, %xmm1
	addsd	.LC10(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	subsd	.LC11(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	addsd	.LC12(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	subsd	.LC13(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	addsd	%xmm5, %xmm1
	mulsd	%xmm1, %xmm7
	subsd	%xmm7, %xmm6
	movsd	.LC16(%rip), %xmm7
	subsd	%xmm6, %xmm1
	mulsd	%xmm0, %xmm6
	subsd	%xmm6, %xmm7
	divsd	%xmm7, %xmm1
	mulsd	%xmm2, %xmm1
	testl	%eax, %eax
	je	.L33
	subsd	%xmm3, %xmm1
	mulsd	%xmm0, %xmm1
	subsd	%xmm3, %xmm1
	subsd	%xmm2, %xmm1
	cmpl	$-1, %eax
	je	.L34
	cmpl	$1, %eax
	je	.L35
	leal	1023(%rax), %edx
	movq	%rdx, %rsi
	salq	$52, %rsi
	cmpl	$56, %eax
	ja	.L36
	movl	$1023, %edx
	subl	%eax, %edx
	salq	$52, %rdx
	cmpl	$19, %eax
	jg	.L21
	movq	%rdx, %xmm4
	subsd	%xmm1, %xmm0
	subsd	%xmm4, %xmm5
	addsd	%xmm5, %xmm0
	movq	%rsi, %xmm5
	mulsd	%xmm5, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L31:
	cmpl	$1072734897, %edx
	ja	.L8
	movapd	%xmm0, %xmm3
	testq	%rax, %rax
	jne	.L9
	subsd	.LC7(%rip), %xmm3
	movsd	.LC3(%rip), %xmm1
	movl	$1, %eax
	movsd	.LC1(%rip), %xmm4
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L36:
	subsd	%xmm1, %xmm0
	addsd	%xmm5, %xmm0
	cmpl	$1024, %eax
	je	.L37
	movq	%rsi, %xmm4
	mulsd	%xmm0, %xmm4
	movapd	%xmm4, %xmm0
.L20:
	subsd	%xmm5, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L33:
	mulsd	%xmm0, %xmm1
	subsd	%xmm2, %xmm1
	subsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	movsd	.LC4(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L32:
	testl	$2146435072, %ecx
	jne	.L1
	pxor	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm1
	movss	%xmm1, -4(%rsp)
	ret
	.p2align 4,,10
	.p2align 3
.L30:
	mulsd	.LC6(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L35:
	movsd	.LC17(%rip), %xmm2
	comisd	%xmm0, %xmm2
	jbe	.L28
	addsd	%xmm4, %xmm0
	subsd	%xmm0, %xmm1
	movsd	.LC18(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	addsd	.LC7(%rip), %xmm3
	movsd	.LC2(%rip), %xmm1
	movl	$-1, %eax
	movsd	.LC1(%rip), %xmm4
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L8:
	movsd	.LC8(%rip), %xmm2
	mulsd	%xmm0, %xmm2
	testq	%rax, %rax
	je	.L23
	movsd	.LC0(%rip), %xmm1
	movsd	.LC1(%rip), %xmm4
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L34:
	subsd	%xmm1, %xmm0
	mulsd	%xmm4, %xmm0
	subsd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	movq	%rdx, %xmm4
	addsd	%xmm4, %xmm1
	subsd	%xmm1, %xmm0
	addsd	%xmm5, %xmm0
	movq	%rsi, %xmm5
	mulsd	%xmm5, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L28:
	subsd	%xmm1, %xmm0
	addsd	%xmm0, %xmm0
	addsd	%xmm5, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L37:
	addsd	%xmm0, %xmm0
	mulsd	.LC6(%rip), %xmm0
	jmp	.L20
.L23:
	movsd	.LC1(%rip), %xmm4
	movapd	%xmm4, %xmm1
	jmp	.L11
	.size	expm1, .-expm1
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	-1075838976
	.align 8
.LC1:
	.long	0
	.long	1071644672
	.align 8
.LC2:
	.long	897137782
	.long	-1108723217
	.align 8
.LC3:
	.long	897137782
	.long	1038760431
	.align 8
.LC4:
	.long	0
	.long	-1074790400
	.align 8
.LC5:
	.long	-17155601
	.long	1082535490
	.align 8
.LC6:
	.long	0
	.long	2145386496
	.align 8
.LC7:
	.long	-18874368
	.long	1072049730
	.align 8
.LC8:
	.long	1697350398
	.long	1073157447
	.align 8
.LC9:
	.long	1846133549
	.long	-1098187337
	.align 8
.LC10:
	.long	-2031726023
	.long	1053872074
	.align 8
.LC11:
	.long	-1632969801
	.long	1058328089
	.align 8
.LC12:
	.long	436098437
	.long	1062863264
	.align 8
.LC13:
	.long	286331124
	.long	1067520273
	.align 8
.LC14:
	.long	0
	.long	1072693248
	.align 8
.LC15:
	.long	0
	.long	1074266112
	.align 8
.LC16:
	.long	0
	.long	1075314688
	.align 8
.LC17:
	.long	0
	.long	-1076887552
	.align 8
.LC18:
	.long	0
	.long	-1073741824
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

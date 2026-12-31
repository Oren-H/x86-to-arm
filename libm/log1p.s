	.file	"log1p.c"
	.text
	.p2align 4
	.globl	log1p
	.type	log1p, @function
log1p:
	movq	%xmm0, %rax
	movapd	%xmm0, %xmm2
	shrq	$32, %rax
	leal	-1071284858(%rax), %edx
	cmpl	$1076198789, %edx
	jbe	.L2
	movl	$3220176895, %edx
	cmpq	%rax, %rdx
	jnb	.L3
	movsd	.LC1(%rip), %xmm0
	ucomisd	%xmm0, %xmm2
	jp	.L4
	jne	.L4
	pxor	%xmm1, %xmm1
	divsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpq	$2146435071, %rax
	ja	.L8
.L10:
	movsd	.LC2(%rip), %xmm1
	movapd	%xmm2, %xmm3
	pxor	%xmm0, %xmm0
	addsd	%xmm1, %xmm3
	movq	%xmm3, %rcx
	movq	%rcx, %rax
	shrq	$32, %rax
	addl	$614242, %eax
	movl	%eax, %edx
	shrl	$20, %edx
	subl	$1023, %edx
	cmpl	$53, %edx
	jg	.L11
	movapd	%xmm3, %xmm4
	cmpl	$1, %edx
	jle	.L12
	subsd	%xmm2, %xmm4
	movapd	%xmm1, %xmm0
	subsd	%xmm4, %xmm0
.L13:
	divsd	%xmm3, %xmm0
.L11:
	pxor	%xmm3, %xmm3
	movsd	.LC3(%rip), %xmm5
	andl	$1048575, %eax
	movl	%ecx, %ecx
	cvtsi2sdl	%edx, %xmm3
	addq	$1072079006, %rax
	salq	$32, %rax
	orq	%rcx, %rax
	movq	%rax, %xmm2
	mulsd	%xmm3, %xmm5
	subsd	%xmm1, %xmm2
	mulsd	.LC4(%rip), %xmm3
	addsd	%xmm0, %xmm5
.L9:
	movsd	.LC6(%rip), %xmm0
	movapd	%xmm2, %xmm6
	movsd	.LC7(%rip), %xmm1
	movsd	.LC5(%rip), %xmm4
	addsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm4
	divsd	%xmm0, %xmm6
	mulsd	%xmm2, %xmm4
	movapd	%xmm6, %xmm0
	mulsd	%xmm6, %xmm0
	movapd	%xmm0, %xmm7
	mulsd	%xmm0, %xmm7
	mulsd	%xmm7, %xmm1
	addsd	.LC8(%rip), %xmm1
	mulsd	%xmm7, %xmm1
	addsd	.LC9(%rip), %xmm1
	mulsd	%xmm7, %xmm1
	addsd	.LC10(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	movsd	.LC11(%rip), %xmm0
	mulsd	%xmm7, %xmm0
	addsd	.LC12(%rip), %xmm0
	mulsd	%xmm7, %xmm0
	addsd	.LC13(%rip), %xmm0
	mulsd	%xmm7, %xmm0
	addsd	%xmm0, %xmm1
	addsd	%xmm4, %xmm1
	mulsd	%xmm6, %xmm1
	movapd	%xmm1, %xmm0
	addsd	%xmm5, %xmm0
	subsd	%xmm4, %xmm0
	addsd	%xmm2, %xmm0
	addsd	%xmm3, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	leal	(%rax,%rax), %edx
	cmpl	$2034237439, %edx
	jbe	.L19
	movl	$3218259652, %edx
	cmpq	%rax, %rdx
	jb	.L10
	pxor	%xmm3, %xmm3
	movapd	%xmm3, %xmm5
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L19:
	testl	$2146435072, %eax
	jne	.L8
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -4(%rsp)
.L8:
	movapd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	subsd	%xmm2, %xmm2
	pxor	%xmm1, %xmm1
	movapd	%xmm2, %xmm0
	divsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	subsd	%xmm1, %xmm4
	subsd	%xmm4, %xmm2
	movapd	%xmm2, %xmm0
	jmp	.L13
	.size	log1p, .-log1p
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	-1074790400
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.align 8
.LC3:
	.long	897137782
	.long	1038760431
	.align 8
.LC4:
	.long	-18874368
	.long	1072049730
	.align 8
.LC5:
	.long	0
	.long	1071644672
	.align 8
.LC6:
	.long	0
	.long	1073741824
	.align 8
.LC7:
	.long	-549563836
	.long	1069740306
	.align 8
.LC8:
	.long	-1765080098
	.long	1070024292
	.align 8
.LC9:
	.long	-1809673383
	.long	1070745892
	.align 8
.LC10:
	.long	1431655827
	.long	1071994197
	.align 8
.LC11:
	.long	-797391201
	.long	1069783561
	.align 8
.LC12:
	.long	495876271
	.long	1070363077
	.align 8
.LC13:
	.long	-1718093308
	.long	1071225241
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

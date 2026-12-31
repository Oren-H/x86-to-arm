	.file	"expm1f.c"
	.text
	.p2align 4
	.globl	expm1f
	.type	expm1f, @function
expm1f:
	movd	%xmm0, %edx
	movl	%edx, %eax
	movl	%edx, %ecx
	andl	$2147483647, %eax
	shrl	$31, %ecx
	cmpl	$1100331075, %eax
	jbe	.L2
	cmpl	$2139095040, %eax
	ja	.L1
	testl	%ecx, %ecx
	jne	.L22
	cmpl	$1118925335, %eax
	ja	.L31
	movss	.LC7(%rip), %xmm2
	movss	.LC1(%rip), %xmm3
	mulss	%xmm0, %xmm2
	movaps	%xmm3, %xmm1
.L10:
	addss	%xmm2, %xmm1
	movss	.LC6(%rip), %xmm2
	movaps	%xmm0, %xmm5
	cvttss2sil	%xmm1, %eax
	pxor	%xmm1, %xmm1
	cvtsi2ssl	%eax, %xmm1
	mulss	%xmm1, %xmm2
	mulss	.LC3(%rip), %xmm1
	subss	%xmm2, %xmm5
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1051816472, %eax
	ja	.L32
	cmpl	$855638015, %eax
	jbe	.L33
	movss	.LC1(%rip), %xmm3
	movaps	%xmm0, %xmm2
	movss	.LC8(%rip), %xmm1
	mulss	%xmm0, %xmm3
	mulss	%xmm3, %xmm2
	movaps	%xmm3, %xmm4
	movss	.LC11(%rip), %xmm3
	mulss	%xmm2, %xmm1
	subss	.LC9(%rip), %xmm1
	mulss	%xmm2, %xmm1
	addss	.LC10(%rip), %xmm1
	mulss	%xmm1, %xmm4
	subss	%xmm4, %xmm3
	movss	.LC12(%rip), %xmm4
	subss	%xmm3, %xmm1
	mulss	%xmm0, %xmm3
	subss	%xmm3, %xmm4
	divss	%xmm4, %xmm1
	mulss	%xmm2, %xmm1
.L11:
	mulss	%xmm0, %xmm1
	subss	%xmm2, %xmm1
	subss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L32:
	cmpl	$1065686417, %eax
	ja	.L7
	movaps	%xmm0, %xmm5
	testl	%ecx, %ecx
	jne	.L8
	subss	.LC6(%rip), %xmm5
	movss	.LC3(%rip), %xmm1
	movl	$1, %eax
	movss	.LC1(%rip), %xmm3
.L9:
	movaps	%xmm5, %xmm0
	movss	.LC10(%rip), %xmm4
	subss	%xmm1, %xmm0
	movaps	%xmm0, %xmm6
	movaps	%xmm0, %xmm2
	subss	%xmm0, %xmm5
	mulss	%xmm3, %xmm6
	subss	%xmm1, %xmm5
	movss	.LC8(%rip), %xmm1
	mulss	%xmm6, %xmm2
	movaps	%xmm6, %xmm7
	movss	.LC11(%rip), %xmm6
	mulss	%xmm2, %xmm1
	subss	.LC9(%rip), %xmm1
	mulss	%xmm2, %xmm1
	addss	%xmm4, %xmm1
	mulss	%xmm1, %xmm7
	subss	%xmm7, %xmm6
	movss	.LC12(%rip), %xmm7
	subss	%xmm6, %xmm1
	mulss	%xmm0, %xmm6
	subss	%xmm6, %xmm7
	divss	%xmm7, %xmm1
	mulss	%xmm2, %xmm1
	testl	%eax, %eax
	je	.L11
	subss	%xmm5, %xmm1
	mulss	%xmm0, %xmm1
	subss	%xmm5, %xmm1
	subss	%xmm2, %xmm1
	cmpl	$-1, %eax
	je	.L34
	cmpl	$1, %eax
	je	.L35
	leal	127(%rax), %edx
	sall	$23, %edx
	movl	%edx, %ecx
	cmpl	$56, %eax
	ja	.L36
	movl	$127, %edx
	subl	%eax, %edx
	sall	$23, %edx
	cmpl	$22, %eax
	jg	.L21
	movd	%edx, %xmm7
	subss	%xmm1, %xmm0
	subss	%xmm7, %xmm4
	addss	%xmm4, %xmm0
	movd	%ecx, %xmm4
	mulss	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L31:
	mulss	.LC5(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	movss	.LC4(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L33:
	andl	$2139095040, %edx
	jne	.L1
	movaps	%xmm0, %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, -4(%rsp)
	ret
	.p2align 4,,10
	.p2align 3
.L35:
	movss	.LC13(%rip), %xmm2
	comiss	%xmm0, %xmm2
	jbe	.L29
	addss	%xmm3, %xmm0
	subss	%xmm0, %xmm1
	movss	.LC14(%rip), %xmm0
	mulss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	addss	.LC6(%rip), %xmm5
	movss	.LC2(%rip), %xmm1
	movl	$-1, %eax
	movss	.LC1(%rip), %xmm3
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L7:
	movss	.LC7(%rip), %xmm2
	mulss	%xmm0, %xmm2
	testl	%ecx, %ecx
	je	.L23
	movss	.LC0(%rip), %xmm1
	movss	.LC1(%rip), %xmm3
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L34:
	subss	%xmm1, %xmm0
	mulss	%xmm3, %xmm0
	subss	%xmm3, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L36:
	subss	%xmm1, %xmm0
	addss	%xmm4, %xmm0
	cmpl	$128, %eax
	je	.L37
	movd	%edx, %xmm7
	mulss	%xmm0, %xmm7
	movaps	%xmm7, %xmm0
.L20:
	subss	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	movd	%edx, %xmm3
	addss	%xmm3, %xmm1
	subss	%xmm1, %xmm0
	addss	%xmm4, %xmm0
	movd	%ecx, %xmm4
	mulss	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L29:
	subss	%xmm1, %xmm0
	addss	%xmm0, %xmm0
	addss	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L37:
	addss	%xmm0, %xmm0
	mulss	.LC5(%rip), %xmm0
	jmp	.L20
.L23:
	movss	.LC1(%rip), %xmm3
	movaps	%xmm3, %xmm1
	jmp	.L10
	.size	expm1f, .-expm1f
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	-1090519040
	.align 4
.LC1:
	.long	1056964608
	.align 4
.LC2:
	.long	-1223165999
	.align 4
.LC3:
	.long	924317649
	.align 4
.LC4:
	.long	-1082130432
	.align 4
.LC5:
	.long	2130706432
	.align 4
.LC6:
	.long	1060204928
	.align 4
.LC7:
	.long	1069066811
	.align 4
.LC8:
	.long	986656784
	.align 4
.LC9:
	.long	1023969384
	.align 4
.LC10:
	.long	1065353216
	.align 4
.LC11:
	.long	1077936128
	.align 4
.LC12:
	.long	1086324736
	.align 4
.LC13:
	.long	-1098907648
	.align 4
.LC14:
	.long	-1073741824
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

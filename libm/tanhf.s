	.file	"tanhf.c"
	.text
	.p2align 4
	.globl	tanhf
	.type	tanhf, @function
tanhf:
	movd	%xmm0, %eax
	pushq	%rbx
	movl	%eax, %edx
	movl	%eax, %ebx
	andl	$2147483647, %edx
	shrl	$31, %ebx
	subq	$16, %rsp
	movd	%edx, %xmm0
	cmpl	$1057791828, %edx
	jbe	.L2
	cmpl	$1092616192, %edx
	jbe	.L3
	pxor	%xmm1, %xmm1
	divss	%xmm0, %xmm1
	addss	.LC1(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1048757624, %edx
	jbe	.L5
	addss	%xmm0, %xmm0
	call	expm1f@PLT
	movss	.LC2(%rip), %xmm1
	addss	%xmm0, %xmm1
	divss	%xmm1, %xmm0
.L4:
	testl	%ebx, %ebx
	je	.L1
	xorps	.LC4(%rip), %xmm0
.L1:
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	testl	$2139095040, %eax
	je	.L6
	mulss	.LC3(%rip), %xmm0
	call	expm1f@PLT
	movaps	%xmm0, %xmm1
	addss	.LC2(%rip), %xmm1
	xorps	.LC4(%rip), %xmm0
	divss	%xmm1, %xmm0
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L3:
	addss	%xmm0, %xmm0
	call	expm1f@PLT
	movss	.LC2(%rip), %xmm1
	addss	%xmm1, %xmm0
	divss	%xmm0, %xmm1
	movss	.LC1(%rip), %xmm0
	subss	%xmm1, %xmm0
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L6:
	movaps	%xmm0, %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsp)
	jmp	.L4
	.size	tanhf, .-tanhf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1065353216
	.align 4
.LC2:
	.long	1073741824
	.align 4
.LC3:
	.long	-1073741824
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"asinhf.c"
	.text
	.p2align 4
	.globl	asinhf
	.type	asinhf, @function
asinhf:
	movd	%xmm0, %eax
	pushq	%rbx
	movl	%eax, %edx
	movl	%eax, %ebx
	andl	$2147483647, %edx
	shrl	$31, %ebx
	subq	$16, %rsp
	movd	%edx, %xmm0
	cmpl	$1166016511, %edx
	jbe	.L2
	call	logf@PLT
	addss	.LC0(%rip), %xmm0
.L3:
	testl	%ebx, %ebx
	je	.L1
	xorps	.LC3(%rip), %xmm0
.L1:
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	movaps	%xmm0, %xmm1
	testl	$1073741824, %eax
	je	.L4
	mulss	%xmm0, %xmm1
	movss	.LC1(%rip), %xmm2
	addss	%xmm2, %xmm1
	sqrtss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	addss	%xmm0, %xmm0
	divss	%xmm1, %xmm2
	addss	%xmm2, %xmm0
	call	logf@PLT
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L4:
	cmpl	$964689919, %edx
	jbe	.L5
	mulss	%xmm0, %xmm1
	movss	.LC1(%rip), %xmm3
	movaps	%xmm1, %xmm2
	addss	%xmm3, %xmm2
	sqrtss	%xmm2, %xmm2
	addss	%xmm3, %xmm2
	divss	%xmm2, %xmm1
	addss	%xmm1, %xmm0
	call	log1pf@PLT
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L5:
	addss	.LC2(%rip), %xmm1
	movss	%xmm1, 12(%rsp)
	jmp	.L3
	.size	asinhf, .-asinhf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1060205080
	.align 4
.LC1:
	.long	1065353216
	.align 4
.LC2:
	.long	2071986176
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

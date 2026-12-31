	.file	"atanhf.c"
	.text
	.p2align 4
	.globl	atanhf
	.type	atanhf, @function
atanhf:
	movd	%xmm0, %eax
	pushq	%rbx
	movl	%eax, %edx
	movl	%eax, %ebx
	andl	$2147483647, %edx
	shrl	$31, %ebx
	subq	$16, %rsp
	movd	%edx, %xmm0
	cmpl	$1056964607, %edx
	ja	.L2
	cmpl	$796917759, %edx
	ja	.L3
	testl	$2139095040, %eax
	jne	.L5
	movaps	%xmm0, %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsp)
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L2:
	movss	.LC0(%rip), %xmm1
	subss	%xmm0, %xmm1
	divss	%xmm1, %xmm0
	addss	%xmm0, %xmm0
	call	log1pf@PLT
	mulss	.LC1(%rip), %xmm0
.L5:
	testl	%ebx, %ebx
	je	.L1
	xorps	.LC2(%rip), %xmm0
.L1:
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	movaps	%xmm0, %xmm3
	movss	.LC0(%rip), %xmm2
	addss	%xmm0, %xmm3
	subss	%xmm0, %xmm2
	movaps	%xmm3, %xmm1
	mulss	%xmm0, %xmm1
	divss	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
	addss	%xmm3, %xmm0
	call	log1pf@PLT
	mulss	.LC1(%rip), %xmm0
	jmp	.L5
	.size	atanhf, .-atanhf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353216
	.align 4
.LC1:
	.long	1056964608
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

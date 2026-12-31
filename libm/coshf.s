	.file	"coshf.c"
	.text
	.p2align 4
	.globl	coshf
	.type	coshf, @function
coshf:
	movd	%xmm0, %eax
	subq	$24, %rsp
	andl	$2147483647, %eax
	movd	%eax, %xmm0
	cmpl	$1060205078, %eax
	ja	.L2
	cmpl	$964689919, %eax
	ja	.L3
	addss	.LC1(%rip), %xmm0
	movss	%xmm0, 12(%rsp)
	movss	.LC0(%rip), %xmm0
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1118925334, %eax
	ja	.L5
	call	expf@PLT
	movss	.LC0(%rip), %xmm1
	movaps	%xmm0, %xmm2
	divss	%xmm0, %xmm1
	movaps	%xmm1, %xmm0
	addss	%xmm2, %xmm0
	mulss	.LC2(%rip), %xmm0
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	call	expm1f@PLT
	movss	.LC0(%rip), %xmm2
	addq	$24, %rsp
	movaps	%xmm0, %xmm1
	addss	%xmm2, %xmm1
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm1
	divss	%xmm1, %xmm0
	addss	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	movss	.LC0(%rip), %xmm1
	addq	$24, %rsp
	jmp	__musl_expo2f
	.size	coshf, .-coshf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353216
	.align 4
.LC1:
	.long	2071986176
	.align 4
.LC2:
	.long	1056964608
	.hidden	__musl_expo2f
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

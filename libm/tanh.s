	.file	"tanh.c"
	.text
	.p2align 4
	.globl	tanh
	.type	tanh, @function
tanh:
	movq	%xmm0, %rax
	pushq	%rbx
	movq	%rax, %rbx
	btrq	$63, %rax
	movq	%rax, %xmm0
	shrq	$32, %rax
	subq	$16, %rsp
	shrq	$63, %rbx
	cmpq	$1071748074, %rax
	jbe	.L2
	cmpq	$1077149696, %rax
	jbe	.L3
	pxor	%xmm1, %xmm1
	divsd	%xmm0, %xmm1
	movsd	.LC1(%rip), %xmm0
	subsd	%xmm1, %xmm0
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L2:
	cmpq	$1070618798, %rax
	jbe	.L5
	addsd	%xmm0, %xmm0
	call	expm1@PLT
	movsd	.LC2(%rip), %xmm1
	addsd	%xmm0, %xmm1
	divsd	%xmm1, %xmm0
.L4:
	testq	%rbx, %rbx
	je	.L1
	xorpd	.LC4(%rip), %xmm0
.L1:
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	cmpq	$1048575, %rax
	jbe	.L6
	mulsd	.LC3(%rip), %xmm0
	call	expm1@PLT
	movapd	%xmm0, %xmm1
	addsd	.LC2(%rip), %xmm1
	xorpd	.LC4(%rip), %xmm0
	divsd	%xmm1, %xmm0
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L3:
	addsd	%xmm0, %xmm0
	call	expm1@PLT
	movsd	.LC2(%rip), %xmm1
	addsd	%xmm1, %xmm0
	divsd	%xmm0, %xmm1
	movsd	.LC1(%rip), %xmm0
	subsd	%xmm1, %xmm0
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L6:
	pxor	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsp)
	jmp	.L4
	.size	tanh, .-tanh
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	1073741824
	.align 8
.LC3:
	.long	0
	.long	-1073741824
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"atan2f.c"
	.text
	.p2align 4
	.globl	atan2f
	.type	atan2f, @function
atan2f:
	ucomiss	%xmm0, %xmm1
	jp	.L32
	movd	%xmm1, %edx
	movd	%xmm0, %eax
	cmpl	$1065353216, %edx
	je	.L33
	pushq	%rbx
	movl	%edx, %ebx
	movl	%eax, %ecx
	shrl	$30, %ebx
	shrl	$31, %ecx
	andl	$2, %ebx
	orl	%ecx, %ebx
	andl	$2147483647, %eax
	jne	.L5
	cmpl	$2, %ebx
	je	.L15
	movss	.LC3(%rip), %xmm1
	cmpl	$3, %ebx
	je	.L1
	movaps	%xmm0, %xmm1
.L1:
	movaps	%xmm1, %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	andl	$2147483647, %edx
	je	.L22
	cmpl	$2139095040, %edx
	je	.L34
	leal	218103808(%rdx), %ecx
	cmpl	%eax, %ecx
	jb	.L22
	cmpl	$2139095040, %eax
	je	.L22
	testb	$2, %bl
	je	.L11
	addl	$218103808, %eax
	cmpl	%edx, %eax
	jnb	.L12
	pxor	%xmm1, %xmm1
	cmpl	$2, %ebx
	je	.L13
.L14:
	addss	.LC8(%rip), %xmm1
	subss	.LC2(%rip), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L22:
	andl	$1, %ebx
	movss	.LC5(%rip), %xmm1
	jne	.L1
	movss	.LC1(%rip), %xmm1
	popq	%rbx
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L34:
	subl	$1, %ebx
	cmpl	$2139095040, %eax
	je	.L35
	pxor	%xmm1, %xmm1
	cmpl	$2, %ebx
	ja	.L1
	leaq	CSWTCH.6(%rip), %rax
	movss	(%rax,%rbx,4), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L33:
	jmp	atanf@PLT
	.p2align 4,,10
	.p2align 3
.L15:
	movss	.LC2(%rip), %xmm1
	popq	%rbx
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L32:
	addss	%xmm0, %xmm1
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	divss	%xmm1, %xmm0
	andps	.LC6(%rip), %xmm0
	call	atanf@PLT
	movaps	%xmm0, %xmm1
	cmpl	$1, %ebx
	jne	.L1
	xorps	.LC7(%rip), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L35:
	movss	.LC4(%rip), %xmm1
	cmpl	$2, %ebx
	ja	.L1
	leaq	CSWTCH.5(%rip), %rax
	movss	(%rax,%rbx,4), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L12:
	divss	%xmm1, %xmm0
	andps	.LC6(%rip), %xmm0
	call	atanf@PLT
	movaps	%xmm0, %xmm1
	cmpl	$2, %ebx
	jne	.L14
.L13:
	addss	.LC8(%rip), %xmm1
	movaps	%xmm1, %xmm0
	movss	.LC2(%rip), %xmm1
	subss	%xmm0, %xmm1
	jmp	.L1
	.size	atan2f, .-atan2f
	.section	.rodata
	.align 8
	.type	CSWTCH.6, @object
	.size	CSWTCH.6, 12
CSWTCH.6:
	.long	-2147483648
	.long	1078530011
	.long	-1068953637
	.align 8
	.type	CSWTCH.5, @object
	.size	CSWTCH.5, 12
CSWTCH.5:
	.long	-1085730853
	.long	1075235812
	.long	-1072247836
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1070141403
	.align 4
.LC2:
	.long	1078530011
	.align 4
.LC3:
	.long	-1068953637
	.align 4
.LC4:
	.long	1061752795
	.align 4
.LC5:
	.long	-1077342245
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.align 16
.LC7:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC8:
	.long	867941678
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

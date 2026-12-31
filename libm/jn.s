	.file	"jn.c"
	.text
	.p2align 4
	.globl	jn
	.type	jn, @function
jn:
	movq	%xmm0, %rdx
	movq	%rdx, %rcx
	movl	%edx, %eax
	shrq	$32, %rcx
	negl	%eax
	movl	%ecx, %esi
	orl	%edx, %eax
	andl	$2147483647, %esi
	shrl	$31, %eax
	orl	%esi, %eax
	cmpl	$2146435072, %eax
	ja	.L56
	testl	%edi, %edi
	je	.L59
	pushq	%rbp
	shrl	$31, %ecx
	pushq	%rbx
	leal	-1(%rdi), %ebx
	subq	$56, %rsp
	testl	%edi, %edi
	jns	.L5
	movl	%edi, %ebx
	xorpd	.LC2(%rip), %xmm0
	xorl	$1, %ecx
	notl	%ebx
.L5:
	testl	%ebx, %ebx
	je	.L60
	andl	%edi, %ecx
	orl	%esi, %edx
	movl	%ecx, %ebp
	je	.L31
	cmpl	$2146435072, %esi
	je	.L31
	pxor	%xmm3, %xmm3
	movq	.LC3(%rip), %xmm5
	movapd	%xmm0, %xmm2
	cvtsi2sdl	%ebx, %xmm3
	andpd	%xmm5, %xmm2
	comisd	%xmm3, %xmm2
	jbe	.L51
	cmpl	$1389363199, %esi
	jbe	.L10
	movsd	%xmm2, 8(%rsp)
	andl	$3, %ebx
	call	cos@PLT
	movsd	8(%rsp), %xmm2
	movsd	%xmm0, 16(%rsp)
	movapd	%xmm2, %xmm0
	call	sin@PLT
	cmpl	$1, %ebx
	movsd	8(%rsp), %xmm2
	movapd	%xmm0, %xmm1
	je	.L11
	cmpl	$2, %ebx
	je	.L12
	testl	%ebx, %ebx
	jne	.L13
	subsd	16(%rsp), %xmm1
	movapd	%xmm1, %xmm0
.L14:
	mulsd	.LC4(%rip), %xmm0
	sqrtsd	%xmm2, %xmm2
	divsd	%xmm2, %xmm0
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L59:
	jmp	j0@PLT
	.p2align 4,,10
	.p2align 3
.L56:
	ret
	.p2align 4,,10
	.p2align 3
.L31:
	pxor	%xmm0, %xmm0
.L7:
	testl	%ebp, %ebp
	je	.L1
	xorpd	.LC2(%rip), %xmm0
.L1:
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L60:
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	jmp	j1@PLT
	.p2align 4,,10
	.p2align 3
.L51:
	cmpl	$1041235967, %esi
	ja	.L16
	pxor	%xmm0, %xmm0
	cmpl	$32, %ebx
	jg	.L7
	mulsd	.LC5(%rip), %xmm2
	movsd	.LC0(%rip), %xmm1
	addl	$2, %ebx
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	.p2align 4,,10
	.p2align 3
.L17:
	mulsd	%xmm2, %xmm0
	pxor	%xmm3, %xmm3
	cvtsi2sdl	%eax, %xmm3
	addl	$1, %eax
	mulsd	%xmm3, %xmm1
	cmpl	%ebx, %eax
	jne	.L17
	divsd	%xmm1, %xmm0
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L16:
	movsd	.LC0(%rip), %xmm6
	movapd	%xmm3, %xmm8
	movsd	.LC6(%rip), %xmm10
	movl	$1, %eax
	movsd	.LC7(%rip), %xmm11
	addsd	%xmm6, %xmm8
	divsd	%xmm2, %xmm10
	movapd	%xmm8, %xmm0
	addsd	%xmm8, %xmm0
	divsd	%xmm2, %xmm0
	movapd	%xmm0, %xmm4
	movapd	%xmm0, %xmm1
	movapd	%xmm0, %xmm9
	addsd	%xmm10, %xmm4
	mulsd	%xmm4, %xmm1
	subsd	%xmm6, %xmm1
	comisd	%xmm1, %xmm11
	jbe	.L18
	.p2align 4,,10
	.p2align 3
.L20:
	addsd	%xmm10, %xmm4
	movapd	%xmm1, %xmm7
	addl	$1, %eax
	movapd	%xmm4, %xmm1
	mulsd	%xmm7, %xmm1
	subsd	%xmm9, %xmm1
	movapd	%xmm7, %xmm9
	comisd	%xmm1, %xmm11
	ja	.L20
.L18:
	pxor	%xmm7, %xmm7
	.p2align 4,,10
	.p2align 3
.L21:
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	addsd	%xmm8, %xmm1
	addsd	%xmm1, %xmm1
	divsd	%xmm2, %xmm1
	subsd	%xmm7, %xmm1
	movapd	%xmm6, %xmm7
	divsd	%xmm1, %xmm7
	subl	$1, %eax
	jnb	.L21
	andpd	%xmm5, %xmm0
	movsd	%xmm3, 32(%rsp)
	movsd	%xmm8, 24(%rsp)
	movsd	%xmm2, 16(%rsp)
	movsd	%xmm7, 8(%rsp)
	call	log@PLT
	movsd	24(%rsp), %xmm8
	movsd	.LC8(%rip), %xmm1
	movsd	8(%rsp), %xmm7
	movsd	16(%rsp), %xmm2
	mulsd	%xmm8, %xmm0
	movsd	32(%rsp), %xmm3
	movsd	.LC0(%rip), %xmm6
	comisd	%xmm0, %xmm1
	jbe	.L52
	movapd	%xmm7, %xmm0
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L36:
	pxor	%xmm3, %xmm3
	movapd	%xmm4, %xmm6
	cvtsi2sdl	%ebx, %xmm3
.L24:
	addsd	%xmm3, %xmm3
	movapd	%xmm3, %xmm4
	mulsd	%xmm6, %xmm4
	divsd	%xmm2, %xmm4
	subsd	%xmm0, %xmm4
	movapd	%xmm6, %xmm0
	subl	$1, %ebx
	jne	.L36
	movapd	%xmm7, %xmm1
	movapd	%xmm6, %xmm7
.L25:
	movapd	%xmm2, %xmm0
	movsd	%xmm1, 32(%rsp)
	movsd	%xmm7, 24(%rsp)
	movsd	%xmm4, 40(%rsp)
	movsd	%xmm2, 16(%rsp)
	call	j0@PLT
	movsd	16(%rsp), %xmm2
	movsd	%xmm0, 8(%rsp)
	movapd	%xmm2, %xmm0
	call	j1@PLT
	movsd	8(%rsp), %xmm3
	movq	.LC3(%rip), %xmm5
	movsd	24(%rsp), %xmm7
	movsd	32(%rsp), %xmm1
	movapd	%xmm3, %xmm2
	andpd	%xmm5, %xmm2
	andpd	%xmm0, %xmm5
	comisd	%xmm5, %xmm2
	jb	.L54
	mulsd	%xmm1, %xmm3
	movsd	40(%rsp), %xmm4
	divsd	%xmm4, %xmm3
	movapd	%xmm3, %xmm0
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L10:
	movapd	%xmm2, %xmm0
	movsd	%xmm2, 8(%rsp)
	call	j0@PLT
	movsd	8(%rsp), %xmm2
	movsd	%xmm0, 16(%rsp)
	movapd	%xmm2, %xmm0
	call	j1@PLT
	movsd	8(%rsp), %xmm2
	movsd	16(%rsp), %xmm3
	xorl	%eax, %eax
	movapd	%xmm0, %xmm1
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L32:
	movapd	%xmm0, %xmm1
.L15:
	addl	$1, %eax
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	addsd	%xmm0, %xmm0
	divsd	%xmm2, %xmm0
	mulsd	%xmm1, %xmm0
	subsd	%xmm3, %xmm0
	movapd	%xmm1, %xmm3
	cmpl	%eax, %ebx
	jne	.L32
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L52:
	movsd	.LC9(%rip), %xmm0
	movapd	%xmm7, %xmm1
	movapd	%xmm6, %xmm4
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L61:
	divsd	%xmm3, %xmm4
	divsd	%xmm3, %xmm1
	movapd	%xmm4, %xmm7
	movapd	%xmm6, %xmm4
.L26:
	subl	$1, %ebx
	je	.L25
	pxor	%xmm3, %xmm3
	cvtsi2sdl	%ebx, %xmm3
.L22:
	addsd	%xmm3, %xmm3
	mulsd	%xmm4, %xmm3
	divsd	%xmm2, %xmm3
	subsd	%xmm7, %xmm3
	comisd	%xmm0, %xmm3
	ja	.L61
	movapd	%xmm4, %xmm7
	movapd	%xmm3, %xmm4
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L54:
	mulsd	%xmm1, %xmm0
	divsd	%xmm7, %xmm0
	jmp	.L7
.L11:
	movsd	16(%rsp), %xmm0
	xorpd	.LC2(%rip), %xmm0
	subsd	%xmm1, %xmm0
	jmp	.L14
.L13:
	movsd	16(%rsp), %xmm0
	addsd	%xmm1, %xmm0
	jmp	.L14
.L12:
	movsd	16(%rsp), %xmm0
	subsd	%xmm1, %xmm0
	jmp	.L14
	.size	jn, .-jn
	.p2align 4
	.globl	yn
	.type	yn, @function
yn:
	movq	%xmm0, %rdx
	movapd	%xmm0, %xmm1
	movq	%rdx, %rcx
	movl	%edx, %eax
	shrq	$32, %rcx
	negl	%eax
	movl	%ecx, %esi
	orl	%edx, %eax
	andl	$2147483647, %esi
	shrl	$31, %eax
	orl	%esi, %eax
	cmpl	$2146435072, %eax
	ja	.L80
	shrq	$31, %rcx
	jne	.L97
	cmpl	$2146435072, %esi
	je	.L81
.L65:
	pushq	%rbp
	pushq	%rbx
	subq	$40, %rsp
	testl	%edi, %edi
	je	.L98
	js	.L99
	subl	$1, %edi
	movl	%edi, %ebp
	je	.L70
	xorl	%ebx, %ebx
.L71:
	cmpl	$1389363199, %esi
	jbe	.L72
	movapd	%xmm1, %xmm0
	leaq	24(%rsp), %rdi
	leaq	16(%rsp), %rsi
	andl	$3, %ebp
	movsd	%xmm1, (%rsp)
	call	sincos@PLT
	cmpl	$1, %ebp
	movsd	16(%rsp), %xmm3
	movsd	24(%rsp), %xmm2
	movsd	(%rsp), %xmm1
	je	.L73
	cmpl	$2, %ebp
	je	.L74
	testl	%ebp, %ebp
	jne	.L75
	xorpd	.LC2(%rip), %xmm2
	subsd	%xmm3, %xmm2
	movapd	%xmm2, %xmm0
.L76:
	mulsd	.LC4(%rip), %xmm0
	sqrtsd	%xmm1, %xmm1
	divsd	%xmm1, %xmm0
.L77:
	testl	%ebx, %ebx
	je	.L62
	xorpd	.LC2(%rip), %xmm0
.L62:
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L97:
	orl	%esi, %edx
	je	.L65
	pxor	%xmm0, %xmm0
	divsd	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L80:
	ret
	.p2align 4,,10
	.p2align 3
.L99:
	movl	%edi, %ebp
	xorl	$-1, %ebp
	je	.L100
	movl	%edi, %ebx
	andl	$1, %ebx
	jmp	.L71
	.p2align 4,,10
	.p2align 3
.L98:
	addq	$40, %rsp
	movapd	%xmm1, %xmm0
	popq	%rbx
	popq	%rbp
	jmp	y0@PLT
	.p2align 4,,10
	.p2align 3
.L72:
	movapd	%xmm1, %xmm0
	movsd	%xmm1, (%rsp)
	call	y0@PLT
	movsd	(%rsp), %xmm1
	movsd	%xmm0, 8(%rsp)
	movapd	%xmm1, %xmm0
	call	y1@PLT
	movl	$4293918720, %eax
	movq	%xmm0, %rdx
	movapd	%xmm0, %xmm2
	shrq	$32, %rdx
	cmpq	%rax, %rdx
	je	.L77
	movsd	(%rsp), %xmm1
	movsd	8(%rsp), %xmm3
	xorl	%eax, %eax
	jmp	.L78
	.p2align 4,,10
	.p2align 3
.L83:
	movapd	%xmm0, %xmm2
.L78:
	addl	$1, %eax
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	addsd	%xmm0, %xmm0
	divsd	%xmm1, %xmm0
	mulsd	%xmm2, %xmm0
	subsd	%xmm3, %xmm0
	movapd	%xmm2, %xmm3
	movq	%xmm0, %rdx
	shrq	$32, %rdx
	cmpl	$-1048576, %edx
	je	.L77
	cmpl	%ebp, %eax
	jl	.L83
	jmp	.L77
	.p2align 4,,10
	.p2align 3
.L81:
	pxor	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L70:
	addq	$40, %rsp
	movapd	%xmm1, %xmm0
	popq	%rbx
	popq	%rbp
	jmp	y1@PLT
	.p2align 4,,10
	.p2align 3
.L100:
	movapd	%xmm1, %xmm0
	call	y1@PLT
	xorpd	.LC2(%rip), %xmm0
	jmp	.L62
	.p2align 4,,10
	.p2align 3
.L75:
	subsd	%xmm3, %xmm2
	movapd	%xmm2, %xmm0
	jmp	.L76
	.p2align 4,,10
	.p2align 3
.L74:
	addsd	%xmm3, %xmm2
	movapd	%xmm2, %xmm0
	jmp	.L76
	.p2align 4,,10
	.p2align 3
.L73:
	subsd	%xmm2, %xmm3
	movapd	%xmm3, %xmm0
	jmp	.L76
	.size	yn, .-yn
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC3:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC4:
	.long	1346542445
	.long	1071779287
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
	.long	0
	.long	1104006501
	.align 8
.LC8:
	.long	-17155601
	.long	1082535490
	.align 8
.LC9:
	.long	0
	.long	1596981248
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

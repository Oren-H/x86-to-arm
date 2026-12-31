	.file	"atan2.c"
	.text
	.p2align 4
	.globl	atan2
	.type	atan2, @function
atan2:
	ucomisd	%xmm0, %xmm1
	jp	.L32
	movq	%xmm1, %rdx
	movq	%rdx, %rax
	shrq	$32, %rax
	leal	-1072693248(%rax), %ecx
	orl	%edx, %ecx
	je	.L33
	movq	%xmm0, %rcx
	pushq	%rbx
	movl	%eax, %ebx
	movq	%rcx, %rsi
	shrl	$30, %ebx
	movq	%rcx, %rdi
	shrq	$32, %rsi
	andl	$2, %ebx
	shrq	$63, %rdi
	andl	$2147483647, %esi
	orl	%edi, %ebx
	orl	%esi, %ecx
	jne	.L5
	cmpl	$2, %ebx
	je	.L15
	movsd	.LC3(%rip), %xmm1
	cmpl	$3, %ebx
	je	.L1
	movapd	%xmm0, %xmm1
.L1:
	movapd	%xmm1, %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	andl	$2147483647, %eax
	orl	%eax, %edx
	je	.L22
	cmpl	$2146435072, %eax
	je	.L34
	leal	67108864(%rax), %edx
	cmpl	%esi, %edx
	jb	.L22
	cmpl	$2146435072, %esi
	je	.L22
	testb	$2, %bl
	je	.L11
	addl	$67108864, %esi
	cmpl	%eax, %esi
	jnb	.L12
	pxor	%xmm1, %xmm1
	cmpl	$2, %ebx
	je	.L13
.L14:
	subsd	.LC8(%rip), %xmm1
	subsd	.LC2(%rip), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L33:
	jmp	atan@PLT
	.p2align 4,,10
	.p2align 3
.L34:
	subl	$1, %ebx
	cmpl	$2146435072, %esi
	je	.L35
	pxor	%xmm1, %xmm1
	cmpl	$2, %ebx
	ja	.L1
	leaq	CSWTCH.6(%rip), %rax
	movsd	(%rax,%rbx,8), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L22:
	andl	$1, %ebx
	movsd	.LC5(%rip), %xmm1
	jne	.L1
	movsd	.LC1(%rip), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L15:
	movsd	.LC2(%rip), %xmm1
	popq	%rbx
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L32:
	addsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	divsd	%xmm1, %xmm0
	andpd	.LC6(%rip), %xmm0
	call	atan@PLT
	movapd	%xmm0, %xmm1
	cmpl	$1, %ebx
	jne	.L1
	xorpd	.LC7(%rip), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L35:
	movsd	.LC4(%rip), %xmm1
	cmpl	$2, %ebx
	ja	.L1
	leaq	CSWTCH.5(%rip), %rax
	movsd	(%rax,%rbx,8), %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L12:
	divsd	%xmm1, %xmm0
	andpd	.LC6(%rip), %xmm0
	call	atan@PLT
	movapd	%xmm0, %xmm1
	cmpl	$2, %ebx
	jne	.L14
.L13:
	subsd	.LC8(%rip), %xmm1
	movapd	%xmm1, %xmm0
	movsd	.LC2(%rip), %xmm1
	subsd	%xmm0, %xmm1
	jmp	.L1
	.size	atan2, .-atan2
	.section	.rodata
	.align 16
	.type	CSWTCH.6, @object
	.size	CSWTCH.6, 24
CSWTCH.6:
	.long	0
	.long	-2147483648
	.long	1413754136
	.long	1074340347
	.long	1413754136
	.long	-1073143301
	.align 16
	.type	CSWTCH.5, @object
	.size	CSWTCH.5, 24
CSWTCH.5:
	.long	1413754136
	.long	-1075240453
	.long	2134057426
	.long	1073928572
	.long	2134057426
	.long	-1073555076
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	1413754136
	.long	1073291771
	.align 8
.LC2:
	.long	1413754136
	.long	1074340347
	.align 8
.LC3:
	.long	1413754136
	.long	-1073143301
	.align 8
.LC4:
	.long	1413754136
	.long	1072243195
	.align 8
.LC5:
	.long	1413754136
	.long	-1074191877
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 16
.LC7:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC8:
	.long	856972295
	.long	1017226790
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"__rem_pio2.c"
	.text
	.p2align 4
	.globl	__musl_rem_pio2
	.hidden	__musl_rem_pio2
	.type	__musl_rem_pio2, @function
__musl_rem_pio2:
	movq	%xmm0, %rax
	pushq	%rbp
	movq	%rax, %rcx
	pushq	%rbx
	movq	%rax, %rbp
	movq	%rdi, %rbx
	shrq	$32, %rcx
	shrq	$63, %rbp
	movl	%ecx, %edx
	andl	$2147483647, %edx
	subq	$56, %rsp
	cmpl	$1074752122, %edx
	ja	.L2
	andl	$1048575, %ecx
	cmpl	$598523, %ecx
	je	.L3
	cmpl	$1073928572, %edx
	ja	.L4
	testq	%rbp, %rbp
	jne	.L5
	subsd	.LC0(%rip), %xmm0
	movsd	.LC1(%rip), %xmm1
	movl	$1, %eax
	movapd	%xmm0, %xmm2
	subsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	subsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
.L1:
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1075594811, %edx
	ja	.L8
	cmpl	$1075183036, %edx
	ja	.L9
	cmpl	$1074977148, %edx
	je	.L3
	testq	%rbp, %rbp
	jne	.L10
	subsd	.LC4(%rip), %xmm0
	movsd	.LC5(%rip), %xmm1
	movl	$3, %eax
	movapd	%xmm0, %xmm2
	subsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	subsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	cmpl	$1094263290, %edx
	jbe	.L3
	cmpl	$2146435071, %edx
	ja	.L41
	movabsq	$4503599627370495, %rcx
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	andq	%rcx, %rax
	movabsq	$4710765210229538816, %rcx
	orq	%rcx, %rax
	movq	%rax, %xmm0
	cvttsd2sil	%xmm0, %eax
	cvtsi2sdl	%eax, %xmm1
	subsd	%xmm1, %xmm0
	movsd	%xmm1, 16(%rsp)
	movsd	.LC17(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	cvttsd2sil	%xmm0, %eax
	cvtsi2sdl	%eax, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, 24(%rsp)
	mulsd	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	ucomisd	%xmm1, %xmm0
	movsd	%xmm0, 32(%rsp)
	jp	.L24
	jne	.L24
	cmpl	$1, %eax
	movl	$1, %ecx
	sbbl	$-1, %ecx
.L19:
	shrl	$20, %edx
	movq	%rsp, %rsi
	leaq	16(%rsp), %rdi
	movl	$1, %r8d
	subl	$1046, %edx
	call	__musl_rem_pio2_large
	testq	%rbp, %rbp
	jne	.L42
	movapd	(%rsp), %xmm7
	movups	%xmm7, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L4:
	testq	%rbp, %rbp
	jne	.L7
	subsd	.LC2(%rip), %xmm0
	movsd	.LC3(%rip), %xmm1
	movl	$2, %eax
	movapd	%xmm0, %xmm2
	subsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	subsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	cmpl	$1075388923, %edx
	je	.L3
	testq	%rbp, %rbp
	jne	.L11
	subsd	.LC6(%rip), %xmm0
	movsd	.LC7(%rip), %xmm1
	movl	$4, %eax
	movapd	%xmm0, %xmm2
	subsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	subsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	movsd	.LC8(%rip), %xmm1
	movsd	.LC9(%rip), %xmm2
	movsd	.LC0(%rip), %xmm5
	movsd	.LC1(%rip), %xmm6
	mulsd	%xmm0, %xmm1
	movsd	.LC10(%rip), %xmm7
	addsd	%xmm2, %xmm1
	subsd	%xmm2, %xmm1
	movapd	%xmm0, %xmm2
	movapd	%xmm1, %xmm3
	cvttsd2sil	%xmm1, %eax
	movapd	%xmm1, %xmm4
	mulsd	%xmm5, %xmm3
	mulsd	%xmm6, %xmm4
	subsd	%xmm3, %xmm2
	movapd	%xmm2, %xmm3
	subsd	%xmm4, %xmm3
	comisd	%xmm3, %xmm7
	ja	.L43
	comisd	.LC12(%rip), %xmm3
	ja	.L44
.L15:
	movq	%xmm3, %rcx
	shrl	$20, %edx
	shrq	$52, %rcx
	movl	%edx, %esi
	andl	$2047, %ecx
	subl	%ecx, %esi
	cmpl	$16, %esi
	jle	.L17
	movsd	.LC13(%rip), %xmm3
	movapd	%xmm2, %xmm0
	movsd	.LC14(%rip), %xmm4
	mulsd	%xmm1, %xmm3
	mulsd	%xmm1, %xmm4
	subsd	%xmm3, %xmm0
	subsd	%xmm0, %xmm2
	subsd	%xmm3, %xmm2
	movapd	%xmm0, %xmm3
	subsd	%xmm2, %xmm4
	movapd	%xmm0, %xmm2
	subsd	%xmm4, %xmm3
	movq	%xmm3, %rcx
	shrq	$52, %rcx
	andl	$2047, %ecx
	subl	%ecx, %edx
	cmpl	$49, %edx
	jle	.L17
	movsd	.LC15(%rip), %xmm3
	mulsd	%xmm1, %xmm3
	mulsd	.LC16(%rip), %xmm1
	subsd	%xmm3, %xmm2
	movapd	%xmm1, %xmm4
	subsd	%xmm2, %xmm0
	subsd	%xmm3, %xmm0
	movapd	%xmm2, %xmm3
	subsd	%xmm0, %xmm4
	subsd	%xmm4, %xmm3
.L17:
	subsd	%xmm3, %xmm2
	movsd	%xmm3, (%rbx)
	subsd	%xmm4, %xmm2
	movsd	%xmm2, 8(%rbx)
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L41:
	subsd	%xmm0, %xmm0
	xorl	%eax, %eax
	unpcklpd	%xmm0, %xmm0
	movups	%xmm0, (%rdi)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L42:
	movsd	.LC20(%rip), %xmm0
	negl	%eax
	unpcklpd	%xmm0, %xmm0
	xorpd	(%rsp), %xmm0
	movups	%xmm0, (%rbx)
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L24:
	movl	$3, %ecx
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L43:
	subsd	.LC11(%rip), %xmm1
	subl	$1, %eax
.L39:
	mulsd	%xmm1, %xmm5
	movapd	%xmm0, %xmm2
	mulsd	%xmm1, %xmm6
	subsd	%xmm5, %xmm2
	movapd	%xmm6, %xmm4
	movapd	%xmm2, %xmm3
	subsd	%xmm6, %xmm3
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L44:
	addsd	.LC11(%rip), %xmm1
	addl	$1, %eax
	jmp	.L39
.L7:
	addsd	.LC2(%rip), %xmm0
	movsd	.LC3(%rip), %xmm1
	movl	$-2, %eax
	movapd	%xmm0, %xmm2
	addsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
	jmp	.L1
.L5:
	addsd	.LC0(%rip), %xmm0
	movsd	.LC1(%rip), %xmm1
	movl	$-1, %eax
	movapd	%xmm0, %xmm2
	addsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
	jmp	.L1
.L10:
	addsd	.LC4(%rip), %xmm0
	movsd	.LC5(%rip), %xmm1
	movl	$-3, %eax
	movapd	%xmm0, %xmm2
	addsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
	jmp	.L1
.L11:
	addsd	.LC6(%rip), %xmm0
	movsd	.LC7(%rip), %xmm1
	movl	$-4, %eax
	movapd	%xmm0, %xmm2
	addsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movsd	%xmm2, (%rdi)
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rdi)
	jmp	.L1
	.size	__musl_rem_pio2, .-__musl_rem_pio2
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	1413480448
	.long	1073291771
	.align 8
.LC1:
	.long	442655537
	.long	1037087841
	.align 8
.LC2:
	.long	1413480448
	.long	1074340347
	.align 8
.LC3:
	.long	442655537
	.long	1038136417
	.align 8
.LC4:
	.long	2133852160
	.long	1074977148
	.align 8
.LC5:
	.long	-1483500342
	.long	1038683793
	.align 8
.LC6:
	.long	1413480448
	.long	1075388923
	.align 8
.LC7:
	.long	442655537
	.long	1039184993
	.align 8
.LC8:
	.long	1841940611
	.long	1071931184
	.align 8
.LC9:
	.long	0
	.long	1127743488
	.align 8
.LC10:
	.long	1413754136
	.long	-1075240453
	.align 8
.LC11:
	.long	0
	.long	1072693248
	.align 8
.LC12:
	.long	1413754136
	.long	1072243195
	.align 8
.LC13:
	.long	442499072
	.long	1037087841
	.align 8
.LC14:
	.long	771977331
	.long	1000544650
	.align 8
.LC15:
	.long	771751936
	.long	1000544650
	.align 8
.LC16:
	.long	622873025
	.long	964395930
	.align 8
.LC17:
	.long	0
	.long	1097859072
	.align 8
.LC20:
	.long	0
	.long	-2147483648
	.hidden	__musl_rem_pio2_large
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

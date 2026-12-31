	.file	"cbrt.c"
	.text
	.p2align 4
	.globl	cbrt
	.type	cbrt, @function
cbrt:
	movq	%xmm0, %rdx
	movapd	%xmm0, %xmm2
	movq	%rdx, %rcx
	shrq	$32, %rcx
	movl	%ecx, %eax
	andl	$2147483647, %eax
	cmpl	$2146435071, %eax
	ja	.L9
	testl	$2146435072, %ecx
	jne	.L4
	movsd	.LC0(%rip), %xmm5
	mulsd	%xmm0, %xmm5
	movq	%xmm5, %rdx
	movq	%rdx, %rax
	shrq	$32, %rax
	andl	$2147483647, %eax
	je	.L1
	movl	%eax, %eax
	movl	$2863311531, %ecx
	imulq	%rcx, %rax
	shrq	$33, %rax
	addl	$696219795, %eax
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L4:
	movl	$2863311531, %ecx
	imulq	%rcx, %rax
	shrq	$33, %rax
	addl	$715094163, %eax
.L5:
	movabsq	$-9223372036854775808, %rcx
	salq	$32, %rax
	movsd	.LC1(%rip), %xmm4
	andq	%rcx, %rdx
	orq	%rax, %rdx
	movl	$2147483648, %eax
	movq	%rdx, %xmm1
	movapd	%xmm1, %xmm0
	movapd	%xmm1, %xmm3
	divsd	%xmm2, %xmm0
	mulsd	%xmm1, %xmm3
	mulsd	%xmm0, %xmm3
	mulsd	%xmm3, %xmm4
	movapd	%xmm3, %xmm0
	mulsd	%xmm3, %xmm0
	subsd	.LC2(%rip), %xmm4
	mulsd	%xmm3, %xmm0
	mulsd	%xmm4, %xmm0
	movsd	.LC3(%rip), %xmm4
	mulsd	%xmm3, %xmm4
	subsd	.LC4(%rip), %xmm4
	mulsd	%xmm4, %xmm3
	addsd	.LC5(%rip), %xmm3
	addsd	%xmm3, %xmm0
	mulsd	%xmm1, %xmm0
	movq	%xmm0, %rsi
	addq	%rax, %rsi
	movq	%rsi, %rax
	andq	$-1073741824, %rax
	movq	%rax, %xmm1
	movapd	%xmm1, %xmm0
	movapd	%xmm1, %xmm3
	mulsd	%xmm1, %xmm0
	addsd	%xmm1, %xmm3
	divsd	%xmm0, %xmm2
	movapd	%xmm2, %xmm0
	addsd	%xmm3, %xmm2
	subsd	%xmm1, %xmm0
	divsd	%xmm2, %xmm0
	mulsd	%xmm1, %xmm0
	addsd	%xmm1, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	addsd	%xmm0, %xmm2
	movapd	%xmm2, %xmm0
	ret
	.size	cbrt, .-cbrt
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1129316352
	.align 8
.LC1:
	.long	-723194409
	.long	1069723648
	.align 8
.LC2:
	.long	-1092136487
	.long	1072186571
	.align 8
.LC3:
	.long	1246353090
	.long	1073344864
	.align 8
.LC4:
	.long	-1829755872
	.long	1073621216
	.align 8
.LC5:
	.long	258074258
	.long	1073611750
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

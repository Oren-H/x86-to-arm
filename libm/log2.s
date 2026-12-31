	.file	"log2.c"
	.text
	.p2align 4
	.globl	log2
	.type	log2, @function
log2:
	movabsq	$-4606800540372828160, %rdx
	movq	%xmm0, %rax
	movabsq	$581272283906047, %rsi
	movq	%rax, %rcx
	addq	%rax, %rdx
	shrq	$48, %rcx
	cmpq	%rdx, %rsi
	jnb	.L11
	leal	-16(%rcx), %edx
	cmpl	$32735, %edx
	ja	.L12
.L4:
	movabsq	$-4604367669032910848, %rcx
	movsd	40+__musl_log2_data(%rip), %xmm0
	pxor	%xmm2, %xmm2
	movabsq	$-4503599627370496, %rsi
	addq	%rax, %rcx
	movsd	24+__musl_log2_data(%rip), %xmm3
	movsd	__musl_log2_data(%rip), %xmm7
	andq	%rcx, %rsi
	movq	%rcx, %rdx
	sarq	$52, %rcx
	subq	%rsi, %rax
	shrq	$46, %rdx
	cvtsi2sdl	%ecx, %xmm2
	movapd	%xmm7, %xmm5
	movq	%rax, %xmm1
	movq	%rdx, %rax
	leaq	__musl_log2_data(%rip), %rsi
	andl	$63, %eax
	leaq	73(%rax), %rdx
	addq	$9, %rax
	salq	$4, %rdx
	salq	$4, %rax
	addq	%rsi, %rdx
	addq	%rsi, %rax
	subsd	(%rdx), %xmm1
	subsd	8(%rdx), %xmm1
	movabsq	$-4294967296, %rdx
	mulsd	(%rax), %xmm1
	addsd	8(%rax), %xmm2
	mulsd	%xmm1, %xmm0
	movapd	%xmm1, %xmm8
	movq	%xmm1, %rdi
	mulsd	%xmm1, %xmm8
	addsd	32+__musl_log2_data(%rip), %xmm0
	andq	%rdi, %rdx
	mulsd	%xmm1, %xmm3
	movq	%rdx, %xmm6
	addsd	16+__musl_log2_data(%rip), %xmm3
	mulsd	%xmm6, %xmm5
	mulsd	%xmm8, %xmm0
	movapd	%xmm8, %xmm9
	mulsd	%xmm8, %xmm9
	movapd	%xmm5, %xmm4
	addsd	%xmm2, %xmm4
	addsd	%xmm3, %xmm0
	movsd	56+__musl_log2_data(%rip), %xmm3
	subsd	%xmm4, %xmm2
	mulsd	%xmm1, %xmm3
	addsd	48+__musl_log2_data(%rip), %xmm3
	addsd	%xmm5, %xmm2
	mulsd	%xmm9, %xmm3
	addsd	%xmm3, %xmm0
	movapd	%xmm1, %xmm3
	subsd	%xmm6, %xmm3
	mulsd	8+__musl_log2_data(%rip), %xmm1
	mulsd	%xmm8, %xmm0
	mulsd	%xmm7, %xmm3
	addsd	%xmm3, %xmm1
	addsd	%xmm1, %xmm2
	addsd	%xmm2, %xmm0
	addsd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movabsq	$4607182418800017408, %rdx
	cmpq	%rdx, %rax
	je	.L8
	movapd	%xmm0, %xmm2
	subsd	.LC1(%rip), %xmm2
	movabsq	$-4294967296, %rax
	movsd	__musl_log2_data(%rip), %xmm3
	movapd	%xmm3, %xmm0
	movq	%xmm2, %rdi
	movapd	%xmm2, %xmm7
	movapd	%xmm2, %xmm6
	mulsd	%xmm2, %xmm6
	andq	%rdi, %rax
	movq	%rax, %xmm1
	subsd	%xmm1, %xmm7
	mulsd	%xmm1, %xmm0
	movsd	8+__musl_log2_data(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	mulsd	%xmm3, %xmm7
	movapd	%xmm6, %xmm5
	mulsd	%xmm6, %xmm5
	movapd	%xmm0, %xmm4
	movapd	%xmm0, %xmm3
	movsd	120+__musl_log2_data(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm7
	movsd	72+__musl_log2_data(%rip), %xmm1
	addsd	112+__musl_log2_data(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	addsd	64+__musl_log2_data(%rip), %xmm1
	mulsd	%xmm6, %xmm1
	addsd	%xmm1, %xmm4
	subsd	%xmm4, %xmm3
	addsd	%xmm1, %xmm3
	movsd	136+__musl_log2_data(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	addsd	128+__musl_log2_data(%rip), %xmm1
	addsd	%xmm7, %xmm3
	mulsd	%xmm6, %xmm1
	addsd	%xmm1, %xmm0
	movsd	104+__musl_log2_data(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	addsd	96+__musl_log2_data(%rip), %xmm1
	mulsd	88+__musl_log2_data(%rip), %xmm2
	addsd	80+__musl_log2_data(%rip), %xmm2
	mulsd	%xmm5, %xmm0
	mulsd	%xmm6, %xmm1
	addsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	mulsd	%xmm5, %xmm0
	addsd	%xmm3, %xmm0
	addsd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rax, %rdi
	addq	%rdi, %rdi
	je	.L13
	movabsq	$9218868437227405312, %rdx
	cmpq	%rdx, %rax
	je	.L1
	testb	$-128, %ch
	jne	.L6
	notl	%ecx
	andl	$32752, %ecx
	je	.L6
	mulsd	.LC2(%rip), %xmm0
	movabsq	$-234187180623265792, %rax
	movq	%xmm0, %rdi
	addq	%rax, %rdi
	movq	%rdi, %rax
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L8:
	pxor	%xmm0, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	jmp	__musl_math_invalid
	.p2align 4,,10
	.p2align 3
.L13:
	movl	$1, %edi
	jmp	__musl_math_divzero
	.size	log2, .-log2
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	1127219200
	.hidden	__musl_math_divzero
	.hidden	__musl_math_invalid
	.hidden	__musl_log2_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

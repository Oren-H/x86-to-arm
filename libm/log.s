	.file	"log.c"
	.text
	.p2align 4
	.globl	log
	.type	log, @function
log:
	movabsq	$-4606619468846596096, %rdx
	movq	%xmm0, %rax
	movabsq	$854320534781951, %rsi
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
	pxor	%xmm4, %xmm4
	movabsq	$-4503599627370496, %rsi
	movsd	48+__musl_log_data(%rip), %xmm0
	addq	%rax, %rcx
	movsd	__musl_log_data(%rip), %xmm2
	movsd	32+__musl_log_data(%rip), %xmm6
	andq	%rcx, %rsi
	movq	%rcx, %rdx
	sarq	$52, %rcx
	subq	%rsi, %rax
	shrq	$45, %rdx
	leaq	__musl_log_data(%rip), %rsi
	movq	%rax, %xmm1
	cvtsi2sdl	%ecx, %xmm4
	movq	%rdx, %rax
	andl	$127, %eax
	leaq	137(%rax), %rdx
	addq	$9, %rax
	salq	$4, %rdx
	salq	$4, %rax
	mulsd	%xmm4, %xmm2
	addq	%rsi, %rdx
	addq	%rsi, %rax
	subsd	(%rdx), %xmm1
	subsd	8(%rdx), %xmm1
	mulsd	(%rax), %xmm1
	addsd	8(%rax), %xmm2
	mulsd	8+__musl_log_data(%rip), %xmm4
	mulsd	%xmm1, %xmm0
	movapd	%xmm1, %xmm3
	movapd	%xmm1, %xmm5
	mulsd	%xmm1, %xmm3
	addsd	40+__musl_log_data(%rip), %xmm0
	addsd	%xmm2, %xmm5
	mulsd	%xmm1, %xmm6
	addsd	24+__musl_log_data(%rip), %xmm6
	subsd	%xmm5, %xmm2
	mulsd	%xmm3, %xmm0
	addsd	%xmm1, %xmm2
	addsd	%xmm4, %xmm2
	addsd	%xmm6, %xmm0
	movapd	%xmm1, %xmm6
	mulsd	%xmm3, %xmm6
	mulsd	16+__musl_log_data(%rip), %xmm3
	mulsd	%xmm6, %xmm0
	addsd	%xmm3, %xmm2
	addsd	%xmm2, %xmm0
	addsd	%xmm5, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movabsq	$4607182418800017408, %rdx
	cmpq	%rdx, %rax
	je	.L8
	subsd	.LC1(%rip), %xmm0
	movsd	128+__musl_log_data(%rip), %xmm3
	movsd	120+__musl_log_data(%rip), %xmm2
	movsd	104+__musl_log_data(%rip), %xmm5
	movsd	56+__musl_log_data(%rip), %xmm6
	mulsd	%xmm0, %xmm2
	movapd	%xmm0, %xmm1
	movapd	%xmm0, %xmm4
	mulsd	%xmm0, %xmm1
	addsd	112+__musl_log_data(%rip), %xmm2
	mulsd	%xmm1, %xmm3
	mulsd	%xmm1, %xmm4
	mulsd	%xmm1, %xmm5
	mulsd	80+__musl_log_data(%rip), %xmm1
	addsd	%xmm3, %xmm2
	movsd	136+__musl_log_data(%rip), %xmm3
	mulsd	%xmm4, %xmm3
	addsd	%xmm3, %xmm2
	movsd	96+__musl_log_data(%rip), %xmm3
	mulsd	%xmm0, %xmm3
	addsd	88+__musl_log_data(%rip), %xmm3
	mulsd	%xmm4, %xmm2
	addsd	%xmm5, %xmm3
	movapd	%xmm0, %xmm5
	addsd	%xmm3, %xmm2
	movsd	72+__musl_log_data(%rip), %xmm3
	mulsd	%xmm0, %xmm3
	addsd	64+__musl_log_data(%rip), %xmm3
	mulsd	%xmm4, %xmm2
	addsd	%xmm3, %xmm1
	addsd	%xmm1, %xmm2
	movsd	.LC2(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	mulsd	%xmm4, %xmm2
	movapd	%xmm0, %xmm4
	addsd	%xmm1, %xmm4
	subsd	%xmm1, %xmm4
	movapd	%xmm0, %xmm1
	movapd	%xmm4, %xmm3
	mulsd	%xmm4, %xmm3
	mulsd	%xmm6, %xmm3
	addsd	%xmm3, %xmm1
	subsd	%xmm1, %xmm5
	addsd	%xmm3, %xmm5
	movapd	%xmm0, %xmm3
	addsd	%xmm4, %xmm0
	subsd	%xmm4, %xmm3
	mulsd	%xmm6, %xmm3
	mulsd	%xmm3, %xmm0
	addsd	%xmm5, %xmm0
	addsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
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
	mulsd	.LC3(%rip), %xmm0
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
	.size	log, .-log
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	0
	.long	1101004800
	.align 8
.LC3:
	.long	0
	.long	1127219200
	.hidden	__musl_math_divzero
	.hidden	__musl_math_invalid
	.hidden	__musl_log_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

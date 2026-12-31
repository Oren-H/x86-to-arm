	.file	"pow.c"
	.text
	.p2align 4
	.globl	pow
	.type	pow, @function
pow:
	movq	%xmm0, %rax
	movq	%xmm1, %rsi
	movq	%rax, %rdx
	movq	%rsi, %r8
	shrq	$52, %rdx
	shrq	$52, %r8
	leal	-1(%rdx), %ecx
	movl	%edx, %r9d
	cmpl	$2045, %ecx
	ja	.L56
	movl	%r8d, %edx
	xorl	%edi, %edi
	andl	$2047, %edx
	leal	-958(%rdx), %ecx
	cmpl	$127, %ecx
	ja	.L57
.L6:
	movabsq	$-4604531861337669632, %rdx
	pxor	%xmm3, %xmm3
	movabsq	$-4503599627370496, %r8
	movabsq	$-4294967296, %r9
	addq	%rax, %rdx
	andq	$-134217728, %rsi
	movsd	16+__musl_pow_log_data(%rip), %xmm9
	movsd	__musl_pow_log_data(%rip), %xmm6
	movsd	48+__musl_pow_log_data(%rip), %xmm12
	movq	%rdx, %rcx
	andq	%rdx, %r8
	sarq	$52, %rdx
	shrq	$45, %rcx
	cvtsi2sdl	%edx, %xmm3
	subq	%r8, %rax
	andl	$127, %ecx
	leaq	__musl_pow_log_data(%rip), %r8
	movq	%rax, %xmm4
	movq	%rcx, %rdx
	salq	$5, %rcx
	movsd	72(%rcx,%r8), %xmm2
	movl	$2147483648, %ecx
	salq	$5, %rdx
	mulsd	%xmm3, %xmm6
	addq	%rax, %rcx
	leaq	(%r8,%rdx), %rax
	andq	%r9, %rcx
	movapd	%xmm2, %xmm5
	addsd	88(%rax), %xmm6
	mulsd	8+__musl_pow_log_data(%rip), %xmm3
	movq	%rcx, %xmm0
	subsd	%xmm0, %xmm4
	mulsd	%xmm0, %xmm5
	movsd	64+__musl_pow_log_data(%rip), %xmm0
	addsd	96(%rax), %xmm3
	subsd	.LC0(%rip), %xmm5
	mulsd	%xmm2, %xmm4
	movapd	%xmm5, %xmm10
	addsd	%xmm4, %xmm10
	movapd	%xmm10, %xmm8
	movapd	%xmm10, %xmm11
	movapd	%xmm10, %xmm7
	mulsd	%xmm9, %xmm8
	addsd	%xmm6, %xmm7
	mulsd	%xmm10, %xmm0
	addsd	56+__musl_pow_log_data(%rip), %xmm0
	mulsd	%xmm5, %xmm9
	mulsd	%xmm10, %xmm12
	subsd	%xmm7, %xmm6
	movapd	%xmm7, %xmm2
	addsd	40+__musl_pow_log_data(%rip), %xmm12
	mulsd	%xmm8, %xmm11
	addsd	%xmm10, %xmm6
	mulsd	%xmm9, %xmm5
	addsd	%xmm9, %xmm8
	addsd	%xmm6, %xmm3
	movq	%rsi, %xmm6
	mulsd	%xmm11, %xmm0
	mulsd	%xmm4, %xmm8
	addsd	%xmm5, %xmm2
	addsd	%xmm12, %xmm0
	subsd	%xmm2, %xmm7
	movsd	32+__musl_pow_log_data(%rip), %xmm12
	addsd	%xmm8, %xmm3
	mulsd	%xmm10, %xmm12
	mulsd	%xmm11, %xmm0
	addsd	%xmm5, %xmm7
	addsd	24+__musl_pow_log_data(%rip), %xmm12
	mulsd	%xmm10, %xmm11
	addsd	%xmm7, %xmm3
	addsd	%xmm12, %xmm0
	mulsd	%xmm11, %xmm0
	movapd	%xmm0, %xmm4
	movapd	%xmm6, %xmm0
	addsd	%xmm3, %xmm4
	movapd	%xmm2, %xmm3
	addsd	%xmm4, %xmm3
	subsd	%xmm3, %xmm2
	movq	%xmm3, %rax
	andq	$-134217728, %rax
	movq	%rax, %xmm5
	addsd	%xmm4, %xmm2
	subsd	%xmm5, %xmm3
	mulsd	%xmm5, %xmm0
	addsd	%xmm3, %xmm2
	movq	%xmm0, %rcx
	mulsd	%xmm1, %xmm2
	subsd	%xmm6, %xmm1
	movq	%rcx, %rdx
	shrq	$52, %rdx
	andl	$2047, %edx
	mulsd	%xmm5, %xmm1
	leal	-969(%rdx), %eax
	addsd	%xmm2, %xmm1
	cmpl	$62, %eax
	ja	.L58
.L22:
	movsd	__musl_exp_data(%rip), %xmm2
	movsd	8+__musl_exp_data(%rip), %xmm3
	leaq	__musl_exp_data(%rip), %r8
	mulsd	%xmm0, %xmm2
	addsd	%xmm3, %xmm2
	movq	%xmm2, %rsi
	subsd	%xmm3, %xmm2
	movsd	16+__musl_exp_data(%rip), %xmm3
	movq	%rsi, %rcx
	leaq	(%rsi,%rdi), %rax
	andl	$127, %ecx
	salq	$45, %rax
	mulsd	%xmm2, %xmm3
	addq	%rcx, %rcx
	mulsd	24+__musl_exp_data(%rip), %xmm2
	addq	120(%r8,%rcx,8), %rax
	addsd	%xmm3, %xmm0
	movsd	112(%r8,%rcx,8), %xmm3
	addsd	%xmm2, %xmm0
	addsd	%xmm0, %xmm1
	movsd	40+__musl_exp_data(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movapd	%xmm1, %xmm2
	addsd	%xmm1, %xmm3
	mulsd	%xmm1, %xmm2
	addsd	32+__musl_exp_data(%rip), %xmm0
	mulsd	56+__musl_exp_data(%rip), %xmm1
	addsd	48+__musl_exp_data(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm2
	addsd	%xmm3, %xmm0
	mulsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	testl	%edx, %edx
	je	.L59
	movq	%rax, %xmm1
	mulsd	%xmm1, %xmm0
.L54:
	addsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L56:
	movabsq	$-9007199254740994, %rcx
	leaq	(%rsi,%rsi), %rdi
	leaq	-1(%rdi), %r10
	cmpq	%r10, %rcx
	jb	.L60
	leaq	-1(%rax,%rax), %rdi
	cmpq	%rdi, %rcx
	jb	.L61
	testq	%rax, %rax
	jns	.L62
	movl	%r8d, %edi
	andl	$2047, %edi
	cmpl	$1022, %edi
	jle	.L16
	cmpl	$1075, %edi
	jg	.L39
	movl	$1075, %ecx
	subl	%edi, %ecx
	movq	$-1, %rdi
	salq	%cl, %rdi
	notq	%rdi
	testq	%rsi, %rdi
	jne	.L16
	xorl	%edi, %edi
	btq	%rcx, %rsi
	setc	%dil
	sall	$18, %edi
.L17:
	movl	%r8d, %ecx
	btrq	$63, %rax
	andl	$2047, %ecx
	leal	-958(%rcx), %r9d
	cmpl	$127, %r9d
	ja	.L18
	movl	%edx, %r9d
	andl	$2047, %r9d
.L15:
	testl	%r9d, %r9d
	jne	.L6
	mulsd	.LC4(%rip), %xmm0
	movabsq	$-234187180623265792, %rdx
	movq	%xmm0, %rax
	btrq	$63, %rax
	addq	%rdx, %rax
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L57:
	leaq	(%rsi,%rsi), %rdi
	movl	%edx, %ecx
	movabsq	$-9007199254740994, %rdx
	leaq	-1(%rdi), %r9
	cmpq	%r9, %rdx
	jb	.L63
.L18:
	movabsq	$4607182418800017408, %rdx
	cmpq	%rdx, %rax
	je	.L40
.L14:
	movabsq	$4607182418800017408, %rdx
	cmpl	$957, %ecx
	ja	.L19
	cmpq	%rax, %rdx
	jnb	.L20
	addsd	.LC0(%rip), %xmm1
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L58:
	testl	%eax, %eax
	js	.L64
	cmpl	$1032, %edx
	jbe	.L41
	testq	%rcx, %rcx
	js	.L53
.L24:
	jmp	__musl_math_oflow
	.p2align 4,,10
	.p2align 3
.L59:
	testl	$2147483648, %esi
	je	.L65
	movabsq	$4602678819172646912, %rdx
	movapd	%xmm0, %xmm3
	movsd	.LC0(%rip), %xmm7
	addq	%rax, %rdx
	movq	%rdx, %xmm1
	mulsd	%xmm1, %xmm3
	movapd	%xmm1, %xmm0
	addsd	%xmm3, %xmm0
	movapd	%xmm0, %xmm2
	andpd	.LC6(%rip), %xmm2
	comisd	%xmm2, %xmm7
	ja	.L43
	movsd	.LC7(%rip), %xmm1
.L27:
	mulsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L41:
	xorl	%edx, %edx
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L19:
	cmpq	%rax, %rdx
	setnb	%dl
	cmpl	$2047, %r8d
	setbe	%al
	xorl	%edi, %edi
	cmpb	%al, %dl
	jne	.L24
.L53:
	jmp	__musl_math_uflow
	.p2align 4,,10
	.p2align 3
.L43:
	pxor	%xmm5, %xmm5
	movapd	%xmm0, %xmm4
	subsd	%xmm0, %xmm1
	movsd	.LC1(%rip), %xmm2
	cmpltsd	%xmm5, %xmm4
	movsd	.LC0(%rip), %xmm7
	addsd	%xmm3, %xmm1
	andpd	%xmm4, %xmm2
	andnpd	%xmm7, %xmm4
	orpd	%xmm4, %xmm2
	movapd	%xmm0, %xmm4
	addsd	%xmm2, %xmm4
	movapd	%xmm2, %xmm3
	subsd	%xmm4, %xmm3
	addsd	%xmm3, %xmm0
	addsd	%xmm1, %xmm0
	addsd	%xmm4, %xmm0
	subsd	%xmm2, %xmm0
	ucomisd	%xmm5, %xmm0
	jp	.L30
	jne	.L30
	movabsq	$-9223372036854775808, %rax
	andq	%rax, %rdx
	movq	%rdx, %xmm0
.L30:
	movsd	.LC7(%rip), %xmm1
	movsd	%xmm1, -24(%rsp)
	movsd	-24(%rsp), %xmm2
	mulsd	%xmm1, %xmm2
	movsd	%xmm2, -16(%rsp)
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L16:
	jmp	__musl_math_invalid
	.p2align 4,,10
	.p2align 3
.L65:
	movabsq	$-4544132024016830464, %rdx
	addq	%rdx, %rax
	movq	%rax, %xmm1
	mulsd	%xmm1, %xmm0
	addsd	%xmm1, %xmm0
	mulsd	.LC5(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	movsd	.LC0(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L64:
	addsd	.LC0(%rip), %xmm0
	testl	%edi, %edi
	je	.L1
	xorpd	.LC3(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L61:
	mulsd	%xmm0, %xmm0
	testq	%rax, %rax
	js	.L66
.L12:
	testq	%rsi, %rsi
	jns	.L1
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm0, %xmm1
	movsd	%xmm1, -32(%rsp)
	movsd	-32(%rsp), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L20:
	movsd	.LC0(%rip), %xmm0
	subsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L60:
	testq	%rdi, %rdi
	je	.L40
	movabsq	$-9007199254740992, %rdx
	addq	%rax, %rax
	cmpq	%rdx, %rdi
	jne	.L54
	cmpq	%rax, %rdx
	jb	.L54
	movabsq	$9214364837600034816, %rdx
	movsd	.LC0(%rip), %xmm0
	cmpq	%rdx, %rax
	je	.L1
.L33:
	movabsq	$9214364837600034815, %rdx
	notq	%rsi
	pxor	%xmm0, %xmm0
	cmpq	%rax, %rdx
	setb	%al
	shrq	$63, %rsi
	cmpb	%sil, %al
	jne	.L1
	mulsd	%xmm1, %xmm1
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L62:
	movl	%r8d, %ecx
	xorl	%edi, %edi
	andl	$2047, %ecx
	leal	-958(%rcx), %edx
	cmpl	$127, %edx
	jbe	.L15
	jmp	.L14
.L39:
	xorl	%edi, %edi
	jmp	.L17
.L63:
	testq	%rdi, %rdi
	je	.L40
	movabsq	$4607182418800017408, %rdx
	cmpq	%rdx, %rax
	je	.L40
	movabsq	$-9007199254740992, %rdx
	addq	%rax, %rax
	cmpq	%rdx, %rdi
	jne	.L54
	jmp	.L33
.L66:
	andl	$2047, %r8d
	leal	-1023(%r8), %eax
	cmpl	$52, %eax
	ja	.L12
	movl	$1075, %ecx
	movq	$-1, %rax
	subl	%r8d, %ecx
	salq	%cl, %rax
	notq	%rax
	testq	%rsi, %rax
	jne	.L12
	btq	%rcx, %rsi
	jnc	.L12
	xorpd	.LC3(%rip), %xmm0
	jmp	.L12
	.size	pow, .-pow
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
	.align 8
.LC1:
	.long	0
	.long	-1074790400
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC4:
	.long	0
	.long	1127219200
	.align 8
.LC5:
	.long	0
	.long	2130706432
	.section	.rodata.cst16
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC7:
	.long	0
	.long	1048576
	.hidden	__musl_math_invalid
	.hidden	__musl_math_uflow
	.hidden	__musl_math_oflow
	.hidden	__musl_exp_data
	.hidden	__musl_pow_log_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"powf.c"
	.text
	.p2align 4
	.globl	powf
	.type	powf, @function
powf:
	movd	%xmm0, %eax
	movd	%xmm1, %edx
	movaps	%xmm1, %xmm3
	leal	(%rdx,%rdx), %ecx
	leal	-8388608(%rax), %edi
	leal	-1(%rcx), %esi
	cmpl	$2130706431, %edi
	ja	.L38
	xorl	%edi, %edi
	cmpl	$-16777218, %esi
	ja	.L39
.L6:
	leal	-1060306944(%rax), %edx
	pxor	%xmm2, %xmm2
	leaq	__musl_powf_log2_data(%rip), %rsi
	movsd	.LC4(%rip), %xmm5
	movl	%edx, %ecx
	andl	$-8388608, %edx
	pxor	%xmm4, %xmm4
	cvtss2sd	%xmm3, %xmm3
	shrl	$19, %ecx
	subl	%edx, %eax
	movsd	288+__musl_powf_log2_data(%rip), %xmm0
	sarl	$23, %edx
	andl	$15, %ecx
	cvtsi2sdl	%edx, %xmm4
	movd	%eax, %xmm7
	salq	$4, %rcx
	cvtss2sd	%xmm7, %xmm2
	addq	%rsi, %rcx
	mulsd	(%rcx), %xmm2
	addsd	8(%rcx), %xmm4
	subsd	%xmm5, %xmm2
	mulsd	%xmm2, %xmm0
	movapd	%xmm2, %xmm6
	mulsd	%xmm2, %xmm6
	addsd	%xmm0, %xmm4
	movsd	256+__musl_powf_log2_data(%rip), %xmm0
	movapd	%xmm6, %xmm1
	mulsd	%xmm6, %xmm1
	mulsd	%xmm2, %xmm0
	addsd	264+__musl_powf_log2_data(%rip), %xmm0
	mulsd	272+__musl_powf_log2_data(%rip), %xmm2
	mulsd	%xmm1, %xmm0
	movsd	280+__musl_powf_log2_data(%rip), %xmm1
	addsd	%xmm2, %xmm1
	mulsd	%xmm6, %xmm1
	addsd	%xmm4, %xmm1
	addsd	%xmm0, %xmm1
	mulsd	%xmm3, %xmm1
	movq	%xmm1, %rax
	shrq	$47, %rax
	cmpw	$-32578, %ax
	ja	.L40
.L15:
	movsd	256+__musl_exp2f_data(%rip), %xmm2
	movapd	%xmm1, %xmm0
	leaq	__musl_exp2f_data(%rip), %rdx
	addsd	%xmm2, %xmm0
	movq	%xmm0, %rax
	subsd	%xmm2, %xmm0
	movsd	280+__musl_exp2f_data(%rip), %xmm2
	movq	%rax, %rcx
	addq	%rdi, %rax
	andl	$31, %ecx
	salq	$47, %rax
	subsd	%xmm0, %xmm1
	movsd	264+__musl_exp2f_data(%rip), %xmm0
	addq	(%rdx,%rcx,8), %rax
	movq	%rax, %xmm7
	mulsd	%xmm1, %xmm2
	mulsd	%xmm1, %xmm0
	mulsd	%xmm1, %xmm1
	addsd	272+__musl_exp2f_data(%rip), %xmm0
	addsd	%xmm5, %xmm2
	mulsd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	mulsd	%xmm7, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L38:
	cmpl	$-16777218, %esi
	ja	.L41
	leal	-1(%rax,%rax), %ecx
	cmpl	$-16777218, %ecx
	ja	.L42
	xorl	%edi, %edi
	testl	%eax, %eax
	js	.L43
.L12:
	cmpl	$8388607, %eax
	ja	.L6
	mulss	.LC3(%rip), %xmm0
	movd	%xmm0, %eax
	andl	$2147483647, %eax
	subl	$192937984, %eax
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L40:
	comisd	.LC5(%rip), %xmm1
	ja	.L44
	movsd	.LC6(%rip), %xmm0
	comisd	%xmm1, %xmm0
	jb	.L15
	jmp	__musl_math_uflowf
	.p2align 4,,10
	.p2align 3
.L39:
	cmpl	$1065353216, %eax
	je	.L23
	testl	%ecx, %ecx
	jne	.L45
.L23:
	movss	.LC1(%rip), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L43:
	movl	%edx, %ecx
	shrl	$23, %ecx
	movzbl	%cl, %esi
	cmpb	$126, %cl
	jbe	.L13
	cmpl	$150, %esi
	ja	.L14
	movl	$150, %ecx
	subl	%esi, %ecx
	movl	$1, %esi
	sall	%cl, %esi
	movl	%esi, %ecx
	leal	-1(%rsi), %esi
	testl	%edx, %esi
	jne	.L13
	xorl	%edi, %edi
	testl	%edx, %ecx
	setne	%dil
	sall	$16, %edi
.L14:
	andl	$2147483647, %eax
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L45:
	addl	%eax, %eax
	cmpl	$-16777216, %ecx
	je	.L20
.L19:
	addss	%xmm3, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	jmp	__musl_math_invalidf
	.p2align 4,,10
	.p2align 3
.L44:
	jmp	__musl_math_oflowf
	.p2align 4,,10
	.p2align 3
.L42:
	mulss	%xmm0, %xmm0
	testl	%eax, %eax
	js	.L46
.L11:
	testl	%edx, %edx
	js	.L47
.L1:
	ret
.L47:
	movss	.LC1(%rip), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, -12(%rsp)
	movss	-12(%rsp), %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L41:
	testl	%ecx, %ecx
	je	.L23
	addl	%eax, %eax
	cmpl	$-16777216, %ecx
	jne	.L19
	cmpl	$-16777216, %eax
	ja	.L19
	movss	.LC1(%rip), %xmm0
	cmpl	$2130706432, %eax
	je	.L1
.L20:
	cmpl	$2130706431, %eax
	notl	%edx
	pxor	%xmm0, %xmm0
	seta	%al
	shrl	$31, %edx
	cmpb	%dl, %al
	jne	.L1
	mulss	%xmm3, %xmm3
	movaps	%xmm3, %xmm0
	ret
.L46:
	movl	%edx, %eax
	shrl	$23, %eax
	movzbl	%al, %eax
	leal	-127(%rax), %ecx
	cmpl	$23, %ecx
	ja	.L11
	movl	$150, %ecx
	subl	%eax, %ecx
	movl	$1, %eax
	sall	%cl, %eax
	leal	-1(%rax), %ecx
	testl	%edx, %ecx
	jne	.L11
	testl	%edx, %eax
	je	.L11
	xorps	.LC2(%rip), %xmm0
	jmp	.L11
	.size	powf, .-powf
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1065353216
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC3:
	.long	1258291200
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	0
	.long	1072693248
	.align 8
.LC5:
	.long	-3025551
	.long	1080033279
	.align 8
.LC6:
	.long	0
	.long	-1067270144
	.hidden	__musl_math_oflowf
	.hidden	__musl_math_invalidf
	.hidden	__musl_math_uflowf
	.hidden	__musl_exp2f_data
	.hidden	__musl_powf_log2_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

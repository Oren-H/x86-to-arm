	.file	"log2f.c"
	.text
	.p2align 4
	.globl	log2f
	.type	log2f, @function
log2f:
	movd	%xmm0, %eax
	cmpl	$1065353216, %eax
	je	.L7
	leal	-8388608(%rax), %edx
	cmpl	$2130706431, %edx
	ja	.L11
.L3:
	leal	-1060306944(%rax), %edx
	pxor	%xmm1, %xmm1
	movsd	256+__musl_log2f_data(%rip), %xmm2
	movsd	264+__musl_log2f_data(%rip), %xmm0
	movl	%edx, %esi
	movl	%edx, %ecx
	sarl	$23, %edx
	andl	$-8388608, %esi
	shrl	$19, %ecx
	subl	%esi, %eax
	movd	%eax, %xmm4
	movl	%ecx, %eax
	leaq	__musl_log2f_data(%rip), %rcx
	andl	$15, %eax
	cvtss2sd	%xmm4, %xmm1
	salq	$4, %rax
	addq	%rcx, %rax
	mulsd	(%rax), %xmm1
	subsd	.LC2(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movapd	%xmm1, %xmm3
	mulsd	%xmm1, %xmm3
	addsd	272+__musl_log2f_data(%rip), %xmm0
	mulsd	280+__musl_log2f_data(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	%xmm0, %xmm2
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%edx, %xmm0
	addsd	8(%rax), %xmm0
	mulsd	%xmm3, %xmm2
	addsd	%xmm1, %xmm0
	addsd	%xmm2, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	pxor	%xmm0, %xmm0
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movl	%eax, %edx
	addl	%edx, %edx
	je	.L12
	cmpl	$2139095040, %eax
	je	.L1
	cmpl	$-16777217, %edx
	ja	.L9
	testl	%eax, %eax
	js	.L9
	mulss	.LC1(%rip), %xmm0
	movd	%xmm0, %eax
	subl	$192937984, %eax
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L9:
	jmp	__musl_math_invalidf
	.p2align 4,,10
	.p2align 3
.L12:
	movl	$1, %edi
	jmp	__musl_math_divzerof
	.size	log2f, .-log2f
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1258291200
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.hidden	__musl_math_divzerof
	.hidden	__musl_math_invalidf
	.hidden	__musl_log2f_data
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

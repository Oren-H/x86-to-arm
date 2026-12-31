	.file	"tan.c"
	.text
	.p2align 4
	.globl	tan
	.type	tan, @function
tan:
	movq	%xmm0, %rdx
	subq	$24, %rsp
	shrq	$32, %rdx
	movl	%edx, %eax
	andl	$2147483647, %eax
	cmpl	$1072243195, %eax
	ja	.L2
	cmpl	$1044381695, %eax
	ja	.L3
	movapd	%xmm0, %xmm1
	testl	$2146435072, %edx
	je	.L10
	addsd	.LC1(%rip), %xmm1
.L5:
	movsd	%xmm1, (%rsp)
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$2146435071, %eax
	jbe	.L7
	subsd	%xmm0, %xmm0
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	movq	%rsp, %rdi
	call	__musl_rem_pio2
	movsd	8(%rsp), %xmm1
	movsd	(%rsp), %xmm0
	andl	$1, %eax
	movl	%eax, %edi
	call	__musl_tan
	addq	$24, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	mulsd	.LC0(%rip), %xmm1
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L3:
	xorl	%edi, %edi
	pxor	%xmm1, %xmm1
	addq	$24, %rsp
	jmp	__musl_tan
	.size	tan, .-tan
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	946864128
	.align 8
.LC1:
	.long	0
	.long	1198522368
	.hidden	__musl_tan
	.hidden	__musl_rem_pio2
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

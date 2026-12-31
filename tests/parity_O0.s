	.file	"parity_c.c"
	.text
	.globl	par8_O0
	.type	par8_O0, @function
par8_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	par8_O0, .-par8_O0
	.globl	par16_O0
	.type	par16_O0, @function
par16_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movw	%ax, -4(%rbp)
	movzwl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	par16_O0, .-par16_O0
	.globl	par32_O0
	.type	par32_O0, @function
par32_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	par32_O0, .-par32_O0
	.globl	par64_O0
	.type	par64_O0, @function
par64_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	shrq	$32, %rdx
	xorl	%edx, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	par64_O0, .-par64_O0
	.globl	par128_O0
	.type	par128_O0, @function
par128_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	xorq	-16(%rbp), %rax
	movq	%rax, %rdx
	shrq	$32, %rdx
	xorl	%edx, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	par128_O0, .-par128_O0
	.globl	even32_O0
	.type	even32_O0, @function
even32_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	sete	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	even32_O0, .-even32_O0
	.globl	even8_O0
	.type	even8_O0, @function
even8_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	sete	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	even8_O0, .-even8_O0
	.globl	par_choose_O0
	.type	par_choose_O0, @function
par_choose_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	je	.L16
	movl	-8(%rbp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	jmp	.L18
.L16:
	movl	-8(%rbp), %eax
	addl	$7, %eax
.L18:
	popq	%rbp
	ret
	.size	par_choose_O0, .-par_choose_O0
	.globl	par_choose8_O0
	.type	par_choose8_O0, @function
par_choose8_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movl	%esi, -8(%rbp)
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	je	.L20
	movl	-8(%rbp), %eax
	jmp	.L22
.L20:
	movl	$7, %eax
.L22:
	popq	%rbp
	ret
	.size	par_choose8_O0, .-par_choose8_O0
	.globl	par_choose64_O0
	.type	par_choose64_O0, @function
par_choose64_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	%rdx, -24(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	shrq	$32, %rdx
	xorl	%edx, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	je	.L24
	movq	-16(%rbp), %rax
	jmp	.L26
.L24:
	movq	-24(%rbp), %rax
.L26:
	popq	%rbp
	ret
	.size	par_choose64_O0, .-par_choose64_O0
	.type	step, @function
step:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	imull	$1540483477, %eax, %eax
	addl	$1, %eax
	popq	%rbp
	ret
	.size	step, .-step
	.globl	par_branch_O0
	.type	par_branch_O0, @function
par_branch_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$8, %rsp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	je	.L30
	movl	-8(%rbp), %eax
	movl	%eax, %edi
	call	step
	jmp	.L31
.L30:
	movl	-8(%rbp), %eax
	addl	$1, %eax
	movl	%eax, %edi
	call	step
	addl	$3, %eax
.L31:
	leave
	ret
	.size	par_branch_O0, .-par_branch_O0
	.globl	par_branch8_O0
	.type	par_branch8_O0, @function
par_branch8_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movq	-24(%rbp), %rax
	shrq	$9, %rax
	movb	%al, -1(%rbp)
	movzbl	-1(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	je	.L33
	movl	-28(%rbp), %eax
	movl	%eax, %edi
	call	step
	jmp	.L34
.L33:
	movl	-28(%rbp), %eax
	addl	$1, %eax
	movl	%eax, %edi
	call	step
	addl	$3, %eax
.L34:
	leave
	ret
	.size	par_branch8_O0, .-par_branch8_O0
	.globl	par_mask_O0
	.type	par_mask_O0, @function
par_mask_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	andl	-8(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %edx
	movl	-4(%rbp), %eax
	andl	$181, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	addl	%eax, %eax
	addl	%eax, %edx
	movl	-4(%rbp), %eax
	movl	%eax, %ecx
	movl	-8(%rbp), %eax
	addl	%ecx, %eax
	movzbl	%al, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	sall	$2, %eax
	addl	%eax, %edx
	movl	-4(%rbp), %eax
	shrl	$3, %eax
	movzbl	%al, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	sall	$3, %eax
	addl	%eax, %edx
	movl	-4(%rbp), %eax
	orl	-8(%rbp), %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	popq	%rbp
	ret
	.size	par_mask_O0, .-par_mask_O0
	.globl	par_zero_O0
	.type	par_zero_O0, @function
par_zero_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	cmpb	$0, -4(%rbp)
	sete	%al
	movzbl	%al, %edx
	movzbl	-4(%rbp), %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	cmpb	$100, -4(%rbp)
	jbe	.L38
	movl	$4, %edx
	jmp	.L39
.L38:
	movl	$0, %edx
.L39:
	addl	%edx, %eax
	popq	%rbp
	ret
	.size	par_zero_O0, .-par_zero_O0
	.globl	par_popcount_O0
	.type	par_popcount_O0, @function
par_popcount_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	popq	%rbp
	ret
	.size	par_popcount_O0, .-par_popcount_O0
	.globl	lfsr_O0
	.type	lfsr_O0, @function
lfsr_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -20(%rbp)
	movl	%esi, %eax
	movb	%al, -24(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L44
.L45:
	movl	-20(%rbp), %eax
	leal	(%rax,%rax), %edx
	movl	-20(%rbp), %eax
	andl	$-2145386493, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	addl	%edx, %eax
	movl	%eax, -20(%rbp)
	addl	$1, -4(%rbp)
.L44:
	movzbl	-24(%rbp), %eax
	cmpl	%eax, -4(%rbp)
	jb	.L45
	movl	-20(%rbp), %eax
	popq	%rbp
	ret
	.size	lfsr_O0, .-lfsr_O0
	.globl	par_bytes_O0
	.type	par_bytes_O0, @function
par_bytes_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -56(%rbp)
	movq	%rsi, -64(%rbp)
	movq	%rdx, -72(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, -48(%rbp)
	movq	-64(%rbp), %rax
	movq	%rax, -40(%rbp)
	movq	-72(%rbp), %rax
	movq	%rax, -32(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -24(%rbp)
	movq	$0, -8(%rbp)
	movl	$0, -12(%rbp)
	jmp	.L48
.L50:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	leaq	(%rax,%rdx), %rcx
	movl	-12(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	cltq
	addq	%rcx, %rax
	movq	%rax, -8(%rbp)
	movl	-12(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	xorl	-12(%rbp), %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	testl	%eax, %eax
	je	.L49
	movl	-12(%rbp), %eax
	cltq
	addq	%rax, -8(%rbp)
.L49:
	addl	$1, -12(%rbp)
.L48:
	cmpl	$23, -12(%rbp)
	jle	.L50
	movq	-8(%rbp), %rax
	popq	%rbp
	ret
	.size	par_bytes_O0, .-par_bytes_O0
	.globl	hamming_O0
	.type	hamming_O0, @function
hamming_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -20(%rbp)
	movl	-20(%rbp), %eax
	andl	$1431655765, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %edx
	movl	-20(%rbp), %eax
	andl	$1717986918, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	addl	%eax, %eax
	orl	%eax, %edx
	movl	-20(%rbp), %eax
	andl	$2021161080, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	sall	$2, %eax
	orl	%eax, %edx
	movl	-20(%rbp), %eax
	andl	$2139127680, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	sall	$3, %eax
	orl	%eax, %edx
	movl	-20(%rbp), %eax
	andl	$2147450880, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	sall	$4, %eax
	orl	%edx, %eax
	movl	%eax, -4(%rbp)
	cmpl	$0, -4(%rbp)
	je	.L53
	movl	-4(%rbp), %eax
	subl	$1, %eax
	movl	$1, %edx
	movl	%eax, %ecx
	sall	%cl, %edx
	movl	%edx, %eax
	xorl	%eax, -20(%rbp)
.L53:
	movl	-20(%rbp), %eax
	popq	%rbp
	ret
	.size	hamming_O0, .-hamming_O0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

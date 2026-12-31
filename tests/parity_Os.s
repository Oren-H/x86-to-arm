	.file	"parity_c.c"
	.text
	.type	step, @function
step:
	imull	$1540483477, %edi, %eax
	incl	%eax
	ret
	.size	step, .-step
	.globl	par8_Os
	.type	par8_Os, @function
par8_Os:
	xorl	%eax, %eax
	testb	%dil, %dil
	setnp	%al
	ret
	.size	par8_Os, .-par8_Os
	.globl	par16_Os
	.type	par16_Os, @function
par16_Os:
	movl	%edi, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par16_Os, .-par16_Os
	.globl	par32_Os
	.type	par32_Os, @function
par32_Os:
	movl	%edi, %eax
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par32_Os, .-par32_Os
	.globl	par64_Os
	.type	par64_Os, @function
par64_Os:
	movq	%rdi, %rax
	shrq	$32, %rax
	xorl	%edi, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par64_Os, .-par64_Os
	.globl	par128_Os
	.type	par128_Os, @function
par128_Os:
	movq	%rdi, %rax
	xorq	%rsi, %rax
	movq	%rax, %rdx
	shrq	$32, %rdx
	xorl	%edx, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par128_Os, .-par128_Os
	.globl	even32_Os
	.type	even32_Os, @function
even32_Os:
	movl	%edi, %eax
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	setp	%al
	movzbl	%al, %eax
	ret
	.size	even32_Os, .-even32_Os
	.globl	even8_Os
	.type	even8_Os, @function
even8_Os:
	xorl	%eax, %eax
	testb	%dil, %dil
	setp	%al
	ret
	.size	even8_Os, .-even8_Os
	.globl	par_choose_Os
	.type	par_choose_Os, @function
par_choose_Os:
	movl	%edi, %eax
	xorl	%edx, %edx
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	leal	7(%rsi), %eax
	setnp	%dl
	testl	%edx, %edx
	je	.L9
	leal	(%rsi,%rsi,2), %eax
.L9:
	ret
	.size	par_choose_Os, .-par_choose_Os
	.globl	par_choose8_Os
	.type	par_choose8_Os, @function
par_choose8_Os:
	testb	%dil, %dil
	movl	$7, %eax
	cmovnp	%esi, %eax
	ret
	.size	par_choose8_Os, .-par_choose8_Os
	.globl	par_choose64_Os
	.type	par_choose64_Os, @function
par_choose64_Os:
	movq	%rdx, %rax
	movq	%rdi, %rdx
	shrq	$32, %rdx
	xorl	%edi, %edx
	movl	%edx, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %edx
	xorb	%dh, %dl
	cmovnp	%rsi, %rax
	ret
	.size	par_choose64_Os, .-par_choose64_Os
	.globl	par_branch_Os
	.type	par_branch_Os, @function
par_branch_Os:
	movl	%edi, %edx
	movl	%esi, %edi
	movl	%edx, %eax
	shrl	$16, %eax
	xorl	%edx, %eax
	xorb	%ah, %al
	jp	.L20
	jmp	step
.L20:
	incl	%edi
	call	step
	addl	$3, %eax
	ret
	.size	par_branch_Os, .-par_branch_Os
	.globl	par_branch8_Os
	.type	par_branch8_Os, @function
par_branch8_Os:
	movq	%rdi, %rax
	movl	%esi, %edi
	shrq	$9, %rax
	testb	%al, %al
	jp	.L22
	jmp	step
.L22:
	incl	%edi
	call	step
	addl	$3, %eax
	ret
	.size	par_branch8_Os, .-par_branch8_Os
	.globl	par_mask_Os
	.type	par_mask_Os, @function
par_mask_Os:
	movl	%edi, %edx
	xorl	%r8d, %r8d
	movl	%edi, %eax
	andl	%esi, %edx
	movl	%edx, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %edx
	xorb	%dh, %dl
	movl	%edi, %edx
	setnp	%r8b
	andw	$181, %dx
	xorl	%r9d, %r9d
	xorb	%dh, %dl
	leal	(%rdi,%rsi), %edx
	setnp	%r9b
	xorl	%edi, %edi
	testb	%dl, %dl
	movl	%eax, %edx
	setnp	%dil
	shrl	$3, %edx
	xorl	%ecx, %ecx
	testb	%dl, %dl
	setnp	%cl
	orl	%esi, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorl	%edx, %edx
	xorb	%ah, %al
	leal	(%r8,%r9,2), %eax
	leal	(%rax,%rdi,4), %eax
	leal	(%rax,%rcx,8), %eax
	setnp	%dl
	subl	%edx, %eax
	ret
	.size	par_mask_Os, .-par_mask_Os
	.globl	par_zero_Os
	.type	par_zero_Os, @function
par_zero_Os:
	xorl	%edx, %edx
	testb	%dil, %dil
	setnp	%dl
	xorl	%eax, %eax
	testb	%dil, %dil
	sete	%al
	leal	(%rax,%rdx,2), %eax
	xorl	%edx, %edx
	cmpb	$100, %dil
	seta	%dl
	leal	(%rax,%rdx,4), %eax
	ret
	.size	par_zero_Os, .-par_zero_Os
	.globl	par_popcount_Os
	.type	par_popcount_Os, @function
par_popcount_Os:
	movl	%edi, %eax
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par_popcount_Os, .-par_popcount_Os
	.globl	lfsr_Os
	.type	lfsr_Os, @function
lfsr_Os:
	movl	%edi, %eax
	xorl	%ecx, %ecx
	movzbl	%sil, %esi
.L27:
	cmpl	%esi, %ecx
	jnb	.L29
	movl	%eax, %edx
	andl	$-2145386493, %edx
	movl	%edx, %edi
	shrl	$16, %edi
	xorl	%edi, %edx
	xorb	%dh, %dl
	setnp	%dl
	incl	%ecx
	movzbl	%dl, %edx
	leal	(%rdx,%rax,2), %eax
	jmp	.L27
.L29:
	ret
	.size	lfsr_Os, .-lfsr_Os
	.globl	par_bytes_Os
	.type	par_bytes_Os, @function
par_bytes_Os:
	pushq	%rbx
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	movq	%rdi, -24(%rsp)
	movq	%rsi, -16(%rsp)
	movq	%rdx, -8(%rsp)
.L32:
	movzbl	-24(%rsp,%rcx), %edx
	xorl	%esi, %esi
	leaq	(%rax,%rax,2), %rax
	movl	%edx, %ebx
	xorb	%bh, %bl
	setnp	%sil
	xorl	%ecx, %edx
	addq	%rsi, %rax
	movl	%edx, %esi
	shrl	$16, %esi
	xorl	%esi, %edx
	xorb	%dh, %dl
	jp	.L31
	addq	%rcx, %rax
.L31:
	incq	%rcx
	cmpq	$24, %rcx
	jne	.L32
	popq	%rbx
	ret
	.size	par_bytes_Os, .-par_bytes_Os
	.globl	hamming_Os
	.type	hamming_Os, @function
hamming_Os:
	movl	%edi, %eax
	movl	%edi, %edx
	xorl	%edi, %edi
	andl	$1431655765, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	xorb	%ah, %al
	movl	%edx, %eax
	setnp	%dil
	andl	$1717986918, %eax
	movl	%eax, %ecx
	shrl	$16, %ecx
	xorl	%ecx, %eax
	movl	%edx, %ecx
	xorb	%ah, %al
	setnp	%al
	andl	$2021161080, %ecx
	xorl	%r8d, %r8d
	movl	%ecx, %esi
	movzbl	%al, %eax
	shrl	$16, %esi
	xorl	%esi, %ecx
	xorb	%ch, %cl
	movl	%edx, %ecx
	setnp	%r8b
	andl	$2139127680, %ecx
	movl	%ecx, %esi
	shrl	$16, %esi
	xorl	%esi, %ecx
	xorl	%esi, %esi
	xorb	%ch, %cl
	movl	%edx, %ecx
	setnp	%sil
	andl	$2147450880, %ecx
	movl	%ecx, %r9d
	shrl	$16, %r9d
	xorl	%r9d, %ecx
	xorb	%ch, %cl
	setnp	%cl
	addl	%eax, %eax
	sall	$2, %r8d
	orl	%r8d, %eax
	movzbl	%cl, %ecx
	sall	$3, %esi
	orl	%edi, %eax
	sall	$4, %ecx
	orl	%esi, %eax
	orl	%ecx, %eax
	je	.L39
	decl	%eax
	btcl	%eax, %edx
.L39:
	movl	%edx, %eax
	ret
	.size	hamming_Os, .-hamming_Os
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

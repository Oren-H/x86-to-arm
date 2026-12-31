	.file	"parity_c.c"
	.text
	.p2align 4
	.type	step, @function
step:
	imull	$1540483477, %edi, %eax
	addl	$1, %eax
	ret
	.size	step, .-step
	.p2align 4
	.globl	par8
	.type	par8, @function
par8:
	xorl	%eax, %eax
	testb	%dil, %dil
	setnp	%al
	ret
	.size	par8, .-par8
	.p2align 4
	.globl	par16
	.type	par16, @function
par16:
	movl	%edi, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par16, .-par16
	.p2align 4
	.globl	par32
	.type	par32, @function
par32:
	movl	%edi, %eax
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par32, .-par32
	.p2align 4
	.globl	par64
	.type	par64, @function
par64:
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
	.size	par64, .-par64
	.p2align 4
	.globl	par128
	.type	par128, @function
par128:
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
	.size	par128, .-par128
	.p2align 4
	.globl	even32
	.type	even32, @function
even32:
	movl	%edi, %eax
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	setp	%al
	movzbl	%al, %eax
	ret
	.size	even32, .-even32
	.p2align 4
	.globl	even8
	.type	even8, @function
even8:
	xorl	%eax, %eax
	testb	%dil, %dil
	setp	%al
	ret
	.size	even8, .-even8
	.p2align 4
	.globl	par_choose
	.type	par_choose, @function
par_choose:
	movl	%edi, %eax
	xorl	%edx, %edx
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	leal	(%rsi,%rsi,2), %eax
	setnp	%dl
	addl	$7, %esi
	testl	%edx, %edx
	cmove	%esi, %eax
	ret
	.size	par_choose, .-par_choose
	.p2align 4
	.globl	par_choose8
	.type	par_choose8, @function
par_choose8:
	testb	%dil, %dil
	movl	$7, %eax
	cmovnp	%esi, %eax
	ret
	.size	par_choose8, .-par_choose8
	.p2align 4
	.globl	par_choose64
	.type	par_choose64, @function
par_choose64:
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
	.size	par_choose64, .-par_choose64
	.p2align 4
	.globl	par_branch
	.type	par_branch, @function
par_branch:
	movl	%edi, %eax
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	jnp	.L20
	leal	1(%rsi), %edi
	call	step
	addl	$3, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L20:
	movl	%esi, %edi
	jmp	step
	.size	par_branch, .-par_branch
	.p2align 4
	.globl	par_branch8
	.type	par_branch8, @function
par_branch8:
	shrq	$9, %rdi
	testb	%dil, %dil
	jnp	.L23
	leal	1(%rsi), %edi
	call	step
	addl	$3, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L23:
	movl	%esi, %edi
	jmp	step
	.size	par_branch8, .-par_branch8
	.p2align 4
	.globl	par_mask
	.type	par_mask, @function
par_mask:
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
	.size	par_mask, .-par_mask
	.p2align 4
	.globl	par_zero
	.type	par_zero, @function
par_zero:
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
	.size	par_zero, .-par_zero
	.p2align 4
	.globl	par_popcount
	.type	par_popcount, @function
par_popcount:
	movl	%edi, %eax
	shrl	$16, %eax
	xorl	%edi, %eax
	xorb	%ah, %al
	setnp	%al
	movzbl	%al, %eax
	ret
	.size	par_popcount, .-par_popcount
	.p2align 4
	.globl	lfsr
	.type	lfsr, @function
lfsr:
	movl	%edi, %eax
	movzbl	%sil, %edi
	testb	%sil, %sil
	je	.L28
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L29:
	movl	%eax, %edx
	andl	$-2145386493, %edx
	movl	%edx, %esi
	shrl	$16, %esi
	xorl	%esi, %edx
	xorb	%dh, %dl
	setnp	%dl
	addl	$1, %ecx
	movzbl	%dl, %edx
	leal	(%rdx,%rax,2), %eax
	cmpl	%edi, %ecx
	jne	.L29
.L28:
	ret
	.size	lfsr, .-lfsr
	.p2align 4
	.globl	par_bytes
	.type	par_bytes, @function
par_bytes:
	movq	%rsi, -16(%rsp)
	xorl	%ecx, %ecx
	movq	%rdi, -24(%rsp)
	leaq	-24(%rsp), %rdi
	movq	%rdx, -8(%rsp)
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L33:
	movzbl	(%rdi,%rcx), %eax
	leaq	(%rdx,%rdx,2), %rsi
	movl	%eax, %edx
	xorb	%dh, %dl
	setnp	%dl
	xorl	%ecx, %eax
	movzbl	%dl, %edx
	addq	%rsi, %rdx
	movl	%eax, %esi
	shrl	$16, %esi
	xorl	%esi, %eax
	xorl	%esi, %esi
	xorb	%ah, %al
	leaq	(%rdx,%rcx), %rax
	setnp	%sil
	testl	%esi, %esi
	cmovne	%rax, %rdx
	addq	$1, %rcx
	cmpq	$24, %rcx
	jne	.L33
	movq	%rdx, %rax
	ret
	.size	par_bytes, .-par_bytes
	.p2align 4
	.globl	hamming
	.type	hamming, @function
hamming:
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
	je	.L38
	subl	$1, %eax
	btcl	%eax, %edx
.L38:
	movl	%edx, %eax
	ret
	.size	hamming, .-hamming
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"switches.c"
	.text
	.p2align 4
	.type	f0, @function
f0:
	leaq	(%rdi,%rsi,2), %rax
	ret
	.size	f0, .-f0
	.p2align 4
	.type	f1, @function
f1:
	movq	%rdi, %rax
	xorq	%rsi, %rax
	ret
	.size	f1, .-f1
	.p2align 4
	.type	f2, @function
f2:
	movq	%rdi, %rax
	movl	$5, %edx
	subq	%rsi, %rax
	cmpq	%rdi, %rsi
	cmovnb	%rdx, %rax
	ret
	.size	f2, .-f2
	.p2align 4
	.type	twice, @function
twice:
	pushq	%rbp
	movq	%rdi, %rax
	movq	%rsi, %rdi
	movq	%rdx, %rsi
	pushq	%rbx
	movq	%rdx, %rbx
	subq	$8, %rsp
	movq	(%rax), %rbp
	movq	(%rax), %rax
	call	*%rax
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	*%rbp
	addq	$8, %rsp
	addq	$1, %rax
	popq	%rbx
	popq	%rbp
	ret
	.size	twice, .-twice
	.p2align 4
	.globl	sw_dense
	.type	sw_dense, @function
sw_dense:
	andl	$15, %edi
	cmpl	$9, %edi
	ja	.L21
	leaq	.L12(%rip), %rcx
	movslq	(%rcx,%rdi,4), %rax
	addq	%rcx, %rax
	jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L12:
	.long	.L20-.L12
	.long	.L19-.L12
	.long	.L18-.L12
	.long	.L17-.L12
	.long	.L16-.L12
	.long	.L15-.L12
	.long	.L21-.L12
	.long	.L14-.L12
	.long	.L13-.L12
	.long	.L11-.L12
	.text
	.p2align 4,,10
	.p2align 3
.L17:
	subl	%edx, %esi
.L16:
	xorl	%esi, %edx
	leal	7(%rdx), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L19:
	xorl	$5, %esi
.L18:
	leal	(%rsi,%rsi,2), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	movl	$100, %eax
	subl	%esi, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	movl	%esi, %eax
	sarl	$3, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	movl	%edx, %eax
	imulq	$613566757, %rax, %rax
	shrq	$32, %rax
	subl	%eax, %edx
	shrl	%edx
	addl	%edx, %eax
	shrl	$2, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	xorl	%eax, %eax
	cmpl	%esi, %edx
	setg	%al
	ret
	.p2align 4,,10
	.p2align 3
.L20:
	leal	1(%rsi), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	movl	$-1, %eax
	ret
	.size	sw_dense, .-sw_dense
	.p2align 4
	.globl	sw_loop
	.type	sw_loop, @function
sw_loop:
	movq	%rdi, %rax
	movq	%rsi, %r8
	movq	%rdx, %rdi
	movl	$16, %ecx
	leaq	.L25(%rip), %rsi
	.p2align 4,,10
	.p2align 3
.L37:
	movq	%r8, %rdx
	andl	$15, %edx
	cmpq	$9, %rdx
	ja	.L23
	movslq	(%rsi,%rdx,4), %rdx
	addq	%rsi, %rdx
	jmp	*%rdx
	.section	.rodata
	.align 4
	.align 4
.L25:
	.long	.L34-.L25
	.long	.L33-.L25
	.long	.L32-.L25
	.long	.L31-.L25
	.long	.L30-.L25
	.long	.L29-.L25
	.long	.L38-.L25
	.long	.L27-.L25
	.long	.L26-.L25
	.long	.L24-.L25
	.text
	.p2align 4,,10
	.p2align 3
.L38:
	movq	%rax, %rdx
	movq	%rdi, %rax
	movq	%rdx, %rdi
	.p2align 4,,10
	.p2align 3
.L28:
	shrq	$4, %r8
	subl	$1, %ecx
	jne	.L37
	addq	%rdi, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L29:
	movq	%rdi, %rdx
	subq	%rax, %rdx
	cmpq	%rdi, %rax
	cmovb	%rdx, %rax
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L30:
	notq	%rdi
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L31:
	movq	%rax, %rdx
	shrq	$13, %rdx
	xorq	%rdx, %rax
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L32:
	movq	%rdi, %rdx
	orq	$1, %rdx
	imulq	%rdx, %rax
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L33:
	leaq	(%rdi,%rdi,2), %rdx
	subq	%rdx, %rax
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L34:
	addq	%rdi, %rax
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L24:
	movq	%rax, %r9
	shrq	$50, %rax
	salq	$9, %r9
	movq	%rax, %rdx
	movq	%r9, %rax
	subq	%rdx, %rax
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L26:
	testq	%rax, %rax
	jns	.L28
	xorq	%rdi, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L27:
	movl	%edi, %edx
	andl	$7, %edx
	je	.L28
	movl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L35:
	leaq	(%rax,%rax,4), %rax
	addq	%rdx, %rax
	subq	$1, %rdx
	jne	.L35
	jmp	.L28
.L23:
	addq	$1, %rax
	jmp	.L28
	.size	sw_loop, .-sw_loop
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.text
.LHOTB0:
	.p2align 4
	.globl	sw_nested
	.type	sw_nested, @function
sw_nested:
	movl	%esi, %ecx
	movl	%edx, %esi
	cmpl	$16, %edi
	ja	.L45
	cmpl	$9, %edi
	jbe	.L46
.L65:
	subl	$11, %edi
	cmpl	$5, %edi
	ja	.L47
	leaq	.L49(%rip), %rax
	movslq	(%rax,%rdi,4), %rdx
	addq	%rax, %rdx
	jmp	*%rdx
	.section	.rodata
	.align 4
	.align 4
.L49:
	.long	.L66-.L49
	.long	.L53-.L49
	.long	.L52-.L49
	.long	.L51-.L49
	.long	.L50-.L49
	.long	.L48-.L49
	.text
	.p2align 4,,10
	.p2align 3
.L53:
	addl	%ecx, %esi
.L52:
	movl	%ecx, %eax
	imulq	$954437177, %rax, %rax
	shrq	$33, %rax
	leal	(%rax,%rax,8), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	cmpl	$7, %eax
	ja	.L68
	leaq	.L57(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L57:
	.long	.L64-.L57
	.long	.L63-.L57
	.long	.L62-.L57
	.long	.L61-.L57
	.long	.L60-.L57
	.long	.L59-.L57
	.long	.L58-.L57
	.long	.L56-.L57
	.text
	.p2align 4,,10
	.p2align 3
.L66:
	movl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L51:
	movl	%esi, %eax
	orl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L48:
	movl	%esi, %eax
	imull	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L50:
	movl	%esi, %eax
	notl	%eax
	andl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L59:
	addl	$1, %esi
.L58:
	movl	%esi, %eax
	andl	$4095, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L45:
	movl	$126, %eax
	cmpl	$126, %edi
	jne	.L71
	ret
	.p2align 4,,10
	.p2align 3
.L47:
	movl	$3, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L71:
	cmpl	$100, %edi
	ja	.L72
.L46:
	movl	%edi, %eax
	andl	$7, %eax
	leal	10(%rax), %edi
	cmpl	$7, %eax
	movl	$11, %eax
	cmove	%eax, %edi
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L64:
	movl	%esi, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L63:
	leal	9(%rsi), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L62:
	movl	%esi, %eax
	xorl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L56:
	movl	%ecx, %eax
	subl	%esi, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L61:
	movl	%esi, %eax
	shrl	$5, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L60:
	leal	(%rsi,%rsi), %eax
	ret
.L72:
	movl	%edi, %eax
	subl	%ecx, %eax
	ret
	.section	.text.unlikely
	.type	sw_nested.cold, @function
sw_nested.cold:
.L68:
	movl	$77, %eax
	ret
	.text
	.size	sw_nested, .-sw_nested
	.section	.text.unlikely
	.size	sw_nested.cold, .-sw_nested.cold
.LCOLDE0:
	.text
.LHOTE0:
	.p2align 4
	.globl	sw_call
	.type	sw_call, @function
sw_call:
	movabsq	$-6148914691236517205, %rax
	pushq	%r12
	movq	%rsi, %r12
	pushq	%rbp
	movq	%rdx, %rbp
	mulq	%rdi
	leaq	f0(%rip), %rax
	pushq	%rbx
	movq	%rdx, %rcx
	andq	$-2, %rdx
	shrq	%rcx
	subq	$16, %rsp
	addq	%rcx, %rdx
	movq	%rdi, %rcx
	subq	%rdx, %rcx
	je	.L74
	cmpq	$1, %rcx
	leaq	f2(%rip), %rax
	leaq	f1(%rip), %rdx
	cmove	%rdx, %rax
.L74:
	movq	%rbp, %rdx
	leaq	8(%rsp), %rdi
	movq	%r12, %rsi
	movq	%rax, 8(%rsp)
	call	twice
	movq	%r12, %rsi
	movq	%rbp, %rdi
	movq	%rax, %rbx
	movq	8(%rsp), %rax
	call	*%rax
	addq	$16, %rsp
	movq	%rax, %rdx
	movq	%rbx, %rax
	popq	%rbx
	popq	%rbp
	subq	%rdx, %rax
	popq	%r12
	ret
	.size	sw_call, .-sw_call
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

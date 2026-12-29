	.file	"words.c"
	.text
	.p2align 4
	.type	by_count, @function
by_count:
	movq	(%rsi), %rdx
	movq	(%rdi), %rax
	movq	8(%rdx), %rcx
	cmpq	%rcx, 8(%rax)
	jne	.L6
	movq	(%rdx), %rsi
	movq	(%rax), %rdi
	jmp	strcmp@PLT
	.p2align 4,,10
	.p2align 3
.L6:
	sbbl	%eax, %eax
	andl	$2, %eax
	subl	$1, %eax
	ret
	.size	by_count, .-by_count
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	" *"
.LC1:
	.string	""
.LC2:
	.string	" "
.LC3:
	.string	"calloc"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC4:
	.string	"%5lu  %-20s first in line %lu, %zu letters%s\n"
	.align 8
.LC5:
	.string	"%lu lines, %lu bytes, %zu words\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB6:
	.section	.text.startup,"ax",@progbits
.LHOTB6:
	.p2align 4
	.globl	main
	.type	main, @function
main:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	xorl	%r13d, %r13d
	pushq	%r12
	movq	%rsi, %r12
	movl	$8, %esi
	pushq	%rbp
	pushq	%rbx
	movl	%edi, %ebx
	subq	$72, %rsp
	movq	size(%rip), %rdi
	movq	$0, 48(%rsp)
	movq	$0, 56(%rsp)
	call	calloc@PLT
	movq	$0, (%rsp)
	movq	%rax, table(%rip)
	leaq	56(%rsp), %rax
	movq	%rax, 16(%rsp)
	leaq	48(%rsp), %rax
	movq	%rax, 8(%rsp)
.L9:
	movq	stdin(%rip), %rdx
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdi
	call	getline@PLT
	testq	%rax, %rax
	jle	.L80
	movq	48(%rsp), %r14
	addq	$1, (%rsp)
	addq	%rax, %r13
	movzbl	(%r14), %ebp
	testb	%bpl, %bpl
	je	.L10
	call	__ctype_b_loc@PLT
	movq	%rax, %r15
.L12:
	movq	(%r15), %rdx
	movl	$32, %eax
	testb	$8, (%rdx,%rbp,2)
	je	.L11
	call	__ctype_tolower_loc@PLT
	movq	(%rax), %rax
	movzbl	(%rax,%rbp,4), %eax
.L11:
	movb	%al, (%r14)
	movzbl	1(%r14), %ebp
	addq	$1, %r14
	testb	%bpl, %bpl
	jne	.L12
	movq	48(%rsp), %r14
.L10:
	movq	%r14, %rdi
	leaq	.LC2(%rip), %rsi
	call	strtok@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L9
	movq	%r13, 24(%rsp)
	movl	%ebx, 36(%rsp)
	movq	%r12, 40(%rsp)
.L13:
	movzbl	(%r14), %ecx
	movq	table(%rip), %rbp
	testb	%cl, %cl
	je	.L43
	movq	%r14, %rsi
	movl	$5381, %eax
	.p2align 4,,10
	.p2align 3
.L15:
	movq	%rax, %rdx
	addq	$1, %rsi
	salq	$5, %rdx
	addq	%rdx, %rax
	xorq	%rcx, %rax
	movzbl	(%rsi), %ecx
	testb	%cl, %cl
	jne	.L15
.L14:
	movq	size(%rip), %r15
	xorl	%edx, %edx
	divq	%r15
	leaq	0(%rbp,%rdx,8), %r12
	movq	(%r12), %rbx
	testq	%rbx, %rbx
	je	.L16
	movq	%rbx, %r13
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L17:
	movq	24(%r13), %r13
	testq	%r13, %r13
	je	.L16
.L19:
	movq	0(%r13), %rdi
	movq	%r14, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L17
	addq	$1, 8(%r13)
.L18:
	leaq	.LC2(%rip), %rsi
	xorl	%edi, %edi
	call	strtok@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	jne	.L13
	movq	24(%rsp), %r13
	movl	36(%rsp), %ebx
	movq	40(%rsp), %r12
	jmp	.L9
.L16:
	movl	$32, %edi
	call	malloc@PLT
	movq	%r14, %rdi
	movq	%rax, %r13
	call	strdup@PLT
	movq	$1, 8(%r13)
	movq	%rax, 0(%r13)
	movq	(%rsp), %rax
	movq	%rbx, 24(%r13)
	movq	%rax, 16(%r13)
	movq	used(%rip), %rax
	movq	%r13, (%r12)
	addq	$1, %rax
	movq	%rax, used(%rip)
	cmpq	%rax, %r15
	jnb	.L18
	leaq	(%r15,%r15), %r14
	movl	$8, %esi
	movq	%r14, %rdi
	movq	%r14, size(%rip)
	call	calloc@PLT
	movq	%rax, table(%rip)
	movq	%rax, %r9
	testq	%rax, %rax
	je	.L20
	movq	%rbp, %rdi
	leaq	0(%rbp,%r15,8), %rsi
	testq	%r15, %r15
	je	.L24
	.p2align 4,,10
	.p2align 3
.L23:
	movq	(%rdi), %r10
	testq	%r10, %r10
	je	.L29
	.p2align 4,,10
	.p2align 3
.L22:
	movq	%r10, %rcx
	movq	24(%r10), %r10
	movq	(%rcx), %r8
	movzbl	(%r8), %r11d
	testb	%r11b, %r11b
	je	.L44
	movq	%r8, %rbx
	movl	$5381, %eax
	.p2align 4,,10
	.p2align 3
.L26:
	movq	%rax, %rdx
	addq	$1, %rbx
	salq	$5, %rdx
	addq	%rdx, %rax
	xorq	%r11, %rax
	movzbl	(%rbx), %r11d
	testb	%r11b, %r11b
	jne	.L26
.L25:
	xorl	%edx, %edx
	divq	%r14
	movq	(%r9,%rdx,8), %rax
	movq	%rax, 24(%rcx)
	movzbl	(%r8), %r11d
	movl	$5381, %eax
	testb	%r11b, %r11b
	je	.L27
	.p2align 4,,10
	.p2align 3
.L28:
	movq	%rax, %rdx
	addq	$1, %r8
	salq	$5, %rdx
	addq	%rdx, %rax
	xorq	%r11, %rax
	movzbl	(%r8), %r11d
	testb	%r11b, %r11b
	jne	.L28
.L27:
	xorl	%edx, %edx
	divq	%r14
	movq	%rcx, (%r9,%rdx,8)
	testq	%r10, %r10
	jne	.L22
.L29:
	addq	$8, %rdi
	cmpq	%rdi, %rsi
	jne	.L23
.L24:
	movq	%rbp, %rdi
	call	free@PLT
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L44:
	movl	$5381, %eax
	jmp	.L25
.L43:
	movl	$5381, %eax
	jmp	.L14
.L80:
	movq	48(%rsp), %rdi
	call	free@PLT
	movq	size(%rip), %r15
	testq	%r15, %r15
	je	.L32
	movq	table(%rip), %r14
	movl	%ebx, 16(%rsp)
	xorl	%edi, %edi
	leaq	(%r14,%r15,8), %rax
	xorl	%r15d, %r15d
	movq	%rax, 8(%rsp)
.L35:
	movq	(%r14), %rbp
	testq	%rbp, %rbp
	je	.L33
.L34:
	addq	$1, %r15
	leaq	0(,%r15,8), %rbx
	movq	%rbx, %rsi
	call	realloc@PLT
	movq	%rbp, -8(%rax,%rbx)
	movq	24(%rbp), %rbp
	movq	%rax, %rdi
	testq	%rbp, %rbp
	jne	.L34
.L33:
	addq	$8, %r14
	cmpq	%r14, 8(%rsp)
	jne	.L35
	movl	16(%rsp), %ebx
	movl	$8, %edx
	movq	%r15, %rsi
	movq	%rdi, %rbp
	leaq	by_count(%rip), %rcx
	call	qsort@PLT
	movq	%r15, %rdx
	cmpl	$1, %ebx
	jg	.L40
.L36:
	cmpq	%rdx, %r15
	movq	%r15, %rbx
	cmova	%rdx, %rbx
	testq	%rbx, %rbx
	je	.L37
	movq	%rdx, 16(%rsp)
	xorl	%r15d, %r15d
	movq	%r13, 8(%rsp)
	movq	%rbp, %r13
	movq	%rbx, %rbp
.L39:
	movq	0(%r13,%r15,8), %r12
	leaq	.LC1(%rip), %rax
	leaq	.LC0(%rip), %rdx
	movq	8(%r12), %r14
	movq	(%r12), %rbx
	cmpq	$10, %r14
	movq	%rbx, %rdi
	cmovb	%rax, %rdx
	addq	$1, %r15
	movq	%rdx, 24(%rsp)
	call	strlen@PLT
	subq	$8, %rsp
	movq	%rbx, %rcx
	movq	16(%r12), %r8
	movq	32(%rsp), %rdx
	movq	%rax, %r9
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC4(%rip), %rsi
	pushq	%rdx
	movq	%r14, %rdx
	call	__printf_chk@PLT
	popq	%rax
	popq	%rdx
	cmpq	%r15, %rbp
	jne	.L39
	movq	8(%rsp), %r13
	movq	16(%rsp), %rdx
.L37:
	movq	%rdx, %r15
.L41:
	movq	(%rsp), %rcx
	movq	stderr(%rip), %rdi
	movq	%r15, %r9
	xorl	%eax, %eax
	movq	%r13, %r8
	leaq	.LC5(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	%r15, %rdx
	addq	$72, %rsp
	movabsq	$2951479051793528259, %rax
	shrq	$3, %rdx
	popq	%rbx
	popq	%rbp
	mulq	%rdx
	popq	%r12
	popq	%r13
	popq	%r14
	movq	%rdx, %rcx
	movq	%rdx, %rax
	shrq	$2, %rcx
	andq	$-4, %rax
	addq	%rcx, %rax
	leaq	(%rax,%rax,4), %rdx
	movl	%r15d, %eax
	popq	%r15
	salq	$3, %rdx
	subl	%edx, %eax
	ret
.L32:
	xorl	%esi, %esi
	xorl	%edi, %edi
	leaq	by_count(%rip), %rcx
	movl	$8, %edx
	call	qsort@PLT
	subl	$1, %ebx
	jle	.L41
	xorl	%ebp, %ebp
.L40:
	movq	8(%r12), %rdi
	movl	$10, %edx
	xorl	%esi, %esi
	call	strtoul@PLT
	movq	%r15, %rdx
	movq	%rax, %r15
	jmp	.L36
	.section	.text.unlikely
	.type	main.cold, @function
main.cold:
.L20:
	leaq	.LC3(%rip), %rdi
	call	perror@PLT
	movl	$3, %edi
	call	exit@PLT
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE6:
	.section	.text.startup
.LHOTE6:
	.local	used
	.comm	used,8,8
	.data
	.align 8
	.type	size, @object
	.size	size, 8
size:
	.quad	4
	.local	table
	.comm	table,8,8
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

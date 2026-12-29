	.file	"strings_c.c"
	.text
	.type	shifted_Os, @function
shifted_Os:
	movq	%rdi, %rax
	movl	$77, %ecx
	leaq	-77(%rsp), %rdi
	movq	%rsp, %r8
	rep movsb
	leaq	-77(%rsp), %rcx
	xorl	%edi, %edi
	movq	%rcx, %rsi
.L2:
	addb	%dil, (%rcx)
	incq	%rcx
	addl	%edx, %edi
	cmpq	%r8, %rcx
	jne	.L2
	movq	%rax, %rdi
	movl	$77, %ecx
	rep movsb
	ret
	.size	shifted_Os, .-shifted_Os
	.globl	structs_Os
	.type	structs_Os, @function
structs_Os:
	subq	$200, %rsp
	movq	%rdi, %r9
	movq	%rcx, %r10
	xorl	%eax, %eax
	leaq	-88(%rsp), %rdi
	movl	$32, %ecx
	movq	%r9, -120(%rsp)
	movq	%rsi, %r8
	rep stosl
	movq	%rsi, -112(%rsp)
	movq	%rdx, %rax
	leaq	40(%rsp), %rdi
	movq	%rdx, -104(%rsp)
	leaq	-120(%rsp), %rsi
	movl	$40, %ecx
	xorl	%edx, %edx
	movq	%r10, -96(%rsp)
	movl	$3, %r11d
	rep movsl
	movl	$20, %ecx
	leaq	40(%rsp), %rsi
	divq	%rcx
	movq	%r9, %rax
	leaq	store(%rip), %r9
	movl	$40, %ecx
	addq	%r8, 40(%rsp,%rdx,8)
	xorl	%edx, %edx
	divq	%r11
	movq	%r8, %rax
	imulq	$160, %rdx, %rdx
	addq	%r9, %rdx
	movq	%rdx, %rdi
	xorl	%edx, %edx
	divq	%r11
	rep movsl
	xorl	%eax, %eax
	leaq	-120(%rsp), %rdi
	movl	$40, %ecx
	imulq	$160, %rdx, %rsi
	addq	%r9, %rsi
	rep movsl
	xorl	%esi, %esi
	leaq	40(%rsp), %rdi
	leaq	-120(%rsp), %rcx
.L6:
	imulq	$31, %rsi, %rsi
	movq	(%rdi,%rax), %rdx
	addq	(%rcx,%rax), %rdx
	addq	$8, %rax
	addq	%rdx, %rsi
	cmpq	$160, %rax
	jne	.L6
	movl	$3, %ecx
	movq	%r10, %rax
	xorl	%edx, %edx
	divq	%rcx
	xorl	%eax, %eax
	movl	$40, %ecx
	imulq	$160, %rdx, %rdx
	addq	%rdx, %r9
	movq	%r9, %rdi
	rep stosl
	movq	%rsi, %rax
	addq	$200, %rsp
	ret
	.size	structs_Os, .-structs_Os
	.globl	odds_Os
	.type	odds_Os, @function
odds_Os:
	subq	$168, %rsp
	movq	%rdi, %rax
	movq	%rcx, %r8
	movq	%rdx, %r11
	leaq	83(%rsp), %r9
	movl	$77, %ecx
	movl	$77, %r10d
	xorl	%edx, %edx
	movq	%r9, %rdi
	rep stosb
	movq	%rsi, %rax
	movq	%r9, %rsi
	divq	%r10
	movb	%r11b, 83(%rsp,%rdx)
	movq	%rsp, %r11
	movl	%r8d, %edx
	movq	%r11, %rdi
	call	shifted_Os
	movq	%r9, %rdi
	movq	%r11, %rsi
	movq	%r10, %rcx
	rep movsb
	xorl	%edx, %edx
	xorl	%eax, %eax
.L10:
	imulq	$33, %rax, %rax
	movzbl	(%r9,%rdx), %ecx
	incq	%rdx
	addq	%rcx, %rax
	cmpq	$77, %rdx
	jne	.L10
	addq	$168, %rsp
	ret
	.size	odds_Os, .-odds_Os
	.globl	variable_Os
	.type	variable_Os, @function
variable_Os:
	pushq	%rbp
	movq	%rdx, %r9
	xorl	%edx, %edx
	movq	%rsi, %r10
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%rax
	movq	%rdi, %rax
	movl	$60, %edi
	divq	%rdi
	movq	%rsp, %rax
	movq	%rdx, %r8
	leal	1(%rdx), %esi
	leaq	23(,%rdx,8), %rdx
	andl	$1008, %edx
.L14:
	cmpq	%rax, %rsp
	je	.L15
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	jmp	.L14
.L15:
	subq	%rdx, %rsp
	andl	$4095, %edx
	je	.L16
	orq	$0, -8(%rsp,%rdx)
.L16:
	movq	%r10, %rax
	movl	$9, %r11d
	xorl	%edx, %edx
	movq	%rsp, %rdi
	divq	%r11
	leaq	23(,%rdx,8), %rax
	leaq	1(%rdx), %r10
	movq	%rsp, %rdx
	shrq	$4, %rax
	salq	$4, %rax
.L17:
	cmpq	%rdx, %rsp
	je	.L18
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	jmp	.L17
.L18:
	subq	%rax, %rsp
	andl	$4095, %eax
	je	.L19
	orq	$0, -8(%rsp,%rax)
.L19:
	movq	%rsp, %r11
	xorl	%edx, %edx
	xorl	%eax, %eax
.L20:
	movq	%rdx, %rbx
	addq	%r9, %rdx
	xorq	%rcx, %rbx
	movq	%rbx, (%rdi,%rax,8)
	incq	%rax
	cmpl	%eax, %esi
	jg	.L20
	xorl	%ecx, %ecx
.L21:
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%esi
	movl	%edx, %edx
	movq	(%rdi,%rdx,8), %rax
	addq	%rcx, %rax
	movq	%rax, (%r11,%rcx,8)
	incq	%rcx
	cmpq	%r10, %rcx
	jb	.L21
	xorl	%ecx, %ecx
	xorl	%eax, %eax
.L22:
	imulq	$7, %rax, %r9
	xorl	%edx, %edx
	movq	%rcx, %rax
	movl	%r8d, %ebx
	divq	%r10
	subl	%ecx, %ebx
	incq	%rcx
	movslq	%ebx, %rbx
	movq	(%r11,%rdx,8), %rax
	addq	(%rdi,%rbx,8), %rax
	addq	%r9, %rax
	cmpl	%ecx, %esi
	jg	.L22
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	variable_Os, .-variable_Os
	.globl	bitset_Os
	.type	bitset_Os, @function
bitset_Os:
	pushq	%rbx
	movq	%rdx, %rax
	xorl	%r10d, %r10d
	movq	%rcx, %rdx
	movl	$1, %r11d
	movq	%rdi, -32(%rsp)
	movq	%rsi, -24(%rsp)
	movq	%rcx, -8(%rsp)
	movq	%rax, -16(%rsp)
	xorl	%eax, %eax
.L36:
	movl	%eax, %ecx
	movq	%rdi, %rbx
	shrq	%cl, %rbx
	movq	%rbx, %rcx
	addl	%r10d, %ecx
	movl	%ecx, %r8d
	movl	%ecx, %ebx
	shrl	$6, %r8d
	andl	$63, %ebx
	andl	$3, %r8d
	movq	-32(%rsp,%r8,8), %r9
	btq	%rcx, %r9
	jnc	.L34
	leal	1(%rcx), %r8d
	movq	%r11, %rbx
	imull	$7, %ecx, %ecx
	andl	$3, %r8d
	salq	%cl, %rbx
	xorq	%rbx, -32(%rsp,%r8,8)
	jmp	.L35
.L34:
	btsq	%rbx, %r9
	movq	%r9, -32(%rsp,%r8,8)
.L35:
	leal	(%rax,%rsi), %ecx
	movq	%r11, %rbx
	movl	%eax, %r8d
	incl	%eax
	salq	%cl, %rbx
	andl	$3, %r8d
	addl	%edx, %r10d
	movq	%rbx, %rcx
	notq	%rcx
	andq	%rcx, -32(%rsp,%r8,8)
	cmpl	$40, %eax
	jne	.L36
	imulq	$5, -16(%rsp), %rdx
	imulq	$3, -24(%rsp), %rax
	xorq	%rdx, %rax
	imulq	$7, -8(%rsp), %rdx
	xorq	-32(%rsp), %rax
	popq	%rbx
	xorq	%rdx, %rax
	ret
	.size	bitset_Os, .-bitset_Os
	.globl	positions_Os
	.type	positions_Os, @function
positions_Os:
	bsfq	%rdi, %rdi
	movq	$-1, %rax
	cmove	%rax, %rdi
	incq	%rdi
	bsfl	%esi, %esi
	cmove	%eax, %esi
	imull	$100, %edi, %edi
	leal	1(%rsi,%rdi), %eax
	cltq
.L40:
	testq	%rdx, %rdx
	je	.L42
	imulq	$67, %rax, %rax
	bsfq	%rdx, %rsi
	movslq	%esi, %rsi
	addq	%rsi, %rax
	leaq	-1(%rdx), %rsi
	andq	%rsi, %rdx
	jmp	.L40
.L42:
	testl	%ecx, %ecx
	je	.L44
	imulq	$37, %rax, %rax
	bsfl	%ecx, %edx
	addq	%rdx, %rax
	leal	-1(%rcx), %edx
	andl	%edx, %ecx
	jmp	.L42
.L44:
	ret
	.size	positions_Os, .-positions_Os
	.globl	vowels_Os
	.type	vowels_Os, @function
vowels_Os:
	movq	%rdx, -16(%rsp)
	xorl	%eax, %eax
	movq	%rcx, -8(%rsp)
	movq	%rdi, -32(%rsp)
	movabsq	$4575140898685201, %rdi
	movq	%rsi, -24(%rsp)
	xorl	%esi, %esi
.L47:
	movl	%esi, %edx
	movl	%esi, %ecx
	sarl	$3, %edx
	andl	$7, %ecx
	movslq	%edx, %rdx
	sall	$3, %ecx
	movq	-32(%rsp,%rdx,8), %rdx
	shrq	%cl, %rdx
	andl	$127, %edx
	subq	$65, %rdx
	cmpq	$52, %rdx
	ja	.L46
	btq	%rdx, %rdi
	jnc	.L46
	addl	%esi, %eax
.L46:
	incl	%esi
	cmpl	$32, %esi
	jne	.L47
	cltq
	ret
	.size	vowels_Os, .-vowels_Os
	.local	store
	.comm	store,480,32
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

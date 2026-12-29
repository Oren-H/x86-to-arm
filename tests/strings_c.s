	.file	"strings_c.c"
	.text
	.p2align 4
	.type	shifted, @function
shifted:
	movq	(%rsi), %rax
	xorl	%ecx, %ecx
	movq	%rax, -77(%rsp)
	movq	8(%rsi), %rax
	movq	%rax, -69(%rsp)
	movq	16(%rsi), %rax
	movq	%rax, -61(%rsp)
	movq	24(%rsi), %rax
	movq	%rax, -53(%rsp)
	movq	32(%rsi), %rax
	movq	%rax, -45(%rsp)
	movq	40(%rsi), %rax
	movq	%rax, -37(%rsp)
	movq	48(%rsi), %rax
	movq	%rax, -29(%rsp)
	movq	56(%rsi), %rax
	movq	%rax, -21(%rsp)
	movq	64(%rsi), %rax
	movq	%rax, -13(%rsp)
	movq	69(%rsi), %rax
	movq	%rsp, %rsi
	movq	%rax, -8(%rsp)
	leaq	-77(%rsp), %rax
	.p2align 4,,10
	.p2align 3
.L2:
	addb	%cl, (%rax)
	addq	$1, %rax
	addl	%edx, %ecx
	cmpq	%rsi, %rax
	jne	.L2
	movq	-77(%rsp), %rax
	movq	%rax, (%rdi)
	movq	-69(%rsp), %rax
	movq	%rax, 8(%rdi)
	movq	-61(%rsp), %rax
	movq	%rax, 16(%rdi)
	movq	-53(%rsp), %rax
	movq	%rax, 24(%rdi)
	movq	-45(%rsp), %rax
	movq	%rax, 32(%rdi)
	movq	-37(%rsp), %rax
	movq	%rax, 40(%rdi)
	movq	-29(%rsp), %rax
	movq	%rax, 48(%rdi)
	movq	-21(%rsp), %rax
	movq	%rax, 56(%rdi)
	movq	-13(%rsp), %rax
	movq	%rax, 64(%rdi)
	movq	-8(%rsp), %rax
	movq	%rax, 69(%rdi)
	movq	%rdi, %rax
	ret
	.size	shifted, .-shifted
	.p2align 4
	.globl	structs
	.type	structs, @function
structs:
	pushq	%rbx
	movq	%rdi, %r9
	movq	%rcx, %r10
	xorl	%eax, %eax
	movl	$16, %ecx
	movq	%rdx, %r11
	movq	%rsi, %r8
	movabsq	$-6148914691236517205, %rbx
	subq	$200, %rsp
	leaq	-88(%rsp), %rdi
	movq	%rdx, -104(%rsp)
	rep stosq
	movq	%r9, -120(%rsp)
	leaq	40(%rsp), %rdi
	movabsq	$-3689348814741910323, %rax
	mulq	%rdx
	movq	%rsi, -112(%rsp)
	movl	$20, %ecx
	leaq	-120(%rsp), %rsi
	movq	%r10, -96(%rsp)
	rep movsq
	movl	$20, %ecx
	shrq	$4, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%r11, %rdx
	leaq	store(%rip), %r11
	salq	$2, %rax
	subq	%rax, %rdx
	movq	%r9, %rax
	addq	%r8, 40(%rsp,%rdx,8)
	mulq	%rbx
	movq	%rdx, %rax
	andq	$-2, %rdx
	shrq	%rax
	addq	%rax, %rdx
	subq	%rdx, %r9
	leaq	(%r9,%r9,4), %rax
	leaq	40(%rsp), %r9
	salq	$5, %rax
	movq	%r9, %rsi
	addq	%r11, %rax
	movq	%rax, %rdi
	movq	%r8, %rax
	rep movsq
	mulq	%rbx
	movl	$20, %ecx
	movq	%rdx, %rax
	andq	$-2, %rdx
	shrq	%rax
	addq	%rax, %rdx
	subq	%rdx, %r8
	xorl	%edx, %edx
	leaq	(%r8,%r8,4), %rsi
	leaq	-120(%rsp), %r8
	salq	$5, %rsi
	movq	%r8, %rdi
	addq	%r11, %rsi
	rep movsq
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%rsi, %rcx
	salq	$5, %rcx
	subq	%rsi, %rcx
	movq	(%r9,%rdx), %rsi
	addq	(%r8,%rdx), %rsi
	addq	$8, %rdx
	addq	%rcx, %rsi
	cmpq	$160, %rdx
	jne	.L6
	movabsq	$-6148914691236517205, %rax
	movl	$20, %ecx
	mulq	%r10
	movq	%rdx, %rax
	andq	$-2, %rdx
	shrq	%rax
	addq	%rax, %rdx
	subq	%rdx, %r10
	leaq	(%r10,%r10,4), %rax
	salq	$5, %rax
	addq	%rax, %r11
	xorl	%eax, %eax
	movq	%r11, %rdi
	rep stosq
	addq	$200, %rsp
	movq	%rsi, %rax
	popq	%rbx
	ret
	.size	structs, .-structs
	.p2align 4
	.globl	odds
	.type	odds, @function
odds:
	movq	%rdx, %r9
	movzbl	%dil, %eax
	subq	$168, %rsp
	movabsq	$72340172838076673, %rdx
	imulq	%rdx, %rax
	leaq	83(%rsp), %r8
	movq	%rsp, %rdi
	movq	%rax, 147(%rsp)
	movq	%rax, 83(%rsp)
	movq	%rax, 91(%rsp)
	movq	%rax, 99(%rsp)
	movq	%rax, 107(%rsp)
	movq	%rax, 115(%rsp)
	movq	%rax, 123(%rsp)
	movq	%rax, 131(%rsp)
	movq	%rax, 139(%rsp)
	movq	%rax, 152(%rsp)
	movabsq	$7666179355307865607, %rax
	mulq	%rsi
	shrq	$5, %rdx
	leaq	(%rdx,%rdx,8), %rax
	leaq	(%rdx,%rax,2), %rax
	leaq	(%rdx,%rax,4), %rax
	movl	%ecx, %edx
	subq	%rax, %rsi
	movb	%r9b, 83(%rsp,%rsi)
	movq	%r8, %rsi
	call	shifted
	movq	(%rsp), %rax
	movq	%r8, %rdx
	leaq	160(%rsp), %rsi
	movq	%rax, 83(%rsp)
	movq	8(%rsp), %rax
	movq	%rax, 91(%rsp)
	movq	16(%rsp), %rax
	movq	%rax, 99(%rsp)
	movq	24(%rsp), %rax
	movq	%rax, 107(%rsp)
	movq	32(%rsp), %rax
	movq	%rax, 115(%rsp)
	movq	40(%rsp), %rax
	movq	%rax, 123(%rsp)
	movq	48(%rsp), %rax
	movq	%rax, 131(%rsp)
	movq	56(%rsp), %rax
	movq	%rax, 139(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 147(%rsp)
	movq	69(%rsp), %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rax, %rcx
	addq	$1, %rdx
	salq	$5, %rcx
	addq	%rcx, %rax
	movzbl	-1(%rdx), %ecx
	addq	%rcx, %rax
	cmpq	%rsi, %rdx
	jne	.L10
	addq	$168, %rsp
	ret
	.size	odds, .-odds
	.p2align 4
	.globl	variable
	.type	variable, @function
variable:
	movabsq	$-8608480567731124087, %rax
	pushq	%rbp
	movq	%rsi, %r9
	movq	%rsp, %rbp
	pushq	%r12
	movq	%rcx, %r12
	pushq	%rbx
	movq	%rdx, %rbx
	mulq	%rdi
	shrq	$5, %rdx
	movq	%rdx, %r8
	salq	$4, %rdx
	subq	%r8, %rdx
	salq	$2, %rdx
	subq	%rdx, %rdi
	leal	1(%rdi), %eax
	movq	%rdi, %r8
	leaq	15(,%rax,8), %rdx
	movq	%rax, %rsi
	movq	%rsp, %rax
	shrq	$4, %rdx
	salq	$4, %rdx
	movq	%rdx, %rcx
	andq	$-4096, %rcx
	subq	%rcx, %rax
	cmpq	%rax, %rsp
	je	.L15
.L33:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rax, %rsp
	jne	.L33
.L15:
	andl	$4095, %edx
	subq	%rdx, %rsp
	testq	%rdx, %rdx
	jne	.L34
.L16:
	movabsq	$-2049638230412172401, %rax
	movq	%rsp, %rcx
	movq	%rsp, %rdi
	mulq	%r9
	movq	%rdx, %r11
	andq	$-8, %rdx
	shrq	$3, %r11
	addq	%r11, %rdx
	subq	%rdx, %r9
	movq	%r9, %r11
	leaq	1(%r9), %r9
	leaq	23(,%r11,8), %rax
	movq	%rax, %rdx
	andq	$-4096, %rax
	subq	%rax, %rcx
	andq	$-16, %rdx
	cmpq	%rcx, %rsp
	je	.L18
.L35:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rcx, %rsp
	jne	.L35
.L18:
	andl	$4095, %edx
	subq	%rdx, %rsp
	testq	%rdx, %rdx
	jne	.L36
.L19:
	movq	%rsp, %r10
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L20:
	movq	%r12, %rdx
	xorq	%rcx, %rdx
	addq	%rbx, %rcx
	movq	%rdx, (%rdi,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %esi
	jg	.L20
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L21:
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%esi
	movq	(%rdi,%rdx,8), %rax
	addq	%rcx, %rax
	movq	%rax, (%r10,%rcx,8)
	movq	%rcx, %rax
	addq	$1, %rcx
	cmpq	%rax, %r11
	jne	.L21
	leaq	(%rdi,%r8,8), %r8
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L22:
	leaq	0(,%rax,8), %rdi
	xorl	%edx, %edx
	subq	$8, %r8
	subq	%rax, %rdi
	movq	%rcx, %rax
	addq	$1, %rcx
	divq	%r9
	movq	8(%r8), %rax
	addq	(%r10,%rdx,8), %rax
	addq	%rdi, %rax
	cmpl	%ecx, %esi
	jg	.L22
	leaq	-16(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L34:
	orq	$0, -8(%rsp,%rdx)
	jmp	.L16
.L36:
	orq	$0, -8(%rsp,%rdx)
	jmp	.L19
	.size	variable, .-variable
	.p2align 4
	.globl	bitset
	.type	bitset, @function
bitset:
	pushq	%rbx
	movq	%rdi, %r11
	movq	%rcx, %rbx
	xorl	%r9d, %r9d
	movl	$1, %r10d
	movq	%rdx, -16(%rsp)
	xorl	%edx, %edx
	movq	%rdi, -32(%rsp)
	movq	%rsi, -24(%rsp)
	movq	%rcx, -8(%rsp)
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L44:
	leal	1(%rax), %edi
	leal	0(,%rax,8), %ecx
	subl	%eax, %ecx
	andl	$3, %edi
	movq	%r10, %rax
	salq	%cl, %rax
	xorq	%rax, -32(%rsp,%rdi,8)
.L39:
	movl	%edx, %edi
	leal	(%rdx,%rsi), %ecx
	movq	%r10, %rax
	addl	$1, %edx
	andl	$3, %edi
	salq	%cl, %rax
	addl	%ebx, %r9d
	notq	%rax
	andq	%rax, -32(%rsp,%rdi,8)
	cmpl	$40, %edx
	je	.L43
.L40:
	movl	%edx, %ecx
	movq	%r11, %rax
	shrq	%cl, %rax
	addl	%r9d, %eax
	movl	%eax, %edi
	movl	%eax, %ecx
	shrl	$6, %edi
	andl	$63, %ecx
	andl	$3, %edi
	movq	-32(%rsp,%rdi,8), %r8
	btq	%rax, %r8
	jc	.L44
	btsq	%rcx, %r8
	movq	%r8, -32(%rsp,%rdi,8)
	jmp	.L39
	.p2align 4,,10
	.p2align 3
.L43:
	movq	-24(%rsp), %rax
	movq	-16(%rsp), %rdx
	movq	-8(%rsp), %rcx
	leaq	(%rdx,%rdx,4), %rdx
	leaq	(%rax,%rax,2), %rax
	xorq	%rdx, %rax
	leaq	0(,%rcx,8), %rdx
	xorq	-32(%rsp), %rax
	popq	%rbx
	subq	%rcx, %rdx
	xorq	%rdx, %rax
	ret
	.size	bitset, .-bitset
	.p2align 4
	.globl	positions
	.type	positions, @function
positions:
	bsfq	%rdi, %rdi
	movq	$-1, %rax
	movq	%rcx, %r8
	cmove	%rax, %rdi
	addq	$1, %rdi
	bsfl	%esi, %esi
	cmove	%eax, %esi
	imull	$100, %edi, %edi
	leal	1(%rsi,%rdi), %eax
	cltq
	testq	%rdx, %rdx
	je	.L46
	.p2align 4,,10
	.p2align 3
.L47:
	movq	%rax, %rcx
	salq	$5, %rcx
	addq	%rax, %rcx
	leaq	(%rax,%rcx,2), %rcx
	xorl	%eax, %eax
	rep bsfq	%rdx, %rax
	cltq
	addq	%rcx, %rax
	leaq	-1(%rdx), %rcx
	andq	%rcx, %rdx
	jne	.L47
.L46:
	movl	%r8d, %edx
	testl	%r8d, %r8d
	je	.L45
	.p2align 4,,10
	.p2align 3
.L49:
	leaq	(%rax,%rax,8), %rcx
	leaq	(%rax,%rcx,4), %rcx
	xorl	%eax, %eax
	rep bsfl	%edx, %eax
	addq	%rcx, %rax
	leal	-1(%rdx), %ecx
	andl	%ecx, %edx
	jne	.L49
.L45:
	ret
	.size	positions, .-positions
	.p2align 4
	.globl	vowels
	.type	vowels, @function
vowels:
	movq	%rsi, -24(%rsp)
	xorl	%eax, %eax
	xorl	%esi, %esi
	movabsq	$4575140898685201, %r8
	movq	%rdi, -32(%rsp)
	movq	%rdx, -16(%rsp)
	movq	%rcx, -8(%rsp)
	jmp	.L58
	.p2align 4,,10
	.p2align 3
.L61:
	movl	%esi, %edx
	sarl	$3, %edx
	movslq	%edx, %rdx
	movq	-32(%rsp,%rdx,8), %rdi
.L58:
	movl	%esi, %ecx
	andl	$7, %ecx
	sall	$3, %ecx
	shrq	%cl, %rdi
	andl	$127, %edi
	leaq	-65(%rdi), %rdx
	cmpq	$52, %rdx
	ja	.L56
	leal	(%rax,%rsi), %ecx
	btq	%rdx, %r8
	cmovc	%ecx, %eax
.L56:
	addl	$1, %esi
	cmpl	$32, %esi
	jne	.L61
	cltq
	ret
	.size	vowels, .-vowels
	.local	store
	.comm	store,480,32
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

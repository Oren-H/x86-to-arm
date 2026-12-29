	.file	"strings_c.c"
	.text
	.local	store
	.comm	store,480,32
	.globl	structs_O0
	.type	structs_O0, @function
structs_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$408, %rsp
	movq	%rdi, -504(%rbp)
	movq	%rsi, -512(%rbp)
	movq	%rdx, -520(%rbp)
	movq	%rcx, -528(%rbp)
	leaq	-176(%rbp), %rdx
	movl	$0, %eax
	movl	$20, %ecx
	movq	%rdx, %rdi
	rep stosq
	movq	-504(%rbp), %rax
	movq	%rax, -176(%rbp)
	movq	-512(%rbp), %rax
	movq	%rax, -168(%rbp)
	movq	-520(%rbp), %rax
	movq	%rax, -160(%rbp)
	movq	-528(%rbp), %rax
	movq	%rax, -152(%rbp)
	leaq	-336(%rbp), %rax
	leaq	-176(%rbp), %rdx
	movl	$20, %ecx
	movq	%rax, %rdi
	movq	%rdx, %rsi
	rep movsq
	movq	-520(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$4, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movq	-336(%rbp,%rdx,8), %rcx
	movq	-512(%rbp), %rax
	addq	%rcx, %rax
	movq	%rax, -336(%rbp,%rdx,8)
	movq	-504(%rbp), %rcx
	movabsq	$-6148914691236517205, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	%rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	salq	$5, %rax
	movq	%rax, %rdx
	leaq	store(%rip), %rax
	addq	%rax, %rdx
	leaq	-336(%rbp), %rax
	movl	$20, %ecx
	movq	%rdx, %rdi
	movq	%rax, %rsi
	rep movsq
	movq	-512(%rbp), %rcx
	movabsq	$-6148914691236517205, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	%rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	salq	$5, %rax
	movq	%rax, %rcx
	leaq	store(%rip), %rdx
	leaq	-176(%rbp), %rax
	addq	%rcx, %rdx
	movl	$20, %ecx
	movq	%rax, %rdi
	movq	%rdx, %rsi
	rep movsq
	movq	$0, -8(%rbp)
	movl	$0, -12(%rbp)
	jmp	.L2
.L3:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movl	-12(%rbp), %eax
	cltq
	movq	-176(%rbp,%rax,8), %rax
	leaq	(%rcx,%rax), %rdx
	movl	-12(%rbp), %eax
	cltq
	movq	-336(%rbp,%rax,8), %rax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	addl	$1, -12(%rbp)
.L2:
	cmpl	$19, -12(%rbp)
	jle	.L3
	movq	-528(%rbp), %rcx
	movabsq	$-6148914691236517205, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	%rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	salq	$5, %rax
	movq	%rax, %rdx
	leaq	store(%rip), %rax
	addq	%rax, %rdx
	movl	$0, %eax
	movl	$20, %ecx
	movq	%rdx, %rdi
	rep stosq
	movq	-8(%rbp), %rax
	leave
	ret
	.size	structs_O0, .-structs_O0
	.type	shifted_O0, @function
shifted_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -104(%rbp)
	movq	%rsi, -112(%rbp)
	movl	%edx, -116(%rbp)
	movq	-112(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, -81(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -73(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -65(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -57(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -49(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -41(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -33(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -25(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -17(%rbp)
	movq	69(%rax), %rax
	movq	%rax, -12(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L6
.L7:
	movl	-4(%rbp), %eax
	cltq
	movzbl	-81(%rbp,%rax), %eax
	movl	%eax, %esi
	movl	-116(%rbp), %eax
	movl	%eax, %ecx
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	movl	%ecx, %eax
	imull	%edx, %eax
	addl	%esi, %eax
	movl	%eax, %edx
	movl	-4(%rbp), %eax
	cltq
	movb	%dl, -81(%rbp,%rax)
	addl	$1, -4(%rbp)
.L6:
	cmpl	$76, -4(%rbp)
	jle	.L7
	movq	-104(%rbp), %rax
	movq	-81(%rbp), %rdx
	movq	%rdx, (%rax)
	movq	-73(%rbp), %rdx
	movq	%rdx, 8(%rax)
	movq	-65(%rbp), %rdx
	movq	%rdx, 16(%rax)
	movq	-57(%rbp), %rdx
	movq	%rdx, 24(%rax)
	movq	-49(%rbp), %rdx
	movq	%rdx, 32(%rax)
	movq	-41(%rbp), %rdx
	movq	%rdx, 40(%rax)
	movq	-33(%rbp), %rdx
	movq	%rdx, 48(%rax)
	movq	-25(%rbp), %rdx
	movq	%rdx, 56(%rax)
	movq	-17(%rbp), %rdx
	movq	%rdx, 64(%rax)
	movq	-12(%rbp), %rdx
	movq	%rdx, 69(%rax)
	movq	-104(%rbp), %rax
	popq	%rbp
	ret
	.size	shifted_O0, .-shifted_O0
	.globl	odds_O0
	.type	odds_O0, @function
odds_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
	movq	%rdi, -104(%rbp)
	movq	%rsi, -112(%rbp)
	movq	%rdx, -120(%rbp)
	movq	%rcx, -128(%rbp)
	movq	-104(%rbp), %rax
	movl	%eax, %edx
	leaq	-89(%rbp), %rax
	movzbl	%dl, %edx
	movabsq	$72340172838076673, %rcx
	imulq	%rcx, %rdx
	movq	%rdx, (%rax)
	movq	%rdx, 8(%rax)
	movq	%rdx, 16(%rax)
	movq	%rdx, 24(%rax)
	movq	%rdx, 32(%rax)
	movq	%rdx, 40(%rax)
	movq	%rdx, 48(%rax)
	movq	%rdx, 56(%rax)
	movq	%rdx, 64(%rax)
	movq	%rdx, 69(%rax)
	movq	-112(%rbp), %rcx
	movabsq	$7666179355307865607, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$5, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movq	-120(%rbp), %rax
	movb	%al, -89(%rbp,%rdx)
	movq	-128(%rbp), %rax
	movl	%eax, %edx
	leaq	-208(%rbp), %rax
	leaq	-89(%rbp), %rcx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	shifted_O0
	movq	-208(%rbp), %rax
	movq	%rax, -89(%rbp)
	movq	-200(%rbp), %rax
	movq	%rax, -81(%rbp)
	movq	-192(%rbp), %rax
	movq	%rax, -73(%rbp)
	movq	-184(%rbp), %rax
	movq	%rax, -65(%rbp)
	movq	-176(%rbp), %rax
	movq	%rax, -57(%rbp)
	movq	-168(%rbp), %rax
	movq	%rax, -49(%rbp)
	movq	-160(%rbp), %rax
	movq	%rax, -41(%rbp)
	movq	-152(%rbp), %rax
	movq	%rax, -33(%rbp)
	movq	-144(%rbp), %rax
	movq	%rax, -25(%rbp)
	movq	-139(%rbp), %rax
	movq	%rax, -20(%rbp)
	movq	$0, -8(%rbp)
	movl	$0, -12(%rbp)
	jmp	.L10
.L11:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	addq	%rax, %rdx
	movl	-12(%rbp), %eax
	cltq
	movzbl	-89(%rbp,%rax), %eax
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	addl	$1, -12(%rbp)
.L10:
	cmpl	$76, -12(%rbp)
	jle	.L11
	movq	-8(%rbp), %rax
	leave
	ret
	.size	odds_O0, .-odds_O0
	.globl	variable_O0
	.type	variable_O0, @function
variable_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, -72(%rbp)
	movq	%rsi, -80(%rbp)
	movq	%rdx, -88(%rbp)
	movq	%rcx, -96(%rbp)
	movq	%rsp, %rax
	movq	%rax, %r8
	movq	-72(%rbp), %rcx
	movabsq	$-8608480567731124087, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$5, %rdx
	movq	%rdx, %rax
	salq	$4, %rax
	subq	%rdx, %rax
	salq	$2, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	addl	$1, %eax
	movl	%eax, -24(%rbp)
	movl	-24(%rbp), %eax
	movslq	%eax, %rdx
	subq	$1, %rdx
	movq	%rdx, -32(%rbp)
	cltq
	leaq	0(,%rax,8), %rdx
	movl	$16, %eax
	subq	$1, %rax
	addq	%rdx, %rax
	movl	$16, %edi
	movl	$0, %edx
	divq	%rdi
	imulq	$16, %rax, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	movq	%rsp, %rdx
	subq	%rcx, %rdx
.L14:
	cmpq	%rdx, %rsp
	je	.L15
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	jmp	.L14
.L15:
	movq	%rax, %rdx
	andl	$4095, %edx
	subq	%rdx, %rsp
	movq	%rax, %rdx
	andl	$4095, %edx
	testq	%rdx, %rdx
	je	.L16
	andl	$4095, %eax
	subq	$8, %rax
	addq	%rsp, %rax
	orq	$0, (%rax)
.L16:
	movq	%rsp, %rax
	addq	$7, %rax
	shrq	$3, %rax
	salq	$3, %rax
	movq	%rax, -40(%rbp)
	movq	-80(%rbp), %rcx
	movabsq	$-2049638230412172401, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	leaq	1(%rdx), %rax
	movq	%rax, %rdx
	subq	$1, %rdx
	movq	%rdx, -48(%rbp)
	leaq	0(,%rax,8), %rdx
	movl	$16, %eax
	subq	$1, %rax
	addq	%rdx, %rax
	movl	$16, %esi
	movl	$0, %edx
	divq	%rsi
	imulq	$16, %rax, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	movq	%rsp, %rdx
	subq	%rcx, %rdx
.L17:
	cmpq	%rdx, %rsp
	je	.L18
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	jmp	.L17
.L18:
	movq	%rax, %rdx
	andl	$4095, %edx
	subq	%rdx, %rsp
	movq	%rax, %rdx
	andl	$4095, %edx
	testq	%rdx, %rdx
	je	.L19
	andl	$4095, %eax
	subq	$8, %rax
	addq	%rsp, %rax
	orq	$0, (%rax)
.L19:
	movq	%rsp, %rax
	addq	$7, %rax
	shrq	$3, %rax
	salq	$3, %rax
	movq	%rax, -56(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L20
.L21:
	movl	-4(%rbp), %eax
	cltq
	imulq	-88(%rbp), %rax
	xorq	-96(%rbp), %rax
	movq	%rax, %rcx
	movq	-40(%rbp), %rax
	movl	-4(%rbp), %edx
	movslq	%edx, %rdx
	movq	%rcx, (%rax,%rdx,8)
	addl	$1, -4(%rbp)
.L20:
	movl	-4(%rbp), %eax
	cmpl	-24(%rbp), %eax
	jl	.L21
	movl	$0, -8(%rbp)
	jmp	.L22
.L23:
	movl	-24(%rbp), %ecx
	movl	-8(%rbp), %eax
	movl	$0, %edx
	divl	%ecx
	movq	-40(%rbp), %rax
	movl	%edx, %edx
	movq	(%rax,%rdx,8), %rdx
	movl	-8(%rbp), %eax
	leaq	(%rdx,%rax), %rcx
	movq	-56(%rbp), %rax
	movl	-8(%rbp), %edx
	movq	%rcx, (%rax,%rdx,8)
	addl	$1, -8(%rbp)
.L22:
	movl	-8(%rbp), %esi
	movq	-80(%rbp), %rcx
	movabsq	$-2049638230412172401, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	leaq	1(%rdx), %rax
	cmpq	%rax, %rsi
	jb	.L23
	movq	$0, -16(%rbp)
	movl	$0, -20(%rbp)
	jmp	.L24
.L25:
	movq	-16(%rbp), %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movl	-24(%rbp), %eax
	subl	$1, %eax
	subl	-20(%rbp), %eax
	movl	%eax, %edx
	movq	-40(%rbp), %rax
	movslq	%edx, %rdx
	movq	(%rax,%rdx,8), %rax
	leaq	(%rcx,%rax), %rdi
	movl	-20(%rbp), %eax
	movslq	%eax, %rsi
	movq	-80(%rbp), %rcx
	movabsq	$-2049638230412172401, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	leaq	1(%rdx), %rcx
	movq	%rsi, %rax
	movl	$0, %edx
	divq	%rcx
	movq	-56(%rbp), %rax
	movq	(%rax,%rdx,8), %rax
	addq	%rdi, %rax
	movq	%rax, -16(%rbp)
	addl	$1, -20(%rbp)
.L24:
	movl	-20(%rbp), %eax
	cmpl	-24(%rbp), %eax
	jl	.L25
	movq	-16(%rbp), %rax
	movq	%r8, %rsp
	leave
	ret
	.size	variable_O0, .-variable_O0
	.globl	bitset_O0
	.type	bitset_O0, @function
bitset_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -56(%rbp)
	movq	%rsi, -64(%rbp)
	movq	%rdx, -72(%rbp)
	movq	%rcx, -80(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, -40(%rbp)
	movq	-64(%rbp), %rax
	movq	%rax, -32(%rbp)
	movq	-72(%rbp), %rax
	movq	%rax, -24(%rbp)
	movq	-80(%rbp), %rax
	movq	%rax, -16(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L28
.L31:
	movl	-4(%rbp), %edx
	movslq	%edx, %rax
	imulq	$1374389535, %rax, %rax
	shrq	$32, %rax
	sarl	$4, %eax
	movl	%edx, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$50, %eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	movq	-56(%rbp), %rdx
	movl	%eax, %ecx
	shrq	%cl, %rdx
	movq	%rdx, %rax
	movl	%eax, %ecx
	movl	-4(%rbp), %eax
	cltq
	movl	%eax, %edx
	movq	-80(%rbp), %rax
	imull	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, -8(%rbp)
	movl	-8(%rbp), %eax
	shrl	$6, %eax
	andl	$3, %eax
	movl	%eax, %eax
	movq	-40(%rbp,%rax,8), %rdx
	movl	-8(%rbp), %eax
	andl	$63, %eax
	movl	%eax, %ecx
	shrq	%cl, %rdx
	movq	%rdx, %rax
	andl	$1, %eax
	testq	%rax, %rax
	je	.L29
	movl	-8(%rbp), %eax
	addl	$1, %eax
	andl	$3, %eax
	movl	%eax, %eax
	movq	-40(%rbp,%rax,8), %rsi
	movl	-8(%rbp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	subl	%edx, %eax
	andl	$63, %eax
	movl	$1, %edx
	movl	%eax, %ecx
	salq	%cl, %rdx
	movl	-8(%rbp), %eax
	addl	$1, %eax
	andl	$3, %eax
	movl	%eax, %ecx
	movq	%rsi, %rax
	xorq	%rdx, %rax
	movl	%ecx, %edx
	movq	%rax, -40(%rbp,%rdx,8)
	jmp	.L30
.L29:
	movl	-8(%rbp), %eax
	shrl	$6, %eax
	movl	%eax, %edx
	andl	$3, %edx
	movl	%edx, %edx
	movq	-40(%rbp,%rdx,8), %rdx
	movl	-8(%rbp), %ecx
	andl	$63, %ecx
	movl	$1, %esi
	salq	%cl, %rsi
	movq	%rsi, %rcx
	andl	$3, %eax
	movl	%eax, %esi
	movq	%rdx, %rax
	orq	%rcx, %rax
	movl	%esi, %edx
	movq	%rax, -40(%rbp,%rdx,8)
.L30:
	movl	-4(%rbp), %edx
	movl	%edx, %eax
	sarl	$31, %eax
	shrl	$30, %eax
	addl	%eax, %edx
	andl	$3, %edx
	subl	%eax, %edx
	movl	%edx, %esi
	movslq	%esi, %rax
	movq	-40(%rbp,%rax,8), %rdx
	movq	-64(%rbp), %rax
	movl	%eax, %ecx
	movl	-4(%rbp), %eax
	addl	%ecx, %eax
	andl	$63, %eax
	movl	$1, %edi
	movl	%eax, %ecx
	salq	%cl, %rdi
	movq	%rdi, %rax
	notq	%rax
	andq	%rax, %rdx
	movslq	%esi, %rax
	movq	%rdx, -40(%rbp,%rax,8)
	addl	$1, -4(%rbp)
.L28:
	cmpl	$39, -4(%rbp)
	jle	.L31
	movq	-40(%rbp), %rcx
	movq	-32(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-24(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-16(%rbp), %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	xorq	%rcx, %rax
	popq	%rbp
	ret
	.size	bitset_O0, .-bitset_O0
	.globl	positions_O0
	.type	positions_O0, @function
positions_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	%rdx, -56(%rbp)
	movq	%rcx, -64(%rbp)
	movq	-40(%rbp), %rax
	movq	$-1, %rdx
	bsfq	%rax, %rax
	cmove	%rdx, %rax
	addq	$1, %rax
	imull	$100, %eax, %edx
	movq	-48(%rbp), %rax
	movl	$-1, %ecx
	bsfl	%eax, %eax
	cmove	%ecx, %eax
	addl	$1, %eax
	addl	%edx, %eax
	cltq
	movq	%rax, -8(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, -16(%rbp)
	jmp	.L34
.L35:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rax, %rdx
	xorl	%eax, %eax
	rep bsfq	-16(%rbp), %rax
	cltq
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movq	-16(%rbp), %rax
	subq	$1, %rax
	andq	%rax, -16(%rbp)
.L34:
	cmpq	$0, -16(%rbp)
	jne	.L35
	movq	-64(%rbp), %rax
	movl	%eax, -20(%rbp)
	jmp	.L36
.L37:
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rax, %rdx
	xorl	%eax, %eax
	rep bsfl	-20(%rbp), %eax
	cltq
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movl	-20(%rbp), %eax
	subl	$1, %eax
	andl	%eax, -20(%rbp)
.L36:
	cmpl	$0, -20(%rbp)
	jne	.L37
	movq	-8(%rbp), %rax
	popq	%rbp
	ret
	.size	positions_O0, .-positions_O0
	.globl	vowels_O0
	.type	vowels_O0, @function
vowels_O0:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -56(%rbp)
	movq	%rsi, -64(%rbp)
	movq	%rdx, -72(%rbp)
	movq	%rcx, -80(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, -40(%rbp)
	movq	-64(%rbp), %rax
	movq	%rax, -32(%rbp)
	movq	-72(%rbp), %rax
	movq	%rax, -24(%rbp)
	movq	-80(%rbp), %rax
	movq	%rax, -16(%rbp)
	movl	$0, -4(%rbp)
	movl	$0, -8(%rbp)
	jmp	.L40
.L42:
	movl	-8(%rbp), %eax
	leal	7(%rax), %edx
	testl	%eax, %eax
	cmovs	%edx, %eax
	sarl	$3, %eax
	cltq
	movq	-40(%rbp,%rax,8), %rsi
	movl	-8(%rbp), %edx
	movl	%edx, %eax
	sarl	$31, %eax
	shrl	$29, %eax
	addl	%eax, %edx
	andl	$7, %edx
	subl	%eax, %edx
	movl	%edx, %eax
	sall	$3, %eax
	movl	%eax, %ecx
	shrq	%cl, %rsi
	movq	%rsi, %rax
	andl	$127, %eax
	subq	$65, %rax
	cmpq	$52, %rax
	seta	%dl
	testb	%dl, %dl
	jne	.L41
	movl	%eax, %edx
	movabsq	$4575140898685201, %rax
	movl	%edx, %ecx
	shrq	%cl, %rax
	andl	$1, %eax
	testq	%rax, %rax
	setne	%al
	testb	%al, %al
	je	.L41
	movl	-8(%rbp), %eax
	addl	%eax, -4(%rbp)
.L41:
	addl	$1, -8(%rbp)
.L40:
	cmpl	$31, -8(%rbp)
	jle	.L42
	movl	-4(%rbp), %eax
	cltq
	popq	%rbp
	ret
	.size	vowels_O0, .-vowels_O0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

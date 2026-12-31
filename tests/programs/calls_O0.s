	.file	"calls.c"
	.text
#APP
	.globl kept
kept:
pushq %rbx
pushq %rbp
pushq %r12
pushq %r13
pushq %r14
pushq %r15
subq $8, %rsp
movq %rsp, %rbx
movl $3, %ebp
movl $50, %r12d
movl $700, %r13d
movl $11000, %r14d
movl $130000, %r15d
movl $5, %esi
movl $6, %edx
xorl %eax, %eax
movq %rdi, 0(%rsp)
call printf@PLT
movq 0(%rsp), %rdi
subq $40, %rsp
movq $7, 0(%rsp)
movq $8, 8(%rsp)
movl $0, 16(%rsp)
movl $176, 20(%rsp)
movq $0, 24(%rsp)
movq %rsp, 32(%rsp)
leaq 16(%rsp), %rsi
subq $8, %rsp
call vprintf@PLT
addq $48, %rsp
movq 0(%rsp), %rdi
call strlen@PLT
subq %rsp, %rbx
addq %rbx, %rax
leaq (%rax,%rbp,8), %rax
addq %r12, %rax
addq %r13, %rax
addq %r14, %rax
addq %r15, %rax
addq $8, %rsp
popq %r15
popq %r14
popq %r13
popq %r12
popq %rbp
popq %rbx
ret

#NO_APP
	.type	at_end, @function
at_end:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	puts@PLT
	leave
	ret
	.size	at_end, .-at_end
	.type	at_end_if, @function
at_end_if:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movl	%esi, -12(%rbp)
	cmpl	$3, -12(%rbp)
	jle	.L4
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	strlen@PLT
	jmp	.L5
.L4:
	movl	-12(%rbp), %eax
	cltq
.L5:
	leave
	ret
	.size	at_end_if, .-at_end_if
	.section	.data.rel.ro,"aw"
	.align 16
	.type	lengths, @object
	.size	lengths, 16
lengths:
	.quad	strlen
	.quad	atol
	.section	.rodata
.LC0:
	.string	"alpha"
.LC1:
	.string	"digit"
.LC2:
	.string	"upper"
.LC3:
	.string	"space"
.LC4:
	.string	"punct"
	.section	.data.rel,"aw"
	.align 32
	.type	kinds, @object
	.size	kinds, 80
kinds:
	.quad	.LC0
	.quad	isalpha
	.quad	.LC1
	.quad	isdigit
	.quad	.LC2
	.quad	isupper
	.quad	.LC3
	.quad	isspace
	.quad	.LC4
	.quad	ispunct
	.section	.rodata
.LC5:
	.string	"77"
.LC6:
	.string	"12"
	.text
	.type	keep, @function
keep:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, -56(%rbp)
	movq	%rsi, -64(%rbp)
	movq	%rdx, -72(%rbp)
	movq	%rcx, -80(%rbp)
	movq	%r8, -88(%rbp)
	movq	%r9, -96(%rbp)
	movq	-56(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	xorq	-64(%rbp), %rax
	movq	%rax, -8(%rbp)
	movq	-80(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rax, %rdx
	movq	-72(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-96(%rbp), %rax
	salq	$3, %rax
	xorq	-88(%rbp), %rax
	movq	%rax, -24(%rbp)
	movq	16(%rbp), %rax
	subq	24(%rbp), %rax
	movq	%rax, -32(%rbp)
	movq	-56(%rbp), %rdx
	movq	24(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, -40(%rbp)
	addq	$3, -56(%rbp)
	movq	-72(%rbp), %rax
	movl	%eax, %edx
	negl	%edx
	cmovns	%edx, %eax
	cltq
	xorq	%rax, -64(%rbp)
	movl	$8, %edx
	movl	$0, %esi
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	call	__isoc23_strtoul@PLT
	addq	%rax, -72(%rbp)
	movq	-88(%rbp), %rax
	movq	%rax, %rdx
	negq	%rdx
	cmovns	%rdx, %rax
	subq	%rax, -80(%rbp)
	movl	$97, %edi
	call	toupper@PLT
	cltq
	addq	%rax, -8(%rbp)
	leaq	.LC6(%rip), %rax
	movq	%rax, %rdi
	call	atoi@PLT
	cltq
	xorq	%rax, -16(%rbp)
	addq	$1, -24(%rbp)
	xorq	$5, -32(%rbp)
	call	random@PLT
	movl	$0, %eax
	addq	%rax, -40(%rbp)
	movq	-64(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	xorq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	-72(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-80(%rbp), %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-88(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-96(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	16(%rbp), %rdx
	movq	%rdx, %rax
	salq	$4, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	24(%rbp), %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-8(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-16(%rbp), %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	subq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-24(%rbp), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-32(%rbp), %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	xorq	%rax, %rcx
	movq	-40(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	xorq	%rcx, %rax
	leave
	ret
	.size	keep, .-keep
	.local	compared
	.comm	compared,4,4
	.type	ints, @function
ints:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -4(%rbp)
	movq	-32(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -8(%rbp)
	movl	compared(%rip), %eax
	addl	$1, %eax
	movl	%eax, compared(%rip)
	movl	-4(%rbp), %eax
	cmpl	-8(%rbp), %eax
	setg	%al
	movzbl	%al, %edx
	movl	-4(%rbp), %eax
	cmpl	-8(%rbp), %eax
	setl	%al
	movzbl	%al, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	popq	%rbp
	ret
	.size	ints, .-ints
	.type	rows, @function
rows:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, -88(%rbp)
	movq	%rsi, -96(%rbp)
	movq	-88(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -16(%rbp)
	movl	32(%rax), %eax
	movl	%eax, -8(%rbp)
	movq	-96(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, -76(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -68(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -60(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -52(%rbp)
	movl	32(%rax), %eax
	movl	%eax, -44(%rbp)
	leaq	-40(%rbp), %rax
	addq	$4, %rax
	leaq	ints(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$5, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	leaq	-76(%rbp), %rax
	addq	$4, %rax
	leaq	ints(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$5, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$0, -4(%rbp)
	jmp	.L11
.L16:
	movl	-4(%rbp), %eax
	cltq
	movl	-36(%rbp,%rax,4), %edx
	movl	-4(%rbp), %eax
	cltq
	movl	-72(%rbp,%rax,4), %eax
	cmpl	%eax, %edx
	je	.L12
	movl	-4(%rbp), %eax
	cltq
	movl	-36(%rbp,%rax,4), %edx
	movl	-4(%rbp), %eax
	cltq
	movl	-72(%rbp,%rax,4), %eax
	cmpl	%eax, %edx
	jge	.L13
	movl	$-1, %eax
	jmp	.L17
.L13:
	movl	$1, %eax
	jmp	.L17
.L12:
	addl	$1, -4(%rbp)
.L11:
	cmpl	$4, -4(%rbp)
	jle	.L16
	leaq	-76(%rbp), %rax
	leaq	24(%rax), %rdx
	leaq	-40(%rbp), %rax
	addq	$24, %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strcmp@PLT
.L17:
	leave
	ret
	.size	rows, .-rows
	.type	deep, @function
deep:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$1032, %rsp
	movl	%edi, -1028(%rbp)
	movl	-1028(%rbp), %ecx
	leaq	-1024(%rbp), %rax
	movl	$1000, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	memset@PLT
	cmpl	$0, -1028(%rbp)
	je	.L19
	movl	-1028(%rbp), %eax
	subl	$1, %eax
	movl	%eax, %edi
	call	deep
	jmp	.L20
.L19:
	movl	$0, %eax
.L20:
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	leaq	(%rax,%rdx), %rsi
	movl	-1028(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$274877907, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$6, %edx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$1000, %edx, %ecx
	subl	%ecx, %eax
	movl	%eax, %edx
	movslq	%edx, %rax
	movzbl	-1024(%rbp,%rax), %eax
	movzbl	%al, %eax
	leaq	(%rsi,%rax), %rbx
	movl	-1028(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$-1840700269, %rdx, %rdx
	shrq	$32, %rdx
	addl	%eax, %edx
	sarl	$2, %edx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	movl	%edx, %ecx
	sall	$3, %ecx
	subl	%edx, %ecx
	subl	%ecx, %eax
	movl	%eax, %edx
	leal	1(%rdx), %eax
	movslq	%eax, %rdx
	leaq	-1024(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strnlen@PLT
	addq	%rbx, %rax
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	deep, .-deep
	.section	.rodata
.LC7:
	.string	"%s %x: %d %s\n"
	.text
	.type	opening, @function
opening:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	call	__errno_location@PLT
	movl	$0, (%rax)
	movl	-28(%rbp), %ecx
	movq	-24(%rbp), %rax
	movl	$384, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	open@PLT
	movl	%eax, -4(%rbp)
	call	__errno_location@PLT
	movl	(%rax), %eax
	movl	%eax, %edi
	call	strerror@PLT
	movq	%rax, %rsi
	movl	-4(%rbp), %eax
	notl	%eax
	shrl	$31, %eax
	movzbl	%al, %ecx
	movl	-28(%rbp), %edx
	movq	-24(%rbp), %rax
	movq	%rsi, %r8
	movq	%rax, %rsi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	cmpl	$0, -4(%rbp)
	js	.L24
	movl	-4(%rbp), %eax
	movl	%eax, %edi
	call	close@PLT
.L24:
	nop
	leave
	ret
	.size	opening, .-opening
	.section	.rodata
.LC8:
	.string	"bye\n"
	.text
	.type	bye, @function
bye:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	stderr(%rip), %rax
	movq	%rax, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	call	fwrite@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	movl	$42, %edi
	call	exit@PLT
	.size	bye, .-bye
	.section	.rodata
.LC9:
	.string	"X86ARM_TEST"
.LC10:
	.string	"%d arguments: %s %s; %s\n"
.LC11:
	.string	"at the end"
.LC12:
	.string	"less"
.LC13:
	.string	"four or more"
.LC14:
	.string	"%zu %zu\n"
.LC15:
	.string	"123"
.LC16:
	.string	"%zu\n"
.LC17:
	.string	"%d %d\n"
.LC18:
	.string	"%s:"
.LC19:
	.string	" %x"
.LC20:
	.string	"%lx\n"
.LC21:
	.string	"%d%c"
.LC22:
	.string	"%d found, %d compared\n"
.LC23:
	.string	"row%d"
.LC24:
	.string	"%d:%s%c"
.LC25:
	.string	"%d %d %ld %ld\n"
	.globl	__modti3
	.globl	__divti3
.LC26:
	.string	"%lx %lx %lx %lx\n"
	.globl	__umodti3
	.globl	__udivti3
	.globl	__popcountdi2
.LC27:
	.string	"/nonexistent"
.LC28:
	.string	"/"
.LC29:
	.string	"/dev/null"
.LC30:
	.string	"x86arm-mode.tmp"
.LC31:
	.string	"%d\n"
.LC32:
	.string	"x86arm-link.tmp"
.LC33:
	.string	"99999999999999999999 x"
.LC34:
	.string	"%ld %s %d\n"
.LC35:
	.string	"%Y-%m-%d %H:%M:%S"
.LC36:
	.string	"%s %d\n"
.LC37:
	.string	"kept %d %d\n"
.LC38:
	.string	"%lu\n"
.LC39:
	.string	"x"
.LC40:
	.string	"-a"
.LC41:
	.string	"-b"
.LC42:
	.string	"value"
.LC43:
	.string	"rest"
.LC44:
	.string	""
.LC45:
	.string	"-%c %s\n"
.LC46:
	.string	"ab:"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$2208, %rsp
	movl	%edi, -2228(%rbp)
	movq	%rsi, -2240(%rbp)
	leaq	.LC9(%rip), %rax
	movq	%rax, %rdi
	call	getenv@PLT
	movq	%rax, %rsi
	movq	-2240(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rcx
	movq	-2240(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movl	-2228(%rbp), %eax
	movq	%rsi, %r8
	movl	%eax, %esi
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	call	at_end
	movl	$2, %esi
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	call	at_end_if
	movq	%rax, %rbx
	movl	-2228(%rbp), %eax
	addl	$2, %eax
	movl	%eax, %esi
	leaq	.LC13(%rip), %rax
	movq	%rax, %rdi
	call	at_end_if
	movq	%rbx, %rdx
	movq	%rax, %rsi
	leaq	.LC14(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -36(%rbp)
	jmp	.L27
.L28:
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	lengths(%rip), %rax
	movq	(%rdx,%rax), %rax
	leaq	.LC15(%rip), %rdx
	movq	%rdx, %rdi
	call	*%rax
	movq	%rax, %rsi
	leaq	.LC16(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -36(%rbp)
.L27:
	cmpl	$1, -36(%rbp)
	jle	.L28
	movl	-2228(%rbp), %eax
	subl	$3, %eax
	cltq
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+kinds(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	isdigit@GOTPCREL(%rip), %rdx
	cmpq	%rdx, %rax
	sete	%al
	movzbl	%al, %edx
	movl	-2228(%rbp), %eax
	subl	$3, %eax
	cltq
	leaq	0(,%rax,8), %rcx
	leaq	lengths(%rip), %rax
	movq	(%rcx,%rax), %rax
	movq	strlen@GOTPCREL(%rip), %rcx
	cmpq	%rcx, %rax
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -40(%rbp)
	jmp	.L29
.L33:
	movl	-40(%rbp), %eax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	kinds(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	%rax, %rsi
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$1, -44(%rbp)
	jmp	.L30
.L32:
	movl	-40(%rbp), %eax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+kinds(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-44(%rbp), %eax
	movl	%eax, %edi
	call	*%rdx
	testl	%eax, %eax
	je	.L31
	movl	-44(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC19(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L31:
	addl	$1, -44(%rbp)
.L30:
	cmpl	$126, -44(%rbp)
	jle	.L32
	movl	$10, %edi
	call	putchar@PLT
	addl	$1, -40(%rbp)
.L29:
	cmpl	$4, -40(%rbp)
	jbe	.L33
	pushq	$8
	pushq	$7
	movl	$6, %r9d
	movl	$5, %r8d
	movl	$4, %ecx
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	call	keep
	addq	$16, %rsp
	movq	%rax, %rsi
	leaq	.LC20(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	pushq	$-8
	pushq	$7
	movabsq	$1099511627776, %r9
	movl	$5, %r8d
	movq	$-4, %rcx
	movl	$3, %edx
	movabsq	$-9223372036854775808, %rax
	movq	%rax, %rsi
	movq	$-1, %rdi
	call	keep
	addq	$16, %rsp
	movq	%rax, %rsi
	leaq	.LC20(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$7, %edi
	call	srand@PLT
	movl	$0, -48(%rbp)
	jmp	.L34
.L35:
	call	rand@PLT
	movslq	%eax, %rdx
	imulq	$274877907, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$6, %edx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$1000, %edx, %ecx
	subl	%ecx, %eax
	movl	%eax, %edx
	subl	$500, %edx
	movl	-48(%rbp), %eax
	cltq
	movl	%edx, -552(%rbp,%rax,4)
	addl	$1, -48(%rbp)
.L34:
	cmpl	$99, -48(%rbp)
	jle	.L35
	leaq	-552(%rbp), %rax
	leaq	ints(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$100, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$0, -52(%rbp)
	jmp	.L36
.L39:
	movl	-52(%rbp), %ecx
	movslq	%ecx, %rax
	imulq	$1717986919, %rax, %rax
	shrq	$32, %rax
	movl	%eax, %edx
	sarl	$3, %edx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	sall	$2, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	cmpl	$19, %edx
	jne	.L37
	movl	$10, %edx
	jmp	.L38
.L37:
	movl	$32, %edx
.L38:
	movl	-52(%rbp), %eax
	cltq
	movl	-552(%rbp,%rax,4), %eax
	movl	%eax, %esi
	leaq	.LC21(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -52(%rbp)
.L36:
	cmpl	$99, -52(%rbp)
	jle	.L39
	movl	$0, -56(%rbp)
	movl	$-510, -2220(%rbp)
	jmp	.L40
.L44:
	leaq	-552(%rbp), %rsi
	leaq	-2220(%rbp), %rax
	leaq	ints(%rip), %r8
	movl	$4, %ecx
	movl	$100, %edx
	movq	%rax, %rdi
	call	bsearch@PLT
	movq	%rax, -152(%rbp)
	cmpq	$0, -152(%rbp)
	je	.L41
	movq	-152(%rbp), %rax
	movl	(%rax), %edx
	movl	-2220(%rbp), %eax
	cmpl	%eax, %edx
	jne	.L42
	movl	$1, %eax
	jmp	.L43
.L42:
	movl	$1000, %eax
.L43:
	addl	%eax, -56(%rbp)
.L41:
	movl	-2220(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -2220(%rbp)
.L40:
	movl	-2220(%rbp), %eax
	cmpl	$509, %eax
	jle	.L44
	movl	compared(%rip), %edx
	movl	-56(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC22(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -60(%rbp)
	jmp	.L45
.L48:
	movl	-60(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	leaq	-32(%rax), %rax
	addq	%rbp, %rax
	leaq	-1960(%rax), %rdx
	movl	-60(%rbp), %eax
	movl	%eax, (%rdx)
	movl	$0, -64(%rbp)
	jmp	.L46
.L47:
	call	rand@PLT
	movl	%eax, %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	-64(%rbp), %eax
	movslq	%eax, %rsi
	movl	-60(%rbp), %eax
	movslq	%eax, %rcx
	movq	%rcx, %rax
	salq	$3, %rax
	addq	%rcx, %rax
	addq	%rsi, %rax
	movl	%edx, -1988(%rbp,%rax,4)
	addl	$1, -64(%rbp)
.L46:
	cmpl	$4, -64(%rbp)
	jle	.L47
	call	rand@PLT
	movslq	%eax, %rdx
	imulq	$1374389535, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$5, %edx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$100, %edx, %ecx
	subl	%ecx, %eax
	movl	%eax, %edx
	leaq	-1992(%rbp), %rsi
	movl	-60(%rbp), %eax
	movslq	%eax, %rcx
	movq	%rcx, %rax
	salq	$3, %rax
	addq	%rcx, %rax
	salq	$2, %rax
	addq	$16, %rax
	addq	%rsi, %rax
	addq	$8, %rax
	movl	%edx, %ecx
	leaq	.LC23(%rip), %rdx
	movl	$12, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	snprintf@PLT
	addl	$1, -60(%rbp)
.L45:
	cmpl	$39, -60(%rbp)
	jle	.L48
	leaq	-1992(%rbp), %rax
	leaq	rows(%rip), %rdx
	movq	%rdx, %rcx
	movl	$36, %edx
	movl	$40, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$0, -68(%rbp)
	jmp	.L49
.L52:
	movl	-68(%rbp), %ecx
	movslq	%ecx, %rax
	imulq	$1717986919, %rax, %rax
	shrq	$32, %rax
	movl	%eax, %edx
	sarl	$2, %edx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	addl	%eax, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	cmpl	$9, %edx
	jne	.L50
	movl	$10, %edi
	jmp	.L51
.L50:
	movl	$32, %edi
.L51:
	leaq	-1992(%rbp), %rcx
	movl	-68(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	addq	$16, %rax
	addq	%rcx, %rax
	leaq	8(%rax), %rsi
	movl	-68(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	salq	$3, %rax
	addq	%rdx, %rax
	salq	$2, %rax
	leaq	-32(%rax), %rax
	addq	%rbp, %rax
	subq	$1960, %rax
	movl	(%rax), %eax
	movl	%edi, %ecx
	movq	%rsi, %rdx
	movl	%eax, %esi
	leaq	.LC24(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -68(%rbp)
.L49:
	cmpl	$39, -68(%rbp)
	jle	.L52
	movl	$6000, %edi
	call	deep
	movq	%rax, %rsi
	leaq	.LC20(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-2228(%rbp), %eax
	addl	$2, %eax
	movl	%eax, %esi
	movl	$-17, %edi
	call	div@PLT
	movq	%rax, -2000(%rbp)
	movl	-2228(%rbp), %eax
	addl	$2, %eax
	cltq
	movq	%rax, %rsi
	movabsq	$-1000000000007, %rax
	movq	%rax, %rdi
	call	ldiv@PLT
	movq	%rax, -2016(%rbp)
	movq	%rdx, -2008(%rbp)
	movq	-2008(%rbp), %rsi
	movq	-2016(%rbp), %rcx
	movl	-1996(%rbp), %edx
	movl	-2000(%rbp), %eax
	movq	%rsi, %r8
	movl	%eax, %esi
	leaq	.LC25(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-540(%rbp), %ecx
	movslq	%ecx, %rax
	cqto
	movq	%rax, %rdx
	xorl	%eax, %eax
	salq	$6, %rdx
	orq	$12345, %rax
	movq	%rax, -96(%rbp)
	movq	%rdx, -88(%rbp)
	movl	-192(%rbp), %ecx
	movslq	%ecx, %rax
	cqto
	imulq	$1000000007, %rdx, %rsi
	imulq	$0, %rax, %rcx
	addq	%rsi, %rcx
	movl	$1000000007, %esi
	mulq	%rsi
	addq	%rdx, %rcx
	movq	%rcx, %rdx
	movq	%rax, -112(%rbp)
	movq	%rdx, -104(%rbp)
	movq	%rax, -112(%rbp)
	movq	%rdx, -104(%rbp)
	movq	-96(%rbp), %rax
	movq	-88(%rbp), %rdx
	movq	%rax, -128(%rbp)
	movq	%rdx, -120(%rbp)
	movq	-96(%rbp), %rax
	movq	-88(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rdx, %rbx
	movq	%rcx, %rsi
	movq	%rdx, %rax
	movq	-112(%rbp), %rdx
	movq	-104(%rbp), %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__modti3@PLT
	movq	%rdx, %rax
	movq	%rax, %rdx
	sarq	$63, %rdx
	movq	%rax, %r13
	movq	-96(%rbp), %rax
	movq	-88(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rdx, %rbx
	movq	%rcx, %rsi
	movq	%rdx, %rax
	movq	-112(%rbp), %rdx
	movq	-104(%rbp), %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__modti3@PLT
	movq	%rax, %r12
	movq	-96(%rbp), %rsi
	movq	-88(%rbp), %rax
	movq	-112(%rbp), %rdx
	movq	-104(%rbp), %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__divti3@PLT
	movq	%rdx, %rax
	movq	%rax, %rdx
	sarq	$63, %rdx
	movq	%rax, %rbx
	movq	-96(%rbp), %rsi
	movq	-88(%rbp), %rax
	movq	-112(%rbp), %rdx
	movq	-104(%rbp), %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__divti3@PLT
	movq	%r13, %r8
	movq	%r12, %rcx
	movq	%rbx, %rdx
	movq	%rax, %rsi
	leaq	.LC26(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-112(%rbp), %rcx
	movq	-104(%rbp), %rbx
	movq	-128(%rbp), %rax
	movq	-120(%rbp), %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movq	%rdx, %rax
	movq	%rcx, %rdx
	movq	%rbx, %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__umodti3@PLT
	movq	%rdx, %rax
	xorl	%edx, %edx
	movq	%rax, %r14
	movq	-112(%rbp), %rcx
	movq	-104(%rbp), %rbx
	movq	-128(%rbp), %rax
	movq	-120(%rbp), %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movq	%rdx, %rax
	movq	%rcx, %rdx
	movq	%rbx, %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__umodti3@PLT
	movq	%rax, %r13
	movq	-128(%rbp), %rax
	movq	-120(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rdx, %rbx
	movq	%rcx, %rsi
	movq	%rdx, %rax
	movl	$1234567, %edx
	movl	$0, %ecx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__udivti3@PLT
	movq	%rdx, %rax
	xorl	%edx, %edx
	movq	%rax, %r12
	movq	-128(%rbp), %rax
	movq	-120(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rdx, %rbx
	movq	%rcx, %rsi
	movq	%rdx, %rax
	movl	$1234567, %edx
	movl	$0, %ecx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	__udivti3@PLT
	movq	%r14, %r8
	movq	%r13, %rcx
	movq	%r12, %rdx
	movq	%rax, %rsi
	leaq	.LC26(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-2228(%rbp), %eax
	imull	$77, %eax, %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	__popcountdi2@PLT
	movl	%eax, %ebx
	movl	-2228(%rbp), %eax
	cltq
	movabsq	$1250999896491, %rdx
	imulq	%rdx, %rax
	movq	%rax, %rdi
	call	__popcountdi2@PLT
	movl	%ebx, %edx
	movl	%eax, %esi
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %esi
	leaq	.LC27(%rip), %rax
	movq	%rax, %rdi
	call	opening
	movl	$65536, %esi
	leaq	.LC28(%rip), %rax
	movq	%rax, %rdi
	call	opening
	movl	$65536, %esi
	leaq	.LC29(%rip), %rax
	movq	%rax, %rdi
	call	opening
	movl	$524290, %esi
	leaq	.LC29(%rip), %rax
	movq	%rax, %rdi
	call	opening
	movl	$193, %esi
	leaq	.LC29(%rip), %rax
	movq	%rax, %rdi
	call	opening
	movl	$16386, %esi
	leaq	.LC29(%rip), %rax
	movq	%rax, %rdi
	call	opening
	movl	$448, %edx
	movl	$65, %esi
	leaq	.LC30(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	open@PLT
	movl	%eax, %edi
	call	close@PLT
	movl	$1, %esi
	leaq	.LC30(%rip), %rax
	movq	%rax, %rdi
	call	access@PLT
	movl	%eax, %esi
	leaq	.LC31(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	.LC30(%rip), %rax
	movq	%rax, %rdi
	call	unlink@PLT
	leaq	.LC32(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC29(%rip), %rax
	movq	%rax, %rdi
	call	symlink@PLT
	movl	$131072, %esi
	leaq	.LC32(%rip), %rax
	movq	%rax, %rdi
	call	opening
	movl	$2, %esi
	leaq	.LC32(%rip), %rax
	movq	%rax, %rdi
	call	opening
	leaq	.LC32(%rip), %rax
	movq	%rax, %rdi
	call	unlink@PLT
	movl	$0, %esi
	leaq	.LC32(%rip), %rax
	movq	%rax, %rdi
	call	opening
	call	__errno_location@PLT
	movl	$0, (%rax)
	leaq	-2024(%rbp), %rax
	movl	$10, %edx
	movq	%rax, %rsi
	leaq	.LC33(%rip), %rax
	movq	%rax, %rdi
	call	__isoc23_strtol@PLT
	movq	%rax, -136(%rbp)
	call	__errno_location@PLT
	movl	(%rax), %eax
	cmpl	$34, %eax
	sete	%al
	movzbl	%al, %ecx
	movq	-2024(%rbp), %rdx
	movq	-136(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC34(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	$1000000000, -2032(%rbp)
	leaq	-2088(%rbp), %rdx
	leaq	-2032(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	gmtime_r@PLT
	movq	%rax, %rdx
	leaq	-2168(%rbp), %rax
	movq	%rdx, %rcx
	leaq	.LC35(%rip), %rdx
	movl	$80, %esi
	movq	%rax, %rdi
	call	strftime@PLT
	movl	-2060(%rbp), %edx
	leaq	-2168(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC36(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	.LC37(%rip), %rax
	movq	%rax, %rdi
	call	kept@PLT
	movq	%rax, %rsi
	leaq	.LC38(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, opterr(%rip)
	leaq	.LC39(%rip), %rax
	movq	%rax, -2216(%rbp)
	leaq	.LC40(%rip), %rax
	movq	%rax, -2208(%rbp)
	leaq	.LC41(%rip), %rax
	movq	%rax, -2200(%rbp)
	leaq	.LC42(%rip), %rax
	movq	%rax, -2192(%rbp)
	leaq	.LC43(%rip), %rax
	movq	%rax, -2184(%rbp)
	movq	$0, -2176(%rbp)
	jmp	.L53
.L56:
	cmpl	$98, -140(%rbp)
	jne	.L54
	movq	optarg(%rip), %rax
	jmp	.L55
.L54:
	leaq	.LC44(%rip), %rax
.L55:
	movl	-140(%rbp), %ecx
	movq	%rax, %rdx
	movl	%ecx, %esi
	leaq	.LC45(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L53:
	leaq	-2216(%rbp), %rax
	leaq	.LC46(%rip), %rdx
	movq	%rax, %rsi
	movl	$5, %edi
	call	getopt@PLT
	movl	%eax, -140(%rbp)
	cmpl	$-1, -140(%rbp)
	jne	.L56
	movl	optind(%rip), %eax
	movl	%eax, %esi
	leaq	.LC31(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	call	bye
	movl	$0, %eax
	leaq	-32(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%rbp
	ret
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"jumps.c"
	.text
	.local	top
	.comm	top,200,32
	.local	sort_env
	.comm	sort_env,200,32
	.local	sig_env
	.comm	sig_env,200,32
	.local	seen
	.comm	seen,4,4
	.local	last
	.comm	last,4,4
	.local	comparisons
	.comm	comparisons,4,4
	.type	depth, @function
depth:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$224, %rsp
	movl	%edi, -212(%rbp)
	movl	%esi, -216(%rbp)
	movl	-212(%rbp), %ecx
	leaq	-200(%rbp), %rax
	movl	$200, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	memset@PLT
	movl	-212(%rbp), %eax
	cmpl	-216(%rbp), %eax
	jne	.L2
	movl	-212(%rbp), %eax
	addl	$100, %eax
	movl	%eax, %esi
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	longjmp@PLT
.L2:
	movl	-212(%rbp), %eax
	leal	1(%rax), %edx
	movl	-216(%rbp), %eax
	movl	%eax, %esi
	movl	%edx, %edi
	call	depth
	movl	%eax, %ecx
	movl	-212(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$1374389535, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$6, %edx
	movl	%eax, %esi
	sarl	$31, %esi
	subl	%esi, %edx
	imull	$200, %edx, %esi
	subl	%esi, %eax
	movl	%eax, %edx
	movslq	%edx, %rax
	movzbl	-200(%rbp,%rax), %eax
	movsbl	%al, %eax
	addl	%ecx, %eax
	leave
	ret
	.size	depth, .-depth
	.section	.rodata
.LC0:
	.string	"%d\n"
.LC1:
	.string	"jumped: %d, kept %d\n"
	.text
	.type	across, @function
across:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	movl	$5, -8(%rbp)
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	movl	%eax, -4(%rbp)
	cmpl	$0, -4(%rbp)
	jne	.L6
	movl	$7, -8(%rbp)
	movl	-20(%rbp), %eax
	movl	%eax, %esi
	movl	$0, %edi
	call	depth
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	jmp	.L8
.L6:
	movl	-8(%rbp), %edx
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L8:
	nop
	leave
	ret
	.size	across, .-across
	.section	.rodata
.LC2:
	.string	"_setjmp %d\n"
.LC3:
	.string	"setjmp %d\n"
.LC4:
	.string	"step %d\n"
	.text
	.type	names, @function
names:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$416, %rsp
	movl	$0, -412(%rbp)
	leaq	-208(%rbp), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	cmpl	$2, -4(%rbp)
	jg	.L11
	movl	-412(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -412(%rbp)
	movl	-4(%rbp), %eax
	leal	1(%rax), %edx
	leaq	-208(%rbp), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	call	_longjmp@PLT
.L11:
	leaq	-408(%rbp), %rax
	movq	%rax, %rdi
	call	setjmp@PLT
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	cmpl	$0, -4(%rbp)
	jne	.L12
	leaq	-408(%rbp), %rax
	movl	$0, %esi
	movq	%rax, %rdi
	call	longjmp@PLT
.L12:
	cmpl	$1, -4(%rbp)
	jne	.L13
	leaq	-408(%rbp), %rax
	movl	$5, %esi
	movq	%rax, %rdi
	call	_longjmp@PLT
.L13:
	cmpl	$5, -4(%rbp)
	jne	.L14
	leaq	-408(%rbp), %rax
	movl	$6, %esi
	movq	%rax, %rdi
	call	siglongjmp@PLT
.L14:
	movl	-412(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	names, .-names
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
	.type	bail, @function
bail:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movl	comparisons(%rip), %eax
	addl	$1, %eax
	movl	%eax, comparisons(%rip)
	movl	comparisons(%rip), %eax
	cmpl	$7, %eax
	jne	.L18
	movl	$1, %esi
	leaq	sort_env(%rip), %rax
	movq	%rax, %rdi
	call	longjmp@PLT
.L18:
	movq	-16(%rbp), %rdx
	movq	-8(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	ints
	leave
	ret
	.size	bail, .-bail
	.section	.rodata
.LC5:
	.string	"sorted?"
	.align 8
.LC6:
	.string	"left the sort after %d comparisons\n"
.LC7:
	.string	"%d "
	.text
	.type	sort_escape, @function
sort_escape:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movl	$0, -4(%rbp)
	jmp	.L21
.L22:
	movl	-4(%rbp), %eax
	imull	$7919, %eax, %eax
	movslq	%eax, %rdx
	imulq	$-1307163959, %rdx, %rdx
	shrq	$32, %rdx
	addl	%eax, %edx
	sarl	$4, %edx
	movl	%eax, %ecx
	sarl	$31, %ecx
	subl	%ecx, %edx
	imull	$23, %edx, %ecx
	subl	%ecx, %eax
	movl	%eax, %edx
	movl	-4(%rbp), %eax
	cltq
	movl	%edx, -88(%rbp,%rax,4)
	addl	$1, -4(%rbp)
.L21:
	cmpl	$19, -4(%rbp)
	jle	.L22
	leaq	sort_env(%rip), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L24
	leaq	-88(%rbp), %rax
	leaq	bail(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$20, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L25
.L24:
	movl	comparisons(%rip), %eax
	movl	%eax, %esi
	leaq	.LC6(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L25:
	leaq	-88(%rbp), %rax
	leaq	ints(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$20, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$0, -8(%rbp)
	jmp	.L26
.L27:
	movl	-8(%rbp), %eax
	cltq
	movl	-88(%rbp,%rax,4), %eax
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -8(%rbp)
.L26:
	cmpl	$19, -8(%rbp)
	jle	.L27
	movl	$10, %edi
	call	putchar@PLT
	nop
	leave
	ret
	.size	sort_escape, .-sort_escape
	.type	on_signal, @function
on_signal:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	seen(%rip), %eax
	addl	$1, %eax
	movl	%eax, seen(%rip)
	movl	-4(%rbp), %eax
	movl	%eax, last(%rip)
	nop
	popq	%rbp
	ret
	.size	on_signal, .-on_signal
	.type	on_info, @function
on_info:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r12
	pushq	%rbx
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movl	-20(%rbp), %eax
	imull	$1000, %eax, %edx
	movq	-32(%rbp), %rax
	movl	(%rax), %eax
	cmpl	%eax, -20(%rbp)
	jne	.L30
	movl	$100, %eax
	jmp	.L31
.L30:
	movl	$0, %eax
.L31:
	leal	(%rax,%rdx), %r12d
	movq	-32(%rbp), %rax
	movl	16(%rax), %ebx
	call	getpid@PLT
	cmpl	%eax, %ebx
	jne	.L32
	movl	$10, %eax
	jmp	.L33
.L32:
	movl	$0, %eax
.L33:
	leal	(%rax,%r12), %edx
	movq	-32(%rbp), %rax
	movl	8(%rax), %eax
	testl	%eax, %eax
	sete	%al
	movzbl	%al, %eax
	addl	%edx, %eax
	movl	%eax, last(%rip)
	nop
	addq	$32, %rsp
	popq	%rbx
	popq	%r12
	popq	%rbp
	ret
	.size	on_info, .-on_info
	.type	escape, @function
escape:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	siglongjmp@PLT
	.size	escape, .-escape
	.section	.rodata
.LC8:
	.string	"%d %d\n"
.LC9:
	.string	"%d %x\n"
.LC10:
	.string	"%d %x %d\n"
.LC11:
	.string	"%d %d %d %x\n"
.LC12:
	.string	"blocked: %d %d\n"
.LC13:
	.string	"pending: %d\n"
.LC14:
	.string	"delivered: %d\n"
.LC15:
	.string	"not here"
.LC16:
	.string	"escaped"
.LC17:
	.string	"escaped again"
.LC18:
	.string	"escaped without the mask"
.LC19:
	.string	"held: %d\n"
.LC20:
	.string	"released: %d\n"
	.text
	.type	signals, @function
signals:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$576, %rsp
	movl	$0, seen(%rip)
	leaq	on_signal(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movq	%rax, -8(%rbp)
	cmpq	$0, -8(%rbp)
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$10, %edi
	call	raise@PLT
	call	getpid@PLT
	movl	$10, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	last(%rip), %edx
	movl	seen(%rip), %eax
	movl	%eax, %esi
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$1, %esi
	movl	$10, %edi
	call	signal@PLT
	movq	%rax, -8(%rbp)
	leaq	on_signal(%rip), %rax
	cmpq	%rax, -8(%rbp)
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	seen(%rip), %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-160(%rbp), %rax
	movl	$152, %edx
	movl	$0, %esi
	movq	%rax, %rdi
	call	memset@PLT
	leaq	on_info(%rip), %rax
	movq	%rax, -160(%rbp)
	movl	$268435460, -24(%rbp)
	leaq	-160(%rbp), %rax
	addq	$8, %rax
	movq	%rax, %rdi
	call	sigemptyset@PLT
	leaq	-312(%rbp), %rdx
	leaq	-160(%rbp), %rax
	movq	%rax, %rsi
	movl	$12, %edi
	call	sigaction@PLT
	movl	-176(%rbp), %edx
	movq	-312(%rbp), %rax
	testq	%rax, %rax
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC9(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	call	getpid@PLT
	movl	$12, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	last(%rip), %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$12, %edi
	call	raise@PLT
	movl	last(%rip), %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-312(%rbp), %rax
	movq	%rax, %rdx
	movl	$0, %esi
	movl	$12, %edi
	call	sigaction@PLT
	leaq	-312(%rbp), %rax
	addq	$8, %rax
	movl	$12, %esi
	movq	%rax, %rdi
	call	sigismember@PLT
	movl	%eax, %ecx
	movl	-176(%rbp), %edx
	movq	-312(%rbp), %rsi
	leaq	on_info(%rip), %rax
	cmpq	%rax, %rsi
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-312(%rbp), %rax
	movq	%rax, %rdx
	movl	$0, %esi
	movl	$10, %edi
	call	sigaction@PLT
	leaq	-312(%rbp), %rax
	addq	$8, %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	sigismember@PLT
	movl	%eax, %ecx
	movl	-176(%rbp), %edx
	movq	-312(%rbp), %rax
	cmpq	$1, %rax
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	on_signal(%rip), %rax
	movq	%rax, -160(%rbp)
	movl	$-2147483648, -24(%rbp)
	leaq	-160(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$12, %edi
	call	sigaction@PLT
	movl	$12, %edi
	call	raise@PLT
	leaq	-312(%rbp), %rax
	movq	%rax, %rdx
	movl	$0, %esi
	movl	$12, %edi
	call	sigaction@PLT
	movl	-176(%rbp), %esi
	movq	-312(%rbp), %rax
	testq	%rax, %rax
	sete	%al
	movzbl	%al, %ecx
	movl	last(%rip), %edx
	movl	seen(%rip), %eax
	movl	%esi, %r8d
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	on_signal(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$0, seen(%rip)
	leaq	-440(%rbp), %rax
	movq	%rax, %rdi
	call	sigemptyset@PLT
	leaq	-440(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	sigaddset@PLT
	leaq	-568(%rbp), %rdx
	leaq	-440(%rbp), %rax
	movq	%rax, %rsi
	movl	$0, %edi
	call	sigprocmask@PLT
	movl	$10, %edi
	call	raise@PLT
	leaq	-568(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	sigismember@PLT
	movl	%eax, %edx
	movl	seen(%rip), %eax
	movl	%eax, %esi
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-440(%rbp), %rax
	movq	%rax, %rdi
	call	sigpending@PLT
	leaq	-440(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	sigismember@PLT
	movl	%eax, %esi
	leaq	.LC13(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-568(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$2, %edi
	call	sigprocmask@PLT
	movl	seen(%rip), %eax
	movl	%eax, %esi
	leaq	.LC14(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	escape(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$1, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L37
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC15(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L38
.L37:
	leaq	.LC16(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L38:
	movl	$1, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L39
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC15(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L40
.L39:
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L40:
	movl	$0, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L41
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC15(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L42
.L41:
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L42:
	leaq	on_signal(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$0, seen(%rip)
	movl	$10, %edi
	call	raise@PLT
	movl	seen(%rip), %eax
	movl	%eax, %esi
	leaq	.LC19(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-440(%rbp), %rax
	movq	%rax, %rdi
	call	sigemptyset@PLT
	leaq	-440(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$2, %edi
	call	sigprocmask@PLT
	movl	seen(%rip), %eax
	movl	%eax, %esi
	leaq	.LC20(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	signals, .-signals
	.section	.rodata
.LC21:
	.string	"/dev/null"
.LC22:
	.string	"signal"
.LC23:
	.string	"exit"
.LC24:
	.string	"%s: %s %d\n"
	.text
	.type	child, @function
child:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, -4(%rbp)
	cmpl	$0, -4(%rbp)
	jne	.L44
	movl	$1, %esi
	leaq	.LC21(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	movq	-32(%rbp), %rax
	call	*%rax
	movl	$0, %edi
	call	_exit@PLT
.L44:
	leaq	-8(%rbp), %rcx
	movl	-4(%rbp), %eax
	movl	$0, %edx
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	-8(%rbp), %eax
	andl	$127, %eax
	addl	$1, %eax
	sarb	%al
	testb	%al, %al
	jle	.L45
	movl	-8(%rbp), %eax
	andl	$127, %eax
	jmp	.L46
.L45:
	movl	-8(%rbp), %eax
	sarl	$8, %eax
	movzbl	%al, %eax
.L46:
	movl	-8(%rbp), %edx
	andl	$127, %edx
	addl	$1, %edx
	sarb	%dl
	testb	%dl, %dl
	jle	.L47
	leaq	.LC22(%rip), %rdx
	jmp	.L48
.L47:
	leaq	.LC23(%rip), %rdx
.L48:
	movq	-24(%rbp), %rsi
	movl	%eax, %ecx
	leaq	.LC24(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	child, .-child
	.type	trap, @function
trap:
	pushq	%rbp
	movq	%rsp, %rbp
	ud2
	.size	trap, .-trap
	.type	store_null, @function
store_null:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$0, %eax
	movl	$1, (%rax)
	nop
	popq	%rbp
	ret
	.size	store_null, .-store_null
	.type	load_null, @function
load_null:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$0, %eax
	movl	(%rax), %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	nop
	popq	%rbp
	ret
	.size	load_null, .-load_null
	.type	proved_null, @function
proved_null:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	$0, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	$7, (%rax)
	nop
	popq	%rbp
	ret
	.size	proved_null, .-proved_null
	.type	aborted, @function
aborted:
	pushq	%rbp
	movq	%rsp, %rbp
	call	abort@PLT
	.size	aborted, .-aborted
	.type	fine, @function
fine:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$3, %edi
	call	_exit@PLT
	.size	fine, .-fine
	.section	.rodata
.LC25:
	.string	"trap"
.LC26:
	.string	"store"
.LC27:
	.string	"load"
.LC28:
	.string	"proved"
.LC29:
	.string	"abort"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$12, %edi
	call	across
	movl	$3, %edi
	call	across
	call	names
	call	sort_escape
	call	signals
	leaq	trap(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC25(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	store_null(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC26(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	load_null(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC27(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	proved_null(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC28(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	aborted(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC29(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	fine(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC23(%rip), %rax
	movq	%rax, %rdi
	call	child
	movl	$0, %eax
	popq	%rbp
	ret
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

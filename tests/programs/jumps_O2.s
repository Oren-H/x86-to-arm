	.file	"jumps.c"
	.text
	.p2align 4
	.type	ints, @function
ints:
	movl	(%rsi), %eax
	cmpl	%eax, (%rdi)
	setg	%al
	setl	%dl
	movzbl	%dl, %edx
	movzbl	%al, %eax
	subl	%edx, %eax
	ret
	.size	ints, .-ints
	.p2align 4
	.type	on_signal, @function
on_signal:
	movl	seen(%rip), %eax
	addl	$1, %eax
	movl	%eax, seen(%rip)
	movl	%edi, last(%rip)
	ret
	.size	on_signal, .-on_signal
	.p2align 4
	.type	store_null, @function
store_null:
	movl	$0, 0
	ud2
	.size	store_null, .-store_null
	.p2align 4
	.type	load_null, @function
load_null:
	movl	0, %eax
	ud2
	.size	load_null, .-load_null
	.p2align 4
	.type	proved_null, @function
proved_null:
	movl	$0, 0
	ud2
	.size	proved_null, .-proved_null
	.p2align 4
	.type	fine, @function
fine:
	pushq	%rax
	popq	%rax
	movl	$3, %edi
	subq	$8, %rsp
	call	_exit@PLT
	.size	fine, .-fine
	.section	.text.unlikely,"ax",@progbits
	.type	aborted, @function
aborted:
	pushq	%rax
	popq	%rax
	pushq	%rax
	call	abort@PLT
	.size	aborted, .-aborted
	.type	trap, @function
trap:
	ud2
	.size	trap, .-trap
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"_setjmp %d\n"
.LC1:
	.string	"setjmp %d\n"
.LC2:
	.string	"step %d\n"
	.text
	.p2align 4
	.type	names, @function
names:
	pushq	%rbx
	subq	$416, %rsp
	leaq	16(%rsp), %rdi
	movl	$0, 12(%rsp)
	call	_setjmp@PLT
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %ebx
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	cmpl	$2, %ebx
	jle	.L19
	leaq	216(%rsp), %rdi
	call	setjmp@PLT
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %ebx
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%ebx, %ebx
	je	.L20
	cmpl	$1, %ebx
	je	.L21
	cmpl	$5, %ebx
	je	.L22
	movl	12(%rsp), %edx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$416, %rsp
	popq	%rbx
	ret
.L20:
	leaq	216(%rsp), %rdi
	xorl	%esi, %esi
	call	__longjmp_chk@PLT
.L22:
	leaq	216(%rsp), %rdi
	movl	$6, %esi
	call	__longjmp_chk@PLT
.L21:
	leaq	216(%rsp), %rdi
	movl	$5, %esi
	call	__longjmp_chk@PLT
.L19:
	movl	12(%rsp), %eax
	leal	1(%rbx), %esi
	leaq	16(%rsp), %rdi
	addl	$1, %eax
	movl	%eax, 12(%rsp)
	call	__longjmp_chk@PLT
	.size	names, .-names
	.p2align 4
	.type	escape, @function
escape:
	pushq	%rax
	popq	%rax
	movl	%edi, %esi
	subq	$8, %rsp
	leaq	sig_env(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	escape, .-escape
	.section	.rodata.str1.1
.LC3:
	.string	"sorted?"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC4:
	.string	"left the sort after %d comparisons\n"
	.section	.rodata.str1.1
.LC5:
	.string	"%d "
	.text
	.p2align 4
	.type	sort_escape, @function
sort_escape:
	pushq	%r12
	xorl	%edx, %edx
	movl	$2987803337, %edi
	pushq	%rbp
	pushq	%rbx
	subq	$96, %rsp
	leaq	16(%rsp), %rcx
	movq	%rcx, 8(%rsp)
	.p2align 4,,10
	.p2align 3
.L26:
	movl	%edx, %eax
	movl	%edx, %esi
	addl	$7919, %edx
	addq	$4, %rcx
	imulq	%rdi, %rax
	shrq	$36, %rax
	imull	$23, %eax, %eax
	subl	%eax, %esi
	movl	%esi, -4(%rcx)
	cmpl	$158380, %edx
	jne	.L26
	leaq	sort_env(%rip), %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L28
	leaq	16(%rsp), %rdi
	movl	$4, %edx
	movl	$20, %esi
	leaq	bail(%rip), %rcx
	call	qsort@PLT
	leaq	.LC3(%rip), %rdi
	call	puts@PLT
.L30:
	leaq	16(%rsp), %rdi
	movl	$4, %edx
	leaq	ints(%rip), %rcx
	movl	$20, %esi
	call	qsort@PLT
	movq	8(%rsp), %rbx
	leaq	.LC5(%rip), %rbp
	leaq	80(%rbx), %r12
	.p2align 4,,10
	.p2align 3
.L31:
	movl	(%rbx), %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$4, %rbx
	call	__printf_chk@PLT
	cmpq	%r12, %rbx
	jne	.L31
	movl	$10, %edi
	call	putchar@PLT
	addq	$96, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
.L28:
	movl	comparisons(%rip), %edx
	leaq	.LC4(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L30
	.size	sort_escape, .-sort_escape
	.p2align 4
	.type	on_info, @function
on_info:
	pushq	%r12
	pushq	%rbp
	movq	%rsi, %rbp
	pushq	%rbx
	imull	$1000, %edi, %ebx
	cmpl	%edi, (%rsi)
	jne	.L36
	addl	$100, %ebx
.L36:
	movl	16(%rbp), %r12d
	call	getpid@PLT
	movl	%eax, %edx
	leal	10(%rbx), %eax
	cmpl	%edx, %r12d
	cmove	%eax, %ebx
	cmpl	$1, 8(%rbp)
	adcl	$0, %ebx
	movl	%ebx, last(%rip)
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	on_info, .-on_info
	.section	.rodata.str1.1
.LC6:
	.string	"signal"
.LC7:
	.string	"exit"
.LC8:
	.string	"/dev/null"
.LC9:
	.string	"%s: %s %d\n"
	.text
	.p2align 4
	.type	child, @function
child:
	pushq	%rbp
	movq	%rsi, %rbp
	pushq	%rbx
	movq	%rdi, %rbx
	subq	$24, %rsp
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L40
	movl	$1, %esi
	leaq	.LC8(%rip), %rdi
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	call	*%rbp
	xorl	%edi, %edi
	call	_exit@PLT
.L40:
	xorl	%edx, %edx
	leaq	12(%rsp), %rsi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	12(%rsp), %r8d
	movl	%r8d, %edx
	andl	$127, %edx
	addl	$1, %edx
	subb	$1, %dl
	jle	.L41
	andl	$127, %r8d
	leaq	.LC6(%rip), %rcx
.L42:
	movq	%rbx, %rdx
	leaq	.LC9(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$24, %rsp
	popq	%rbx
	popq	%rbp
	ret
.L41:
	movl	%r8d, %eax
	leaq	.LC7(%rip), %rcx
	movzbl	%ah, %eax
	movl	%eax, %r8d
	jmp	.L42
	.size	child, .-child
	.p2align 4
	.type	depth, @function
depth:
	pushq	%rax
	popq	%rax
	movl	%esi, %ecx
	subq	$8, %rsp
	movl	%edi, %eax
	movl	%esi, %edx
	subl	%edi, %ecx
	andl	$1, %ecx
	setne	%cl
	movzbl	%cl, %ecx
	addl	%ecx, %eax
	jmp	.L46
	.p2align 4,,10
	.p2align 3
.L45:
	addl	$2, %eax
.L46:
	cmpl	%edx, %eax
	jne	.L45
	leal	100(%rax), %esi
	leaq	top(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	depth, .-depth
	.section	.rodata.str1.1
.LC10:
	.string	"jumped: %d, kept %d\n"
	.text
	.p2align 4
	.type	across, @function
across:
	subq	$40, %rsp
	movl	%edi, 12(%rsp)
	leaq	top(%rip), %rdi
	movl	$5, 28(%rsp)
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L54
	movl	12(%rsp), %esi
	xorl	%edi, %edi
	movl	$7, 28(%rsp)
	call	depth
.L54:
	movl	28(%rsp), %ecx
	movl	%eax, %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC10(%rip), %rsi
	call	__printf_chk@PLT
	addq	$40, %rsp
	ret
	.size	across, .-across
	.section	.rodata.str1.1
.LC11:
	.string	"%d\n"
.LC12:
	.string	"%d %d\n"
.LC13:
	.string	"%d %x\n"
.LC14:
	.string	"%d %x %d\n"
.LC15:
	.string	"%d %d %d %x\n"
.LC16:
	.string	"blocked: %d %d\n"
.LC17:
	.string	"pending: %d\n"
.LC18:
	.string	"delivered: %d\n"
.LC19:
	.string	"not here"
.LC20:
	.string	"escaped"
.LC21:
	.string	"escaped again"
.LC22:
	.string	"held: %d\n"
.LC23:
	.string	"escaped without the mask"
.LC24:
	.string	"released: %d\n"
	.text
	.p2align 4
	.type	signals, @function
signals:
	pushq	%r15
	movl	$10, %edi
	leaq	on_info(%rip), %r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	leaq	on_signal(%rip), %rbp
	pushq	%rbx
	movq	%rbp, %rsi
	leaq	.LC11(%rip), %rbx
	subq	$568, %rsp
	movl	$0, seen(%rip)
	call	signal@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	testq	%rax, %rax
	leaq	408(%rsp), %r12
	leaq	256(%rsp), %r13
	sete	%dl
	xorl	%eax, %eax
	leaq	416(%rsp), %r14
	call	__printf_chk@PLT
	movl	$10, %edi
	call	raise@PLT
	call	getpid@PLT
	movl	$10, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	last(%rip), %ecx
	movl	seen(%rip), %edx
	xorl	%eax, %eax
	leaq	.LC12(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$1, %esi
	movl	$10, %edi
	call	signal@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	cmpq	%rax, %rbp
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	seen(%rip), %edx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	leaq	264(%rsp), %rdx
	xorl	%eax, %eax
	movl	$18, %ecx
	movq	%rdx, %rdi
	movq	%r15, 256(%rsp)
	rep stosq
	movq	%rdx, %rdi
	movl	$268435460, 392(%rsp)
	call	sigemptyset@PLT
	movq	%r12, %rdx
	movq	%r13, %rsi
	movl	$12, %edi
	call	sigaction@PLT
	movl	544(%rsp), %ecx
	xorl	%edx, %edx
	cmpq	$0, 408(%rsp)
	sete	%dl
	leaq	.LC13(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	getpid@PLT
	movl	$12, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	last(%rip), %edx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$12, %edi
	call	raise@PLT
	movl	last(%rip), %edx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	leaq	.LC14(%rip), %rbx
	call	__printf_chk@PLT
	movq	%r12, %rdx
	xorl	%esi, %esi
	movl	$12, %edi
	call	sigaction@PLT
	movl	$12, %esi
	movq	%r14, %rdi
	call	sigismember@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	cmpq	%r15, 408(%rsp)
	movl	544(%rsp), %ecx
	movl	%eax, %r8d
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %rdx
	xorl	%esi, %esi
	movl	$10, %edi
	call	sigaction@PLT
	movl	$10, %esi
	movq	%r14, %rdi
	call	sigismember@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	cmpq	$1, 408(%rsp)
	movl	544(%rsp), %ecx
	movl	%eax, %r8d
	movq	%rsp, %rbx
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%r13, %rsi
	movl	$12, %edi
	movq	%rbp, 256(%rsp)
	movl	$-2147483648, 392(%rsp)
	call	sigaction@PLT
	movl	$12, %edi
	call	raise@PLT
	xorl	%esi, %esi
	movq	%r12, %rdx
	movl	$12, %edi
	call	sigaction@PLT
	movl	last(%rip), %ecx
	movl	seen(%rip), %edx
	leaq	.LC15(%rip), %rsi
	cmpq	$0, 408(%rsp)
	movl	544(%rsp), %r9d
	movl	$2, %edi
	sete	%r8b
	xorl	%eax, %eax
	movzbl	%r8b, %r8d
	call	__printf_chk@PLT
	movq	%rbp, %rsi
	movl	$10, %edi
	leaq	128(%rsp), %rbp
	call	signal@PLT
	movq	%rbx, %rdi
	movl	$0, seen(%rip)
	call	sigemptyset@PLT
	movl	$10, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movq	%rbp, %rdx
	movq	%rbx, %rsi
	xorl	%edi, %edi
	call	sigprocmask@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	$10, %esi
	movq	%rbp, %rdi
	call	sigismember@PLT
	movl	seen(%rip), %edx
	movl	$2, %edi
	leaq	.LC16(%rip), %rsi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	sigpending@PLT
	movl	$10, %esi
	movq	%rbx, %rdi
	call	sigismember@PLT
	leaq	.LC17(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	call	sigprocmask@PLT
	movl	seen(%rip), %edx
	leaq	.LC18(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	leaq	escape(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L58
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC19(%rip), %rdi
	call	puts@PLT
.L59:
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	je	.L69
	leaq	.LC21(%rip), %rdi
	call	puts@PLT
.L62:
	xorl	%esi, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L64
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC19(%rip), %rdi
	call	puts@PLT
.L66:
	leaq	on_signal(%rip), %rsi
	movl	$10, %edi
	movq	%rsp, %rbx
	call	signal@PLT
	movl	$10, %edi
	movl	$0, seen(%rip)
	call	raise@PLT
	movl	seen(%rip), %edx
	leaq	.LC22(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	movq	%rbx, %rsi
	xorl	%edx, %edx
	movl	$2, %edi
	call	sigprocmask@PLT
	movl	seen(%rip), %edx
	leaq	.LC24(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	addq	$568, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L69:
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC19(%rip), %rdi
	call	puts@PLT
	jmp	.L62
.L58:
	leaq	.LC20(%rip), %rdi
	call	puts@PLT
	jmp	.L59
.L64:
	leaq	.LC23(%rip), %rdi
	call	puts@PLT
	jmp	.L66
	.size	signals, .-signals
	.p2align 4
	.type	bail, @function
bail:
	movl	comparisons(%rip), %eax
	addl	$1, %eax
	movl	%eax, comparisons(%rip)
	cmpl	$7, %eax
	je	.L75
	movl	(%rsi), %eax
	cmpl	%eax, (%rdi)
	setg	%al
	setl	%dl
	movzbl	%dl, %edx
	movzbl	%al, %eax
	subl	%edx, %eax
	ret
.L75:
	pushq	%rax
	movl	$1, %esi
	leaq	sort_env(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	bail, .-bail
	.section	.rodata.str1.1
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
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	subq	$8, %rsp
	movl	$12, %edi
	call	across
	movl	$3, %edi
	call	across
	call	names
	call	sort_escape
	call	signals
	leaq	trap(%rip), %rsi
	leaq	.LC25(%rip), %rdi
	call	child
	leaq	store_null(%rip), %rsi
	leaq	.LC26(%rip), %rdi
	call	child
	leaq	load_null(%rip), %rsi
	leaq	.LC27(%rip), %rdi
	call	child
	leaq	proved_null(%rip), %rsi
	leaq	.LC28(%rip), %rdi
	call	child
	leaq	aborted(%rip), %rsi
	leaq	.LC29(%rip), %rdi
	call	child
	leaq	fine(%rip), %rsi
	leaq	.LC7(%rip), %rdi
	call	child
	xorl	%eax, %eax
	addq	$8, %rsp
	ret
	.size	main, .-main
	.local	comparisons
	.comm	comparisons,4,4
	.local	last
	.comm	last,4,4
	.local	seen
	.comm	seen,4,4
	.local	sig_env
	.comm	sig_env,200,32
	.local	sort_env
	.comm	sort_env,200,32
	.local	top
	.comm	top,200,32
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

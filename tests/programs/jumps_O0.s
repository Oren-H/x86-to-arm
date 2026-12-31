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
#APP
	.globl registers
registers:
pushq %rbx
pushq %rbp
pushq %r12
pushq %r13
pushq %r14
pushq %r15
subq $24, %rsp
movq %rdi, 0(%rsp)
movq %rdx, 8(%rsp)
movl $1, %ebx
movl $0x20, %ebp
movl $0x300, %r12d
movl $0x4000, %r13d
movl $0x50000, %r14d
movl $0x600000, %r15d
call __sigsetjmp@PLT
testl %eax, %eax
jne .Lagain
movq 8(%rsp), %rdx
leaq (%rbx,%rbp), %rcx
addq %r12, %rcx
addq %r13, %rcx
addq %r14, %rcx
addq %r15, %rcx
movq %rcx, 0(%rdx)
addq $8, %rdx
xorl %ebx, %ebx
xorl %ebp, %ebp
xorl %r12d, %r12d
xorl %r13d, %r13d
xorl %r14d, %r14d
xorl %r15d, %r15d
movq 0(%rsp), %rdi
movl $7, %esi
subq $256, %rsp
call siglongjmp@PLT
.Lagain:
movl %eax, %eax
shlq $32, %rax
addq %rbx, %rax
addq %rbp, %rax
addq %r12, %rax
addq %r13, %rax
addq %r14, %rax
addq %r15, %rax
addq $24, %rsp
popq %r15
popq %r14
popq %r13
popq %r12
popq %rbp
popq %rbx
ret

	.section	.rodata
.LC8:
	.string	"registers: %lx %lx %lx %lx\n"
#NO_APP
	.text
	.type	kept, @function
kept:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$256, %rsp
	movl	%edi, -244(%rbp)
	movq	$0, -232(%rbp)
	movq	$4660, -224(%rbp)
	movq	$22136, -216(%rbp)
	leaq	-232(%rbp), %rdx
	movl	-244(%rbp), %ecx
	leaq	-208(%rbp), %rax
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	registers@PLT
	movq	%rax, -8(%rbp)
	movq	-216(%rbp), %rsi
	movq	-224(%rbp), %rcx
	movq	-232(%rbp), %rax
	movq	-8(%rbp), %rdx
	movq	%rsi, %r8
	movq	%rax, %rsi
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	kept, .-kept
	.local	sort_stack
	.comm	sort_stack,4,4
	.type	hops, @function
hops:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$240, %rsp
	movq	%rdi, -232(%rbp)
	movq	%rsi, -240(%rbp)
	movl	$0, -212(%rbp)
	movl	comparisons(%rip), %eax
	addl	$1, %eax
	movl	%eax, comparisons(%rip)
#APP
# 103 "programs/jumps.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	andl	$15, %eax
	movl	%eax, %edx
	movl	sort_stack(%rip), %eax
	orl	%edx, %eax
	movl	%eax, sort_stack(%rip)
	leaq	-208(%rbp), %rax
	movl	$1, %esi
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L31
	movl	comparisons(%rip), %eax
	andl	$1, %eax
	testl	%eax, %eax
	je	.L31
	leaq	-208(%rbp), %rax
	movl	$1, %esi
	movq	%rax, %rdi
	call	siglongjmp@PLT
.L31:
	movl	-212(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -212(%rbp)
	movl	-212(%rbp), %eax
	cmpl	$1, %eax
	jne	.L32
	movq	-240(%rbp), %rdx
	movq	-232(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	ints
	jmp	.L34
.L32:
	movl	$0, %eax
.L34:
	leave
	ret
	.size	hops, .-hops
	.section	.rodata
.LC9:
	.string	"%d comparisons, stack %d:"
.LC10:
	.string	" %d"
	.text
	.type	sort_hops, @function
sort_hops:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movl	$0, -4(%rbp)
	jmp	.L36
.L37:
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
.L36:
	cmpl	$19, -4(%rbp)
	jle	.L37
	movl	$0, sort_stack(%rip)
	movl	sort_stack(%rip), %eax
	movl	%eax, comparisons(%rip)
	leaq	-88(%rbp), %rax
	leaq	hops(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$20, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	sort_stack(%rip), %edx
	movl	comparisons(%rip), %eax
	movl	%eax, %esi
	leaq	.LC9(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -8(%rbp)
	jmp	.L38
.L39:
	movl	-8(%rbp), %eax
	cltq
	movl	-88(%rbp,%rax,4), %eax
	movl	%eax, %esi
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -8(%rbp)
.L38:
	cmpl	$19, -8(%rbp)
	jle	.L39
	movl	$10, %edi
	call	putchar@PLT
	nop
	leave
	ret
	.size	sort_hops, .-sort_hops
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
	jne	.L42
	movl	$100, %eax
	jmp	.L43
.L42:
	movl	$0, %eax
.L43:
	leal	(%rax,%rdx), %r12d
	movq	-32(%rbp), %rax
	movl	16(%rax), %ebx
	call	getpid@PLT
	cmpl	%eax, %ebx
	jne	.L44
	movl	$10, %eax
	jmp	.L45
.L44:
	movl	$0, %eax
.L45:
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
.LC11:
	.string	"%d %d\n"
.LC12:
	.string	"%d %x\n"
.LC13:
	.string	"%d %x %d\n"
.LC14:
	.string	"%d %d %d %x\n"
.LC15:
	.string	"blocked: %d %d\n"
.LC16:
	.string	"pending: %d\n"
.LC17:
	.string	"delivered: %d\n"
.LC18:
	.string	"not here"
.LC19:
	.string	"escaped"
.LC20:
	.string	"escaped again"
.LC21:
	.string	"escaped without the mask"
.LC22:
	.string	"held: %d\n"
.LC23:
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
	leaq	.LC11(%rip), %rax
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
	leaq	.LC12(%rip), %rax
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
	leaq	.LC13(%rip), %rax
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
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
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
	leaq	.LC15(%rip), %rax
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
	leaq	.LC16(%rip), %rax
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
	leaq	.LC17(%rip), %rax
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
	jne	.L49
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L50
.L49:
	leaq	.LC19(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L50:
	movl	$1, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L51
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L52
.L51:
	leaq	.LC20(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L52:
	movl	$0, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L53
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L54
.L53:
	leaq	.LC21(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L54:
	leaq	on_signal(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$0, seen(%rip)
	movl	$10, %edi
	call	raise@PLT
	movl	seen(%rip), %eax
	movl	%eax, %esi
	leaq	.LC22(%rip), %rax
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
	leaq	.LC23(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	signals, .-signals
	.section	.rodata
.LC24:
	.string	"%s:"
	.text
	.type	members, @function
members:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC24(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$1, -4(%rbp)
	jmp	.L56
.L58:
	cmpl	$32, -4(%rbp)
	je	.L57
	cmpl	$33, -4(%rbp)
	je	.L57
	movl	-4(%rbp), %edx
	movq	-32(%rbp), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	call	sigismember@PLT
	cmpl	$1, %eax
	jne	.L57
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L57:
	addl	$1, -4(%rbp)
.L56:
	cmpl	$64, -4(%rbp)
	jle	.L58
	movl	$10, %edi
	call	putchar@PLT
	nop
	leave
	ret
	.size	members, .-members
	.type	block, @function
block:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$144, %rsp
	movl	%edi, -132(%rbp)
	movl	%esi, -136(%rbp)
	movl	%edx, -140(%rbp)
	leaq	-128(%rbp), %rax
	movq	%rax, %rdi
	call	sigemptyset@PLT
	cmpl	$0, -132(%rbp)
	je	.L60
	movl	-132(%rbp), %edx
	leaq	-128(%rbp), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	call	sigaddset@PLT
.L60:
	cmpl	$0, -136(%rbp)
	je	.L61
	movl	-136(%rbp), %edx
	leaq	-128(%rbp), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	call	sigaddset@PLT
.L61:
	cmpl	$0, -140(%rbp)
	je	.L62
	movl	-140(%rbp), %edx
	leaq	-128(%rbp), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	call	sigaddset@PLT
.L62:
	leaq	-128(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$2, %edi
	call	sigprocmask@PLT
	nop
	leave
	ret
	.size	block, .-block
	.section	.rodata
.LC25:
	.string	"mask saved"
.LC26:
	.string	"mask not saved"
	.text
	.type	masks, @function
masks:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$352, %rsp
	movl	%edi, -340(%rbp)
	movl	$60, %edx
	movl	$40, %esi
	movl	$12, %edi
	call	block
	movl	-340(%rbp), %eax
	movl	%eax, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L65
	movl	$0, %edx
	movl	$60, %esi
	movl	$10, %edi
	call	block
	leaq	-200(%rbp), %rax
	movl	$1, %esi
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L65
	movl	$1, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	siglongjmp@PLT
.L65:
	leaq	-328(%rbp), %rax
	movq	%rax, %rdx
	movl	$0, %esi
	movl	$2, %edi
	call	sigprocmask@PLT
	cmpl	$0, -340(%rbp)
	je	.L66
	leaq	.LC25(%rip), %rax
	jmp	.L67
.L66:
	leaq	.LC26(%rip), %rax
.L67:
	leaq	-328(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	members
	movl	$0, %edx
	movl	$0, %esi
	movl	$0, %edi
	call	block
	nop
	leave
	ret
	.size	masks, .-masks
	.local	in_handler
	.comm	in_handler,128,32
	.local	handler_stack
	.comm	handler_stack,4,4
	.type	look, @function
look:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	movl	-20(%rbp), %eax
	movl	%eax, last(%rip)
#APP
# 218 "programs/jumps.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	andl	$15, %eax
	movl	%eax, handler_stack(%rip)
	leaq	in_handler(%rip), %rax
	movq	%rax, %rdx
	movl	$0, %esi
	movl	$0, %edi
	call	sigprocmask@PLT
	nop
	leave
	ret
	.size	look, .-look
	.type	inner, @function
inner:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	-196608(%rsp), %r11
.LPSRL0:
	subq	$4096, %rsp
	orq	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL0
	subq	$3408, %rsp
	movl	%edi, -200004(%rbp)
	movl	-200004(%rbp), %ecx
	leaq	-200000(%rbp), %rax
	movl	$200000, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	memset@PLT
	movl	-200004(%rbp), %eax
	imull	$1000, %eax, %eax
	cltq
	movzbl	-200000(%rbp,%rax), %eax
	movsbl	%al, %eax
	movl	%eax, last(%rip)
	nop
	leave
	ret
	.size	inner, .-inner
	.section	.rodata
	.align 8
.LC27:
	.string	"%d bytes in a handler are the same after signal %d\n"
	.text
	.type	outer, @function
outer:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	-196608(%rsp), %r11
.LPSRL1:
	subq	$4096, %rsp
	orq	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL1
	subq	$3424, %rsp
	movl	%edi, -200020(%rbp)
	movl	$0, -4(%rbp)
	movl	-200020(%rbp), %ecx
	leaq	-200016(%rbp), %rax
	movl	$200000, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	memset@PLT
	movl	$12, %edi
	call	raise@PLT
	movq	$0, -16(%rbp)
	jmp	.L71
.L72:
	leaq	-200016(%rbp), %rdx
	movq	-16(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %eax
	cmpl	%eax, -200020(%rbp)
	sete	%al
	movzbl	%al, %eax
	addl	%eax, -4(%rbp)
	addq	$1, -16(%rbp)
.L71:
	cmpq	$199999, -16(%rbp)
	jbe	.L72
	movl	last(%rip), %edx
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC27(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	outer, .-outer
	.section	.rodata
.LC28:
	.string	"signal %d: %d %d"
.LC29:
	.string	" %d %x"
.LC30:
	.string	", %d %d"
.LC31:
	.string	" %d %d %x"
.LC32:
	.string	", %d %d %d\n"
.LC33:
	.string	"asked for"
.LC34:
	.string	"in the handler"
.LC35:
	.string	"stack %d\n"
	.text
	.type	dispositions, @function
dispositions:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$336, %rsp
	leaq	-176(%rbp), %rax
	movl	$152, %edx
	movl	$0, %esi
	movq	%rax, %rdi
	call	memset@PLT
	leaq	look(%rip), %rax
	movq	%rax, -176(%rbp)
	movl	$1073741824, -40(%rbp)
	leaq	-176(%rbp), %rax
	addq	$8, %rax
	movl	$12, %esi
	movq	%rax, %rdi
	call	sigaddset@PLT
	leaq	-176(%rbp), %rax
	addq	$8, %rax
	movl	$50, %esi
	movq	%rax, %rdi
	call	sigaddset@PLT
	movl	$0, -4(%rbp)
	jmp	.L74
.L77:
	movl	-4(%rbp), %eax
	leaq	0(,%rax,4), %rdx
	leaq	numbers.1(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	%eax, -20(%rbp)
	call	__errno_location@PLT
	movl	$0, (%rax)
	leaq	-328(%rbp), %rdx
	movl	-20(%rbp), %eax
	movl	$0, %esi
	movl	%eax, %edi
	call	sigaction@PLT
	movl	%eax, -24(%rbp)
	call	__errno_location@PLT
	movl	(%rax), %ecx
	movl	-24(%rbp), %edx
	movl	-20(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC28(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	cmpl	$0, -24(%rbp)
	jne	.L75
	movl	-192(%rbp), %edx
	movq	-328(%rbp), %rax
	testq	%rax, %rax
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC29(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L75:
	call	__errno_location@PLT
	movl	$0, (%rax)
	leaq	-176(%rbp), %rcx
	movl	-20(%rbp), %eax
	movl	$0, %edx
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	sigaction@PLT
	movl	%eax, -24(%rbp)
	call	__errno_location@PLT
	movl	(%rax), %edx
	movl	-24(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC30(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-328(%rbp), %rdx
	movl	-20(%rbp), %eax
	movl	$0, %esi
	movl	%eax, %edi
	call	sigaction@PLT
	movl	%eax, -24(%rbp)
	cmpl	$0, -24(%rbp)
	jne	.L76
	movl	-192(%rbp), %ecx
	movq	-328(%rbp), %rdx
	leaq	look(%rip), %rax
	cmpq	%rax, %rdx
	sete	%al
	movzbl	%al, %edx
	movq	-328(%rbp), %rax
	testq	%rax, %rax
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC31(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L76:
	call	__errno_location@PLT
	movl	$0, (%rax)
	movl	-20(%rbp), %eax
	movl	$0, %esi
	movl	%eax, %edi
	call	signal@PLT
	movq	%rax, -16(%rbp)
	call	__errno_location@PLT
	movl	(%rax), %ecx
	leaq	look(%rip), %rax
	cmpq	%rax, -16(%rbp)
	sete	%al
	movzbl	%al, %edx
	cmpq	$-1, -16(%rbp)
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC32(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -4(%rbp)
.L74:
	cmpl	$10, -4(%rbp)
	jbe	.L77
	leaq	-176(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	sigaction@PLT
	leaq	-328(%rbp), %rax
	movq	%rax, %rdx
	movl	$0, %esi
	movl	$10, %edi
	call	sigaction@PLT
	movl	-192(%rbp), %edx
	movq	-328(%rbp), %rcx
	leaq	look(%rip), %rax
	cmpq	%rax, %rcx
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-328(%rbp), %rax
	addq	$8, %rax
	movq	%rax, %rsi
	leaq	.LC33(%rip), %rax
	movq	%rax, %rdi
	call	members
	movl	$10, %edi
	call	raise@PLT
	leaq	in_handler(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC34(%rip), %rax
	movq	%rax, %rdi
	call	members
	movl	handler_stack(%rip), %eax
	movl	%eax, %esi
	leaq	.LC35(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	look(%rip), %rax
	movq	%rax, %rsi
	movl	$60, %edi
	call	signal@PLT
	leaq	-328(%rbp), %rax
	movq	%rax, %rdx
	movl	$0, %esi
	movl	$60, %edi
	call	sigaction@PLT
	movl	-192(%rbp), %edx
	movq	-328(%rbp), %rcx
	leaq	look(%rip), %rax
	cmpq	%rax, %rcx
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-328(%rbp), %rax
	addq	$8, %rax
	movq	%rax, %rsi
	leaq	.LC33(%rip), %rax
	movq	%rax, %rdi
	call	members
	movl	$60, %edi
	call	raise@PLT
	movl	last(%rip), %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	in_handler(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC34(%rip), %rax
	movq	%rax, %rdi
	call	members
	call	__errno_location@PLT
	movl	$0, (%rax)
	movq	$-1, %rsi
	movl	$10, %edi
	call	signal@PLT
	movq	%rax, -16(%rbp)
	call	__errno_location@PLT
	movl	(%rax), %edx
	cmpq	$-1, -16(%rbp)
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	on_signal(%rip), %rax
	movq	%rax, -176(%rbp)
	movl	$0, -40(%rbp)
	leaq	-328(%rbp), %rdx
	leaq	-176(%rbp), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	sigaction@PLT
	movl	-192(%rbp), %edx
	movq	-328(%rbp), %rcx
	leaq	look(%rip), %rax
	cmpq	%rax, %rcx
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	outer(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	leaq	inner(%rip), %rax
	movq	%rax, %rsi
	movl	$12, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	nop
	leave
	ret
	.size	dispositions, .-dispositions
	.section	.rodata
.LC36:
	.string	"/dev/null"
.LC37:
	.string	"signal"
.LC38:
	.string	"exit"
.LC39:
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
	jne	.L79
	movl	$1, %esi
	leaq	.LC36(%rip), %rax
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
.L79:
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
	jle	.L80
	movl	-8(%rbp), %eax
	andl	$127, %eax
	jmp	.L81
.L80:
	movl	-8(%rbp), %eax
	sarl	$8, %eax
	movzbl	%al, %eax
.L81:
	movl	-8(%rbp), %edx
	andl	$127, %edx
	addl	$1, %edx
	sarb	%dl
	testb	%dl, %dl
	jle	.L82
	leaq	.LC37(%rip), %rdx
	jmp	.L83
.L82:
	leaq	.LC38(%rip), %rdx
.L83:
	movq	-24(%rbp), %rsi
	movl	%eax, %ecx
	leaq	.LC39(%rip), %rax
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
	.type	default_again, @function
default_again:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	on_signal(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$0, %esi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	nop
	popq	%rbp
	ret
	.size	default_again, .-default_again
	.type	checked_bail, @function
checked_bail:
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
	jne	.L92
	movl	$3, %esi
	leaq	sort_env(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
.L92:
	movq	-16(%rbp), %rdx
	movq	-8(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	ints
	leave
	ret
	.size	checked_bail, .-checked_bail
	.type	mark, @function
mark:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$3024, %rsp
	movl	%edi, -3012(%rbp)
	movl	-3012(%rbp), %ecx
	leaq	-3000(%rbp), %rax
	movl	$3000, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	memset@PLT
	movl	-3012(%rbp), %eax
	cltq
	movzbl	-3000(%rbp,%rax), %eax
	movsbl	%al, %eax
	movl	%eax, last(%rip)
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	je	.L97
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L97:
	nop
	leave
	ret
	.size	mark, .-mark
	.type	marks, @function
marks:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movl	$1, %edi
	call	mark
	movq	-16(%rbp), %rdx
	movq	-8(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	ints
	leave
	ret
	.size	marks, .-marks
	.type	deep_mark, @function
deep_mark:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	-98304(%rsp), %r11
.LPSRL2:
	subq	$4096, %rsp
	orq	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL2
	subq	$1712, %rsp
	movl	%edi, -100004(%rbp)
	movl	-100004(%rbp), %ecx
	leaq	-100000(%rbp), %rax
	movl	$100000, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	memset@PLT
	movl	-100004(%rbp), %eax
	cltq
	movzbl	-100000(%rbp,%rax), %eax
	movsbl	%al, %eax
	movl	%eax, last(%rip)
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	je	.L103
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L103:
	nop
	leave
	ret
	.size	deep_mark, .-deep_mark
	.type	to_top, @function
to_top:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movl	$1, %esi
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
	movl	$0, %eax
	leave
	ret
	.size	to_top, .-to_top
	.type	from_comparison, @function
from_comparison:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	$2, -8(%rbp)
	movl	$1, -4(%rbp)
	movl	$1, %edi
	call	deep_mark
	leaq	-8(%rbp), %rax
	leaq	to_top(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$2, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	nop
	leave
	ret
	.size	from_comparison, .-from_comparison
	.type	to_function, @function
to_function:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$1, %edi
	call	mark
	movl	$1, %esi
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
	nop
	popq	%rbp
	ret
	.size	to_function, .-to_function
	.type	to_comparison, @function
to_comparison:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	$2, -8(%rbp)
	movl	$1, -4(%rbp)
	leaq	-8(%rbp), %rax
	leaq	marks(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$2, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$1, %esi
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
	nop
	leave
	ret
	.size	to_comparison, .-to_comparison
	.type	checked_escape, @function
checked_escape:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
	nop
	leave
	ret
	.size	checked_escape, .-checked_escape
	.type	marks_there, @function
marks_there:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edi
	call	mark
	nop
	leave
	ret
	.size	marks_there, .-marks_there
	.type	marks_and_jumps, @function
marks_and_jumps:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edi
	call	mark
	movl	$1, %esi
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
	nop
	leave
	ret
	.size	marks_and_jumps, .-marks_and_jumps
	.section	.rodata
.LC40:
	.string	"out of the handler: %d\n"
	.text
	.type	out_of_handler, @function
out_of_handler:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	checked_escape(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$1, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	movl	%eax, -4(%rbp)
	cmpl	$0, -4(%rbp)
	jne	.L114
	movl	$10, %edi
	call	raise@PLT
.L114:
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	leaq	.LC40(%rip), %rax
	movq	%rax, %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	dprintf@PLT
	nop
	leave
	ret
	.size	out_of_handler, .-out_of_handler
	.type	into_handler, @function
into_handler:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	marks_there(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	$1, %esi
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
	nop
	popq	%rbp
	ret
	.size	into_handler, .-into_handler
	.type	in_one_handler, @function
in_one_handler:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	marks_and_jumps(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	nop
	popq	%rbp
	ret
	.size	in_one_handler, .-in_one_handler
	.type	leaves, @function
leaves:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %edi
	call	exit@PLT
	.size	leaves, .-leaves
	.type	checked_back, @function
checked_back:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$5, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
	nop
	popq	%rbp
	ret
	.size	checked_back, .-checked_back
	.section	.rodata
.LC41:
	.string	"out of exit: %d\n"
	.text
	.type	out_of_exit, @function
out_of_exit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	checked_back(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	leaves(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$1, %esi
	leaq	sig_env(%rip), %rax
	movq	%rax, %rdi
	call	__sigsetjmp@PLT
	movl	%eax, -4(%rbp)
	cmpl	$0, -4(%rbp)
	jne	.L121
	movl	$10, %edi
	call	raise@PLT
.L121:
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	leaq	.LC41(%rip), %rax
	movq	%rax, %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	dprintf@PLT
	nop
	leave
	ret
	.size	out_of_exit, .-out_of_exit
#APP
	.globl on_stack
on_stack:
pushq %rbx
movq %rsp, %rbx
movq %rsi, %rsp
call *%rdi
movq %rbx, %rsp
popq %rbx
ret

#NO_APP
	.local	low_stack
	.comm	low_stack,1048576,16
	.local	to_run
	.comm	to_run,8,8
	.type	low, @function
low:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	1048576+low_stack(%rip), %rdx
	movq	to_run(%rip), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	on_stack@PLT
	nop
	popq	%rbp
	ret
	.size	low, .-low
	.section	.rodata
.LC42:
	.string	" and a 0"
.LC43:
	.string	""
.LC44:
	.string	"%s: %s %d, %.*s%s\n"
	.text
	.type	child_says, @function
child_says:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1072, %rsp
	movq	%rdi, -1064(%rbp)
	movq	%rsi, -1072(%rbp)
	movq	$0, -8(%rbp)
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	leaq	-1044(%rbp), %rax
	movl	$1000, %edx
	movl	$120, %esi
	movq	%rax, %rdi
	call	memset@PLT
	leaq	-44(%rbp), %rax
	movq	%rax, %rdi
	call	pipe@PLT
	testl	%eax, %eax
	jne	.L139
	call	fork@PLT
	movl	%eax, -12(%rbp)
	cmpl	$0, -12(%rbp)
	jne	.L126
	movl	-40(%rbp), %eax
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	movq	-1072(%rbp), %rax
	call	*%rax
	movl	$0, %edi
	call	_exit@PLT
.L126:
	movl	-40(%rbp), %eax
	movl	%eax, %edi
	call	close@PLT
	jmp	.L127
.L129:
	movq	-24(%rbp), %rax
	addq	%rax, -8(%rbp)
.L127:
	cmpq	$999, -8(%rbp)
	ja	.L128
	movl	$1000, %eax
	subq	-8(%rbp), %rax
	movq	%rax, %rdx
	leaq	-1044(%rbp), %rcx
	movq	-8(%rbp), %rax
	addq	%rax, %rcx
	movl	-44(%rbp), %eax
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	read@PLT
	movq	%rax, -24(%rbp)
	cmpq	$0, -24(%rbp)
	jg	.L129
.L128:
	movl	-44(%rbp), %eax
	movl	%eax, %edi
	call	close@PLT
	leaq	-36(%rbp), %rcx
	movl	-12(%rbp), %eax
	movl	$0, %edx
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	waitpid@PLT
	leaq	-1044(%rbp), %rax
	movl	$999, %edx
	movl	$10, %esi
	movq	%rax, %rdi
	call	memchr@PLT
	movq	%rax, -32(%rbp)
	cmpq	$0, -32(%rbp)
	je	.L130
	movq	-32(%rbp), %rax
	addq	$1, %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	jne	.L130
	leaq	.LC42(%rip), %rcx
	jmp	.L131
.L130:
	leaq	.LC43(%rip), %rcx
.L131:
	cmpq	$0, -32(%rbp)
	je	.L132
	leaq	-1044(%rbp), %rax
	movq	-32(%rbp), %rdx
	subq	%rax, %rdx
	movl	%edx, %r8d
	jmp	.L133
.L132:
	movl	$0, %r8d
.L133:
	movl	-36(%rbp), %eax
	andl	$127, %eax
	addl	$1, %eax
	sarb	%al
	testb	%al, %al
	jle	.L134
	movl	-36(%rbp), %eax
	andl	$127, %eax
	jmp	.L135
.L134:
	movl	-36(%rbp), %eax
	sarl	$8, %eax
	movzbl	%al, %eax
.L135:
	movl	-36(%rbp), %edx
	andl	$127, %edx
	addl	$1, %edx
	sarb	%dl
	testb	%dl, %dl
	jle	.L136
	leaq	.LC37(%rip), %rdx
	jmp	.L137
.L136:
	leaq	.LC38(%rip), %rdx
.L137:
	leaq	-1044(%rbp), %rdi
	movq	-1064(%rbp), %rsi
	subq	$8, %rsp
	pushq	%rcx
	movq	%rdi, %r9
	movl	%eax, %ecx
	leaq	.LC44(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$16, %rsp
	jmp	.L123
.L139:
	nop
.L123:
	leave
	ret
	.size	child_says, .-child_says
	.section	.rodata
.LC45:
	.string	"checked: %d\n"
.LC46:
	.string	"out of the sort: %d\n"
	.align 8
.LC47:
	.string	"to a function that has returned"
	.align 8
.LC48:
	.string	"to a comparison that has returned"
	.align 8
.LC49:
	.string	"from a comparison to a function that has returned"
.LC50:
	.string	"on another stack, "
	.text
	.type	checks, @function
checks:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	movl	%eax, -12(%rbp)
	cmpl	$1, -12(%rbp)
	jg	.L142
	movl	-12(%rbp), %eax
	addl	$1, %eax
	movl	%eax, %esi
	leaq	top(%rip), %rax
	movq	%rax, %rdi
	call	__longjmp_chk@PLT
.L142:
	movl	-12(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC45(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -4(%rbp)
	jmp	.L143
.L144:
	movl	-4(%rbp), %eax
	negl	%eax
	movl	%eax, %edx
	movl	-4(%rbp), %eax
	cltq
	movl	%edx, -92(%rbp,%rax,4)
	addl	$1, -4(%rbp)
.L143:
	cmpl	$19, -4(%rbp)
	jle	.L144
	movl	$0, comparisons(%rip)
	leaq	sort_env(%rip), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	movl	%eax, -12(%rbp)
	cmpl	$0, -12(%rbp)
	jne	.L145
	leaq	-92(%rbp), %rax
	leaq	checked_bail(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$20, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L146
.L145:
	movl	-12(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC46(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L146:
	leaq	to_function(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC47(%rip), %rax
	movq	%rax, %rdi
	call	child_says
	leaq	to_comparison(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC48(%rip), %rax
	movq	%rax, %rdi
	call	child_says
	leaq	from_comparison(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC49(%rip), %rax
	movq	%rax, %rdi
	call	child_says
	movl	$0, -8(%rbp)
	jmp	.L147
.L149:
	cmpl	$3, -8(%rbp)
	ja	.L148
	movl	-8(%rbp), %eax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+cases.0(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-8(%rbp), %eax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	cases.0(%rip), %rax
	movq	(%rcx,%rax), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	child_says
.L148:
	leaq	.LC50(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-8(%rbp), %eax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+cases.0(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	%rax, to_run(%rip)
	movl	-8(%rbp), %eax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	cases.0(%rip), %rax
	movq	(%rdx,%rax), %rax
	leaq	low(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	child_says
	addl	$1, -8(%rbp)
.L147:
	cmpl	$5, -8(%rbp)
	jbe	.L149
	nop
	nop
	leave
	ret
	.size	checks, .-checks
	.section	.rodata
.LC51:
	.string	"trap"
.LC52:
	.string	"store"
.LC53:
	.string	"load"
.LC54:
	.string	"proved"
.LC55:
	.string	"abort"
.LC56:
	.string	"default"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$1, %edi
	call	kept
	movl	$0, %edi
	call	kept
	movl	$12, %edi
	call	across
	movl	$3, %edi
	call	across
	call	names
	call	sort_escape
	call	sort_hops
	call	signals
	movl	$1, %edi
	call	masks
	movl	$0, %edi
	call	masks
	call	dispositions
	leaq	trap(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC51(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	store_null(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC52(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	load_null(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC53(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	proved_null(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC54(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	aborted(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC55(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	fine(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC38(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	default_again(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC56(%rip), %rax
	movq	%rax, %rdi
	call	child
	call	checks
	movl	$0, %eax
	popq	%rbp
	ret
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	numbers.1, @object
	.size	numbers.1, 44
numbers.1:
	.long	0
	.long	-1
	.long	65
	.long	1073741824
	.long	-2147483648
	.long	9
	.long	19
	.long	32
	.long	33
	.long	64
	.long	1
.LC57:
	.string	"out of a handler"
	.align 8
.LC58:
	.string	"to a handler that has returned"
	.align 8
.LC59:
	.string	"to a function that has returned, in a handler"
.LC60:
	.string	"out of a function of atexit"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	cases.0, @object
	.size	cases.0, 96
cases.0:
	.quad	.LC57
	.quad	out_of_handler
	.quad	.LC58
	.quad	into_handler
	.quad	.LC59
	.quad	in_one_handler
	.quad	.LC60
	.quad	out_of_exit
	.quad	.LC47
	.quad	to_function
	.quad	.LC48
	.quad	to_comparison
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

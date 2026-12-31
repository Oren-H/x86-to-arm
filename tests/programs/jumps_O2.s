	.file	"jumps.c"
	.text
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

#NO_APP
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
	.type	inner, @function
inner:
	movsbl	%dil, %edi
	movl	%edi, last(%rip)
	ret
	.size	inner, .-inner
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
	.type	default_again, @function
default_again:
	subq	$8, %rsp
	leaq	on_signal(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	xorl	%esi, %esi
	call	signal@PLT
	movl	$10, %edi
	addq	$8, %rsp
	jmp	raise@PLT
	.size	default_again, .-default_again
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
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"%d bytes in a handler are the same after signal %d\n"
	.text
	.p2align 4
	.type	outer, @function
outer:
	pushq	%rbx
	movl	%edi, %ebx
	movl	$12, %edi
	call	raise@PLT
	movsbl	%bl, %eax
	movl	$200000, %edx
	movl	last(%rip), %ecx
	cmpl	%ebx, %eax
	movl	$0, %eax
	leaq	.LC0(%rip), %rsi
	popq	%rbx
	cmovne	%eax, %edx
	movl	$2, %edi
	jmp	__printf_chk@PLT
	.size	outer, .-outer
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"registers: %lx %lx %lx %lx\n"
	.text
	.p2align 4
	.type	kept, @function
kept:
	subq	$232, %rsp
	movl	%edi, %esi
	movq	%rsp, %rdx
	leaq	24(%rsp), %rdi
	movq	$0, (%rsp)
	movq	$4660, 8(%rsp)
	movq	$22136, 16(%rsp)
	call	registers@PLT
	movq	16(%rsp), %r9
	movq	(%rsp), %rdx
	leaq	.LC1(%rip), %rsi
	movq	8(%rsp), %r8
	movq	%rax, %rcx
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$232, %rsp
	ret
	.size	kept, .-kept
	.section	.rodata.str1.1
.LC2:
	.string	"_setjmp %d\n"
.LC3:
	.string	"setjmp %d\n"
.LC4:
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
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %ebx
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	cmpl	$2, %ebx
	jle	.L26
	leaq	216(%rsp), %rdi
	call	setjmp@PLT
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %ebx
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%ebx, %ebx
	je	.L27
	cmpl	$1, %ebx
	je	.L28
	cmpl	$5, %ebx
	je	.L29
	movl	12(%rsp), %edx
	leaq	.LC4(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$416, %rsp
	popq	%rbx
	ret
.L27:
	leaq	216(%rsp), %rdi
	xorl	%esi, %esi
	call	__longjmp_chk@PLT
.L29:
	leaq	216(%rsp), %rdi
	movl	$6, %esi
	call	__longjmp_chk@PLT
.L28:
	leaq	216(%rsp), %rdi
	movl	$5, %esi
	call	__longjmp_chk@PLT
.L26:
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
.LC5:
	.string	"%d comparisons, stack %d:"
.LC6:
	.string	" %d"
	.text
	.p2align 4
	.type	sort_hops, @function
sort_hops:
	pushq	%r12
	xorl	%edx, %edx
	movl	$2987803337, %edi
	pushq	%rbp
	pushq	%rbx
	subq	$80, %rsp
	movq	%rsp, %rbp
	movq	%rbp, %rbx
	movq	%rbp, %rcx
	.p2align 4,,10
	.p2align 3
.L33:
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
	jne	.L33
	movq	%rbp, %rdi
	leaq	hops(%rip), %rcx
	addq	$80, %rbp
	movl	$4, %edx
	movl	$20, %esi
	leaq	.LC6(%rip), %r12
	movl	$0, sort_stack(%rip)
	movl	$0, comparisons(%rip)
	call	qsort@PLT
	movl	sort_stack(%rip), %ecx
	movl	comparisons(%rip), %edx
	xorl	%eax, %eax
	leaq	.LC5(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L34:
	movl	(%rbx), %edx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$4, %rbx
	call	__printf_chk@PLT
	cmpq	%rbp, %rbx
	jne	.L34
	movl	$10, %edi
	call	putchar@PLT
	addq	$80, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	sort_hops, .-sort_hops
	.section	.rodata.str1.1
.LC7:
	.string	"sorted?"
	.section	.rodata.str1.8
	.align 8
.LC8:
	.string	"left the sort after %d comparisons\n"
	.section	.rodata.str1.1
.LC9:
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
.L39:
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
	jne	.L39
	leaq	sort_env(%rip), %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L41
	leaq	16(%rsp), %rdi
	movl	$4, %edx
	movl	$20, %esi
	leaq	bail(%rip), %rcx
	call	qsort@PLT
	leaq	.LC7(%rip), %rdi
	call	puts@PLT
.L43:
	leaq	16(%rsp), %rdi
	movl	$4, %edx
	leaq	ints(%rip), %rcx
	movl	$20, %esi
	call	qsort@PLT
	movq	8(%rsp), %rbx
	leaq	.LC9(%rip), %rbp
	leaq	80(%rbx), %r12
	.p2align 4,,10
	.p2align 3
.L44:
	movl	(%rbx), %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$4, %rbx
	call	__printf_chk@PLT
	cmpq	%r12, %rbx
	jne	.L44
	movl	$10, %edi
	call	putchar@PLT
	addq	$96, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
.L41:
	movl	comparisons(%rip), %edx
	leaq	.LC8(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L43
	.size	sort_escape, .-sort_escape
	.p2align 4
	.type	hops, @function
hops:
	subq	$232, %rsp
	addl	$1, comparisons(%rip)
	movq	%rdi, (%rsp)
	leaq	24(%rsp), %rdi
	movq	%rsi, 8(%rsp)
	movl	$1, %esi
#APP
# 103 "programs/jumps.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	movl	$0, 20(%rsp)
	andl	$15, %eax
	orl	%eax, sort_stack(%rip)
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L50
	testb	$1, comparisons(%rip)
	jne	.L54
.L50:
	movl	20(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 20(%rsp)
	movl	20(%rsp), %edx
	xorl	%eax, %eax
	cmpl	$1, %edx
	jne	.L48
	movq	(%rsp), %rax
	movq	8(%rsp), %rcx
	movl	(%rcx), %ecx
	cmpl	%ecx, (%rax)
	setg	%al
	setl	%dl
	movzbl	%al, %eax
	movzbl	%dl, %edx
	subl	%edx, %eax
.L48:
	addq	$232, %rsp
	ret
.L54:
	leaq	24(%rsp), %rdi
	movl	$1, %esi
	call	__longjmp_chk@PLT
	.size	hops, .-hops
	.p2align 4
	.type	on_info, @function
on_info:
	pushq	%r12
	pushq	%rbp
	movq	%rsi, %rbp
	pushq	%rbx
	imull	$1000, %edi, %ebx
	cmpl	%edi, (%rsi)
	jne	.L56
	addl	$100, %ebx
.L56:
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
.LC10:
	.string	"%s:"
	.text
	.p2align 4
	.type	members, @function
members:
	pushq	%rbp
	movq	%rdi, %rdx
	movq	%rsi, %rbp
	movl	$2, %edi
	pushq	%rbx
	leaq	.LC10(%rip), %rsi
	xorl	%eax, %eax
	movl	$1, %ebx
	subq	$8, %rsp
	call	__printf_chk@PLT
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L66:
	addl	$1, %ebx
.L64:
	leal	-32(%rbx), %eax
	cmpl	$1, %eax
	jbe	.L66
	movl	%ebx, %esi
	movq	%rbp, %rdi
	call	sigismember@PLT
	subl	$1, %eax
	jne	.L62
	movl	%ebx, %edx
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L62:
	addl	$1, %ebx
	cmpl	$65, %ebx
	jne	.L64
	addq	$8, %rsp
	movl	$10, %edi
	popq	%rbx
	popq	%rbp
	jmp	putchar@PLT
	.size	members, .-members
	.p2align 4
	.type	look, @function
look:
	movl	%edi, last(%rip)
	leaq	in_handler(%rip), %rdx
	xorl	%esi, %esi
	xorl	%edi, %edi
#APP
# 218 "programs/jumps.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	andl	$15, %eax
	movl	%eax, handler_stack(%rip)
	jmp	sigprocmask@PLT
	.size	look, .-look
	.section	.rodata.str1.1
.LC11:
	.string	"signal"
.LC12:
	.string	"exit"
.LC13:
	.string	"/dev/null"
.LC14:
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
	jne	.L69
	movl	$1, %esi
	leaq	.LC13(%rip), %rdi
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	call	*%rbp
	xorl	%edi, %edi
	call	_exit@PLT
.L69:
	xorl	%edx, %edx
	leaq	12(%rsp), %rsi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	12(%rsp), %r8d
	movl	%r8d, %edx
	andl	$127, %edx
	addl	$1, %edx
	subb	$1, %dl
	jle	.L70
	andl	$127, %r8d
	leaq	.LC11(%rip), %rcx
.L71:
	movq	%rbx, %rdx
	leaq	.LC14(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$24, %rsp
	popq	%rbx
	popq	%rbp
	ret
.L70:
	movl	%r8d, %eax
	leaq	.LC12(%rip), %rcx
	movzbl	%ah, %eax
	movl	%eax, %r8d
	jmp	.L71
	.size	child, .-child
	.p2align 4
	.type	to_comparison, @function
to_comparison:
	subq	$24, %rsp
	movl	$4, %edx
	movl	$2, %esi
	movabsq	$4294967298, %rax
	leaq	8(%rsp), %rdi
	leaq	marks(%rip), %rcx
	movq	%rax, 8(%rsp)
	call	qsort@PLT
	movl	$1, %esi
	leaq	top(%rip), %rdi
	call	__longjmp_chk@PLT
	addq	$24, %rsp
	ret
	.size	to_comparison, .-to_comparison
	.p2align 4
	.type	checked_bail, @function
checked_bail:
	pushq	%rbp
	movq	%rdi, %rbp
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$8, %rsp
	movl	comparisons(%rip), %eax
	addl	$1, %eax
	movl	%eax, comparisons(%rip)
	cmpl	$7, %eax
	je	.L78
.L76:
	movl	(%rbx), %eax
	cmpl	%eax, 0(%rbp)
	setg	%al
	setl	%dl
	addq	$8, %rsp
	movzbl	%al, %eax
	movzbl	%dl, %edx
	popq	%rbx
	popq	%rbp
	subl	%edx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L78:
	movl	$3, %esi
	leaq	sort_env(%rip), %rdi
	call	__longjmp_chk@PLT
	jmp	.L76
	.size	checked_bail, .-checked_bail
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
	jmp	.L81
	.p2align 4,,10
	.p2align 3
.L80:
	addl	$2, %eax
.L81:
	cmpl	%edx, %eax
	jne	.L80
	leal	100(%rax), %esi
	leaq	top(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	depth, .-depth
	.section	.rodata.str1.1
.LC15:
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
	jne	.L89
	movl	12(%rsp), %esi
	xorl	%edi, %edi
	movl	$7, 28(%rsp)
	call	depth
.L89:
	movl	28(%rsp), %ecx
	movl	%eax, %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC15(%rip), %rsi
	call	__printf_chk@PLT
	addq	$40, %rsp
	ret
	.size	across, .-across
	.section	.rodata.str1.1
.LC16:
	.string	"%d\n"
.LC17:
	.string	"%d %d\n"
.LC18:
	.string	"%d %x\n"
.LC19:
	.string	"%d %x %d\n"
.LC20:
	.string	"%d %d %d %x\n"
.LC21:
	.string	"blocked: %d %d\n"
.LC22:
	.string	"pending: %d\n"
.LC23:
	.string	"delivered: %d\n"
.LC24:
	.string	"not here"
.LC25:
	.string	"escaped"
.LC26:
	.string	"escaped again"
.LC27:
	.string	"held: %d\n"
.LC28:
	.string	"escaped without the mask"
.LC29:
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
	leaq	.LC16(%rip), %rbx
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
	leaq	.LC17(%rip), %rsi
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
	leaq	.LC18(%rip), %rsi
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
	leaq	.LC19(%rip), %rbx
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
	leaq	.LC20(%rip), %rsi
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
	leaq	.LC21(%rip), %rsi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	sigpending@PLT
	movl	$10, %esi
	movq	%rbx, %rdi
	call	sigismember@PLT
	leaq	.LC22(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	call	sigprocmask@PLT
	movl	seen(%rip), %edx
	leaq	.LC23(%rip), %rsi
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
	jne	.L93
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC24(%rip), %rdi
	call	puts@PLT
.L94:
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	je	.L104
	leaq	.LC26(%rip), %rdi
	call	puts@PLT
.L97:
	xorl	%esi, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L99
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC24(%rip), %rdi
	call	puts@PLT
.L101:
	leaq	on_signal(%rip), %rsi
	movl	$10, %edi
	movq	%rsp, %rbx
	call	signal@PLT
	movl	$10, %edi
	movl	$0, seen(%rip)
	call	raise@PLT
	movl	seen(%rip), %edx
	leaq	.LC27(%rip), %rsi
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
	leaq	.LC29(%rip), %rsi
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
.L104:
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC24(%rip), %rdi
	call	puts@PLT
	jmp	.L97
.L93:
	leaq	.LC25(%rip), %rdi
	call	puts@PLT
	jmp	.L94
.L99:
	leaq	.LC28(%rip), %rdi
	call	puts@PLT
	jmp	.L101
	.size	signals, .-signals
	.section	.rodata.str1.1
.LC30:
	.string	"signal %d: %d %d"
.LC31:
	.string	" %d %x"
.LC32:
	.string	", %d %d"
.LC33:
	.string	" %d %d %x"
.LC34:
	.string	", %d %d %d\n"
.LC35:
	.string	"asked for"
.LC36:
	.string	"in the handler"
.LC37:
	.string	"stack %d\n"
	.text
	.p2align 4
	.type	dispositions, @function
dispositions:
	pushq	%r15
	xorl	%eax, %eax
	movl	$18, %ecx
	movl	$12, %esi
	pushq	%r14
	leaq	look(%rip), %r14
	pushq	%r13
	pushq	%r12
	leaq	numbers.0(%rip), %r12
	pushq	%rbp
	pushq	%rbx
	subq	$328, %rsp
	leaq	24(%rsp), %rbx
	movq	%r14, 16(%rsp)
	leaq	168(%rsp), %r13
	movq	%rbx, %rdi
	rep stosq
	movq	%rbx, %rdi
	movl	$1073741824, 152(%rsp)
	call	sigaddset@PLT
	movq	%rbx, %rdi
	movl	$50, %esi
	call	sigaddset@PLT
	call	__errno_location@PLT
	movq	%rax, %rbx
	leaq	16(%rsp), %rax
	movq	%rax, 8(%rsp)
	jmp	.L108
	.p2align 4,,10
	.p2align 3
.L107:
	movl	$0, (%rbx)
	xorl	%esi, %esi
	movl	%ebp, %edi
	call	signal@PLT
	xorl	%ecx, %ecx
	movl	(%rbx), %r8d
	movl	$2, %edi
	cmpq	%r14, %rax
	leaq	.LC34(%rip), %rsi
	sete	%cl
	xorl	%edx, %edx
	cmpq	$-1, %rax
	sete	%dl
	xorl	%eax, %eax
	addq	$4, %r12
	call	__printf_chk@PLT
	leaq	44+numbers.0(%rip), %rax
	cmpq	%rax, %r12
	je	.L111
.L108:
	movl	(%r12), %ebp
	movl	$0, (%rbx)
	xorl	%esi, %esi
	movq	%r13, %rdx
	movl	%ebp, %edi
	call	sigaction@PLT
	movl	(%rbx), %r8d
	movl	%ebp, %edx
	movl	$2, %edi
	movl	%eax, %r15d
	movl	%eax, %ecx
	leaq	.LC30(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%r15d, %r15d
	je	.L112
.L106:
	movl	$0, (%rbx)
	movq	8(%rsp), %rsi
	xorl	%edx, %edx
	movl	%ebp, %edi
	call	sigaction@PLT
	movl	(%rbx), %ecx
	movl	$2, %edi
	leaq	.LC32(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movq	%r13, %rdx
	movl	%ebp, %edi
	call	sigaction@PLT
	testl	%eax, %eax
	jne	.L107
	movq	168(%rsp), %rax
	xorl	%ecx, %ecx
	movl	304(%rsp), %r8d
	leaq	.LC33(%rip), %rsi
	movl	$2, %edi
	cmpq	%r14, %rax
	sete	%cl
	xorl	%edx, %edx
	testq	%rax, %rax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L107
	.p2align 4,,10
	.p2align 3
.L112:
	xorl	%edx, %edx
	movl	304(%rsp), %ecx
	movl	$2, %edi
	cmpq	$0, 168(%rsp)
	sete	%dl
	leaq	.LC31(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L106
	.p2align 4,,10
	.p2align 3
.L111:
	movq	8(%rsp), %r15
	xorl	%edx, %edx
	movl	$10, %edi
	leaq	.LC18(%rip), %rbp
	leaq	.LC36(%rip), %r12
	movq	%r15, %rsi
	call	sigaction@PLT
	movq	%r13, %rdx
	xorl	%esi, %esi
	movl	$10, %edi
	call	sigaction@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	cmpq	%r14, 168(%rsp)
	movl	304(%rsp), %ecx
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	176(%rsp), %r10
	leaq	.LC35(%rip), %r9
	movq	%r10, %rsi
	movq	%r9, %rdi
	movq	%r10, 8(%rsp)
	call	members
	movl	$10, %edi
	call	raise@PLT
	leaq	in_handler(%rip), %r8
	movq	%r12, %rdi
	movq	%r8, %rsi
	call	members
	movl	handler_stack(%rip), %edx
	leaq	.LC37(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	%r14, %rsi
	movl	$60, %edi
	call	signal@PLT
	movq	%r13, %rdx
	xorl	%esi, %esi
	movl	$60, %edi
	call	sigaction@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	cmpq	%r14, 168(%rsp)
	movl	304(%rsp), %ecx
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC35(%rip), %r9
	movq	8(%rsp), %rsi
	movq	%r9, %rdi
	call	members
	movl	$60, %edi
	call	raise@PLT
	movl	last(%rip), %edx
	leaq	.LC16(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	leaq	in_handler(%rip), %r8
	movq	%r12, %rdi
	movq	%r8, %rsi
	call	members
	movl	$0, (%rbx)
	movl	$10, %edi
	movq	$-1, %rsi
	call	signal@PLT
	movl	(%rbx), %ecx
	xorl	%edx, %edx
	leaq	.LC17(%rip), %rsi
	cmpq	$-1, %rax
	movl	$2, %edi
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r13, %rdx
	movq	%r15, %rsi
	movl	$10, %edi
	leaq	on_signal(%rip), %rax
	movl	$0, 152(%rsp)
	movq	%rax, 16(%rsp)
	call	sigaction@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	cmpq	%r14, 168(%rsp)
	movl	304(%rsp), %ecx
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	outer(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	leaq	inner(%rip), %rsi
	movl	$12, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	addq	$328, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.size	dispositions, .-dispositions
	.section	.rodata.str1.1
.LC38:
	.string	" and a 0"
.LC39:
	.string	""
.LC40:
	.string	"%s: %s %d, %.*s%s\n"
	.text
	.p2align 4
	.type	child_says, @function
child_says:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	movq	%rdi, %r13
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$1032, %rsp
	movq	stdout(%rip), %rdi
	leaq	24(%rsp), %rbp
	call	fflush@PLT
	movl	$125, %ecx
	movq	%rbp, %rdi
	movabsq	$8680820740569200760, %rax
	rep stosq
	leaq	16(%rsp), %rdi
	call	pipe@PLT
	testl	%eax, %eax
	je	.L127
.L113:
	addq	$1032, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L127:
	movl	%eax, %r12d
	call	fork@PLT
	movl	%eax, %r15d
	testl	%eax, %eax
	jne	.L115
	movl	20(%rsp), %edi
	movl	$2, %esi
	call	dup2@PLT
	call	*%rbx
	xorl	%edi, %edi
	call	_exit@PLT
.L115:
	movl	20(%rsp), %edi
	xorl	%ebx, %ebx
	movl	$1000, %r14d
	call	close@PLT
	jmp	.L116
	.p2align 4,,10
	.p2align 3
.L118:
	addq	%rax, %rbx
	cmpq	$999, %rbx
	ja	.L117
.L116:
	movq	%r14, %rdx
	movl	16(%rsp), %edi
	leaq	0(%rbp,%rbx), %rsi
	subq	%rbx, %rdx
	movq	%rdx, %rcx
	call	__read_chk@PLT
	testq	%rax, %rax
	jg	.L118
.L117:
	movl	16(%rsp), %edi
	call	close@PLT
	leaq	12(%rsp), %rsi
	xorl	%edx, %edx
	movl	%r15d, %edi
	call	waitpid@PLT
	movl	$999, %edx
	movl	$10, %esi
	movq	%rbp, %rdi
	call	memchr@PLT
	leaq	.LC39(%rip), %rcx
	testq	%rax, %rax
	je	.L119
	cmpb	$0, 1(%rax)
	leaq	.LC38(%rip), %rdx
	movl	%eax, %r12d
	cmove	%rdx, %rcx
	subl	%ebp, %r12d
.L119:
	movl	12(%rsp), %r8d
	movl	%r8d, %edx
	andl	$127, %edx
	addl	$1, %edx
	subb	$1, %dl
	jle	.L121
	andl	$127, %r8d
	leaq	.LC11(%rip), %rax
.L122:
	pushq	%rcx
	movq	%r13, %rdx
	movq	%rax, %rcx
	movl	%r12d, %r9d
	pushq	%rbp
	leaq	.LC40(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	popq	%rax
	popq	%rdx
	jmp	.L113
.L121:
	movl	%r8d, %eax
	movzbl	%ah, %eax
	movl	%eax, %r8d
	leaq	.LC12(%rip), %rax
	jmp	.L122
	.size	child_says, .-child_says
	.section	.rodata.str1.1
.LC41:
	.string	"checked: %d\n"
	.section	.rodata.str1.8
	.align 8
.LC42:
	.string	"to a function that has returned"
	.section	.rodata.str1.1
.LC43:
	.string	"out of the sort: %d\n"
	.section	.rodata.str1.8
	.align 8
.LC44:
	.string	"to a comparison that has returned"
	.text
	.p2align 4
	.type	checks, @function
checks:
	pushq	%rbx
	leaq	top(%rip), %rdi
	subq	$80, %rsp
	call	_setjmp@PLT
	movl	%eax, %ebx
	cmpl	$1, %eax
	jg	.L132
	leal	1(%rax), %esi
	leaq	top(%rip), %rdi
	call	__longjmp_chk@PLT
.L132:
	movl	%ebx, %edx
	leaq	.LC41(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L131:
	movl	%eax, %ecx
	movslq	%eax, %rdx
	addl	$1, %eax
	negl	%ecx
	movl	%ecx, (%rsp,%rdx,4)
	cmpl	$20, %eax
	jne	.L131
	leaq	sort_env(%rip), %rdi
	movl	$0, comparisons(%rip)
	call	_setjmp@PLT
	testl	%eax, %eax
	je	.L140
	movl	%eax, %edx
	leaq	.LC43(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L135:
	leaq	to_function(%rip), %rsi
	leaq	.LC42(%rip), %rdi
	call	child_says
	leaq	to_comparison(%rip), %rsi
	leaq	.LC44(%rip), %rdi
	call	child_says
	addq	$80, %rsp
	popq	%rbx
	ret
.L140:
	movq	%rsp, %rdi
	movl	$4, %edx
	movl	$20, %esi
	leaq	checked_bail(%rip), %rcx
	call	qsort@PLT
	leaq	.LC7(%rip), %rdi
	call	puts@PLT
	jmp	.L135
	.size	checks, .-checks
	.p2align 4
	.type	bail, @function
bail:
	movl	comparisons(%rip), %eax
	addl	$1, %eax
	movl	%eax, comparisons(%rip)
	cmpl	$7, %eax
	je	.L146
	movl	(%rsi), %eax
	cmpl	%eax, (%rdi)
	setg	%al
	setl	%dl
	movzbl	%dl, %edx
	movzbl	%al, %eax
	subl	%edx, %eax
	ret
.L146:
	pushq	%rax
	movl	$1, %esi
	leaq	sort_env(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	bail, .-bail
	.p2align 4
	.type	mark.constprop.0, @function
mark.constprop.0:
	subq	$3016, %rsp
	movl	$375, %ecx
	movabsq	$72340172838076673, %rax
	movl	$1, last(%rip)
	leaq	8(%rsp), %rdx
	movq	%rdx, %rdi
	rep stosq
	leaq	top(%rip), %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L152
	addq	$3016, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L152:
	leaq	.LC24(%rip), %rdi
	call	puts@PLT
	addq	$3016, %rsp
	ret
	.size	mark.constprop.0, .-mark.constprop.0
	.p2align 4
	.type	to_function, @function
to_function:
	subq	$8, %rsp
	call	mark.constprop.0
	movl	$1, %esi
	leaq	top(%rip), %rdi
	addq	$8, %rsp
	jmp	__longjmp_chk@PLT
	.size	to_function, .-to_function
	.p2align 4
	.type	marks, @function
marks:
	pushq	%rbp
	movq	%rdi, %rbp
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$8, %rsp
	call	mark.constprop.0
	movl	(%rbx), %eax
	cmpl	%eax, 0(%rbp)
	setg	%al
	setl	%dl
	addq	$8, %rsp
	movzbl	%al, %eax
	movzbl	%dl, %edx
	popq	%rbx
	popq	%rbp
	subl	%edx, %eax
	ret
	.size	marks, .-marks
	.section	.rodata.str1.1
.LC45:
	.string	"mask saved"
.LC46:
	.string	"mask not saved"
	.text
	.p2align 4
	.type	masks, @function
masks:
	pushq	%r14
	movl	%edi, %r14d
	pushq	%rbx
	subq	$488, %rsp
	leaq	280(%rsp), %rbx
	movl	%edi, 12(%rsp)
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	movl	$12, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movl	$40, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movl	$60, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	xorl	%edx, %edx
	call	sigprocmask@PLT
	movl	%r14d, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	je	.L163
.L159:
	leaq	24(%rsp), %rbx
	xorl	%esi, %esi
	movl	$2, %edi
	movq	%rbx, %rdx
	call	sigprocmask@PLT
	movl	12(%rsp), %eax
	leaq	.LC46(%rip), %rdi
	movq	%rbx, %rsi
	leaq	152(%rsp), %rbx
	testl	%eax, %eax
	leaq	.LC45(%rip), %rax
	cmovne	%rax, %rdi
	call	members
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	movq	%rbx, %rsi
	xorl	%edx, %edx
	movl	$2, %edi
	call	sigprocmask@PLT
	addq	$488, %rsp
	popq	%rbx
	popq	%r14
	ret
.L163:
	leaq	152(%rsp), %rbx
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	movl	$10, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movl	$60, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	xorl	%edx, %edx
	call	sigprocmask@PLT
	leaq	280(%rsp), %rdi
	movl	$1, %esi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L159
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	masks, .-masks
	.section	.rodata.str1.1
.LC47:
	.string	"trap"
.LC48:
	.string	"store"
.LC49:
	.string	"load"
.LC50:
	.string	"proved"
.LC51:
	.string	"abort"
.LC52:
	.string	"default"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	subq	$8, %rsp
	movl	$1, %edi
	call	kept
	xorl	%edi, %edi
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
	xorl	%edi, %edi
	call	masks
	call	dispositions
	leaq	trap(%rip), %rsi
	leaq	.LC47(%rip), %rdi
	call	child
	leaq	store_null(%rip), %rsi
	leaq	.LC48(%rip), %rdi
	call	child
	leaq	load_null(%rip), %rsi
	leaq	.LC49(%rip), %rdi
	call	child
	leaq	proved_null(%rip), %rsi
	leaq	.LC50(%rip), %rdi
	call	child
	leaq	aborted(%rip), %rsi
	leaq	.LC51(%rip), %rdi
	call	child
	leaq	fine(%rip), %rsi
	leaq	.LC12(%rip), %rdi
	call	child
	leaq	default_again(%rip), %rsi
	leaq	.LC52(%rip), %rdi
	call	child
	call	checks
	xorl	%eax, %eax
	addq	$8, %rsp
	ret
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	numbers.0, @object
	.size	numbers.0, 44
numbers.0:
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
	.local	handler_stack
	.comm	handler_stack,4,4
	.local	in_handler
	.comm	in_handler,128,32
	.local	sort_stack
	.comm	sort_stack,4,4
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

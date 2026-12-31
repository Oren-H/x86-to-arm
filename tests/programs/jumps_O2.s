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
	.type	in_one_handler, @function
in_one_handler:
	subq	$8, %rsp
	movl	$10, %edi
	leaq	marks_and_jumps(%rip), %rsi
	call	signal@PLT
	movl	$10, %edi
	addq	$8, %rsp
	jmp	raise@PLT
	.size	in_one_handler, .-in_one_handler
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
	jle	.L28
	leaq	216(%rsp), %rdi
	call	setjmp@PLT
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %ebx
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%ebx, %ebx
	je	.L29
	cmpl	$1, %ebx
	je	.L30
	cmpl	$5, %ebx
	je	.L31
	movl	12(%rsp), %edx
	leaq	.LC4(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$416, %rsp
	popq	%rbx
	ret
.L29:
	leaq	216(%rsp), %rdi
	xorl	%esi, %esi
	call	__longjmp_chk@PLT
.L31:
	leaq	216(%rsp), %rdi
	movl	$6, %esi
	call	__longjmp_chk@PLT
.L30:
	leaq	216(%rsp), %rdi
	movl	$5, %esi
	call	__longjmp_chk@PLT
.L28:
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
.L35:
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
	jne	.L35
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
.L36:
	movl	(%rbx), %edx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$4, %rbx
	call	__printf_chk@PLT
	cmpq	%rbp, %rbx
	jne	.L36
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
.L41:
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
	jne	.L41
	leaq	sort_env(%rip), %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L43
	leaq	16(%rsp), %rdi
	movl	$4, %edx
	movl	$20, %esi
	leaq	bail(%rip), %rcx
	call	qsort@PLT
	leaq	.LC7(%rip), %rdi
	call	puts@PLT
.L45:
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
.L46:
	movl	(%rbx), %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$4, %rbx
	call	__printf_chk@PLT
	cmpq	%r12, %rbx
	jne	.L46
	movl	$10, %edi
	call	putchar@PLT
	addq	$96, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
.L43:
	movl	comparisons(%rip), %edx
	leaq	.LC8(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L45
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
	jne	.L52
	testb	$1, comparisons(%rip)
	jne	.L56
.L52:
	movl	20(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 20(%rsp)
	movl	20(%rsp), %edx
	xorl	%eax, %eax
	cmpl	$1, %edx
	jne	.L50
	movq	(%rsp), %rax
	movq	8(%rsp), %rcx
	movl	(%rcx), %ecx
	cmpl	%ecx, (%rax)
	setg	%al
	setl	%dl
	movzbl	%al, %eax
	movzbl	%dl, %edx
	subl	%edx, %eax
.L50:
	addq	$232, %rsp
	ret
.L56:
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
	jne	.L58
	addl	$100, %ebx
.L58:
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
	jmp	.L66
	.p2align 4,,10
	.p2align 3
.L68:
	addl	$1, %ebx
.L66:
	leal	-32(%rbx), %eax
	cmpl	$1, %eax
	jbe	.L68
	movl	%ebx, %esi
	movq	%rbp, %rdi
	call	sigismember@PLT
	subl	$1, %eax
	jne	.L64
	movl	%ebx, %edx
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L64:
	addl	$1, %ebx
	cmpl	$65, %ebx
	jne	.L66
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
	jne	.L71
	movl	$1, %esi
	leaq	.LC13(%rip), %rdi
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	call	*%rbp
	xorl	%edi, %edi
	call	_exit@PLT
.L71:
	xorl	%edx, %edx
	leaq	12(%rsp), %rsi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	12(%rsp), %r8d
	movl	%r8d, %edx
	andl	$127, %edx
	addl	$1, %edx
	subb	$1, %dl
	jle	.L72
	andl	$127, %r8d
	leaq	.LC11(%rip), %rcx
.L73:
	movq	%rbx, %rdx
	leaq	.LC14(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$24, %rsp
	popq	%rbx
	popq	%rbp
	ret
.L72:
	movl	%r8d, %eax
	leaq	.LC12(%rip), %rcx
	movzbl	%ah, %eax
	movl	%eax, %r8d
	jmp	.L73
	.size	child, .-child
	.p2align 4
	.type	to_top, @function
to_top:
	subq	$8, %rsp
	movl	$1, %esi
	leaq	top(%rip), %rdi
	call	__longjmp_chk@PLT
	xorl	%eax, %eax
	addq	$8, %rsp
	ret
	.size	to_top, .-to_top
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
	je	.L82
.L80:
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
.L82:
	movl	$3, %esi
	leaq	sort_env(%rip), %rdi
	call	__longjmp_chk@PLT
	jmp	.L80
	.size	checked_bail, .-checked_bail
	.p2align 4
	.type	checked_back, @function
checked_back:
	movl	$5, %esi
	leaq	sig_env(%rip), %rdi
	jmp	__longjmp_chk@PLT
	.size	checked_back, .-checked_back
	.p2align 4
	.type	into_handler, @function
into_handler:
	subq	$8, %rsp
	leaq	marks_there(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	$1, %esi
	leaq	top(%rip), %rdi
	addq	$8, %rsp
	jmp	__longjmp_chk@PLT
	.size	into_handler, .-into_handler
	.p2align 4
	.type	checked_escape, @function
checked_escape:
	movl	%edi, %esi
	leaq	sig_env(%rip), %rdi
	jmp	__longjmp_chk@PLT
	.size	checked_escape, .-checked_escape
	.p2align 4
	.type	low, @function
low:
	movq	to_run(%rip), %rdi
	leaq	1048576+low_stack(%rip), %rsi
	jmp	on_stack@PLT
	.size	low, .-low
	.p2align 4
	.type	leaves, @function
leaves:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	call	exit@PLT
	.size	leaves, .-leaves
	.section	.rodata.str1.1
.LC15:
	.string	"out of the handler: %d\n"
	.text
	.p2align 4
	.type	out_of_handler, @function
out_of_handler:
	pushq	%rbx
	leaq	checked_escape(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L94
.L92:
	movl	%ebx, %ecx
	leaq	.LC15(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__dprintf_chk@PLT
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L94:
	movl	$10, %edi
	call	raise@PLT
	jmp	.L92
	.size	out_of_handler, .-out_of_handler
	.section	.rodata.str1.1
.LC16:
	.string	"out of exit: %d\n"
	.text
	.p2align 4
	.type	out_of_exit, @function
out_of_exit:
	pushq	%rbx
	leaq	checked_back(%rip), %rdi
	call	atexit@PLT
	leaq	leaves(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L99
.L97:
	movl	%ebx, %ecx
	leaq	.LC16(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__dprintf_chk@PLT
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L99:
	movl	$10, %edi
	call	raise@PLT
	jmp	.L97
	.size	out_of_exit, .-out_of_exit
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
	jmp	.L102
	.p2align 4,,10
	.p2align 3
.L101:
	addl	$2, %eax
.L102:
	cmpl	%edx, %eax
	jne	.L101
	leal	100(%rax), %esi
	leaq	top(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	depth, .-depth
	.section	.rodata.str1.1
.LC17:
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
	jne	.L110
	movl	12(%rsp), %esi
	xorl	%edi, %edi
	movl	$7, 28(%rsp)
	call	depth
.L110:
	movl	28(%rsp), %ecx
	movl	%eax, %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC17(%rip), %rsi
	call	__printf_chk@PLT
	addq	$40, %rsp
	ret
	.size	across, .-across
	.section	.rodata.str1.1
.LC18:
	.string	"not here"
	.text
	.p2align 4
	.type	mark, @function
mark:
	movzbl	%dil, %eax
	subq	$3016, %rsp
	movl	%edi, %edx
	movabsq	$72340172838076673, %rcx
	imulq	%rcx, %rax
	leaq	8(%rsp), %rsi
	movl	$375, %ecx
	movsbl	%dl, %edx
	movq	%rsi, %rdi
	movl	%edx, last(%rip)
	rep stosq
	leaq	top(%rip), %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L119
	addq	$3016, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L119:
	leaq	.LC18(%rip), %rdi
	call	puts@PLT
	addq	$3016, %rsp
	ret
	.size	mark, .-mark
	.p2align 4
	.type	marks, @function
marks:
	pushq	%rbp
	movq	%rdi, %rbp
	movl	$1, %edi
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$8, %rsp
	call	mark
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
	.p2align 4
	.type	marks_there, @function
marks_there:
	jmp	mark
	.size	marks_there, .-marks_there
	.p2align 4
	.type	to_function, @function
to_function:
	subq	$8, %rsp
	movl	$1, %edi
	call	mark
	movl	$1, %esi
	leaq	top(%rip), %rdi
	addq	$8, %rsp
	jmp	__longjmp_chk@PLT
	.size	to_function, .-to_function
	.p2align 4
	.type	marks_and_jumps, @function
marks_and_jumps:
	subq	$8, %rsp
	call	mark
	movl	$1, %esi
	leaq	top(%rip), %rdi
	addq	$8, %rsp
	jmp	__longjmp_chk@PLT
	.size	marks_and_jumps, .-marks_and_jumps
	.section	.rodata.str1.1
.LC19:
	.string	"%d\n"
.LC20:
	.string	"%d %d\n"
.LC21:
	.string	"%d %x\n"
.LC22:
	.string	"%d %x %d\n"
.LC23:
	.string	"%d %d %d %x\n"
.LC24:
	.string	"blocked: %d %d\n"
.LC25:
	.string	"pending: %d\n"
.LC26:
	.string	"delivered: %d\n"
.LC27:
	.string	"escaped"
.LC28:
	.string	"escaped again"
.LC29:
	.string	"held: %d\n"
.LC30:
	.string	"escaped without the mask"
.LC31:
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
	leaq	.LC19(%rip), %rbx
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
	leaq	.LC20(%rip), %rsi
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
	leaq	.LC21(%rip), %rsi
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
	leaq	.LC22(%rip), %rbx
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
	leaq	.LC23(%rip), %rsi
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
	leaq	.LC24(%rip), %rsi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	sigpending@PLT
	movl	$10, %esi
	movq	%rbx, %rdi
	call	sigismember@PLT
	leaq	.LC25(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	call	sigprocmask@PLT
	movl	seen(%rip), %edx
	leaq	.LC26(%rip), %rsi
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
	jne	.L129
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC18(%rip), %rdi
	call	puts@PLT
.L130:
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	je	.L140
	leaq	.LC28(%rip), %rdi
	call	puts@PLT
.L133:
	xorl	%esi, %esi
	leaq	sig_env(%rip), %rdi
	call	__sigsetjmp@PLT
	testl	%eax, %eax
	jne	.L135
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC18(%rip), %rdi
	call	puts@PLT
.L137:
	leaq	on_signal(%rip), %rsi
	movl	$10, %edi
	movq	%rsp, %rbx
	call	signal@PLT
	movl	$10, %edi
	movl	$0, seen(%rip)
	call	raise@PLT
	movl	seen(%rip), %edx
	leaq	.LC29(%rip), %rsi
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
	leaq	.LC31(%rip), %rsi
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
.L140:
	movl	$10, %edi
	call	raise@PLT
	leaq	.LC18(%rip), %rdi
	call	puts@PLT
	jmp	.L133
.L129:
	leaq	.LC27(%rip), %rdi
	call	puts@PLT
	jmp	.L130
.L135:
	leaq	.LC30(%rip), %rdi
	call	puts@PLT
	jmp	.L137
	.size	signals, .-signals
	.section	.rodata.str1.1
.LC32:
	.string	"signal %d: %d %d"
.LC33:
	.string	" %d %x"
.LC34:
	.string	", %d %d"
.LC35:
	.string	" %d %d %x"
.LC36:
	.string	", %d %d %d\n"
.LC37:
	.string	"asked for"
.LC38:
	.string	"in the handler"
.LC39:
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
	leaq	numbers.1(%rip), %r12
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
	jmp	.L144
	.p2align 4,,10
	.p2align 3
.L143:
	movl	$0, (%rbx)
	xorl	%esi, %esi
	movl	%ebp, %edi
	call	signal@PLT
	xorl	%ecx, %ecx
	movl	(%rbx), %r8d
	movl	$2, %edi
	cmpq	%r14, %rax
	leaq	.LC36(%rip), %rsi
	sete	%cl
	xorl	%edx, %edx
	cmpq	$-1, %rax
	sete	%dl
	xorl	%eax, %eax
	addq	$4, %r12
	call	__printf_chk@PLT
	leaq	44+numbers.1(%rip), %rax
	cmpq	%rax, %r12
	je	.L147
.L144:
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
	leaq	.LC32(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%r15d, %r15d
	je	.L148
.L142:
	movl	$0, (%rbx)
	movq	8(%rsp), %rsi
	xorl	%edx, %edx
	movl	%ebp, %edi
	call	sigaction@PLT
	movl	(%rbx), %ecx
	movl	$2, %edi
	leaq	.LC34(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movq	%r13, %rdx
	movl	%ebp, %edi
	call	sigaction@PLT
	testl	%eax, %eax
	jne	.L143
	movq	168(%rsp), %rax
	xorl	%ecx, %ecx
	movl	304(%rsp), %r8d
	leaq	.LC35(%rip), %rsi
	movl	$2, %edi
	cmpq	%r14, %rax
	sete	%cl
	xorl	%edx, %edx
	testq	%rax, %rax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L148:
	xorl	%edx, %edx
	movl	304(%rsp), %ecx
	movl	$2, %edi
	cmpq	$0, 168(%rsp)
	sete	%dl
	leaq	.LC33(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L142
	.p2align 4,,10
	.p2align 3
.L147:
	movq	8(%rsp), %r15
	xorl	%edx, %edx
	movl	$10, %edi
	leaq	.LC21(%rip), %rbp
	leaq	.LC38(%rip), %r12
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
	leaq	.LC37(%rip), %r9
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
	leaq	.LC39(%rip), %rsi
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
	leaq	.LC37(%rip), %r9
	movq	8(%rsp), %rsi
	movq	%r9, %rdi
	call	members
	movl	$60, %edi
	call	raise@PLT
	movl	last(%rip), %edx
	leaq	.LC19(%rip), %rsi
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
	leaq	.LC20(%rip), %rsi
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
.LC40:
	.string	" and a 0"
.LC41:
	.string	""
.LC42:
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
	je	.L163
.L149:
	addq	$1032, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L163:
	movl	%eax, %r12d
	call	fork@PLT
	movl	%eax, %r15d
	testl	%eax, %eax
	jne	.L151
	movl	20(%rsp), %edi
	movl	$2, %esi
	call	dup2@PLT
	call	*%rbx
	xorl	%edi, %edi
	call	_exit@PLT
	.p2align 4,,10
	.p2align 3
.L151:
	movl	20(%rsp), %edi
	xorl	%ebx, %ebx
	movl	$1000, %r14d
	call	close@PLT
	jmp	.L152
	.p2align 4,,10
	.p2align 3
.L154:
	addq	%rax, %rbx
	cmpq	$999, %rbx
	ja	.L153
.L152:
	movq	%r14, %rdx
	movl	16(%rsp), %edi
	leaq	0(%rbp,%rbx), %rsi
	subq	%rbx, %rdx
	movq	%rdx, %rcx
	call	__read_chk@PLT
	testq	%rax, %rax
	jg	.L154
.L153:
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
	leaq	.LC41(%rip), %rcx
	testq	%rax, %rax
	je	.L155
	cmpb	$0, 1(%rax)
	leaq	.LC40(%rip), %rdx
	movl	%eax, %r12d
	cmove	%rdx, %rcx
	subl	%ebp, %r12d
.L155:
	movl	12(%rsp), %edx
	leaq	.LC12(%rip), %rsi
	movl	%edx, %eax
	movzbl	%dh, %ebx
	andl	$127, %eax
	movl	%ebx, %r8d
	addl	$1, %eax
	cmpb	$1, %al
	jle	.L158
	andl	$127, %edx
	leaq	.LC11(%rip), %rsi
	movl	%edx, %r8d
.L158:
	pushq	%rcx
	movq	%r13, %rdx
	movq	%rsi, %rcx
	movl	%r12d, %r9d
	pushq	%rbp
	leaq	.LC42(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	popq	%rax
	popq	%rdx
	jmp	.L149
	.size	child_says, .-child_says
	.section	.rodata.str1.1
.LC43:
	.string	"checked: %d\n"
	.section	.rodata.str1.8
	.align 8
.LC44:
	.string	"to a function that has returned"
	.section	.rodata.str1.1
.LC45:
	.string	"out of the sort: %d\n"
	.section	.rodata.str1.8
	.align 8
.LC46:
	.string	"to a comparison that has returned"
	.align 8
.LC47:
	.string	"from a comparison to a function that has returned"
	.section	.rodata.str1.1
.LC48:
	.string	"on another stack, "
	.text
	.p2align 4
	.type	checks, @function
checks:
	pushq	%r13
	leaq	top(%rip), %rdi
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	subq	$88, %rsp
	call	_setjmp@PLT
	movl	%eax, %ebx
	cmpl	$1, %eax
	jg	.L168
	leal	1(%rax), %esi
	leaq	top(%rip), %rdi
	call	__longjmp_chk@PLT
.L168:
	movl	%ebx, %edx
	leaq	.LC43(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L167:
	movl	%eax, %ecx
	movslq	%eax, %rdx
	addl	$1, %eax
	negl	%ecx
	movl	%ecx, (%rsp,%rdx,4)
	cmpl	$20, %eax
	jne	.L167
	leaq	sort_env(%rip), %rdi
	movl	$0, comparisons(%rip)
	call	_setjmp@PLT
	testl	%eax, %eax
	je	.L181
	movl	%eax, %edx
	leaq	.LC45(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L171:
	leaq	to_function(%rip), %rsi
	leaq	.LC44(%rip), %rdi
	xorl	%ebp, %ebp
	call	child_says
	leaq	to_comparison(%rip), %rsi
	leaq	.LC46(%rip), %rdi
	call	child_says
	leaq	from_comparison(%rip), %rsi
	leaq	.LC47(%rip), %rdi
	call	child_says
	leaq	cases.0(%rip), %rbx
	leaq	.LC48(%rip), %r13
	leaq	low(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L175:
	cmpl	$3, %ebp
	ja	.L174
	movq	8(%rbx), %rsi
	movq	(%rbx), %rdi
	call	child_says
.L174:
	movq	%r13, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addl	$1, %ebp
	call	__printf_chk@PLT
	movq	8(%rbx), %rax
	movq	(%rbx), %rdi
	movq	%r12, %rsi
	addq	$16, %rbx
	movq	%rax, to_run(%rip)
	call	child_says
	cmpl	$6, %ebp
	jne	.L175
	addq	$88, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L181:
	movq	%rsp, %rdi
	movl	$4, %edx
	movl	$20, %esi
	leaq	checked_bail(%rip), %rcx
	call	qsort@PLT
	leaq	.LC7(%rip), %rdi
	call	puts@PLT
	jmp	.L171
	.size	checks, .-checks
	.p2align 4
	.type	bail, @function
bail:
	movl	comparisons(%rip), %eax
	addl	$1, %eax
	movl	%eax, comparisons(%rip)
	cmpl	$7, %eax
	je	.L187
	movl	(%rsi), %eax
	cmpl	%eax, (%rdi)
	setg	%al
	setl	%dl
	movzbl	%dl, %edx
	movzbl	%al, %eax
	subl	%edx, %eax
	ret
.L187:
	pushq	%rax
	movl	$1, %esi
	leaq	sort_env(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	bail, .-bail
	.p2align 4
	.type	deep_mark.constprop.0, @function
deep_mark.constprop.0:
	leaq	-98304(%rsp), %r11
.LPSRL0:
	subq	$4096, %rsp
	orq	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL0
	subq	$1704, %rsp
	movl	$100000, %edx
	movl	$1, %esi
	movq	%rsp, %rdi
	call	memset@PLT
	leaq	top(%rip), %rdi
	movl	$1, last(%rip)
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L193
	addq	$100008, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L193:
	leaq	.LC18(%rip), %rdi
	call	puts@PLT
	addq	$100008, %rsp
	ret
	.size	deep_mark.constprop.0, .-deep_mark.constprop.0
	.p2align 4
	.type	from_comparison, @function
from_comparison:
	movabsq	$4294967298, %rax
	subq	$24, %rsp
	movq	%rax, 8(%rsp)
	call	deep_mark.constprop.0
	leaq	8(%rsp), %rdi
	movl	$4, %edx
	leaq	to_top(%rip), %rcx
	movl	$2, %esi
	call	qsort@PLT
	addq	$24, %rsp
	ret
	.size	from_comparison, .-from_comparison
	.section	.rodata.str1.1
.LC49:
	.string	"mask saved"
.LC50:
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
	je	.L202
.L198:
	leaq	24(%rsp), %rbx
	xorl	%esi, %esi
	movl	$2, %edi
	movq	%rbx, %rdx
	call	sigprocmask@PLT
	movl	12(%rsp), %eax
	leaq	.LC50(%rip), %rdi
	movq	%rbx, %rsi
	leaq	152(%rsp), %rbx
	testl	%eax, %eax
	leaq	.LC49(%rip), %rax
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
.L202:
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
	jne	.L198
	movl	$1, %esi
	leaq	sig_env(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	masks, .-masks
	.section	.rodata.str1.1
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
	leaq	.LC51(%rip), %rdi
	call	child
	leaq	store_null(%rip), %rsi
	leaq	.LC52(%rip), %rdi
	call	child
	leaq	load_null(%rip), %rsi
	leaq	.LC53(%rip), %rdi
	call	child
	leaq	proved_null(%rip), %rsi
	leaq	.LC54(%rip), %rdi
	call	child
	leaq	aborted(%rip), %rsi
	leaq	.LC55(%rip), %rdi
	call	child
	leaq	fine(%rip), %rsi
	leaq	.LC12(%rip), %rdi
	call	child
	leaq	default_again(%rip), %rsi
	leaq	.LC56(%rip), %rdi
	call	child
	call	checks
	xorl	%eax, %eax
	addq	$8, %rsp
	ret
	.size	main, .-main
	.section	.rodata.str1.1
.LC57:
	.string	"out of a handler"
	.section	.rodata.str1.8
	.align 8
.LC58:
	.string	"to a handler that has returned"
	.align 8
.LC59:
	.string	"to a function that has returned, in a handler"
	.section	.rodata.str1.1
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
	.quad	.LC44
	.quad	to_function
	.quad	.LC46
	.quad	to_comparison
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
	.local	to_run
	.comm	to_run,8,8
	.local	low_stack
	.comm	low_stack,1048576,16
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

	.file	"exits.c"
	.text
	.p2align 4
	.type	counts, @function
counts:
	addl	%edi, count(%rip)
	ret
	.size	counts, .-counts
	.p2align 4
	.type	ints, @function
ints:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret
	.size	ints, .-ints
	.p2align 4
	.type	works, @function
works:
	subq	$8, %rsp
	leaq	one(%rip), %rdi
	call	atexit@PLT
	leaq	busy(%rip), %rdi
	call	atexit@PLT
	movl	$10, %eax
	addq	$8, %rsp
	ret
	.size	works, .-works
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"last"
	.text
	.p2align 4
	.type	inside, @function
inside:
	subq	$8, %rsp
	leaq	one(%rip), %rdi
	call	atexit@PLT
	leaq	adds_more(%rip), %rdi
	call	atexit@PLT
	leaq	.LC0(%rip), %rsi
	leaq	status(%rip), %rdi
	call	on_exit@PLT
	movl	$6, %eax
	addq	$8, %rsp
	ret
	.size	inside, .-inside
	.section	.rodata.str1.1
.LC1:
	.string	"adds more"
.LC2:
	.string	"late"
	.text
	.p2align 4
	.type	adds_more, @function
adds_more:
	subq	$8, %rsp
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	leaq	one(%rip), %rdi
	call	atexit@PLT
	leaq	status(%rip), %rdi
	leaq	.LC2(%rip), %rsi
	call	on_exit@PLT
	leaq	two(%rip), %rdi
	addq	$8, %rsp
	jmp	atexit@PLT
	.size	adds_more, .-adds_more
	.section	.rodata.str1.1
.LC3:
	.string	"one %d\n"
	.text
	.p2align 4
	.type	one, @function
one:
	movl	count(%rip), %eax
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	leal	1(%rax), %edx
	xorl	%eax, %eax
	movl	%edx, count(%rip)
	jmp	__printf_chk@PLT
	.size	one, .-one
	.section	.rodata.str1.1
.LC4:
	.string	"two %d\n"
	.text
	.p2align 4
	.type	two, @function
two:
	movl	count(%rip), %eax
	leaq	.LC4(%rip), %rsi
	movl	$2, %edi
	leal	1(%rax), %edx
	xorl	%eax, %eax
	movl	%edx, count(%rip)
	jmp	__printf_chk@PLT
	.size	two, .-two
	.section	.rodata.str1.1
.LC5:
	.string	"on_exit %d %s\n"
	.text
	.p2align 4
	.type	status, @function
status:
	movl	%edi, %edx
	movq	%rsi, %rcx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC5(%rip), %rsi
	jmp	__printf_chk@PLT
	.size	status, .-status
	.section	.rodata.str1.1
.LC6:
	.string	"on_exit %d %ld\n"
	.text
	.p2align 4
	.type	number, @function
number:
	movl	%edi, %edx
	movq	%rsi, %rcx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC6(%rip), %rsi
	jmp	__printf_chk@PLT
	.size	number, .-number
	.section	.rodata.str1.1
.LC7:
	.string	"object %s\n"
	.text
	.p2align 4
	.type	object, @function
object:
	movq	%rdi, %rdx
	leaq	.LC7(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	jmp	__printf_chk@PLT
	.size	object, .-object
	.section	.rodata.str1.1
.LC8:
	.string	"big %d %d\n"
	.text
	.p2align 4
	.type	big, @function
big:
	leaq	-3141632(%rsp), %r11
.LPSRL0:
	subq	$4096, %rsp
	orq	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL0
	subq	$3984, %rsp
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L16:
	movb	%al, -120(%rsp,%rax)
	leaq	1000(%rax), %rdx
	addq	$2000, %rax
	movb	%dl, -120(%rsp,%rdx)
	cmpq	$3146000, %rax
	jne	.L16
	movsbl	2999880(%rsp), %ecx
	movsbl	-120(%rsp), %edx
	leaq	.LC8(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	addq	$3145616, %rsp
	jmp	__printf_chk@PLT
	.size	big, .-big
	.section	.rodata.str1.1
.LC9:
	.string	"%d\n"
	.text
	.p2align 4
	.type	many, @function
many:
	pushq	%r13
	pushq	%r12
	leaq	next_status(%rip), %r12
	pushq	%rbp
	xorl	%ebp, %ebp
	pushq	%rbx
	xorl	%ebx, %ebx
	subq	$8, %rsp
	.p2align 4,,10
	.p2align 3
.L21:
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	on_exit@PLT
	cmpl	$1, %eax
	sbbl	$-1, %ebx
	addq	$1, %rbp
	cmpq	$100, %rbp
	jne	.L21
	xorl	%ebp, %ebp
	leaq	two(%rip), %r13
	leaq	one(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L23:
	imull	$-1431655765, %ebp, %eax
	movq	%r12, %rdi
	cmpl	$1431655766, %eax
	cmovb	%r13, %rdi
	call	atexit@PLT
	cmpl	$1, %eax
	sbbl	$-1, %ebx
	addl	$1, %ebp
	cmpl	$100, %ebp
	jne	.L23
	movl	%ebx, %edx
	leaq	.LC9(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$8, %rsp
	movl	$7, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	many, .-many
	.section	.rodata.str1.1
.LC10:
	.string	"last %d %d\n"
	.text
	.p2align 4
	.type	last, @function
last:
	pushq	%rbx
	movl	(%rsi), %ecx
	movl	%edi, %edx
	movq	%rsi, %rbx
	movl	$2, %edi
	leaq	.LC10(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	(%rbx), %edi
	call	exit@PLT
	.size	last, .-last
	.section	.rodata.str1.1
.LC11:
	.string	"large"
	.text
	.p2align 4
	.type	overflow_status, @function
overflow_status:
	pushq	%rax
	popq	%rax
	leaq	status(%rip), %rdi
	leaq	.LC11(%rip), %rsi
	subq	$8, %rsp
	call	on_exit@PLT
	movl	$305419896, %edi
	call	exit@PLT
	.size	overflow_status, .-overflow_status
	.p2align 4
	.type	on_signal, @function
on_signal:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	addl	$20, %edi
	call	exit@PLT
	.size	on_signal, .-on_signal
	.p2align 4
	.type	leaves, @function
leaves:
	pushq	%rax
	popq	%rax
	movl	$9, %edi
	subq	$8, %rsp
	call	exit@PLT
	.size	leaves, .-leaves
	.p2align 4
	.type	down, @function
down:
	pushq	%rbx
	xorl	%edx, %edx
	movslq	%edi, %rbx
	subq	$4000, %rsp
	movq	%rsp, %rsi
	leaq	4000(%rsp), %rcx
	movq	%rsi, %rax
	.p2align 4,,10
	.p2align 3
.L37:
	movl	%edx, (%rax)
	addq	$4, %rax
	addl	%ebx, %edx
	cmpq	%rcx, %rax
	jne	.L37
	cmpl	$500, %ebx
	je	.L44
	xorl	%eax, %eax
	cmpl	$1001, %ebx
	jne	.L45
	addq	$4000, %rsp
	popq	%rbx
	ret
.L45:
	leal	1(%rbx), %edi
	call	down
	addl	(%rsp,%rbx,4), %eax
	addq	$4000, %rsp
	popq	%rbx
	ret
.L44:
	movl	$8, %edi
	movq	%rsi, local(%rip)
	call	exit@PLT
	.size	down, .-down
	.p2align 4
	.type	deep, @function
deep:
	subq	$8, %rsp
	leaq	deep_handler(%rip), %rdi
	call	atexit@PLT
	movl	$1, %edi
	addq	$8, %rsp
	jmp	down
	.size	deep, .-deep
	.section	.rodata.str1.1
.LC12:
	.string	"%d:%d "
	.text
	.p2align 4
	.type	next_status, @function
next_status:
	pushq	%rbx
	movl	%esi, %ecx
	movl	%edi, %ebx
	movl	%edi, %edx
	leaq	.LC12(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leal	1(%rbx), %edi
	call	exit@PLT
	.size	next_status, .-next_status
	.p2align 4
	.type	below, @function
below:
	pushq	%rax
	popq	%rax
	leaq	one(%rip), %rdi
	subq	$8, %rsp
	call	atexit@PLT
	leaq	deeper(%rip), %rdi
	call	atexit@PLT
	movl	$70, %edi
	call	exit@PLT
	.size	below, .-below
	.section	.rodata.str1.1
.LC13:
	.string	"deepest %d\n"
	.text
	.p2align 4
	.type	deeper, @function
deeper:
	pushq	%rbp
	xorl	%edx, %edx
	pushq	%rbx
	subq	$408, %rsp
	movl	depth_left(%rip), %ecx
	movq	%rsp, %rbp
	leaq	400(%rsp), %rsi
	movq	%rbp, %rax
	.p2align 4,,10
	.p2align 3
.L53:
	movl	%edx, (%rax)
	addq	$4, %rax
	addl	%ecx, %edx
	cmpq	%rsi, %rax
	jne	.L53
	leal	-1(%rcx), %ebx
	movl	%ebx, depth_left(%rip)
	testl	%ecx, %ecx
	jg	.L57
	movq	local(%rip), %rax
	leaq	.LC13(%rip), %rsi
	movl	$2, %edi
	movl	396(%rax), %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$408, %rsp
	popq	%rbx
	popq	%rbp
	ret
.L57:
	leaq	deeper(%rip), %rdi
	call	atexit@PLT
	movl	%ebx, %edi
	movq	%rbp, local(%rip)
	call	exit@PLT
	.size	deeper, .-deeper
	.p2align 4
	.type	nested, @function
nested:
	pushq	%rax
	popq	%rax
	leaq	one(%rip), %rdi
	subq	$8, %rsp
	call	atexit@PLT
	leaq	again(%rip), %rdi
	xorl	%esi, %esi
	call	on_exit@PLT
	movl	$80, %edi
	call	exit@PLT
	.size	nested, .-nested
	.p2align 4
	.type	not_quick, @function
not_quick:
	subq	$8, %rsp
	leaq	raw(%rip), %rdi
	call	at_quick_exit@PLT
	leaq	one(%rip), %rdi
	call	atexit@PLT
	movl	$15, %eax
	addq	$8, %rsp
	ret
	.size	not_quick, .-not_quick
	.section	.rodata.str1.1
.LC14:
	.string	"of both"
	.text
	.p2align 4
	.type	forks, @function
forks:
	pushq	%rbp
	leaq	.LC14(%rip), %rsi
	leaq	status(%rip), %rdi
	pushq	%rbx
	subq	$24, %rsp
	call	on_exit@PLT
	leaq	raw(%rip), %rdi
	call	at_quick_exit@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L66
	leaq	12(%rsp), %rbp
	leaq	.LC9(%rip), %rbx
	movq	%rbp, %rdi
	call	wait@PLT
	movzbl	13(%rsp), %edx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L67
	movq	%rbp, %rdi
	call	wait@PLT
	movzbl	13(%rsp), %edx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	addq	$24, %rsp
	movl	$20, %eax
	popq	%rbx
	popq	%rbp
	ret
.L66:
	leaq	two(%rip), %rdi
	call	atexit@PLT
	movl	$18, %edi
	call	exit@PLT
.L67:
	leaq	raw2(%rip), %rdi
	call	at_quick_exit@PLT
	movl	$19, %edi
	call	quick_exit@PLT
	.size	forks, .-forks
	.section	.rodata.str1.1
.LC15:
	.string	"from quick"
	.text
	.p2align 4
	.type	quick_to_exit, @function
quick_to_exit:
	pushq	%rax
	popq	%rax
	leaq	raw2(%rip), %rdi
	subq	$8, %rsp
	call	at_quick_exit@PLT
	leaq	to_exit(%rip), %rdi
	call	at_quick_exit@PLT
	leaq	status(%rip), %rdi
	leaq	.LC15(%rip), %rsi
	call	on_exit@PLT
	movl	$16, %edi
	call	quick_exit@PLT
	.size	quick_to_exit, .-quick_to_exit
	.section	.rodata.str1.1
.LC16:
	.string	"never written"
	.text
	.p2align 4
	.type	quick, @function
quick:
	pushq	%r13
	leaq	one(%rip), %rdi
	leaq	raw(%rip), %r13
	pushq	%r12
	leaq	raw2(%rip), %r12
	pushq	%rbp
	pushq	%rbx
	xorl	%ebx, %ebx
	subq	$8, %rsp
	call	atexit@PLT
	movq	%r13, %rdi
	movl	%eax, %ebp
	call	at_quick_exit@PLT
	movq	%r12, %rdi
	addl	%eax, %ebp
	call	at_quick_exit@PLT
	leaq	quick_more(%rip), %rdi
	addl	%eax, %ebp
	call	at_quick_exit@PLT
	leaq	quick_leaves(%rip), %rdi
	addl	%eax, %ebp
	call	at_quick_exit@PLT
	addl	%eax, %ebp
	.p2align 4,,10
	.p2align 3
.L72:
	imull	$-1431655765, %ebx, %eax
	movq	%r13, %rdi
	cmpl	$1431655766, %eax
	cmovb	%r12, %rdi
	addl	$1, %ebx
	call	at_quick_exit@PLT
	addl	%eax, %ebp
	cmpl	$40, %ebx
	jne	.L72
	movl	%ebp, %edx
	leaq	.LC9(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	leaq	.LC16(%rip), %rdi
	call	puts@PLT
	movl	$13, %edi
	call	quick_exit@PLT
	.size	quick, .-quick
	.section	.rodata.str1.1
.LC17:
	.string	"raw2\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB18:
	.text
.LHOTB18:
	.p2align 4
	.type	raw2, @function
raw2:
	subq	$8, %rsp
	movl	$5, %edx
	movl	$1, %edi
	leaq	.LC17(%rip), %rsi
	call	write@PLT
	cmpq	$5, %rax
	jne	.L78
	addq	$8, %rsp
	ret
	.section	.text.unlikely
	.type	raw2.cold, @function
raw2.cold:
.L78:
	call	abort@PLT
	.text
	.size	raw2, .-raw2
	.section	.text.unlikely
	.size	raw2.cold, .-raw2.cold
.LCOLDE18:
	.text
.LHOTE18:
	.p2align 4
	.type	quick_leaves, @function
quick_leaves:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	call	raw2
	movl	$14, %edi
	call	quick_exit@PLT
	.size	quick_leaves, .-quick_leaves
	.section	.rodata.str1.1
.LC19:
	.string	"raw\n"
	.section	.text.unlikely
.LCOLDB20:
	.text
.LHOTB20:
	.p2align 4
	.type	raw, @function
raw:
	subq	$8, %rsp
	movl	$4, %edx
	movl	$1, %edi
	leaq	.LC19(%rip), %rsi
	call	write@PLT
	cmpq	$4, %rax
	jne	.L84
	addq	$8, %rsp
	ret
	.section	.text.unlikely
	.type	raw.cold, @function
raw.cold:
.L84:
	call	abort@PLT
	.text
	.size	raw, .-raw
	.section	.text.unlikely
	.size	raw.cold, .-raw.cold
.LCOLDE20:
	.text
.LHOTE20:
	.p2align 4
	.type	to_exit, @function
to_exit:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	call	raw
	movl	$17, %edi
	call	exit@PLT
	.size	to_exit, .-to_exit
	.section	.rodata.str1.1
.LC21:
	.string	"in the program again"
	.text
	.p2align 4
	.type	jumps_back, @function
jumps_back:
	subq	$8, %rsp
	leaq	one(%rip), %rdi
	call	atexit@PLT
	leaq	back(%rip), %rdi
	call	atexit@PLT
	leaq	two(%rip), %rdi
	call	atexit@PLT
	leaq	env(%rip), %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	je	.L92
	leaq	.LC21(%rip), %rdi
	call	puts@PLT
	leaq	two(%rip), %rdi
	call	atexit@PLT
	movl	$12, %eax
	addq	$8, %rsp
	ret
.L92:
	movl	$11, %edi
	call	exit@PLT
	.size	jumps_back, .-jumps_back
	.section	.rodata.str1.1
.LC22:
	.string	"back"
	.text
	.p2align 4
	.type	back, @function
back:
	pushq	%rax
	popq	%rax
	leaq	.LC22(%rip), %rdi
	subq	$8, %rsp
	call	puts@PLT
	movl	$1, %esi
	leaq	env(%rip), %rdi
	call	__longjmp_chk@PLT
	.size	back, .-back
	.section	.rodata.str1.1
.LC23:
	.string	"signal"
	.text
	.p2align 4
	.type	in_signal, @function
in_signal:
	pushq	%rbp
	leaq	big(%rip), %rdi
	leaq	in_new_stack(%rip), %rbp
	pushq	%rbx
	xorl	%ebx, %ebx
	subq	$8, %rsp
	call	atexit@PLT
	leaq	.LC23(%rip), %rsi
	leaq	status(%rip), %rdi
	call	on_exit@PLT
	.p2align 4,,10
	.p2align 3
.L96:
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	addq	$1, %rbx
	call	on_exit@PLT
	cmpq	$7, %rbx
	jne	.L96
	leaq	on_signal(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	addq	$8, %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%rbp
	ret
	.size	in_signal, .-in_signal
	.section	.rodata.str1.1
.LC24:
	.string	"%d "
	.text
	.p2align 4
	.type	busy, @function
busy:
	pushq	%r12
	leaq	counts(%rip), %rsi
	movl	$12, %edi
	movabsq	$8589934597, %rax
	pushq	%rbp
	leaq	.LC24(%rip), %rbp
	pushq	%rbx
	subq	$32, %rsp
	movq	%rax, 8(%rsp)
	leaq	8(%rsp), %rbx
	leaq	32(%rsp), %r12
	movabsq	$4294967305, %rax
	movq	%rax, 16(%rsp)
	movabsq	$12884901895, %rax
	movq	%rax, 24(%rsp)
	call	signal@PLT
	movl	$12, %edi
	call	raise@PLT
	leaq	ints(%rip), %rcx
	movl	$4, %edx
	movq	%rbx, %rdi
	movl	$6, %esi
	call	qsort@PLT
	.p2align 4,,10
	.p2align 3
.L100:
	movl	(%rbx), %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$4, %rbx
	call	__printf_chk@PLT
	cmpq	%rbx, %r12
	jne	.L100
	movl	count(%rip), %edx
	leaq	.LC9(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$32, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	busy, .-busy
	.section	.rodata.str1.1
.LC25:
	.string	"sort"
	.text
	.p2align 4
	.type	in_sort, @function
in_sort:
	subq	$24, %rsp
	leaq	.LC25(%rip), %rsi
	movabsq	$12884901892, %rax
	movq	%rax, (%rsp)
	leaq	status(%rip), %rdi
	movabsq	$4294967298, %rax
	movq	%rax, 8(%rsp)
	call	on_exit@PLT
	movq	%rsp, %rdi
	movl	$4, %edx
	leaq	leaves(%rip), %rcx
	movl	$4, %esi
	call	qsort@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	ret
	.size	in_sort, .-in_sort
	.section	.rodata.str1.1
.LC26:
	.string	"%d"
.LC27:
	.string	"first"
.LC28:
	.string	"a"
.LC29:
	.string	"b"
	.text
	.p2align 4
	.type	mixed, @function
mixed:
	pushq	%r12
	leaq	object(%rip), %r12
	pushq	%rbp
	leaq	one(%rip), %rbp
	pushq	%rbx
	movq	%rbp, %rdi
	leaq	.LC26(%rip), %rbx
	call	atexit@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC27(%rip), %rsi
	leaq	status(%rip), %rdi
	call	on_exit@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %rdi
	xorl	%edx, %edx
	leaq	.LC28(%rip), %rsi
	call	__cxa_atexit@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	two(%rip), %rdi
	call	atexit@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	$-5, %rsi
	leaq	number(%rip), %rdi
	call	on_exit@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rdi
	call	atexit@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %rdi
	leaq	count(%rip), %rdx
	leaq	.LC29(%rip), %rsi
	call	__cxa_atexit@PLT
	popq	%rbx
	movl	$2, %edi
	popq	%rbp
	movl	%eax, %edx
	leaq	.LC9(%rip), %rsi
	xorl	%eax, %eax
	popq	%r12
	jmp	__printf_chk@PLT
	.size	mixed, .-mixed
	.section	.rodata.str1.1
.LC30:
	.string	"/dev/null"
	.text
	.p2align 4
	.type	none_at_abort, @function
none_at_abort:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	call	mixed
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	$1, %esi
	leaq	.LC30(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	call	abort@PLT
	.size	none_at_abort, .-none_at_abort
	.p2align 4
	.type	mixed_exit, @function
mixed_exit:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	call	mixed
	movl	$-2, %edi
	call	exit@PLT
	.size	mixed_exit, .-mixed_exit
	.p2align 4
	.type	mixed_return, @function
mixed_return:
	subq	$8, %rsp
	call	mixed
	movl	$300, %eax
	addq	$8, %rsp
	ret
	.size	mixed_return, .-mixed_return
	.p2align 4
	.type	none_at_Exit, @function
none_at_Exit:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	call	mixed
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	$5, %edi
	call	_Exit@PLT
	.size	none_at_Exit, .-none_at_Exit
	.p2align 4
	.type	none_at_exit, @function
none_at_exit:
	pushq	%rax
	popq	%rax
	subq	$8, %rsp
	call	mixed
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	$4, %edi
	call	_exit@PLT
	.size	none_at_exit, .-none_at_exit
	.section	.rodata.str1.1
.LC31:
	.string	"exit"
.LC32:
	.string	"-- %s\n"
.LC33:
	.string	"%s %d\n"
	.text
	.p2align 4
	.type	child, @function
child:
	pushq	%rbx
	movq	%rdi, %rdx
	xorl	%eax, %eax
	movl	$2, %edi
	movq	%rsi, %rbx
	leaq	.LC32(%rip), %rsi
	subq	$16, %rsp
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L122
	leaq	12(%rsp), %rsi
	xorl	%edx, %edx
	movl	%eax, %edi
	call	waitpid@PLT
	movl	12(%rsp), %edx
	leaq	.LC31(%rip), %rsi
	movl	%edx, %eax
	movzbl	%dh, %ecx
	andl	$127, %eax
	addl	$1, %eax
	cmpb	$1, %al
	jle	.L120
	movl	%edx, %ecx
	leaq	.LC23(%rip), %rsi
	andl	$127, %ecx
.L120:
	movq	%rsi, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC33(%rip), %rsi
	call	__printf_chk@PLT
	addq	$16, %rsp
	popq	%rbx
	ret
.L122:
	call	*%rbx
	movl	%eax, %edi
	call	exit@PLT
	.size	child, .-child
	.p2align 4
	.type	sum, @function
sum:
	movabsq	$72340172838076673, %rcx
	pushq	%rbx
	movzbl	%dil, %eax
	movl	%edi, %ebx
	imulq	%rcx, %rax
	movl	$125, %ecx
	subq	$1008, %rsp
	leaq	8(%rsp), %rdx
	movq	%rdx, %rdi
	rep stosq
	testl	%ebx, %ebx
	jne	.L131
	addq	$1008, %rsp
	movl	%ebx, %eax
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L131:
	leal	-1(%rbx), %edi
	call	sum
	movl	%ebx, %edx
	movl	%eax, %ecx
	movslq	%ebx, %rax
	sarl	$31, %edx
	imulq	$274877907, %rax, %rax
	sarq	$38, %rax
	subl	%edx, %eax
	imull	$1000, %eax, %edx
	movl	%ebx, %eax
	subl	%edx, %eax
	cltq
	movzbl	8(%rsp,%rax), %ebx
	movl	$-109, %eax
	addq	$1008, %rsp
	imulb	%bl
	movl	%ebx, %edx
	addb	%ah, %dl
	movl	%edx, %eax
	movl	%ebx, %edx
	sarb	$7, %dl
	sarb	$2, %al
	subl	%edx, %eax
	leal	0(,%rax,8), %edx
	subl	%eax, %edx
	subl	%edx, %ebx
	movsbl	%bl, %ebx
	addl	%ecx, %ebx
	movl	%ebx, %eax
	popq	%rbx
	ret
	.size	sum, .-sum
	.section	.rodata.str1.1
.LC34:
	.string	"%d %d %d\n"
	.text
	.p2align 4
	.type	deep_handler, @function
deep_handler:
	subq	$8, %rsp
	movl	$4000, %edi
	leaq	.LC34(%rip), %rsi
	call	sum
	movq	local(%rip), %rdx
	movl	$2, %edi
	movl	%eax, %r8d
	xorl	%eax, %eax
	movl	3996(%rdx), %ecx
	movl	(%rdx), %edx
	addq	$8, %rsp
	jmp	__printf_chk@PLT
	.size	deep_handler, .-deep_handler
	.p2align 4
	.type	in_new_stack, @function
in_new_stack:
	pushq	%rbx
	movl	%edi, %ebx
	movl	$4000, %edi
	movq	%rsi, %r8
	leaq	.LC34(%rip), %rsi
	call	sum
	movl	%ebx, %edx
	movl	$2, %edi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	calls(%rip), %eax
	addl	$1, %eax
	movl	%eax, calls(%rip)
	cmpl	$4, %eax
	jle	.L137
	popq	%rbx
	ret
.L137:
	leal	1(%rbx), %edi
	call	exit@PLT
	.size	in_new_stack, .-in_new_stack
	.p2align 4
	.type	null_function, @function
null_function:
	subq	$24, %rsp
	movl	$1, %esi
	leaq	.LC30(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	movq	$0, 8(%rsp)
	movq	8(%rsp), %rdi
	addq	$24, %rsp
	jmp	atexit@PLT
	.size	null_function, .-null_function
	.p2align 4
	.type	none_at_signal, @function
none_at_signal:
	subq	$8, %rsp
	call	mixed
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	$1, %esi
	leaq	.LC30(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	movl	$15, %edi
	call	raise@PLT
	xorl	%eax, %eax
	addq	$8, %rsp
	ret
	.size	none_at_signal, .-none_at_signal
	.section	.rodata.str1.1
.LC35:
	.string	"again %d %d\n"
	.text
	.p2align 4
	.type	again, @function
again:
	pushq	%rbp
	movl	%esi, %ecx
	movl	%edi, %ebp
	movl	%edi, %edx
	pushq	%rbx
	xorl	%eax, %eax
	movq	%rsi, %rbx
	movl	$2, %edi
	leaq	.LC35(%rip), %rsi
	subq	$8, %rsp
	call	__printf_chk@PLT
	cmpq	$8, %rbx
	jle	.L146
.L143:
	andl	$1, %ebx
	jne	.L147
	addq	$8, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L146:
	leaq	1(%rbx), %rsi
	leaq	again(%rip), %rdi
	call	on_exit@PLT
	jmp	.L143
.L147:
	leal	1(%rbp), %edi
	call	exit@PLT
	.size	again, .-again
	.section	.text.unlikely
.LCOLDB36:
	.text
.LHOTB36:
	.p2align 4
	.type	quick_more, @function
quick_more:
	subq	$8, %rsp
	movl	$4, %edx
	movl	$1, %edi
	leaq	.LC19(%rip), %rsi
	call	write@PLT
	cmpq	$4, %rax
	jne	.L150
	leaq	raw2(%rip), %rdi
	call	at_quick_exit@PLT
	leaq	raw(%rip), %rdi
	addq	$8, %rsp
	jmp	at_quick_exit@PLT
	.section	.text.unlikely
	.type	quick_more.cold, @function
quick_more.cold:
.L150:
	call	abort@PLT
	.text
	.size	quick_more, .-quick_more
	.section	.text.unlikely
	.size	quick_more.cold, .-quick_more.cold
.LCOLDE36:
	.text
.LHOTE36:
	.section	.rodata.str1.1
.LC37:
	.string	"return"
.LC38:
	.string	"_exit"
.LC39:
	.string	"_Exit"
.LC40:
	.string	"abort"
.LC41:
	.string	"inside"
.LC42:
	.string	"nested"
.LC43:
	.string	"below"
.LC44:
	.string	"many"
.LC45:
	.string	"deep"
.LC46:
	.string	"in a sort"
.LC47:
	.string	"in a signal"
.LC48:
	.string	"works"
.LC49:
	.string	"quick_exit"
.LC50:
	.string	"not quick"
.LC51:
	.string	"quick to exit"
.LC52:
	.string	"fork"
.LC53:
	.string	"null"
.LC54:
	.string	"large status"
.LC55:
	.string	"main returns"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	subq	$8, %rsp
	leaq	mixed_return(%rip), %rsi
	leaq	.LC37(%rip), %rdi
	call	child
	leaq	mixed_exit(%rip), %rsi
	leaq	.LC31(%rip), %rdi
	call	child
	leaq	none_at_exit(%rip), %rsi
	leaq	.LC38(%rip), %rdi
	call	child
	leaq	none_at_Exit(%rip), %rsi
	leaq	.LC39(%rip), %rdi
	call	child
	leaq	none_at_abort(%rip), %rsi
	leaq	.LC40(%rip), %rdi
	call	child
	leaq	none_at_signal(%rip), %rsi
	leaq	.LC23(%rip), %rdi
	call	child
	leaq	inside(%rip), %rsi
	leaq	.LC41(%rip), %rdi
	call	child
	leaq	nested(%rip), %rsi
	leaq	.LC42(%rip), %rdi
	call	child
	leaq	below(%rip), %rsi
	leaq	.LC43(%rip), %rdi
	call	child
	leaq	many(%rip), %rsi
	leaq	.LC44(%rip), %rdi
	call	child
	leaq	deep(%rip), %rsi
	leaq	.LC45(%rip), %rdi
	call	child
	leaq	in_sort(%rip), %rsi
	leaq	.LC46(%rip), %rdi
	call	child
	leaq	in_signal(%rip), %rsi
	leaq	.LC47(%rip), %rdi
	call	child
	leaq	works(%rip), %rsi
	leaq	.LC48(%rip), %rdi
	call	child
	leaq	jumps_back(%rip), %rsi
	leaq	.LC22(%rip), %rdi
	call	child
	leaq	quick(%rip), %rsi
	leaq	.LC49(%rip), %rdi
	call	child
	leaq	not_quick(%rip), %rsi
	leaq	.LC50(%rip), %rdi
	call	child
	leaq	quick_to_exit(%rip), %rsi
	leaq	.LC51(%rip), %rdi
	call	child
	leaq	forks(%rip), %rsi
	leaq	.LC52(%rip), %rdi
	call	child
	leaq	null_function(%rip), %rsi
	leaq	.LC53(%rip), %rdi
	call	child
	leaq	overflow_status(%rip), %rsi
	leaq	.LC54(%rip), %rdi
	call	child
	leaq	one(%rip), %rdi
	movl	$0, count(%rip)
	call	atexit@PLT
	leaq	end.0(%rip), %rsi
	leaq	last(%rip), %rdi
	call	on_exit@PLT
	leaq	two(%rip), %rdi
	call	atexit@PLT
	leaq	.LC55(%rip), %rdi
	call	puts@PLT
	movl	$1, %eax
	addq	$8, %rsp
	ret
	.size	main, .-main
	.data
	.align 4
	.type	end.0, @object
	.size	end.0, 4
end.0:
	.long	42
	.local	calls
	.comm	calls,4,4
	.align 4
	.type	depth_left, @object
	.size	depth_left, 4
depth_left:
	.long	40
	.local	env
	.comm	env,200,32
	.local	local
	.comm	local,8,8
	.local	count
	.comm	count,4,4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

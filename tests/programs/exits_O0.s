	.file	"exits.c"
	.text
	.local	count
	.comm	count,4,4
	.local	local
	.comm	local,8,8
	.local	env
	.comm	env,200,32
	.section	.rodata
.LC0:
	.string	"one %d\n"
	.text
	.type	one, @function
one:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	count(%rip), %eax
	addl	$1, %eax
	movl	%eax, count(%rip)
	movl	count(%rip), %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	popq	%rbp
	ret
	.size	one, .-one
	.section	.rodata
.LC1:
	.string	"two %d\n"
	.text
	.type	two, @function
two:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	count(%rip), %eax
	addl	$1, %eax
	movl	%eax, count(%rip)
	movl	count(%rip), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	popq	%rbp
	ret
	.size	two, .-two
	.section	.rodata
.LC2:
	.string	"on_exit %d %s\n"
	.text
	.type	status, @function
status:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-16(%rbp), %rdx
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	status, .-status
	.section	.rodata
.LC3:
	.string	"on_exit %d %ld\n"
	.text
	.type	number, @function
number:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-16(%rbp), %rdx
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	number, .-number
	.section	.rodata
.LC4:
	.string	"object %s\n"
	.text
	.type	object, @function
object:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	object, .-object
	.section	.rodata
.LC5:
	.string	"raw\n"
	.text
	.type	raw, @function
raw:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$4, %edx
	leaq	.LC5(%rip), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	call	write@PLT
	cmpq	$4, %rax
	je	.L8
	call	abort@PLT
.L8:
	nop
	popq	%rbp
	ret
	.size	raw, .-raw
	.section	.rodata
.LC6:
	.string	"raw2\n"
	.text
	.type	raw2, @function
raw2:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$5, %edx
	leaq	.LC6(%rip), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	call	write@PLT
	cmpq	$5, %rax
	je	.L11
	call	abort@PLT
.L11:
	nop
	popq	%rbp
	ret
	.size	raw2, .-raw2
	.section	.rodata
.LC7:
	.string	"%d"
.LC8:
	.string	"first"
.LC9:
	.string	"a"
.LC10:
	.string	"b"
.LC11:
	.string	"%d\n"
	.text
	.type	mixed, @function
mixed:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	.LC8(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %edx
	leaq	.LC9(%rip), %rax
	movq	%rax, %rsi
	leaq	object(%rip), %rax
	movq	%rax, %rdi
	call	__cxa_atexit@PLT
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	two(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	$-5, %rsi
	leaq	number(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	%eax, %esi
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	count(%rip), %rax
	movq	%rax, %rdx
	leaq	.LC10(%rip), %rax
	movq	%rax, %rsi
	leaq	object(%rip), %rax
	movq	%rax, %rdi
	call	__cxa_atexit@PLT
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	popq	%rbp
	ret
	.size	mixed, .-mixed
	.type	mixed_return, @function
mixed_return:
	pushq	%rbp
	movq	%rsp, %rbp
	call	mixed
	movl	$300, %eax
	popq	%rbp
	ret
	.size	mixed_return, .-mixed_return
	.type	mixed_exit, @function
mixed_exit:
	pushq	%rbp
	movq	%rsp, %rbp
	call	mixed
	movl	$-2, %edi
	call	exit@PLT
	.size	mixed_exit, .-mixed_exit
	.type	none_at_exit, @function
none_at_exit:
	pushq	%rbp
	movq	%rsp, %rbp
	call	mixed
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	movl	$4, %edi
	call	_exit@PLT
	.size	none_at_exit, .-none_at_exit
	.type	none_at_Exit, @function
none_at_Exit:
	pushq	%rbp
	movq	%rsp, %rbp
	call	mixed
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	movl	$5, %edi
	call	_Exit@PLT
	.size	none_at_Exit, .-none_at_Exit
	.section	.rodata
.LC12:
	.string	"/dev/null"
	.text
	.type	no_messages, @function
no_messages:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$1, %esi
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	open@PLT
	movl	$2, %esi
	movl	%eax, %edi
	call	dup2@PLT
	nop
	popq	%rbp
	ret
	.size	no_messages, .-no_messages
	.type	none_at_abort, @function
none_at_abort:
	pushq	%rbp
	movq	%rsp, %rbp
	call	mixed
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	call	no_messages
	call	abort@PLT
	.size	none_at_abort, .-none_at_abort
	.type	none_at_signal, @function
none_at_signal:
	pushq	%rbp
	movq	%rsp, %rbp
	call	mixed
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	call	no_messages
	movl	$15, %edi
	call	raise@PLT
	movl	$0, %eax
	popq	%rbp
	ret
	.size	none_at_signal, .-none_at_signal
	.section	.rodata
.LC13:
	.string	"adds more"
.LC14:
	.string	"late"
	.text
	.type	adds_more, @function
adds_more:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC13(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	.LC14(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	leaq	two(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	nop
	popq	%rbp
	ret
	.size	adds_more, .-adds_more
	.section	.rodata
.LC15:
	.string	"last"
	.text
	.type	inside, @function
inside:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	adds_more(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	.LC15(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	movl	$6, %eax
	popq	%rbp
	ret
	.size	inside, .-inside
	.section	.rodata
.LC16:
	.string	"again %d %d\n"
	.text
	.type	again, @function
again:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	%eax, %edx
	movl	-20(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC16(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	cmpq	$8, -8(%rbp)
	jg	.L26
	movq	-8(%rbp), %rax
	addq	$1, %rax
	movq	%rax, %rsi
	leaq	again(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
.L26:
	movq	-8(%rbp), %rax
	andl	$1, %eax
	testq	%rax, %rax
	je	.L28
	movl	-20(%rbp), %eax
	addl	$1, %eax
	movl	%eax, %edi
	call	exit@PLT
.L28:
	nop
	leave
	ret
	.size	again, .-again
	.type	nested, @function
nested:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	$0, %esi
	leaq	again(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	movl	$80, %edi
	call	exit@PLT
	.size	nested, .-nested
	.data
	.align 4
	.type	depth_left, @object
	.size	depth_left, 4
depth_left:
	.long	40
	.section	.rodata
.LC17:
	.string	"deepest %d\n"
	.text
	.type	deeper, @function
deeper:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$416, %rsp
	movl	$0, -4(%rbp)
	jmp	.L31
.L32:
	movl	depth_left(%rip), %eax
	imull	-4(%rbp), %eax
	movl	%eax, %edx
	movl	-4(%rbp), %eax
	cltq
	movl	%edx, -404(%rbp,%rax,4)
	addl	$1, -4(%rbp)
.L31:
	cmpl	$99, -4(%rbp)
	jle	.L32
	movl	depth_left(%rip), %eax
	leal	-1(%rax), %edx
	movl	%edx, depth_left(%rip)
	testl	%eax, %eax
	jle	.L33
	leaq	deeper(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	-404(%rbp), %rax
	movq	%rax, local(%rip)
	movl	depth_left(%rip), %eax
	movl	%eax, %edi
	call	exit@PLT
.L33:
	movq	local(%rip), %rax
	addq	$396, %rax
	movl	(%rax), %eax
	movl	%eax, %esi
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	deeper, .-deeper
	.type	below, @function
below:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	deeper(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	$70, %edi
	call	exit@PLT
	.size	below, .-below
	.section	.rodata
.LC18:
	.string	"%d:%d "
	.text
	.type	next_status, @function
next_status:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-16(%rbp), %rax
	movl	%eax, %edx
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC18(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-4(%rbp), %eax
	addl	$1, %eax
	movl	%eax, %edi
	call	exit@PLT
	.size	next_status, .-next_status
	.type	many, @function
many:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	$0, -4(%rbp)
	movl	$0, -8(%rbp)
	jmp	.L37
.L38:
	movl	-8(%rbp), %eax
	cltq
	movq	%rax, %rsi
	leaq	next_status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	testl	%eax, %eax
	setne	%al
	movzbl	%al, %eax
	addl	%eax, -4(%rbp)
	addl	$1, -8(%rbp)
.L37:
	cmpl	$99, -8(%rbp)
	jle	.L38
	movl	$0, -12(%rbp)
	jmp	.L39
.L42:
	movl	-12(%rbp), %ecx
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
	testl	%edx, %edx
	je	.L40
	leaq	one(%rip), %rax
	jmp	.L41
.L40:
	leaq	two(%rip), %rax
.L41:
	movq	%rax, %rdi
	call	atexit@PLT
	testl	%eax, %eax
	setne	%al
	movzbl	%al, %eax
	addl	%eax, -4(%rbp)
	addl	$1, -12(%rbp)
.L39:
	cmpl	$99, -12(%rbp)
	jle	.L42
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$7, %eax
	leave
	ret
	.size	many, .-many
	.type	sum, @function
sum:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1024, %rsp
	movl	%edi, -1012(%rbp)
	movl	-1012(%rbp), %ecx
	leaq	-1000(%rbp), %rax
	movl	$1000, %edx
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	memset@PLT
	cmpl	$0, -1012(%rbp)
	je	.L45
	movl	-1012(%rbp), %eax
	subl	$1, %eax
	movl	%eax, %edi
	call	sum
	movl	%eax, %esi
	movl	-1012(%rbp), %eax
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
	movzbl	-1000(%rbp,%rax), %edx
	movl	$-109, %ecx
	movl	%ecx, %eax
	imulb	%dl
	shrw	$8, %ax
	addl	%edx, %eax
	sarb	$2, %al
	movl	%edx, %edi
	sarb	$7, %dil
	subl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, %eax
	sall	$3, %eax
	subl	%ecx, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movsbl	%cl, %eax
	addl	%esi, %eax
	jmp	.L47
.L45:
	movl	$0, %eax
.L47:
	leave
	ret
	.size	sum, .-sum
	.section	.rodata
.LC19:
	.string	"%d %d %d\n"
	.text
	.type	deep_handler, @function
deep_handler:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$4000, %edi
	call	sum
	movl	%eax, %ecx
	movq	local(%rip), %rax
	addq	$3996, %rax
	movl	(%rax), %edx
	movq	local(%rip), %rax
	movl	(%rax), %eax
	movl	%eax, %esi
	leaq	.LC19(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	popq	%rbp
	ret
	.size	deep_handler, .-deep_handler
	.type	down, @function
down:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$4032, %rsp
	movl	%edi, -4020(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L50
.L51:
	movl	-4020(%rbp), %eax
	imull	-4(%rbp), %eax
	movl	%eax, %edx
	movl	-4(%rbp), %eax
	cltq
	movl	%edx, -4004(%rbp,%rax,4)
	addl	$1, -4(%rbp)
.L50:
	cmpl	$999, -4(%rbp)
	jle	.L51
	cmpl	$500, -4020(%rbp)
	jne	.L52
	leaq	-4004(%rbp), %rax
	movq	%rax, local(%rip)
	movl	$8, %edi
	call	exit@PLT
.L52:
	cmpl	$1000, -4020(%rbp)
	jg	.L53
	movl	-4020(%rbp), %eax
	addl	$1, %eax
	movl	%eax, %edi
	call	down
	movl	-4020(%rbp), %edx
	movslq	%edx, %rdx
	movl	-4004(%rbp,%rdx,4), %edx
	addl	%edx, %eax
	jmp	.L55
.L53:
	movl	$0, %eax
.L55:
	leave
	ret
	.size	down, .-down
	.type	deep, @function
deep:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	deep_handler(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	$1, %edi
	call	down
	popq	%rbp
	ret
	.size	deep, .-deep
	.type	leaves, @function
leaves:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movl	$9, %edi
	call	exit@PLT
	.size	leaves, .-leaves
	.section	.rodata
.LC20:
	.string	"sort"
	.text
	.type	in_sort, @function
in_sort:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	$4, -16(%rbp)
	movl	$3, -12(%rbp)
	movl	$2, -8(%rbp)
	movl	$1, -4(%rbp)
	leaq	.LC20(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	leaq	-16(%rbp), %rax
	leaq	leaves(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$4, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$0, %eax
	leave
	ret
	.size	in_sort, .-in_sort
	.local	calls
	.comm	calls,4,4
	.type	in_new_stack, @function
in_new_stack:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$24, %rsp
	movl	%edi, -20(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-32(%rbp), %rax
	movl	%eax, %ebx
	movl	$4000, %edi
	call	sum
	movl	%eax, %edx
	movl	-20(%rbp), %eax
	movl	%ebx, %ecx
	movl	%eax, %esi
	leaq	.LC19(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	calls(%rip), %eax
	addl	$1, %eax
	movl	%eax, calls(%rip)
	movl	calls(%rip), %eax
	cmpl	$4, %eax
	jg	.L63
	movl	-20(%rbp), %eax
	addl	$1, %eax
	movl	%eax, %edi
	call	exit@PLT
.L63:
	nop
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	in_new_stack, .-in_new_stack
	.section	.rodata
.LC21:
	.string	"big %d %d\n"
	.text
	.type	big, @function
big:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	-3145728(%rsp), %r11
.LPSRL0:
	subq	$4096, %rsp
	orq	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL0
	subq	$16, %rsp
	movq	$0, -8(%rbp)
	jmp	.L65
.L66:
	movq	-8(%rbp), %rax
	movl	%eax, %ecx
	leaq	-3145736(%rbp), %rdx
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	movb	%cl, (%rax)
	addq	$1000, -8(%rbp)
.L65:
	cmpq	$3145727, -8(%rbp)
	jbe	.L66
	movzbl	-145736(%rbp), %eax
	movsbl	%al, %edx
	movzbl	-3145736(%rbp), %eax
	movsbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC21(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	big, .-big
	.type	on_signal, @function
on_signal:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movl	-4(%rbp), %eax
	addl	$20, %eax
	movl	%eax, %edi
	call	exit@PLT
	.size	on_signal, .-on_signal
	.section	.rodata
.LC22:
	.string	"signal"
	.text
	.type	in_signal, @function
in_signal:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	big(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	.LC22(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	movl	$0, -4(%rbp)
	jmp	.L69
.L70:
	movl	-4(%rbp), %eax
	cltq
	movq	%rax, %rsi
	leaq	in_new_stack(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	addl	$1, -4(%rbp)
.L69:
	cmpl	$6, -4(%rbp)
	jle	.L70
	leaq	on_signal(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	$0, %eax
	leave
	ret
	.size	in_signal, .-in_signal
	.type	counts, @function
counts:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -4(%rbp)
	movl	count(%rip), %edx
	movl	-4(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, count(%rip)
	nop
	popq	%rbp
	ret
	.size	counts, .-counts
	.type	ints, @function
ints:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movl	(%rax), %edx
	movq	-16(%rbp), %rax
	movl	(%rax), %eax
	subl	%eax, %edx
	movl	%edx, %eax
	popq	%rbp
	ret
	.size	ints, .-ints
	.section	.rodata
.LC23:
	.string	"%d "
	.text
	.type	busy, @function
busy:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$5, -28(%rbp)
	movl	$2, -24(%rbp)
	movl	$9, -20(%rbp)
	movl	$1, -16(%rbp)
	movl	$7, -12(%rbp)
	movl	$3, -8(%rbp)
	leaq	counts(%rip), %rax
	movq	%rax, %rsi
	movl	$12, %edi
	call	signal@PLT
	movl	$12, %edi
	call	raise@PLT
	leaq	-28(%rbp), %rax
	leaq	ints(%rip), %rdx
	movq	%rdx, %rcx
	movl	$4, %edx
	movl	$6, %esi
	movq	%rax, %rdi
	call	qsort@PLT
	movl	$0, -4(%rbp)
	jmp	.L76
.L77:
	movl	-4(%rbp), %eax
	cltq
	movl	-28(%rbp,%rax,4), %eax
	movl	%eax, %esi
	leaq	.LC23(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -4(%rbp)
.L76:
	cmpl	$5, -4(%rbp)
	jle	.L77
	movl	count(%rip), %eax
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	busy, .-busy
	.type	works, @function
works:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	busy(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	$10, %eax
	popq	%rbp
	ret
	.size	works, .-works
	.section	.rodata
.LC24:
	.string	"back"
	.text
	.type	back, @function
back:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC24(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movl	$1, %esi
	leaq	env(%rip), %rax
	movq	%rax, %rdi
	call	longjmp@PLT
	.size	back, .-back
	.section	.rodata
.LC25:
	.string	"in the program again"
	.text
	.type	jumps_back, @function
jumps_back:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	back(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	two(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	env(%rip), %rax
	movq	%rax, %rdi
	call	_setjmp@PLT
	testl	%eax, %eax
	jne	.L83
	movl	$11, %edi
	call	exit@PLT
.L83:
	leaq	.LC25(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	leaq	two(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	$12, %eax
	popq	%rbp
	ret
	.size	jumps_back, .-jumps_back
	.type	quick_more, @function
quick_more:
	pushq	%rbp
	movq	%rsp, %rbp
	call	raw
	leaq	raw2(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	leaq	raw(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	nop
	popq	%rbp
	ret
	.size	quick_more, .-quick_more
	.type	quick_leaves, @function
quick_leaves:
	pushq	%rbp
	movq	%rsp, %rbp
	call	raw2
	movl	$14, %edi
	call	quick_exit@PLT
	.size	quick_leaves, .-quick_leaves
	.section	.rodata
.LC26:
	.string	"never written"
	.text
	.type	quick, @function
quick:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$24, %rsp
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	%eax, %ebx
	leaq	raw(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	addl	%eax, %ebx
	leaq	raw2(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	addl	%eax, %ebx
	leaq	quick_more(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	addl	%eax, %ebx
	leaq	quick_leaves(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	addl	%ebx, %eax
	movl	%eax, -20(%rbp)
	movl	$0, -24(%rbp)
	jmp	.L88
.L91:
	movl	-24(%rbp), %ecx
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
	testl	%edx, %edx
	je	.L89
	leaq	raw(%rip), %rax
	jmp	.L90
.L89:
	leaq	raw2(%rip), %rax
.L90:
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	addl	%eax, -20(%rbp)
	addl	$1, -24(%rbp)
.L88:
	cmpl	$39, -24(%rbp)
	jle	.L91
	movl	-20(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	leaq	.LC26(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movl	$13, %edi
	call	quick_exit@PLT
	.size	quick, .-quick
	.type	not_quick, @function
not_quick:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	raw(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	$15, %eax
	popq	%rbp
	ret
	.size	not_quick, .-not_quick
	.type	to_exit, @function
to_exit:
	pushq	%rbp
	movq	%rsp, %rbp
	call	raw
	movl	$17, %edi
	call	exit@PLT
	.size	to_exit, .-to_exit
	.section	.rodata
.LC27:
	.string	"from quick"
	.text
	.type	quick_to_exit, @function
quick_to_exit:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	raw2(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	leaq	to_exit(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	leaq	.LC27(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	movl	$16, %edi
	call	quick_exit@PLT
	.size	quick_to_exit, .-quick_to_exit
	.section	.rodata
.LC28:
	.string	"of both"
	.text
	.type	forks, @function
forks:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	.LC28(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	leaq	raw(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L97
	leaq	two(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	movl	$18, %edi
	call	exit@PLT
.L97:
	leaq	-4(%rbp), %rax
	movq	%rax, %rdi
	call	wait@PLT
	movl	-4(%rbp), %eax
	sarl	$8, %eax
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L98
	leaq	raw2(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	movl	$19, %edi
	call	quick_exit@PLT
.L98:
	leaq	-4(%rbp), %rax
	movq	%rax, %rdi
	call	wait@PLT
	movl	-4(%rbp), %eax
	sarl	$8, %eax
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$20, %eax
	leave
	ret
	.size	forks, .-forks
	.type	null_function, @function
null_function:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	call	no_messages
	movq	$0, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leave
	ret
	.size	null_function, .-null_function
	.type	null_on_exit, @function
null_on_exit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	call	no_messages
	movq	$0, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	$0, %esi
	movq	%rax, %rdi
	call	on_exit@PLT
	leave
	ret
	.size	null_on_exit, .-null_on_exit
	.type	null_at_quick, @function
null_at_quick:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	call	no_messages
	movq	$0, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
	movl	$21, %edi
	call	quick_exit@PLT
	.size	null_at_quick, .-null_at_quick
	.local	leaver
	.comm	leaver,8,8
	.section	.rodata
.LC29:
	.string	"stack %d, below %d\n"
	.text
	.type	where, @function
where:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
#APP
# 199 "programs/exits.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -16(%rbp)
	movq	leaver(%rip), %rax
	cmpq	%rax, -16(%rbp)
	jnb	.L106
	movq	leaver(%rip), %rax
	subq	-16(%rbp), %rax
	cmpq	$99999, %rax
	jg	.L106
	movl	$1, %edx
	jmp	.L107
.L106:
	movl	$0, %edx
.L107:
	movq	-16(%rbp), %rax
	andl	$15, %eax
	movl	%edx, %ecx
	movl	%eax, %edx
	leaq	.LC29(%rip), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	dprintf@PLT
	nop
	leave
	ret
	.size	where, .-where
	.section	.rodata
.LC30:
	.string	"stack %d\n"
	.text
	.type	aligned, @function
aligned:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
#APP
# 202 "programs/exits.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	andl	$15, %eax
	movl	%eax, %edx
	leaq	.LC30(%rip), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	dprintf@PLT
	nop
	leave
	ret
	.size	aligned, .-aligned
	.type	where_exit, @function
where_exit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	where(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
#APP
# 203 "programs/exits.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, leaver(%rip)
	movl	$22, %edi
	call	exit@PLT
	.size	where_exit, .-where_exit
	.type	where_quick, @function
where_quick:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	where(%rip), %rax
	movq	%rax, %rdi
	call	at_quick_exit@PLT
#APP
# 204 "programs/exits.c" 1
	movq %rsp, %rax
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, leaver(%rip)
	movl	$23, %edi
	call	quick_exit@PLT
	.size	where_quick, .-where_quick
	.type	where_signal, @function
where_signal:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	aligned(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	on_signal(%rip), %rax
	movq	%rax, %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	$0, %eax
	popq	%rbp
	ret
	.size	where_signal, .-where_signal
	.section	.rodata
.LC31:
	.string	"%d %d\n"
	.text
	.type	two_arguments, @function
two_arguments:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movl	%esi, -12(%rbp)
	movq	-8(%rbp), %rax
	movl	%eax, %ecx
	movl	-12(%rbp), %eax
	movl	%eax, %edx
	movl	%ecx, %esi
	leaq	.LC31(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	two_arguments, .-two_arguments
	.type	cxa, @function
cxa:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	$0, %edx
	movl	$77, %esi
	leaq	two_arguments(%rip), %rax
	movq	%rax, %rdi
	call	__cxa_atexit@PLT
	movl	$24, %eax
	popq	%rbp
	ret
	.size	cxa, .-cxa
	.section	.rodata
.LC32:
	.string	"large"
	.text
	.type	overflow_status, @function
overflow_status:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC32(%rip), %rax
	movq	%rax, %rsi
	leaq	status(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	movl	$305419896, %edi
	call	exit@PLT
	.size	overflow_status, .-overflow_status
	.section	.rodata
.LC33:
	.string	"-- %s\n"
.LC34:
	.string	"exit"
.LC35:
	.string	"%s %d\n"
	.text
	.type	child, @function
child:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC33(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, -4(%rbp)
	cmpl	$0, -4(%rbp)
	jne	.L118
	movq	-32(%rbp), %rax
	call	*%rax
	movl	%eax, %edi
	call	exit@PLT
.L118:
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
	jle	.L119
	movl	-8(%rbp), %eax
	andl	$127, %eax
	jmp	.L120
.L119:
	movl	-8(%rbp), %eax
	sarl	$8, %eax
	movzbl	%al, %eax
.L120:
	movl	-8(%rbp), %edx
	andl	$127, %edx
	addl	$1, %edx
	sarb	%dl
	testb	%dl, %dl
	jle	.L121
	leaq	.LC22(%rip), %rcx
	jmp	.L122
.L121:
	leaq	.LC34(%rip), %rcx
.L122:
	movl	%eax, %edx
	movq	%rcx, %rsi
	leaq	.LC35(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	ret
	.size	child, .-child
	.section	.rodata
.LC36:
	.string	"last %d %d\n"
	.text
	.type	last, @function
last:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-16(%rbp), %rax
	movl	(%rax), %edx
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC36(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-16(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, %edi
	call	exit@PLT
	.size	last, .-last
	.section	.rodata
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
	.string	"null for on_exit"
.LC56:
	.string	"null for at_quick_exit"
.LC57:
	.string	"stack at exit"
.LC58:
	.string	"stack at quick_exit"
.LC59:
	.string	"stack at exit in a signal"
.LC60:
	.string	"__cxa_atexit"
.LC61:
	.string	"main returns"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	mixed_return(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC37(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	mixed_exit(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC34(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	none_at_exit(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC38(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	none_at_Exit(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC39(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	none_at_abort(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC40(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	none_at_signal(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC22(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	inside(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC41(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	nested(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC42(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	below(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC43(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	many(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC44(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	deep(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC45(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	in_sort(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC46(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	in_signal(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC47(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	works(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC48(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	jumps_back(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC24(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	quick(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC49(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	not_quick(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC50(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	quick_to_exit(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC51(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	forks(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC52(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	null_function(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC53(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	overflow_status(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC54(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	null_on_exit(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC55(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	null_at_quick(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC56(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	where_exit(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC57(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	where_quick(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC58(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	where_signal(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC59(%rip), %rax
	movq	%rax, %rdi
	call	child
	leaq	cxa(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC60(%rip), %rax
	movq	%rax, %rdi
	call	child
	movl	$0, count(%rip)
	leaq	one(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	end.0(%rip), %rax
	movq	%rax, %rsi
	leaq	last(%rip), %rax
	movq	%rax, %rdi
	call	on_exit@PLT
	leaq	two(%rip), %rax
	movq	%rax, %rdi
	call	atexit@PLT
	leaq	.LC61(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movl	$1, %eax
	popq	%rbp
	ret
	.size	main, .-main
	.data
	.align 4
	.type	end.0, @object
	.size	end.0, 4
end.0:
	.long	42
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

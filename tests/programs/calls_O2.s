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
	.p2align 4
	.type	ints, @function
ints:
	movl	(%rsi), %eax
	addl	$1, compared(%rip)
	cmpl	%eax, (%rdi)
	setg	%al
	setl	%dl
	movzbl	%dl, %edx
	movzbl	%al, %eax
	subl	%edx, %eax
	ret
	.size	ints, .-ints
	.p2align 4
	.type	at_end_if, @function
at_end_if:
	cmpl	$3, %esi
	jg	.L5
	movslq	%esi, %rax
	ret
.L5:
	jmp	strlen@PLT
	.size	at_end_if, .-at_end_if
	.p2align 4
	.type	rows, @function
rows:
	pushq	%rbx
	leaq	ints(%rip), %rbx
	movl	$4, %edx
	movq	%rbx, %rcx
	subq	$80, %rsp
	movq	(%rdi), %rax
	movq	%rax, 8(%rsp)
	movq	8(%rdi), %rax
	movq	%rax, 16(%rsp)
	movq	16(%rdi), %rax
	movq	%rax, 24(%rsp)
	movq	24(%rdi), %rax
	movq	%rax, 32(%rsp)
	movl	32(%rdi), %eax
	leaq	12(%rsp), %rdi
	movl	%eax, 40(%rsp)
	movq	(%rsi), %rax
	movq	%rax, 44(%rsp)
	movq	8(%rsi), %rax
	movq	%rax, 52(%rsp)
	movq	16(%rsi), %rax
	movq	%rax, 60(%rsp)
	movq	24(%rsi), %rax
	movq	%rax, 68(%rsp)
	movl	32(%rsi), %eax
	movl	$5, %esi
	movl	%eax, 76(%rsp)
	call	qsort@PLT
	movq	%rbx, %rcx
	movl	$4, %edx
	leaq	48(%rsp), %rdi
	movl	$5, %esi
	call	qsort@PLT
	movl	$4, %eax
	leaq	8(%rsp), %rcx
	leaq	44(%rsp), %rdx
.L9:
	movl	(%rdx,%rax), %ebx
	cmpl	%ebx, (%rcx,%rax)
	jne	.L13
	addq	$4, %rax
	cmpq	$24, %rax
	jne	.L9
	leaq	68(%rsp), %rsi
	leaq	32(%rsp), %rdi
	call	strcmp@PLT
	addq	$80, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	setge	%al
	addq	$80, %rsp
	movzbl	%al, %eax
	popq	%rbx
	leal	-1(%rax,%rax), %eax
	ret
	.size	rows, .-rows
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %x: %d %s\n"
	.text
	.p2align 4
	.type	opening, @function
opening:
	pushq	%r13
	pushq	%r12
	movl	%esi, %r12d
	pushq	%rbp
	movq	%rdi, %rbp
	pushq	%rbx
	subq	$8, %rsp
	call	__errno_location@PLT
	movl	$384, %edx
	movl	%r12d, %esi
	movq	%rbp, %rdi
	movl	$0, (%rax)
	movq	%rax, %r13
	xorl	%eax, %eax
	call	open@PLT
	movl	0(%r13), %edi
	movl	%eax, %ebx
	call	strerror@PLT
	movl	%ebx, %r8d
	movl	%r12d, %ecx
	movq	%rbp, %rdx
	notl	%r8d
	movq	%rax, %r9
	movl	$2, %edi
	xorl	%eax, %eax
	shrl	$31, %r8d
	leaq	.LC0(%rip), %rsi
	call	__printf_chk@PLT
	testl	%ebx, %ebx
	jns	.L17
	popq	%rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L17:
	popq	%rdx
	movl	%ebx, %edi
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	jmp	close@PLT
	.size	opening, .-opening
	.p2align 4
	.type	deep, @function
deep:
	pushq	%r13
	movl	$125, %ecx
	xorl	%r13d, %r13d
	movabsq	$72340172838076673, %rax
	pushq	%r12
	movzbl	%dil, %r12d
	pushq	%rbp
	imulq	%r12, %rax
	pushq	%rbx
	movl	%edi, %ebx
	subq	$1016, %rsp
	leaq	8(%rsp), %rbp
	movq	%rbp, %rdi
	rep stosq
	testl	%ebx, %ebx
	jne	.L26
.L21:
	movslq	%ebx, %rdx
	movl	%ebx, %eax
	movq	%rbp, %rdi
	imulq	$-1840700269, %rdx, %rdx
	sarl	$31, %eax
	shrq	$32, %rdx
	addl	%ebx, %edx
	sarl	$2, %edx
	subl	%eax, %edx
	leal	0(,%rdx,8), %eax
	subl	%edx, %eax
	subl	%eax, %ebx
	leal	1(%rbx), %esi
	movslq	%esi, %rsi
	call	strnlen@PLT
	addq	$1016, %rsp
	addq	%r13, %rax
	popq	%rbx
	popq	%rbp
	addq	%r12, %rax
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L26:
	leal	-1(%rbx), %edi
	call	deep
	leaq	(%rax,%rax,2), %r13
	jmp	.L21
	.size	deep, .-deep
	.section	.rodata.str1.1
.LC1:
	.string	"77"
.LC2:
	.string	"12"
	.text
	.p2align 4
	.type	keep.constprop.0, @function
keep.constprop.0:
	pushq	%r15
	leaq	(%rdi,%r8), %r11
	leaq	3(%rdx,%rdx,4), %r15
	pushq	%r14
	leaq	(%rdi,%rdi,2), %r14
	pushq	%r13
	xorq	%rsi, %r14
	leaq	5(,%rcx,8), %r13
	pushq	%r12
	movl	$7, %r12d
	addq	$1, %r13
	pushq	%rbp
	movq	%rdx, %rbp
	movl	$8, %edx
	subq	%r8, %r12
	pushq	%rbx
	movq	%rdi, %rbx
	leaq	.LC1(%rip), %rdi
	xorq	$5, %r12
	subq	$5, %rbp
	addq	$3, %rbx
	subq	$56, %rsp
	movq	%rsi, 40(%rsp)
	xorl	%esi, %esi
	movq	%rcx, 32(%rsp)
	movq	%r8, 24(%rsp)
	movq	%r11, 16(%rsp)
	call	__isoc23_strtoul@PLT
	movq	%rax, 8(%rsp)
	call	__ctype_toupper_loc@PLT
	movl	$10, %edx
	xorl	%esi, %esi
	leaq	.LC2(%rip), %rdi
	movq	(%rax), %rax
	movslq	388(%rax), %rax
	addq	%rax, %r14
	call	__isoc23_strtol@PLT
	cltq
	xorq	%rax, %r15
	call	random@PLT
	movq	24(%rsp), %r8
	leaq	(%r14,%r14,2), %rdx
	movq	32(%rsp), %rcx
	salq	$3, %rdx
	movq	40(%rsp), %r9
	movq	16(%rsp), %r11
	leaq	(%r8,%r8,8), %rax
	subq	%r14, %rdx
	movq	8(%rsp), %r10
	leaq	(%r8,%rax,2), %rax
	xorq	$3, %r9
	xorq	%rdx, %rax
	leaq	(%rcx,%rcx,2), %rdx
	leaq	(%rcx,%rdx,4), %rdx
	xorq	%rdx, %rax
	leaq	(%r12,%r12,8), %rdx
	leaq	(%r12,%rdx,4), %rdx
	xorq	%rdx, %rax
	leaq	0(,%rbp,8), %rdx
	subq	%rbp, %rdx
	xorq	%rdx, %rax
	leaq	(%r9,%r9,2), %rdx
	xorq	%rbx, %rax
	xorq	%rdx, %rax
	movq	%r13, %rdx
	salq	$5, %rdx
	subq	%r13, %rdx
	xorq	%rdx, %rax
	leaq	(%r11,%r11,4), %rdx
	leaq	(%r11,%rdx,8), %rdx
	xorq	%rdx, %rax
	leaq	15(%r10,%r10,4), %rdx
	xorq	%rdx, %rax
	leaq	0(,%r15,8), %rdx
	subq	%r15, %rdx
	leaq	(%r15,%rdx,4), %rdx
	xorq	%rdx, %rax
	xorq	$64, %rax
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.size	keep.constprop.0, .-keep.constprop.0
	.section	.rodata.str1.1
.LC3:
	.string	"at the end"
	.text
	.p2align 4
	.type	at_end.constprop.0.isra.0, @function
at_end.constprop.0.isra.0:
	leaq	.LC3(%rip), %rdi
	jmp	puts@PLT
	.size	at_end.constprop.0.isra.0, .-at_end.constprop.0.isra.0
	.section	.rodata.str1.1
.LC4:
	.string	""
.LC5:
	.string	"X86ARM_TEST"
.LC6:
	.string	"%d arguments: %s %s; %s\n"
.LC7:
	.string	"less"
.LC8:
	.string	"four or more"
.LC9:
	.string	"%zu %zu\n"
.LC10:
	.string	"%zu\n"
.LC11:
	.string	"123"
.LC12:
	.string	"%d %d\n"
.LC13:
	.string	"%s:"
.LC14:
	.string	" %x"
.LC15:
	.string	"%lx\n"
.LC16:
	.string	"%d%c"
.LC17:
	.string	"%d found, %d compared\n"
.LC18:
	.string	"row%d"
.LC19:
	.string	"%d:%s%c"
.LC20:
	.string	"%d %d %ld %ld\n"
	.globl	__divmodti4
.LC21:
	.string	"%lx %lx %lx %lx\n"
	.globl	__umodti3
	.globl	__udivti3
	.globl	__popcountdi2
.LC22:
	.string	"/nonexistent"
.LC23:
	.string	"/"
.LC24:
	.string	"/dev/null"
.LC25:
	.string	"x86arm-mode.tmp"
.LC26:
	.string	"%d\n"
.LC27:
	.string	"x86arm-link.tmp"
.LC28:
	.string	"99999999999999999999 x"
.LC29:
	.string	"%ld %s %d\n"
.LC30:
	.string	"%Y-%m-%d %H:%M:%S"
.LC31:
	.string	"%s %d\n"
.LC32:
	.string	"kept %d %d\n"
.LC33:
	.string	"%lu\n"
.LC34:
	.string	"x"
.LC35:
	.string	"-a"
.LC36:
	.string	"-b"
.LC37:
	.string	"value"
.LC38:
	.string	"rest"
.LC39:
	.string	"-%c %s\n"
.LC40:
	.string	"ab:"
.LC41:
	.string	"bye\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	pushq	%r15
	pushq	%r14
	leaq	.LC13(%rip), %r14
	pushq	%r13
	movl	%edi, %r13d
	leaq	.LC5(%rip), %rdi
	pushq	%r12
	leaq	kinds(%rip), %r12
	pushq	%rbp
	leaq	80(%r12), %r15
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$2088, %rsp
	call	getenv@PLT
	movq	16(%rbx), %r8
	movq	8(%rbx), %rcx
	movl	%r13d, %edx
	movq	%rax, %r9
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	at_end.constprop.0.isra.0
	movl	$2, %esi
	leaq	.LC7(%rip), %rdi
	call	at_end_if
	leaq	.LC8(%rip), %rdi
	movq	%rax, %rbp
	leal	2(%r13), %eax
	movl	%eax, %esi
	movl	%eax, 8(%rsp)
	call	at_end_if
	movq	%rbp, %rcx
	movl	$2, %edi
	leaq	.LC10(%rip), %rbp
	movq	%rax, %rdx
	leaq	.LC9(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rsi
	movl	$3, %edx
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	leaq	.LC11(%rip), %rdi
	call	atol@PLT
	movq	%rbp, %rsi
	movl	$2, %edi
	leaq	.LC14(%rip), %rbp
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leal	-3(%r13), %eax
	xorl	%ecx, %ecx
	movl	$2, %edi
	cltq
	movq	isdigit@GOTPCREL(%rip), %rsi
	movq	%rax, %rdx
	salq	$4, %rdx
	cmpq	%rsi, 8(%r12,%rdx)
	leaq	lengths(%rip), %rdx
	movq	strlen@GOTPCREL(%rip), %rsi
	sete	%cl
	cmpq	%rsi, (%rdx,%rax,8)
	leaq	.LC12(%rip), %rsi
	sete	%dl
	xorl	%eax, %eax
	movzbl	%dl, %edx
	call	__printf_chk@PLT
	movl	%r13d, 12(%rsp)
.L33:
	movq	(%r12), %rdx
	movq	%r14, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	movl	$1, %r13d
	call	__printf_chk@PLT
	movq	8(%r12), %rbx
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L31:
	addl	$1, %r13d
	cmpl	$127, %r13d
	je	.L68
.L32:
	movl	%r13d, %edi
	call	*%rbx
	testl	%eax, %eax
	je	.L31
	movl	%r13d, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addl	$1, %r13d
	cmpl	$127, %r13d
	jne	.L32
.L68:
	movl	$10, %edi
	addq	$16, %r12
	call	putchar@PLT
	cmpq	%r15, %r12
	jne	.L33
	movl	$8, %r8d
	movl	$6, %ecx
	movl	$4, %edx
	movl	$2, %esi
	movl	$1, %edi
	movl	12(%rsp), %r13d
	leaq	240(%rsp), %r12
	leaq	640(%rsp), %rbp
	call	keep.constprop.0
	leaq	.LC15(%rip), %rsi
	movl	$2, %edi
	movq	%r12, %r14
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	$-8, %r8
	movabsq	$1099511627776, %rcx
	movq	$-4, %rdx
	movabsq	$-9223372036854775808, %rsi
	movq	$-1, %rdi
	call	keep.constprop.0
	leaq	.LC15(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$7, %edi
	call	srand@PLT
	.p2align 4,,10
	.p2align 3
.L34:
	call	rand@PLT
	addq	$4, %r14
	movslq	%eax, %rdx
	movl	%eax, %ecx
	imulq	$274877907, %rdx, %rdx
	sarl	$31, %ecx
	sarq	$38, %rdx
	subl	%ecx, %edx
	imull	$1000, %edx, %edx
	subl	%edx, %eax
	subl	$500, %eax
	movl	%eax, -4(%r14)
	cmpq	%rbp, %r14
	jne	.L34
	movl	$4, %edx
	movl	$100, %esi
	movq	%r12, %rdi
	xorl	%ebx, %ebx
	leaq	ints(%rip), %rcx
	leaq	.LC16(%rip), %r15
	movl	$3435973837, %r14d
	call	qsort@PLT
	.p2align 4,,10
	.p2align 3
.L36:
	movl	%ebx, %eax
	movl	%ebx, %edx
	movl	$32, %ecx
	movq	%r15, %rsi
	imulq	%r14, %rax
	movl	$2, %edi
	shrq	$36, %rax
	leal	(%rax,%rax,4), %eax
	sall	$2, %eax
	subl	%eax, %edx
	movl	$10, %eax
	cmpl	$19, %edx
	movl	(%r12,%rbx,4), %edx
	cmove	%eax, %ecx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__printf_chk@PLT
	cmpq	$100, %rbx
	jne	.L36
	movl	compared(%rip), %eax
	movl	$-510, %r10d
	xorl	%edx, %edx
	movl	$1, %r14d
	movl	$1000, %r11d
	.p2align 4,,10
	.p2align 3
.L37:
	leal	1(%rax), %edi
	movl	$100, %r8d
	xorl	%esi, %esi
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L69:
	testl	%ecx, %ecx
	je	.L39
	leaq	1(%rax), %rsi
	leal	1(%rdi), %eax
	cmpq	%r8, %rsi
	jnb	.L41
.L54:
	movl	%eax, %edi
.L40:
	leaq	(%r8,%rsi), %rax
	xorl	%ecx, %ecx
	shrq	%rax
	leaq	(%r12,%rax,4), %r9
	cmpl	%r10d, (%r9)
	setg	%bl
	setl	%cl
	movzbl	%bl, %ebx
	subl	%ebx, %ecx
	cmpl	$-1, %ecx
	jne	.L69
	movq	%rax, %r8
	leal	1(%rdi), %eax
	cmpq	%r8, %rsi
	jb	.L54
.L41:
	addl	$1, %r10d
	movl	%edi, %eax
	cmpl	$510, %r10d
	jne	.L37
.L42:
	movl	%edi, compared(%rip)
	movl	%edi, %ecx
	xorl	%eax, %eax
	movl	$2, %edi
	leaq	.LC17(%rip), %rsi
	movq	%rbp, %r12
	xorl	%r14d, %r14d
	call	__printf_chk@PLT
	leaq	.LC18(%rip), %r15
	.p2align 4,,10
	.p2align 3
.L44:
	movl	%r14d, (%r12)
	movl	$1, %ebx
	.p2align 4,,10
	.p2align 3
.L43:
	call	rand@PLT
	movslq	%eax, %rdx
	movl	%eax, %ecx
	imulq	$1431655766, %rdx, %rdx
	sarl	$31, %ecx
	shrq	$32, %rdx
	subl	%ecx, %edx
	leal	(%rdx,%rdx,2), %edx
	subl	%edx, %eax
	movl	%eax, (%r12,%rbx,4)
	addq	$1, %rbx
	cmpq	$6, %rbx
	jne	.L43
	call	rand@PLT
	addl	$1, %r14d
	leaq	24(%r12), %rdi
	movq	%r15, %r8
	movslq	%eax, %rdx
	movl	$12, %ecx
	movl	$12, %esi
	addq	$36, %r12
	movq	%rdx, %r9
	imulq	$1374389535, %rdx, %rdx
	movl	%r9d, %eax
	sarl	$31, %eax
	sarq	$37, %rdx
	subl	%eax, %edx
	xorl	%eax, %eax
	imull	$100, %edx, %edx
	subl	%edx, %r9d
	movl	$2, %edx
	call	__snprintf_chk@PLT
	cmpl	$40, %r14d
	jne	.L44
	movq	%rbp, %rdi
	movl	$36, %edx
	movl	$40, %esi
	xorl	%r14d, %r14d
	leaq	rows(%rip), %rcx
	leaq	664(%rsp), %r15
	movl	$3435973837, %ebp
	call	qsort@PLT
	leaq	.LC19(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L46:
	movl	%r14d, %eax
	movl	%r14d, %edx
	movl	$32, %r8d
	movq	%r15, %rcx
	imulq	%rbp, %rax
	movq	%r12, %rsi
	movl	$2, %edi
	shrq	$35, %rax
	leal	(%rax,%rax,4), %eax
	addl	%eax, %eax
	subl	%eax, %edx
	movl	$10, %eax
	cmpl	$9, %edx
	movl	-24(%r15), %edx
	cmove	%eax, %r8d
	xorl	%eax, %eax
	addl	$1, %r14d
	addq	$36, %r15
	call	__printf_chk@PLT
	cmpl	$40, %r14d
	jne	.L46
	movl	$6000, %edi
	call	deep
	leaq	.LC15(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	8(%rsp), %ebx
	movl	$-17, %edi
	movl	%ebx, %esi
	call	div@PLT
	movslq	%ebx, %rsi
	movabsq	$-1000000000007, %rdi
	movq	%rax, %rbp
	call	ldiv@PLT
	leaq	.LC20(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %r8
	movq	%rbp, %rax
	movq	%rdx, %r9
	movl	%ebp, %edx
	shrq	$32, %rax
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$1000000007, %eax
	leaq	16(%rsp), %r8
	movslq	600(%rsp), %r14
	movslq	252(%rsp), %rsi
	imulq	%r14
	movq	%rsi, %rdi
	xorl	%esi, %esi
	salq	$6, %rdi
	orq	$12345, %rsi
	movq	%rdi, %rbp
	movq	%rdx, %r15
	movq	%rsi, %rbx
	movq	%rsi, %rdi
	movq	%r15, %rcx
	movq	%rbp, %rsi
	movq	%rax, %rdx
	movq	%rax, %r14
	call	__divmodti4@PLT
	movq	24(%rsp), %r9
	movq	16(%rsp), %r8
	leaq	.LC21(%rip), %r10
	movq	%rdx, %rdi
	movq	%r10, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	movq	%rdi, %rcx
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	movq	%rbp, %rsi
	movq	%r14, %rdx
	movq	%r15, %rcx
	call	__umodti3@PLT
	xorl	%ecx, %ecx
	movq	%rbx, %rdi
	movq	%rbp, %rsi
	movq	%rdx, %r12
	movl	$1234567, %edx
	movq	%rax, %r14
	call	__udivti3@PLT
	leaq	.LC21(%rip), %r10
	movq	%r12, %r9
	movq	%r14, %r8
	movq	%rdx, %rdi
	movq	%r10, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	movq	%rdi, %rcx
	movl	$2, %edi
	leaq	.LC24(%rip), %rbp
	call	__printf_chk@PLT
	imull	$77, %r13d, %edi
	leaq	.LC26(%rip), %r14
	leaq	.LC40(%rip), %r12
	call	__popcountdi2@PLT
	movslq	%r13d, %rdi
	leaq	56(%rsp), %r13
	movl	%eax, %ebx
	movabsq	$1250999896491, %rax
	imulq	%rax, %rdi
	call	__popcountdi2@PLT
	movl	%ebx, %ecx
	movl	$2, %edi
	leaq	.LC12(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	leaq	.LC25(%rip), %rbx
	call	__printf_chk@PLT
	xorl	%esi, %esi
	leaq	.LC22(%rip), %rdi
	call	opening
	movl	$65536, %esi
	leaq	.LC23(%rip), %rdi
	call	opening
	movq	%rbp, %rdi
	movl	$65536, %esi
	call	opening
	movq	%rbp, %rdi
	movl	$524290, %esi
	call	opening
	movq	%rbp, %rdi
	movl	$193, %esi
	call	opening
	movq	%rbp, %rdi
	movl	$16386, %esi
	call	opening
	movl	$448, %edx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	movl	$65, %esi
	call	open@PLT
	movl	%eax, %edi
	call	close@PLT
	movq	%rbx, %rdi
	movl	$1, %esi
	call	access@PLT
	movq	%r14, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	leaq	.LC27(%rip), %rbx
	call	unlink@PLT
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	leaq	.LC4(%rip), %rbp
	call	symlink@PLT
	movq	%rbx, %rdi
	movl	$131072, %esi
	call	opening
	movl	$2, %esi
	movq	%rbx, %rdi
	call	opening
	movq	%rbx, %rdi
	call	unlink@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	opening
	call	__errno_location@PLT
	leaq	40(%rsp), %rsi
	movl	$10, %edx
	leaq	.LC28(%rip), %rdi
	movl	$0, (%rax)
	movq	%rax, %rbx
	call	__isoc23_strtol@PLT
	movq	40(%rsp), %rcx
	xorl	%r8d, %r8d
	cmpl	$34, (%rbx)
	sete	%r8b
	movq	%rax, %rdx
	xorl	%eax, %eax
	movl	$2, %edi
	leaq	.LC29(%rip), %rsi
	leaq	160(%rsp), %rbx
	call	__printf_chk@PLT
	leaq	104(%rsp), %rsi
	leaq	48(%rsp), %rdi
	movq	$1000000000, 48(%rsp)
	call	gmtime_r@PLT
	movq	%rbx, %rdi
	movl	$80, %esi
	leaq	.LC30(%rip), %rdx
	movq	%rax, %rcx
	call	strftime@PLT
	movq	%rbx, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	movl	132(%rsp), %ecx
	leaq	.LC31(%rip), %rsi
	leaq	.LC39(%rip), %rbx
	call	__printf_chk@PLT
	leaq	.LC32(%rip), %rdi
	call	kept@PLT
	leaq	.LC33(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC34(%rip), %rax
	movl	$0, opterr(%rip)
	movq	%rax, 56(%rsp)
	leaq	.LC35(%rip), %rax
	movq	%rax, 64(%rsp)
	leaq	.LC36(%rip), %rax
	movq	%rax, 72(%rsp)
	leaq	.LC37(%rip), %rax
	movq	%rax, 80(%rsp)
	leaq	.LC38(%rip), %rax
	movq	%rax, 88(%rsp)
	movq	$0, 96(%rsp)
	jmp	.L47
.L49:
	cmpl	$98, %edx
	movq	%rbp, %rcx
	movq	%rbx, %rsi
	movl	$2, %edi
	cmove	optarg(%rip), %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L47:
	movq	%r12, %rdx
	movq	%r13, %rsi
	movl	$5, %edi
	call	getopt@PLT
	movl	%eax, %edx
	cmpl	$-1, %eax
	jne	.L49
	movl	optind(%rip), %edx
	movq	%r14, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$4, %edx
	movq	stderr(%rip), %rcx
	movl	$1, %esi
	leaq	.LC41(%rip), %rdi
	call	fwrite@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	$42, %edi
	call	exit@PLT
	.p2align 4,,10
	.p2align 3
.L39:
	cmpl	%r10d, (%r9)
	movl	%r11d, %eax
	cmove	%r14d, %eax
	addl	$1, %r10d
	addl	%eax, %edx
	movl	%edi, %eax
	cmpl	$510, %r10d
	jne	.L37
	jmp	.L42
	.size	main, .-main
	.local	compared
	.comm	compared,4,4
	.section	.rodata.str1.1
.LC42:
	.string	"alpha"
.LC43:
	.string	"digit"
.LC44:
	.string	"upper"
.LC45:
	.string	"space"
.LC46:
	.string	"punct"
	.section	.data.rel.ro,"aw"
	.align 32
	.type	kinds, @object
	.size	kinds, 80
kinds:
	.quad	.LC42
	.quad	isalpha
	.quad	.LC43
	.quad	isdigit
	.quad	.LC44
	.quad	isupper
	.quad	.LC45
	.quad	isspace
	.quad	.LC46
	.quad	ispunct
	.align 16
	.type	lengths, @object
	.size	lengths, 16
lengths:
	.quad	strlen
	.quad	atol
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

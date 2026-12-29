	.file	"format.c"
	.text
	.section	.rodata
.LC0:
	.string	"%d["
.LC1:
	.string	"%d %s]\n"
	.text
	.type	say1, @function
say1:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$432, %rsp
	movq	%rdi, -424(%rbp)
	movq	%rsi, -432(%rbp)
	movq	%rdx, -32(%rbp)
	movq	%rcx, -24(%rbp)
	movq	%r8, -16(%rbp)
	movq	%r9, -8(%rbp)
	movl	$16, -80(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -72(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	leaq	-104(%rbp), %rax
	leaq	-80(%rbp), %rdx
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	movq	8(%rdx), %rcx
	movq	%rcx, 8(%rax)
	movq	16(%rdx), %rdx
	movq	%rdx, 16(%rax)
	leaq	-80(%rbp), %rdx
	movq	-432(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-104(%rbp), %rcx
	movq	-432(%rbp), %rdx
	leaq	-404(%rbp), %rax
	movl	$300, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	movl	%eax, -52(%rbp)
	leaq	-404(%rbp), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leave
	ret
	.size	say1, .-say1
	.type	say2, @function
say2:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$448, %rsp
	movq	%rdi, -424(%rbp)
	movq	%rsi, -432(%rbp)
	movq	%rdx, -440(%rbp)
	movq	%rcx, -24(%rbp)
	movq	%r8, -16(%rbp)
	movq	%r9, -8(%rbp)
	movl	$24, -80(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -72(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	leaq	-104(%rbp), %rax
	leaq	-80(%rbp), %rdx
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	movq	8(%rdx), %rcx
	movq	%rcx, 8(%rax)
	movq	16(%rdx), %rdx
	movq	%rdx, 16(%rax)
	leaq	-80(%rbp), %rdx
	movq	-440(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-104(%rbp), %rcx
	movq	-440(%rbp), %rdx
	leaq	-404(%rbp), %rax
	movl	$300, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	movl	%eax, -52(%rbp)
	leaq	-404(%rbp), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leave
	ret
	.size	say2, .-say2
	.type	say3, @function
say3:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$448, %rsp
	movq	%rdi, -424(%rbp)
	movq	%rsi, -432(%rbp)
	movq	%rdx, -440(%rbp)
	movq	%rcx, -448(%rbp)
	movq	%r8, -16(%rbp)
	movq	%r9, -8(%rbp)
	movl	$32, -80(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -72(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	leaq	-104(%rbp), %rax
	leaq	-80(%rbp), %rdx
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	movq	8(%rdx), %rcx
	movq	%rcx, 8(%rax)
	movq	16(%rdx), %rdx
	movq	%rdx, 16(%rax)
	leaq	-80(%rbp), %rdx
	movq	-448(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-104(%rbp), %rcx
	movq	-448(%rbp), %rdx
	leaq	-404(%rbp), %rax
	movl	$300, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	movl	%eax, -52(%rbp)
	leaq	-404(%rbp), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leave
	ret
	.size	say3, .-say3
	.type	say4, @function
say4:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$464, %rsp
	movq	%rdi, -424(%rbp)
	movq	%rsi, -432(%rbp)
	movq	%rdx, -440(%rbp)
	movq	%rcx, -448(%rbp)
	movq	%r8, -456(%rbp)
	movq	%r9, -8(%rbp)
	movl	$40, -80(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -72(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	leaq	-104(%rbp), %rax
	leaq	-80(%rbp), %rdx
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	movq	8(%rdx), %rcx
	movq	%rcx, 8(%rax)
	movq	16(%rdx), %rdx
	movq	%rdx, 16(%rax)
	leaq	-80(%rbp), %rdx
	movq	-456(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-104(%rbp), %rcx
	movq	-456(%rbp), %rdx
	leaq	-404(%rbp), %rax
	movl	$300, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	movl	%eax, -52(%rbp)
	leaq	-404(%rbp), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leave
	ret
	.size	say4, .-say4
	.type	say5, @function
say5:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$464, %rsp
	movq	%rdi, -424(%rbp)
	movq	%rsi, -432(%rbp)
	movq	%rdx, -440(%rbp)
	movq	%rcx, -448(%rbp)
	movq	%r8, -456(%rbp)
	movq	%r9, -464(%rbp)
	movl	$48, -80(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -72(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	leaq	-104(%rbp), %rax
	leaq	-80(%rbp), %rdx
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	movq	8(%rdx), %rcx
	movq	%rcx, 8(%rax)
	movq	16(%rdx), %rdx
	movq	%rdx, 16(%rax)
	leaq	-80(%rbp), %rdx
	movq	-464(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-104(%rbp), %rcx
	movq	-464(%rbp), %rdx
	leaq	-404(%rbp), %rax
	movl	$300, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	movl	%eax, -52(%rbp)
	leaq	-404(%rbp), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leave
	ret
	.size	say5, .-say5
	.type	say6, @function
say6:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$464, %rsp
	movq	%rdi, -424(%rbp)
	movq	%rsi, -432(%rbp)
	movq	%rdx, -440(%rbp)
	movq	%rcx, -448(%rbp)
	movq	%r8, -456(%rbp)
	movq	%r9, -464(%rbp)
	movl	$48, -80(%rbp)
	leaq	24(%rbp), %rax
	movq	%rax, -72(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	leaq	-104(%rbp), %rax
	leaq	-80(%rbp), %rdx
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	movq	8(%rdx), %rcx
	movq	%rcx, 8(%rax)
	movq	16(%rdx), %rdx
	movq	%rdx, 16(%rax)
	leaq	-80(%rbp), %rdx
	movq	16(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-104(%rbp), %rcx
	movq	16(%rbp), %rdx
	leaq	-404(%rbp), %rax
	movl	$300, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	movl	%eax, -52(%rbp)
	leaq	-404(%rbp), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leave
	ret
	.size	say6, .-say6
	.type	say7, @function
say7:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$464, %rsp
	movq	%rdi, -424(%rbp)
	movq	%rsi, -432(%rbp)
	movq	%rdx, -440(%rbp)
	movq	%rcx, -448(%rbp)
	movq	%r8, -456(%rbp)
	movq	%r9, -464(%rbp)
	movl	$48, -80(%rbp)
	leaq	32(%rbp), %rax
	movq	%rax, -72(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	leaq	-104(%rbp), %rax
	leaq	-80(%rbp), %rdx
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	movq	8(%rdx), %rcx
	movq	%rcx, 8(%rax)
	movq	16(%rdx), %rdx
	movq	%rdx, 16(%rax)
	leaq	-80(%rbp), %rdx
	movq	24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	vprintf@PLT
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-104(%rbp), %rcx
	movq	24(%rbp), %rdx
	leaq	-404(%rbp), %rax
	movl	$300, %esi
	movq	%rax, %rdi
	call	vsnprintf@PLT
	movl	%eax, -52(%rbp)
	leaq	-404(%rbp), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leave
	ret
	.size	say7, .-say7
	.type	after, @function
after:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$112, %rsp
	movl	%edi, -100(%rbp)
	movq	%rsi, -112(%rbp)
	movq	%rdx, -32(%rbp)
	movq	%rcx, -24(%rbp)
	movq	%r8, -16(%rbp)
	movq	%r9, -8(%rbp)
	movq	$0, -56(%rbp)
	movl	$16, -88(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -80(%rbp)
	leaq	-48(%rbp), %rax
	movq	%rax, -72(%rbp)
	movl	$0, -60(%rbp)
	jmp	.L9
.L12:
	movq	-56(%rbp), %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	movq	%rax, %rcx
	movl	-88(%rbp), %eax
	cmpl	$47, %eax
	ja	.L10
	movq	-72(%rbp), %rax
	movl	-88(%rbp), %edx
	movl	%edx, %edx
	addq	%rdx, %rax
	movl	-88(%rbp), %edx
	addl	$8, %edx
	movl	%edx, -88(%rbp)
	jmp	.L11
.L10:
	movq	-80(%rbp), %rax
	leaq	8(%rax), %rdx
	movq	%rdx, -80(%rbp)
.L11:
	movl	(%rax), %eax
	cltq
	addq	%rcx, %rax
	movq	%rax, -56(%rbp)
	addl	$1, -60(%rbp)
.L9:
	movl	-60(%rbp), %eax
	cmpl	-100(%rbp), %eax
	jl	.L12
	movq	stdout(%rip), %rax
	leaq	-88(%rbp), %rdx
	movq	-112(%rbp), %rcx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	vfprintf@PLT
	movq	-56(%rbp), %rax
	leave
	ret
	.size	after, .-after
	.section	.rodata
.LC2:
	.string	"no argument"
.LC3:
	.string	"%d %u %x %ld %lx %c %s %p %%\n"
.LC4:
	.string	"text"
	.align 8
.LC5:
	.string	"%d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d\n"
	.align 8
.LC6:
	.string	"%hhd %hd %d %ld %lld %zu %*d %-*d| %.*s %05d %+d %#x %#o\n"
.LC7:
	.string	"abcdef"
.LC8:
	.string	"two"
.LC9:
	.string	"%d %s %ld %c %d %s %lu %d %x\n"
.LC10:
	.string	"six"
.LC11:
	.string	"nothing\n"
.LC12:
	.string	"%d %d %d %d\n"
.LC13:
	.string	"%ld\n"
.LC14:
	.string	"b"
.LC15:
	.string	"a"
.LC16:
	.string	"%s-%d-%s-%d-%d-%d"
.LC17:
	.string	"%d "
.LC18:
	.string	"%d+%d=%d %d %d %d"
.LC19:
	.string	"%d %d %d %d %i %39s %ld %d %d"
	.align 8
.LC20:
	.string	"1 22 333 -4 0x55 name 9999999999 6 7 rest"
	.align 8
.LC21:
	.string	"%d: %d %d %d %d %d %s %ld %d %d\n"
.LC22:
	.string	"%d after %d\n"
.LC23:
	.string	"%d%c"
.LC24:
	.string	"%39s"
.LC25:
	.string	"%d %d\n"
.LC26:
	.string	"directly"
.LC27:
	.string	"%s %d %d %d %d %d\n"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	subq	$8, %rsp
	pushq	$4660
	leaq	.LC4(%rip), %rax
	pushq	%rax
	pushq	$113
	movq	$-1, %r9
	movabsq	$-9223372036854775808, %r8
	movl	$255, %ecx
	movl	$-1, %edx
	movl	$-1, %esi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$32, %rsp
	subq	$8, %rsp
	pushq	$16
	pushq	$15
	pushq	$14
	pushq	$13
	pushq	$12
	pushq	$11
	pushq	$10
	pushq	$9
	pushq	$8
	pushq	$7
	pushq	$6
	movl	$5, %r9d
	movl	$4, %r8d
	movl	$3, %ecx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$96, %rsp
	subq	$8, %rsp
	pushq	$42
	pushq	$42
	pushq	$42
	pushq	$42
	leaq	.LC7(%rip), %rax
	pushq	%rax
	pushq	$3
	pushq	$42
	pushq	$6
	pushq	$42
	pushq	$6
	pushq	$8
	movabsq	$9223372036854775807, %r9
	movabsq	$1099511627776, %r8
	movl	$-2147483648, %ecx
	movl	$-25536, %edx
	movl	$-56, %esi
	leaq	.LC6(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$96, %rsp
	subq	$8, %rsp
	pushq	$9
	pushq	$8
	pushq	$7
	leaq	.LC10(%rip), %rax
	pushq	%rax
	pushq	$-5
	movl	$52, %r9d
	movl	$3, %r8d
	leaq	.LC8(%rip), %rax
	movq	%rax, %rcx
	movl	$1, %edx
	leaq	.LC9(%rip), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	say1
	addq	$48, %rsp
	pushq	$9
	pushq	$8
	pushq	$7
	leaq	.LC10(%rip), %rax
	pushq	%rax
	pushq	$-5
	pushq	$52
	movl	$3, %r9d
	leaq	.LC8(%rip), %r8
	movl	$1, %ecx
	leaq	.LC9(%rip), %rax
	movq	%rax, %rdx
	movl	$2, %esi
	movl	$1, %edi
	movl	$0, %eax
	call	say2
	addq	$48, %rsp
	subq	$8, %rsp
	pushq	$9
	pushq	$8
	pushq	$7
	leaq	.LC10(%rip), %rax
	pushq	%rax
	pushq	$-5
	pushq	$52
	pushq	$3
	leaq	.LC8(%rip), %r9
	movl	$1, %r8d
	leaq	.LC9(%rip), %rax
	movq	%rax, %rcx
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	movl	$0, %eax
	call	say3
	addq	$64, %rsp
	pushq	$9
	pushq	$8
	pushq	$7
	leaq	.LC10(%rip), %rax
	pushq	%rax
	pushq	$-5
	pushq	$52
	pushq	$3
	leaq	.LC8(%rip), %rax
	pushq	%rax
	movl	$1, %r9d
	leaq	.LC9(%rip), %r8
	movl	$4, %ecx
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	movl	$0, %eax
	call	say4
	addq	$64, %rsp
	subq	$8, %rsp
	pushq	$9
	pushq	$8
	pushq	$7
	leaq	.LC10(%rip), %rax
	pushq	%rax
	pushq	$-5
	pushq	$52
	pushq	$3
	leaq	.LC8(%rip), %rax
	pushq	%rax
	pushq	$1
	leaq	.LC9(%rip), %r9
	movl	$5, %r8d
	movl	$4, %ecx
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	movl	$0, %eax
	call	say5
	addq	$80, %rsp
	pushq	$9
	pushq	$8
	pushq	$7
	leaq	.LC10(%rip), %rax
	pushq	%rax
	pushq	$-5
	pushq	$52
	pushq	$3
	leaq	.LC8(%rip), %rax
	pushq	%rax
	pushq	$1
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movl	$6, %r9d
	movl	$5, %r8d
	movl	$4, %ecx
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	movl	$0, %eax
	call	say6
	addq	$80, %rsp
	subq	$8, %rsp
	pushq	$9
	pushq	$8
	pushq	$7
	leaq	.LC10(%rip), %rax
	pushq	%rax
	pushq	$-5
	pushq	$52
	pushq	$3
	leaq	.LC8(%rip), %rax
	pushq	%rax
	pushq	$1
	leaq	.LC9(%rip), %rax
	pushq	%rax
	pushq	$7
	movl	$6, %r9d
	movl	$5, %r8d
	movl	$4, %ecx
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	movl	$0, %eax
	call	say7
	addq	$96, %rsp
	leaq	.LC11(%rip), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	say1
	movl	$0, -4(%rbp)
	jmp	.L15
.L16:
	movl	-4(%rbp), %eax
	pushq	$12
	pushq	$11
	pushq	$10
	pushq	$9
	pushq	$8
	pushq	$7
	pushq	$6
	pushq	$5
	movl	$4, %r9d
	movl	$3, %r8d
	movl	$2, %ecx
	movl	$1, %edx
	leaq	.LC12(%rip), %rsi
	movl	%eax, %edi
	movl	$0, %eax
	call	after
	addq	$64, %rsp
	movq	%rax, %rsi
	leaq	.LC13(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -4(%rbp)
.L15:
	cmpl	$8, -4(%rbp)
	jle	.L16
	movl	$8, -180(%rbp)
	leaq	-108(%rbp), %rax
	pushq	$4
	pushq	$3
	movl	$2, %r9d
	leaq	.LC14(%rip), %r8
	movl	$1, %ecx
	leaq	.LC15(%rip), %rdx
	leaq	.LC16(%rip), %rsi
	movq	%rax, %rdi
	movl	$0, %eax
	call	sprintf@PLT
	addq	$16, %rsp
	movl	%eax, %esi
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-108(%rbp), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movl	-180(%rbp), %eax
	movslq	%eax, %rsi
	leaq	-148(%rbp), %rax
	subq	$8, %rsp
	pushq	$4
	pushq	$3
	pushq	$2
	leaq	.LC14(%rip), %r9
	movl	$1, %r8d
	leaq	.LC15(%rip), %rdx
	movq	%rdx, %rcx
	leaq	.LC16(%rip), %rdx
	movq	%rax, %rdi
	movl	$0, %eax
	call	snprintf@PLT
	addq	$32, %rsp
	movl	%eax, %esi
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-148(%rbp), %rax
	movq	%rax, %rdi
	call	puts@PLT
	leaq	-160(%rbp), %rax
	pushq	$6
	pushq	$5
	movl	$4, %r9d
	movl	$3, %r8d
	movl	$2, %ecx
	movl	$1, %edx
	leaq	.LC18(%rip), %rsi
	movq	%rax, %rdi
	movl	$0, %eax
	call	asprintf@PLT
	addq	$16, %rsp
	movl	%eax, %esi
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-160(%rbp), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movq	-160(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
	leaq	-176(%rbp), %rdi
	leaq	-172(%rbp), %rsi
	leaq	-168(%rbp), %rdx
	leaq	-164(%rbp), %rax
	subq	$8, %rsp
	leaq	-188(%rbp), %rcx
	pushq	%rcx
	leaq	-184(%rbp), %rcx
	pushq	%rcx
	leaq	-200(%rbp), %rcx
	pushq	%rcx
	leaq	-148(%rbp), %rcx
	pushq	%rcx
	leaq	-180(%rbp), %rcx
	pushq	%rcx
	movq	%rdi, %r9
	movq	%rsi, %r8
	movq	%rdx, %rcx
	movq	%rax, %rdx
	leaq	.LC19(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC20(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_sscanf@PLT
	addq	$48, %rsp
	movl	%eax, -8(%rbp)
	movl	-188(%rbp), %r9d
	movl	-184(%rbp), %r8d
	movq	-200(%rbp), %rdi
	movl	-180(%rbp), %esi
	movl	-176(%rbp), %r11d
	movl	-172(%rbp), %r10d
	movl	-168(%rbp), %ecx
	movl	-164(%rbp), %edx
	movl	-8(%rbp), %eax
	subq	$8, %rsp
	pushq	%r9
	pushq	%r8
	pushq	%rdi
	leaq	-148(%rbp), %rdi
	pushq	%rdi
	pushq	%rsi
	movl	%r11d, %r9d
	movl	%r10d, %r8d
	movl	%eax, %esi
	leaq	.LC21(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$48, %rsp
	jmp	.L17
.L18:
	movl	-164(%rbp), %edx
	movzbl	-148(%rbp), %eax
	movsbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC22(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L17:
	leaq	-148(%rbp), %rdx
	leaq	-164(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC23(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_scanf@PLT
	movl	%eax, -8(%rbp)
	cmpl	$2, -8(%rbp)
	je	.L18
	movq	stdin(%rip), %rax
	leaq	-148(%rbp), %rdx
	leaq	.LC24(%rip), %rcx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	movl	$0, %eax
	call	__isoc99_fscanf@PLT
	movl	%eax, %edx
	movl	-8(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC25(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-148(%rbp), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	pushq	$5
	pushq	$4
	movl	$3, %r9d
	movl	$2, %r8d
	movl	$1, %ecx
	leaq	.LC26(%rip), %rax
	movq	%rax, %rdx
	leaq	.LC27(%rip), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	dprintf@PLT
	addq	$16, %rsp
	movl	$0, %eax
	leave
	ret
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

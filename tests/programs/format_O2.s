	.file	"format.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d %d\n"
	.text
	.p2align 4
	.type	after.constprop.0, @function
after.constprop.0:
	pushq	%rbx
	subq	$80, %rsp
	leaq	96(%rsp), %rax
	movq	%rdx, 48(%rsp)
	movq	%rax, 16(%rsp)
	leaq	32(%rsp), %rax
	movq	%rcx, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	%r9, 72(%rsp)
	movl	$16, 8(%rsp)
	movq	%rax, 24(%rsp)
	testl	%edi, %edi
	je	.L6
	movq	%rax, %r8
	xorl	%esi, %esi
	xorl	%ebx, %ebx
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L10:
	movl	%edx, %ecx
	addl	$8, %edx
	addl	$1, %esi
	addq	%r8, %rcx
	movl	%edx, 8(%rsp)
	movslq	(%rcx), %rbx
	addq	%rax, %rbx
	cmpl	%esi, %edi
	je	.L2
.L5:
	movl	8(%rsp), %edx
	leaq	(%rbx,%rbx,4), %rax
	addq	%rax, %rax
	cmpl	$47, %edx
	jbe	.L10
	movq	16(%rsp), %rcx
	addl	$1, %esi
	leaq	8(%rcx), %rdx
	movq	%rdx, 16(%rsp)
	movslq	(%rcx), %rbx
	addq	%rax, %rbx
	cmpl	%esi, %edi
	jne	.L5
.L2:
	movq	stdout(%rip), %rdi
	leaq	8(%rsp), %rcx
	movl	$2, %esi
	leaq	.LC0(%rip), %rdx
	call	__vfprintf_chk@PLT
	addq	$80, %rsp
	movq	%rbx, %rax
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	xorl	%ebx, %ebx
	jmp	.L2
	.size	after.constprop.0, .-after.constprop.0
	.section	.rodata.str1.1
.LC1:
	.string	"%d %s %ld %c %d %s %lu %d %x\n"
.LC2:
	.string	"%d["
.LC3:
	.string	"%d %s]\n"
	.text
	.p2align 4
	.type	say7.constprop.0, @function
say7.constprop.0:
	pushq	%r12
	movl	$2, %esi
	pushq	%rbp
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	subq	$400, %rsp
	movq	stdout(%rip), %rdi
	movl	$48, (%rsp)
	movq	(%rsp), %rdx
	movq	%rsp, %rcx
	leaq	24(%rsp), %r12
	leaq	448(%rsp), %rax
	leaq	352(%rsp), %rbx
	movq	%rdx, 24(%rsp)
	movq	%rbp, %rdx
	movq	%rbx, 16(%rsp)
	movq	%rbx, 40(%rsp)
	leaq	52(%rsp), %rbx
	movq	%rax, 8(%rsp)
	movq	%rax, 32(%rsp)
	call	__vfprintf_chk@PLT
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %r9
	movq	%rbp, %r8
	movq	%rbx, %rdi
	movl	$300, %ecx
	movl	$2, %edx
	movl	$300, %esi
	call	__vsnprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$400, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say7.constprop.0, .-say7.constprop.0
	.p2align 4
	.type	say6.constprop.0, @function
say6.constprop.0:
	pushq	%r12
	movl	$2, %esi
	pushq	%rbp
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	subq	$400, %rsp
	movq	stdout(%rip), %rdi
	movl	$48, (%rsp)
	movq	(%rsp), %rdx
	movq	%rsp, %rcx
	leaq	24(%rsp), %r12
	leaq	440(%rsp), %rax
	leaq	352(%rsp), %rbx
	movq	%rdx, 24(%rsp)
	movq	%rbp, %rdx
	movq	%rbx, 16(%rsp)
	movq	%rbx, 40(%rsp)
	leaq	52(%rsp), %rbx
	movq	%rax, 8(%rsp)
	movq	%rax, 32(%rsp)
	call	__vfprintf_chk@PLT
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %r9
	movq	%rbp, %r8
	movq	%rbx, %rdi
	movl	$300, %ecx
	movl	$2, %edx
	movl	$300, %esi
	call	__vsnprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$400, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say6.constprop.0, .-say6.constprop.0
	.p2align 4
	.type	say5.constprop.0, @function
say5.constprop.0:
	pushq	%r12
	movl	$2, %esi
	pushq	%rbp
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	movq	%rbp, %rdx
	subq	$400, %rsp
	movq	stdout(%rip), %rdi
	leaq	432(%rsp), %rax
	movl	$48, (%rsp)
	movq	%rsp, %rcx
	leaq	52(%rsp), %rbx
	movq	%rax, 8(%rsp)
	leaq	352(%rsp), %rax
	leaq	24(%rsp), %r12
	movq	%rax, 16(%rsp)
	movq	(%rsp), %rax
	movq	%rax, 24(%rsp)
	leaq	432(%rsp), %rax
	movq	%rax, 32(%rsp)
	leaq	352(%rsp), %rax
	movq	%rax, 40(%rsp)
	call	__vfprintf_chk@PLT
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %r9
	movq	%rbp, %r8
	movq	%rbx, %rdi
	movl	$300, %ecx
	movl	$2, %edx
	movl	$300, %esi
	call	__vsnprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$400, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say5.constprop.0, .-say5.constprop.0
	.p2align 4
	.type	say4.constprop.0, @function
say4.constprop.0:
	pushq	%r12
	movl	$2, %esi
	pushq	%rbp
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	movq	%rbp, %rdx
	subq	$400, %rsp
	movq	stdout(%rip), %rdi
	leaq	432(%rsp), %rax
	movq	%rsp, %rcx
	movl	$40, (%rsp)
	leaq	52(%rsp), %rbx
	movq	%rax, 8(%rsp)
	leaq	352(%rsp), %rax
	leaq	24(%rsp), %r12
	movq	%rax, 16(%rsp)
	movq	(%rsp), %rax
	movq	%r9, 392(%rsp)
	movq	%rax, 24(%rsp)
	leaq	432(%rsp), %rax
	movq	%rax, 32(%rsp)
	leaq	352(%rsp), %rax
	movq	%rax, 40(%rsp)
	call	__vfprintf_chk@PLT
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %r9
	movq	%rbp, %r8
	movq	%rbx, %rdi
	movl	$300, %ecx
	movl	$2, %edx
	movl	$300, %esi
	call	__vsnprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$400, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say4.constprop.0, .-say4.constprop.0
	.p2align 4
	.type	say3.constprop.0, @function
say3.constprop.0:
	pushq	%r12
	movl	$2, %esi
	pushq	%rbp
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	movq	%rbp, %rdx
	subq	$400, %rsp
	movq	stdout(%rip), %rdi
	leaq	432(%rsp), %rax
	movq	%rsp, %rcx
	movl	$32, (%rsp)
	leaq	52(%rsp), %rbx
	movq	%rax, 8(%rsp)
	leaq	352(%rsp), %rax
	leaq	24(%rsp), %r12
	movq	%rax, 16(%rsp)
	movq	(%rsp), %rax
	movq	%r8, 384(%rsp)
	movq	%rax, 24(%rsp)
	leaq	432(%rsp), %rax
	movq	%rax, 32(%rsp)
	leaq	352(%rsp), %rax
	movq	%r9, 392(%rsp)
	movq	%rax, 40(%rsp)
	call	__vfprintf_chk@PLT
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %r9
	movq	%rbp, %r8
	movq	%rbx, %rdi
	movl	$300, %ecx
	movl	$2, %edx
	movl	$300, %esi
	call	__vsnprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$400, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say3.constprop.0, .-say3.constprop.0
	.p2align 4
	.type	say2.constprop.0, @function
say2.constprop.0:
	pushq	%r12
	movl	$2, %esi
	pushq	%rbp
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	movq	%rbp, %rdx
	subq	$400, %rsp
	movq	stdout(%rip), %rdi
	leaq	432(%rsp), %rax
	movl	$24, (%rsp)
	leaq	52(%rsp), %rbx
	movq	%rax, 8(%rsp)
	leaq	352(%rsp), %rax
	leaq	24(%rsp), %r12
	movq	%rax, 16(%rsp)
	movq	(%rsp), %rax
	movq	%rcx, 376(%rsp)
	movq	%rsp, %rcx
	movq	%rax, 24(%rsp)
	leaq	432(%rsp), %rax
	movq	%rax, 32(%rsp)
	leaq	352(%rsp), %rax
	movq	%r8, 384(%rsp)
	movq	%r9, 392(%rsp)
	movq	%rax, 40(%rsp)
	call	__vfprintf_chk@PLT
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %r9
	movq	%rbp, %r8
	movq	%rbx, %rdi
	movl	$300, %ecx
	movl	$2, %edx
	movl	$300, %esi
	call	__vsnprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$400, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say2.constprop.0, .-say2.constprop.0
	.p2align 4
	.type	say1.constprop.0, @function
say1.constprop.0:
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	movq	%rsi, %rbx
	subq	$400, %rsp
	movq	stdout(%rip), %rdi
	leaq	432(%rsp), %rax
	movl	$16, (%rsp)
	leaq	52(%rsp), %rbp
	movq	%rax, 8(%rsp)
	leaq	352(%rsp), %rax
	leaq	24(%rsp), %r12
	movq	%rax, 16(%rsp)
	movq	(%rsp), %rax
	movq	%rdx, 368(%rsp)
	movq	%rsi, %rdx
	movl	$2, %esi
	movq	%rax, 24(%rsp)
	leaq	432(%rsp), %rax
	movq	%rcx, 376(%rsp)
	movq	%rsp, %rcx
	movq	%rax, 32(%rsp)
	leaq	352(%rsp), %rax
	movq	%r8, 384(%rsp)
	movq	%r9, 392(%rsp)
	movq	%rax, 40(%rsp)
	call	__vfprintf_chk@PLT
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %r9
	movq	%rbx, %r8
	movq	%rbp, %rdi
	movl	$300, %ecx
	movl	$2, %edx
	movl	$300, %esi
	call	__vsnprintf_chk@PLT
	movq	%rbp, %rcx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$400, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	say1.constprop.0, .-say1.constprop.0
	.section	.rodata.str1.1
.LC4:
	.string	"no argument"
.LC5:
	.string	"%d %u %x %ld %lx %c %s %p %%\n"
.LC6:
	.string	"text"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC7:
	.string	"%d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d\n"
	.align 8
.LC8:
	.string	"%hhd %hd %d %ld %lld %zu %*d %-*d| %.*s %05d %+d %#x %#o\n"
	.section	.rodata.str1.1
.LC9:
	.string	"abcdef"
.LC10:
	.string	"two"
.LC11:
	.string	"six"
.LC12:
	.string	"nothing\n"
.LC13:
	.string	"%ld\n"
.LC14:
	.string	"a"
.LC15:
	.string	"%s-%d-%s-%d-%d-%d"
.LC16:
	.string	"b"
.LC17:
	.string	"%d "
.LC18:
	.string	"%d+%d=%d %d %d %d"
.LC19:
	.string	"%d %d %d %d %i %39s %ld %d %d"
	.section	.rodata.str1.8
	.align 8
.LC20:
	.string	"1 22 333 -4 0x55 name 9999999999 6 7 rest"
	.align 8
.LC21:
	.string	"%d: %d %d %d %d %d %s %ld %d %d\n"
	.section	.rodata.str1.1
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
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	pushq	%r14
	leaq	.LC4(%rip), %rdi
	pushq	%r13
	pushq	%r12
	leaq	.LC11(%rip), %r12
	pushq	%rbp
	leaq	.LC10(%rip), %rbp
	pushq	%rbx
	leaq	.LC1(%rip), %rbx
	subq	$192, %rsp
	call	puts@PLT
	pushq	$4660
	movl	$255, %r8d
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movl	$-1, %ecx
	movl	$-1, %edx
	movl	$2, %edi
	pushq	$113
	leaq	.LC5(%rip), %rsi
	xorl	%eax, %eax
	movabsq	$-9223372036854775808, %r9
	pushq	$-1
	call	__printf_chk@PLT
	addq	$32, %rsp
	movl	$2, %ecx
	xorl	%eax, %eax
	pushq	$16
	movl	$4, %r9d
	movl	$3, %r8d
	movl	$1, %edx
	pushq	$15
	leaq	.LC7(%rip), %rsi
	movl	$2, %edi
	pushq	$14
	pushq	$13
	pushq	$12
	pushq	$11
	pushq	$10
	pushq	$9
	pushq	$8
	pushq	$7
	pushq	$6
	pushq	$5
	call	__printf_chk@PLT
	addq	$96, %rsp
	movl	$-2147483648, %r8d
	leaq	.LC9(%rip), %rax
	pushq	$42
	movl	$-25536, %ecx
	movl	$2, %edi
	movabsq	$9223372036854775807, %rdx
	pushq	$42
	leaq	.LC8(%rip), %rsi
	movabsq	$1099511627776, %r9
	pushq	$42
	pushq	$42
	pushq	%rax
	xorl	%eax, %eax
	pushq	$3
	pushq	$42
	pushq	$6
	pushq	$42
	pushq	$6
	pushq	$8
	pushq	%rdx
	movl	$-56, %edx
	call	__printf_chk@PLT
	addq	$88, %rsp
	movq	%rbp, %rcx
	movq	%rbx, %rsi
	pushq	$9
	xorl	%eax, %eax
	movl	$52, %r9d
	movl	$3, %r8d
	pushq	$8
	movl	$1, %edx
	movl	$1, %edi
	pushq	$7
	pushq	%r12
	pushq	$-5
	call	say1.constprop.0
	addq	$48, %rsp
	movq	%rbp, %r8
	movq	%rbx, %rdx
	pushq	$9
	xorl	%eax, %eax
	movl	$3, %r9d
	movl	$1, %ecx
	pushq	$8
	movl	$2, %esi
	movl	$1, %edi
	pushq	$7
	pushq	%r12
	pushq	$-5
	pushq	$52
	call	say2.constprop.0
	addq	$40, %rsp
	movq	%rbp, %r9
	movq	%rbx, %rcx
	pushq	$9
	xorl	%eax, %eax
	movl	$1, %r8d
	movl	$3, %edx
	pushq	$8
	movl	$2, %esi
	movl	$1, %edi
	pushq	$7
	pushq	%r12
	pushq	$-5
	pushq	$52
	pushq	$3
	call	say3.constprop.0
	addq	$64, %rsp
	movq	%rbx, %r8
	xorl	%eax, %eax
	pushq	$9
	movl	$1, %r9d
	movl	$4, %ecx
	movl	$3, %edx
	pushq	$8
	movl	$2, %esi
	movl	$1, %edi
	pushq	$7
	pushq	%r12
	pushq	$-5
	pushq	$52
	pushq	$3
	pushq	%rbp
	call	say4.constprop.0
	addq	$56, %rsp
	movq	%rbx, %r9
	xorl	%eax, %eax
	pushq	$9
	movl	$5, %r8d
	movl	$4, %ecx
	movl	$3, %edx
	pushq	$8
	movl	$2, %esi
	movl	$1, %edi
	pushq	$7
	pushq	%r12
	pushq	$-5
	pushq	$52
	pushq	$3
	pushq	%rbp
	pushq	$1
	call	say5.constprop.0
	addq	$80, %rsp
	xorl	%eax, %eax
	movl	$4, %ecx
	pushq	$9
	movl	$6, %r9d
	movl	$5, %r8d
	movl	$3, %edx
	pushq	$8
	movl	$2, %esi
	movl	$1, %edi
	pushq	$7
	pushq	%r12
	pushq	$-5
	pushq	$52
	pushq	$3
	pushq	%rbp
	pushq	$1
	pushq	%rbx
	call	say6.constprop.0
	addq	$72, %rsp
	movl	$4, %ecx
	xorl	%eax, %eax
	pushq	$9
	movl	$6, %r9d
	movl	$5, %r8d
	movl	$3, %edx
	pushq	$8
	movl	$2, %esi
	movl	$1, %edi
	pushq	$7
	pushq	%r12
	leaq	.LC0(%rip), %r12
	pushq	$-5
	pushq	$52
	pushq	$3
	pushq	%rbp
	leaq	.LC13(%rip), %rbp
	pushq	$1
	pushq	%rbx
	pushq	$7
	call	say7.constprop.0
	addq	$96, %rsp
	movl	$1, %edi
	xorl	%eax, %eax
	leaq	.LC12(%rip), %rsi
	xorl	%ebx, %ebx
	call	say1.constprop.0
	.p2align 4,,10
	.p2align 3
.L26:
	pushq	$12
	movl	%ebx, %edi
	movl	$4, %r9d
	movl	$3, %r8d
	pushq	$11
	movl	$2, %ecx
	movl	$1, %edx
	movq	%r12, %rsi
	pushq	$10
	xorl	%eax, %eax
	addl	$1, %ebx
	pushq	$9
	pushq	$8
	pushq	$7
	pushq	$6
	pushq	$5
	call	after.constprop.0
	addq	$64, %rsp
	movq	%rbp, %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	cmpl	$9, %ebx
	jne	.L26
	leaq	.LC16(%rip), %r13
	leaq	92(%rsp), %rbp
	xorl	%eax, %eax
	movl	$8, 20(%rsp)
	pushq	$4
	movl	$1, %r9d
	movq	%rbp, %rdi
	movl	$100, %edx
	pushq	$3
	leaq	.LC15(%rip), %r12
	leaq	.LC14(%rip), %r8
	movl	$2, %esi
	pushq	$2
	movq	%r12, %rcx
	leaq	.LC17(%rip), %rbx
	leaq	.LC22(%rip), %r14
	pushq	%r13
	call	__sprintf_chk@PLT
	addq	$32, %rsp
	movl	$11, %edx
	xorl	%eax, %eax
	movq	%rbx, %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	%rbp, %rdi
	leaq	52(%rsp), %rbp
	call	puts@PLT
	movslq	20(%rsp), %rsi
	subq	$8, %rsp
	xorl	%eax, %eax
	pushq	$4
	movq	%r12, %r8
	leaq	.LC14(%rip), %r9
	movq	%rbp, %rdi
	pushq	$3
	movl	$40, %ecx
	movl	$2, %edx
	pushq	$2
	pushq	%r13
	leaq	.LC23(%rip), %r13
	pushq	$1
	call	__snprintf_chk@PLT
	addq	$48, %rsp
	movq	%rbx, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rdi
	call	puts@PLT
	leaq	32(%rsp), %rdi
	pushq	$6
	xorl	%eax, %eax
	pushq	$5
	movl	$4, %r9d
	movl	$3, %r8d
	movl	$2, %ecx
	movl	$1, %edx
	leaq	.LC18(%rip), %rsi
	call	asprintf@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	leaq	20(%rsp), %r12
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	48(%rsp), %rdi
	call	puts@PLT
	movq	48(%rsp), %rdi
	call	free@PLT
	leaq	24(%rsp), %rcx
	popq	%rax
	movq	%r12, %rdx
	leaq	36(%rsp), %rax
	leaq	.LC19(%rip), %rsi
	pushq	%rax
	leaq	.LC20(%rip), %rdi
	leaq	40(%rsp), %rax
	pushq	%rax
	leaq	64(%rsp), %rax
	pushq	%rax
	pushq	%rbp
	leaq	60(%rsp), %rax
	pushq	%rax
	xorl	%eax, %eax
	leaq	64(%rsp), %r9
	leaq	60(%rsp), %r8
	call	__isoc99_sscanf@PLT
	addq	$48, %rsp
	movl	$2, %edi
	leaq	.LC21(%rip), %rsi
	movl	%eax, %edx
	movl	28(%rsp), %eax
	pushq	%rax
	movl	32(%rsp), %eax
	pushq	%rax
	pushq	56(%rsp)
	pushq	%rbp
	movl	52(%rsp), %eax
	pushq	%rax
	movl	56(%rsp), %eax
	pushq	%rax
	movl	60(%rsp), %r9d
	xorl	%eax, %eax
	movl	56(%rsp), %r8d
	movl	52(%rsp), %ecx
	call	__printf_chk@PLT
	addq	$48, %rsp
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L28:
	movsbl	52(%rsp), %edx
	movl	4(%rsp), %ecx
	movq	%r14, %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
.L27:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	__isoc99_scanf@PLT
	movl	%eax, %ebx
	cmpl	$2, %eax
	je	.L28
	movq	stdin(%rip), %rdi
	movq	%rbp, %rdx
	leaq	.LC24(%rip), %rsi
	xorl	%eax, %eax
	call	__isoc99_fscanf@PLT
	movl	%ebx, %edx
	movl	$2, %edi
	leaq	.LC25(%rip), %rsi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	subq	$8, %rsp
	xorl	%eax, %eax
	movl	$2, %r9d
	pushq	$5
	movl	$1, %r8d
	leaq	.LC26(%rip), %rcx
	leaq	.LC27(%rip), %rdx
	pushq	$4
	movl	$2, %esi
	movl	$1, %edi
	pushq	$3
	call	__dprintf_chk@PLT
	addq	$224, %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

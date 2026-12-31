	.file	"signals.c"
	.text
	.p2align 4
	.type	handler, @function
handler:
	lock addl	$1, handled(%rip)
	lock addl	$1, added(%rip)
	movl	$-1, %eax
	lock xaddl	%eax, subtracted(%rip)
	testl	%eax, %eax
	je	.L7
.L2:
	lock addl	$1, taken(%rip)
	lock addb	$1, small(%rip)
	lock xorq	$2, bits(%rip)
	movl	looped(%rip), %eax
.L3:
	leal	1(%rax), %edx
	lock cmpxchgl	%edx, looped(%rip)
	jne	.L3
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	lock orq	$0, (%rsp)
	jmp	.L2
	.size	handler, .-handler
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"lost: %d by addition, %d by subtraction, %d by exchange, %d in a loop, %d of 8 bits, %lx of single bits\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	pushq	%r14
	xorl	%eax, %eax
	movl	$18, %ecx
	xorl	%edx, %edx
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	subq	$160, %rsp
	leaq	16(%rsp), %rdi
	leaq	8(%rsp), %r12
	rep stosq
	movq	%r12, %rsi
	leaq	handler(%rip), %rax
	movl	$10, %edi
	movq	%rax, 8(%rsp)
	call	sigaction@PLT
	testl	%eax, %eax
	je	.L9
.L11:
	movl	$1, %ebx
.L8:
	addq	$160, %rsp
	movl	%ebx, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
.L9:
	movl	%eax, %ebx
	call	getpid@PLT
	movl	%eax, %ebp
	call	fork@PLT
	movl	%eax, %r14d
	testl	%eax, %eax
	js	.L11
	jne	.L29
	movl	$1, %ebx
	.p2align 4,,10
	.p2align 3
.L12:
	call	getppid@PLT
	cmpl	%ebp, %eax
	jne	.L18
	movl	$10, %esi
	movl	%ebp, %edi
	call	kill@PLT
	testl	%eax, %eax
	jne	.L18
	imull	$1103515245, %ebx, %ebx
	addl	$12345, %ebx
	movl	%ebx, %eax
	shrl	$22, %eax
	movl	%eax, 4(%rsp)
	movl	4(%rsp), %eax
	testl	%eax, %eax
	je	.L12
	.p2align 4,,10
	.p2align 3
.L15:
	movl	4(%rsp), %eax
	subl	$1, %eax
	movl	%eax, 4(%rsp)
	movl	4(%rsp), %eax
	testl	%eax, %eax
	jne	.L15
	jmp	.L12
.L29:
	xorl	%r13d, %r13d
	xorl	%ebp, %ebp
	xorl	%ecx, %ecx
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L20:
	lock addl	$1, added(%rip)
	lock subl	$1, subtracted(%rip)
	movl	%ecx, %eax
	xchgl	taken(%rip), %eax
	addl	%eax, %r13d
	lock addb	$1, small(%rip)
	lock xorq	$1, bits(%rip)
	movl	looped(%rip), %eax
.L19:
	leal	1(%rax), %edx
	lock cmpxchgl	%edx, looped(%rip)
	jne	.L19
	addl	$1, %ebp
.L13:
	movl	handled(%rip), %eax
	cmpl	$2999, %eax
	jle	.L20
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$10, %edi
	movq	$1, 8(%rsp)
	call	sigaction@PLT
	movl	$9, %esi
	movl	%r14d, %edi
	call	kill@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%r14d, %edi
	call	waitpid@PLT
	movl	handled(%rip), %r9d
	addl	%ebp, %r9d
	andl	$1, %ebp
	movl	%r9d, %edx
	movq	bits(%rip), %r11
	movl	handled(%rip), %eax
	addl	%eax, %eax
	andl	$2, %eax
	orl	%ebp, %eax
	cltq
	xorq	%r11, %rax
	movzbl	small(%rip), %r10d
	movl	looped(%rip), %edi
	movl	handled(%rip), %r8d
	subl	%r13d, %r8d
	movl	taken(%rip), %esi
	subl	%esi, %r8d
	leaq	.LC0(%rip), %rsi
	movl	subtracted(%rip), %ecx
	addl	%r9d, %ecx
	movl	added(%rip), %r12d
	subl	%r12d, %edx
	pushq	%rax
	movl	%r9d, %eax
	subl	%edi, %r9d
	subl	%r10d, %eax
	movl	$2, %edi
	movzbl	%al, %eax
	pushq	%rax
	xorl	%eax, %eax
	call	__printf_chk@PLT
	popq	%rax
	popq	%rdx
	jmp	.L8
.L18:
	xorl	%edi, %edi
	call	_exit@PLT
	.size	main, .-main
	.local	bits
	.comm	bits,8,8
	.local	small
	.comm	small,1,1
	.local	looped
	.comm	looped,4,4
	.local	taken
	.comm	taken,4,4
	.local	subtracted
	.comm	subtracted,4,4
	.local	added
	.comm	added,4,4
	.local	handled
	.comm	handled,4,4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

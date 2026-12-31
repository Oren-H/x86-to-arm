	.file	"signals.c"
	.text
	.local	handled
	.comm	handled,4,4
	.local	added
	.comm	added,4,4
	.local	subtracted
	.comm	subtracted,4,4
	.local	taken
	.comm	taken,4,4
	.local	looped
	.comm	looped,4,4
	.local	small
	.comm	small,1,1
	.local	bits
	.comm	bits,8,8
	.type	add_by_loop, @function
add_by_loop:
	pushq	%rbp
	movq	%rsp, %rbp
	movl	%edi, -36(%rbp)
	leaq	looped(%rip), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -24(%rbp)
	movl	-24(%rbp), %eax
	movl	%eax, -20(%rbp)
	nop
.L3:
	leaq	looped(%rip), %rax
	movq	%rax, -16(%rbp)
	movl	-20(%rbp), %edx
	movl	-36(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -28(%rbp)
	movl	-28(%rbp), %eax
	movl	%eax, %ecx
	movq	-16(%rbp), %rsi
	leaq	-20(%rbp), %rdx
	movl	(%rdx), %eax
	lock cmpxchgl	%ecx, (%rsi)
	movl	%eax, %ecx
	sete	%al
	testb	%al, %al
	jne	.L2
	movl	%ecx, (%rdx)
.L2:
	xorl	$1, %eax
	testb	%al, %al
	jne	.L3
	nop
	nop
	popq	%rbp
	ret
	.size	add_by_loop, .-add_by_loop
	.type	handler, @function
handler:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$8, %rsp
	movl	%edi, -4(%rbp)
	lock addl	$1, handled(%rip)
	lock addl	$1, added(%rip)
	movl	$1, %eax
	negl	%eax
	lock xaddl	%eax, subtracted(%rip)
	testl	%eax, %eax
	jne	.L5
	lock orq	$0, (%rsp)
.L5:
	lock addl	$1, taken(%rip)
	lock addb	$1, small(%rip)
	lock xorq	$2, bits(%rip)
	movl	$1, %edi
	call	add_by_loop
	nop
	leave
	ret
	.size	handler, .-handler
	.section	.rodata
	.align 8
.LC0:
	.string	"lost: %d by addition, %d by subtraction, %d by exchange, %d in a loop, %d of 8 bits, %lx of single bits\n"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$272, %rsp
	leaq	-248(%rbp), %rdx
	movl	$0, %eax
	movl	$19, %ecx
	movq	%rdx, %rdi
	rep stosq
	leaq	handler(%rip), %rax
	movq	%rax, -248(%rbp)
	leaq	-248(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	sigaction@PLT
	testl	%eax, %eax
	je	.L7
	movl	$1, %eax
	jmp	.L18
.L7:
	call	getpid@PLT
	movl	%eax, -16(%rbp)
	call	fork@PLT
	movl	%eax, -20(%rbp)
	cmpl	$0, -20(%rbp)
	jns	.L9
	movl	$1, %eax
	jmp	.L18
.L9:
	cmpl	$0, -20(%rbp)
	jne	.L10
	movl	$1, -4(%rbp)
	jmp	.L11
.L15:
	movl	-4(%rbp), %eax
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	shrl	$22, %eax
	movl	%eax, -252(%rbp)
	jmp	.L12
.L13:
	movl	-252(%rbp), %eax
	subl	$1, %eax
	movl	%eax, -252(%rbp)
.L12:
	movl	-252(%rbp), %eax
	testl	%eax, %eax
	jne	.L13
.L11:
	call	getppid@PLT
	cmpl	%eax, -16(%rbp)
	jne	.L14
	movl	-16(%rbp), %eax
	movl	$10, %esi
	movl	%eax, %edi
	call	kill@PLT
	testl	%eax, %eax
	je	.L15
.L14:
	movl	$0, %edi
	call	_exit@PLT
.L10:
	movl	$0, -8(%rbp)
	movl	$0, -12(%rbp)
	jmp	.L16
.L17:
	lock addl	$1, added(%rip)
	lock subl	$1, subtracted(%rip)
	leaq	taken(%rip), %rax
	movq	%rax, -48(%rbp)
	movl	$0, -256(%rbp)
	movl	-256(%rbp), %eax
	movl	%eax, %edx
	movq	-48(%rbp), %rax
	xchgl	(%rax), %edx
	movl	%edx, %eax
	movl	%eax, -260(%rbp)
	movl	-260(%rbp), %eax
	addl	%eax, -12(%rbp)
	lock addb	$1, small(%rip)
	lock xorq	$1, bits(%rip)
	movl	$1, %edi
	call	add_by_loop
	addl	$1, -8(%rbp)
.L16:
	leaq	handled(%rip), %rax
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -264(%rbp)
	movl	-264(%rbp), %eax
	cmpl	$2999, %eax
	jle	.L17
	movq	$1, -248(%rbp)
	leaq	-248(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	sigaction@PLT
	movl	-20(%rbp), %eax
	movl	$9, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	-20(%rbp), %eax
	movl	$0, %edx
	movl	$0, %esi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	handled(%rip), %eax
	movl	%eax, -92(%rbp)
	movl	-92(%rbp), %edx
	movl	-8(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -36(%rbp)
	movq	bits(%rip), %rax
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rdx
	movl	-8(%rbp), %eax
	andl	$1, %eax
	movl	%eax, %ecx
	movl	handled(%rip), %eax
	movl	%eax, -76(%rbp)
	movl	-76(%rbp), %eax
	addl	%eax, %eax
	andl	$2, %eax
	orl	%ecx, %eax
	cltq
	movq	%rdx, %rdi
	xorq	%rax, %rdi
	movl	-36(%rbp), %eax
	movl	%eax, %ecx
	movzbl	small(%rip), %eax
	movb	%al, -69(%rbp)
	movzbl	-69(%rbp), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	movzbl	%al, %r8d
	movl	looped(%rip), %eax
	movl	%eax, -68(%rbp)
	movl	-68(%rbp), %eax
	movl	-36(%rbp), %edx
	subl	%eax, %edx
	movl	%edx, %r10d
	movl	handled(%rip), %eax
	movl	%eax, -64(%rbp)
	movl	-64(%rbp), %eax
	subl	-12(%rbp), %eax
	movl	%eax, %edx
	movl	taken(%rip), %eax
	movl	%eax, -60(%rbp)
	movl	-60(%rbp), %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movl	subtracted(%rip), %eax
	movl	%eax, -56(%rbp)
	movl	-56(%rbp), %edx
	movl	-36(%rbp), %eax
	addl	%eax, %edx
	movl	added(%rip), %eax
	movl	%eax, -52(%rbp)
	movl	-52(%rbp), %esi
	movl	-36(%rbp), %eax
	subl	%esi, %eax
	subq	$8, %rsp
	pushq	%rdi
	movl	%r8d, %r9d
	movl	%r10d, %r8d
	movl	%eax, %esi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$16, %rsp
	movl	$0, %eax
.L18:
	leave
	ret
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

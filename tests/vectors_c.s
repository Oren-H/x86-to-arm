	.file	"vectors_c.c"
	.text
	.p2align 4
	.type	v_8to16_loop, @function
v_8to16_loop:
	pxor	%xmm0, %xmm0
	movdqu	(%rsi), %xmm1
	movsbw	64(%rsi), %ax
	movdqa	%xmm0, %xmm2
	pcmpgtb	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	movw	%ax, 128(%rdi)
	movsbw	65(%rsi), %ax
	movw	%ax, 130(%rdi)
	movsbw	66(%rsi), %ax
	punpckhbw	%xmm2, %xmm1
	punpcklbw	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	16(%rsi), %xmm1
	movups	%xmm3, (%rdi)
	pcmpgtb	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	movw	%ax, 132(%rdi)
	punpckhbw	%xmm2, %xmm1
	punpcklbw	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	32(%rsi), %xmm1
	movups	%xmm3, 32(%rdi)
	pcmpgtb	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhbw	%xmm2, %xmm1
	punpcklbw	%xmm2, %xmm3
	movups	%xmm1, 80(%rdi)
	movdqu	48(%rsi), %xmm1
	movups	%xmm3, 64(%rdi)
	pcmpgtb	%xmm1, %xmm0
	movdqa	%xmm1, %xmm2
	punpcklbw	%xmm0, %xmm2
	punpckhbw	%xmm0, %xmm1
	movups	%xmm2, 96(%rdi)
	movups	%xmm1, 112(%rdi)
	ret
	.size	v_8to16_loop, .-v_8to16_loop
	.p2align 4
	.type	v_u8to32_loop, @function
v_u8to32_loop:
	movdqu	(%rsi), %xmm2
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	movzbl	64(%rsi), %eax
	movdqa	%xmm2, %xmm3
	punpckhbw	%xmm1, %xmm2
	movl	%eax, 256(%rdi)
	movzbl	65(%rsi), %eax
	punpcklbw	%xmm1, %xmm3
	movdqa	%xmm3, %xmm4
	punpckhwd	%xmm0, %xmm3
	movl	%eax, 260(%rdi)
	movzbl	66(%rsi), %eax
	movups	%xmm3, 16(%rdi)
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm0, %xmm2
	punpcklwd	%xmm0, %xmm4
	movups	%xmm2, 48(%rdi)
	movdqu	16(%rsi), %xmm2
	punpcklwd	%xmm0, %xmm3
	movups	%xmm3, 32(%rdi)
	movdqa	%xmm2, %xmm3
	movups	%xmm4, (%rdi)
	punpckhbw	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm3
	movl	%eax, 264(%rdi)
	movdqa	%xmm3, %xmm4
	punpckhwd	%xmm0, %xmm3
	movups	%xmm3, 80(%rdi)
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm0, %xmm2
	punpcklwd	%xmm0, %xmm4
	movups	%xmm2, 112(%rdi)
	movdqu	32(%rsi), %xmm2
	punpcklwd	%xmm0, %xmm3
	movups	%xmm3, 96(%rdi)
	movdqa	%xmm2, %xmm3
	movups	%xmm4, 64(%rdi)
	punpckhbw	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm3
	movdqa	%xmm3, %xmm4
	punpckhwd	%xmm0, %xmm3
	movups	%xmm3, 144(%rdi)
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm0, %xmm2
	punpcklwd	%xmm0, %xmm4
	movups	%xmm2, 176(%rdi)
	movdqu	48(%rsi), %xmm2
	punpcklwd	%xmm0, %xmm3
	movups	%xmm3, 160(%rdi)
	movdqa	%xmm2, %xmm3
	punpckhbw	%xmm1, %xmm2
	movups	%xmm4, 128(%rdi)
	punpcklbw	%xmm1, %xmm3
	movdqa	%xmm3, %xmm1
	punpckhwd	%xmm0, %xmm3
	punpcklwd	%xmm0, %xmm1
	movups	%xmm3, 208(%rdi)
	movups	%xmm1, 192(%rdi)
	movdqa	%xmm2, %xmm1
	punpckhwd	%xmm0, %xmm2
	punpcklwd	%xmm0, %xmm1
	movups	%xmm2, 240(%rdi)
	movups	%xmm1, 224(%rdi)
	ret
	.size	v_u8to32_loop, .-v_u8to32_loop
	.p2align 4
	.type	v_16to64_loop, @function
v_16to64_loop:
	pxor	%xmm1, %xmm1
	movdqu	(%rsi), %xmm2
	movdqa	%xmm1, %xmm0
	pcmpgtw	%xmm2, %xmm0
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm0, %xmm3
	punpckhwd	%xmm0, %xmm2
	pxor	%xmm0, %xmm0
	movdqa	%xmm0, %xmm4
	movdqa	%xmm3, %xmm5
	pcmpgtd	%xmm3, %xmm4
	punpckhdq	%xmm4, %xmm3
	punpckldq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	movups	%xmm3, 16(%rdi)
	movdqa	%xmm0, %xmm3
	pcmpgtd	%xmm2, %xmm3
	movups	%xmm5, (%rdi)
	punpckhdq	%xmm3, %xmm2
	punpckldq	%xmm3, %xmm4
	movups	%xmm2, 48(%rdi)
	movdqu	16(%rsi), %xmm2
	movups	%xmm4, 32(%rdi)
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm4, %xmm3
	punpckhwd	%xmm4, %xmm2
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm3, %xmm4
	movdqa	%xmm3, %xmm5
	punpckhdq	%xmm4, %xmm3
	punpckldq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	movups	%xmm3, 80(%rdi)
	movdqa	%xmm0, %xmm3
	pcmpgtd	%xmm2, %xmm3
	movups	%xmm5, 64(%rdi)
	punpckhdq	%xmm3, %xmm2
	punpckldq	%xmm3, %xmm4
	movups	%xmm2, 112(%rdi)
	movdqu	32(%rsi), %xmm2
	movups	%xmm4, 96(%rdi)
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm4, %xmm3
	punpckhwd	%xmm4, %xmm2
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm3, %xmm4
	movdqa	%xmm3, %xmm5
	punpckhdq	%xmm4, %xmm3
	punpckldq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	movups	%xmm3, 144(%rdi)
	movdqa	%xmm0, %xmm3
	pcmpgtd	%xmm2, %xmm3
	movups	%xmm5, 128(%rdi)
	punpckhdq	%xmm3, %xmm2
	punpckldq	%xmm3, %xmm4
	movups	%xmm2, 176(%rdi)
	movdqu	48(%rsi), %xmm2
	movups	%xmm4, 160(%rdi)
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm4, %xmm3
	punpckhwd	%xmm4, %xmm2
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm3, %xmm4
	movdqa	%xmm3, %xmm5
	punpckhdq	%xmm4, %xmm3
	punpckldq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	movups	%xmm3, 208(%rdi)
	movdqa	%xmm0, %xmm3
	pcmpgtd	%xmm2, %xmm3
	movups	%xmm5, 192(%rdi)
	punpckhdq	%xmm3, %xmm2
	punpckldq	%xmm3, %xmm4
	movups	%xmm2, 240(%rdi)
	movdqu	64(%rsi), %xmm2
	movups	%xmm4, 224(%rdi)
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm4, %xmm3
	punpckhwd	%xmm4, %xmm2
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm3, %xmm4
	movdqa	%xmm3, %xmm5
	punpckhdq	%xmm4, %xmm3
	punpckldq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	movups	%xmm3, 272(%rdi)
	movdqa	%xmm0, %xmm3
	pcmpgtd	%xmm2, %xmm3
	movups	%xmm5, 256(%rdi)
	punpckhdq	%xmm3, %xmm2
	punpckldq	%xmm3, %xmm4
	movups	%xmm2, 304(%rdi)
	movdqu	80(%rsi), %xmm2
	movups	%xmm4, 288(%rdi)
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm4, %xmm3
	punpckhwd	%xmm4, %xmm2
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm3, %xmm4
	movdqa	%xmm3, %xmm5
	punpckhdq	%xmm4, %xmm3
	punpckldq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	movups	%xmm3, 336(%rdi)
	movdqa	%xmm0, %xmm3
	pcmpgtd	%xmm2, %xmm3
	movups	%xmm5, 320(%rdi)
	punpckhdq	%xmm3, %xmm2
	punpckldq	%xmm3, %xmm4
	movups	%xmm2, 368(%rdi)
	movdqu	96(%rsi), %xmm2
	movups	%xmm4, 352(%rdi)
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm4, %xmm3
	punpckhwd	%xmm4, %xmm2
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm3, %xmm4
	movdqa	%xmm3, %xmm5
	punpckldq	%xmm4, %xmm5
	punpckhdq	%xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	movups	%xmm5, 384(%rdi)
	movups	%xmm3, 400(%rdi)
	movdqa	%xmm0, %xmm3
	movswq	128(%rsi), %rax
	pcmpgtd	%xmm2, %xmm3
	movq	%rax, 512(%rdi)
	movswq	130(%rsi), %rax
	punpckhdq	%xmm3, %xmm2
	punpckldq	%xmm3, %xmm4
	movq	%rax, 520(%rdi)
	movswq	132(%rsi), %rax
	movups	%xmm2, 432(%rdi)
	movdqu	112(%rsi), %xmm2
	movups	%xmm4, 416(%rdi)
	pcmpgtw	%xmm2, %xmm1
	movdqa	%xmm2, %xmm3
	movq	%rax, 528(%rdi)
	punpcklwd	%xmm1, %xmm3
	punpckhwd	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pcmpgtd	%xmm2, %xmm0
	movdqa	%xmm3, %xmm4
	punpckldq	%xmm1, %xmm4
	punpckhdq	%xmm1, %xmm3
	movdqa	%xmm2, %xmm1
	punpckldq	%xmm0, %xmm1
	punpckhdq	%xmm0, %xmm2
	movups	%xmm4, 448(%rdi)
	movups	%xmm3, 464(%rdi)
	movups	%xmm1, 480(%rdi)
	movups	%xmm2, 496(%rdi)
	ret
	.size	v_16to64_loop, .-v_16to64_loop
	.p2align 4
	.type	v_u32to64_loop, @function
v_u32to64_loop:
	movdqu	(%rsi), %xmm1
	pxor	%xmm0, %xmm0
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	16(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, (%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	32(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 32(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	48(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 64(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	64(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 96(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	80(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 128(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 176(%rdi)
	movdqu	96(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 160(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqu	112(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 192(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	movdqu	128(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 224(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 272(%rdi)
	movdqu	144(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 256(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 304(%rdi)
	movdqu	160(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 288(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 320(%rdi)
	movups	%xmm1, 336(%rdi)
	movdqu	176(%rsi), %xmm1
	movl	256(%rsi), %eax
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movq	%rax, 512(%rdi)
	movl	260(%rsi), %eax
	movups	%xmm1, 368(%rdi)
	movdqu	192(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 352(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movq	%rax, 520(%rdi)
	movl	264(%rsi), %eax
	movups	%xmm1, 400(%rdi)
	movdqu	208(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 384(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movq	%rax, 528(%rdi)
	movups	%xmm1, 432(%rdi)
	movdqu	224(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 416(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm1, 464(%rdi)
	movdqu	240(%rsi), %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm2, 448(%rdi)
	movdqa	%xmm1, %xmm2
	punpckhdq	%xmm0, %xmm1
	punpckldq	%xmm0, %xmm2
	movups	%xmm1, 496(%rdi)
	movups	%xmm2, 480(%rdi)
	ret
	.size	v_u32to64_loop, .-v_u32to64_loop
	.p2align 4
	.type	v_32to64_loop, @function
v_32to64_loop:
	pxor	%xmm0, %xmm0
	movdqu	(%rsi), %xmm1
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	16(%rsi), %xmm1
	movups	%xmm3, (%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	32(%rsi), %xmm1
	movups	%xmm3, 32(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	48(%rsi), %xmm1
	movups	%xmm3, 64(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 112(%rdi)
	movdqu	64(%rsi), %xmm1
	movups	%xmm3, 96(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 144(%rdi)
	movdqu	80(%rsi), %xmm1
	movups	%xmm3, 128(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 176(%rdi)
	movdqu	96(%rsi), %xmm1
	movups	%xmm3, 160(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 208(%rdi)
	movdqu	112(%rsi), %xmm1
	movups	%xmm3, 192(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 240(%rdi)
	movdqu	128(%rsi), %xmm1
	movups	%xmm3, 224(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 272(%rdi)
	movdqu	144(%rsi), %xmm1
	movups	%xmm3, 256(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 304(%rdi)
	movdqu	160(%rsi), %xmm1
	movups	%xmm3, 288(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckldq	%xmm2, %xmm3
	punpckhdq	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm3, 320(%rdi)
	movups	%xmm1, 336(%rdi)
	movdqu	176(%rsi), %xmm1
	movslq	256(%rsi), %rax
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	movq	%rax, 512(%rdi)
	movslq	260(%rsi), %rax
	movq	%rax, 520(%rdi)
	movslq	264(%rsi), %rax
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 368(%rdi)
	movdqu	192(%rsi), %xmm1
	movups	%xmm3, 352(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	movq	%rax, 528(%rdi)
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 400(%rdi)
	movdqu	208(%rsi), %xmm1
	movups	%xmm3, 384(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 432(%rdi)
	movdqu	224(%rsi), %xmm1
	movups	%xmm3, 416(%rdi)
	pcmpgtd	%xmm1, %xmm2
	movdqa	%xmm1, %xmm3
	punpckhdq	%xmm2, %xmm1
	punpckldq	%xmm2, %xmm3
	movups	%xmm1, 464(%rdi)
	movdqu	240(%rsi), %xmm1
	movups	%xmm3, 448(%rdi)
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm1, %xmm2
	punpckldq	%xmm0, %xmm2
	punpckhdq	%xmm0, %xmm1
	movups	%xmm2, 480(%rdi)
	movups	%xmm1, 496(%rdi)
	ret
	.size	v_32to64_loop, .-v_32to64_loop
	.p2align 4
	.type	v_64to8_loop, @function
v_64to8_loop:
	movdqu	16(%rsi), %xmm5
	movdqu	48(%rsi), %xmm6
	movdqu	(%rsi), %xmm0
	movdqu	32(%rsi), %xmm1
	movdqu	80(%rsi), %xmm7
	shufps	$136, %xmm5, %xmm0
	shufps	$136, %xmm6, %xmm1
	psrld	$9, %xmm0
	psrld	$9, %xmm1
	movdqa	%xmm0, %xmm2
	punpcklwd	%xmm1, %xmm0
	movdqu	112(%rsi), %xmm5
	movdqu	144(%rsi), %xmm6
	punpckhwd	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm2, %xmm1
	punpcklwd	%xmm2, %xmm0
	movdqu	64(%rsi), %xmm2
	punpcklwd	%xmm1, %xmm0
	movdqu	96(%rsi), %xmm1
	shufps	$136, %xmm7, %xmm2
	psrld	$9, %xmm2
	movdqu	176(%rsi), %xmm7
	shufps	$136, %xmm5, %xmm1
	psrld	$9, %xmm1
	movdqa	%xmm2, %xmm3
	movdqu	208(%rsi), %xmm5
	punpcklwd	%xmm1, %xmm2
	punpckhwd	%xmm1, %xmm3
	movdqa	%xmm2, %xmm1
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm1
	punpcklwd	%xmm1, %xmm2
	movdqa	.LC0(%rip), %xmm1
	pand	%xmm1, %xmm2
	pand	%xmm1, %xmm0
	packuswb	%xmm2, %xmm0
	movdqu	160(%rsi), %xmm2
	movups	%xmm0, (%rdi)
	movdqu	128(%rsi), %xmm0
	shufps	$136, %xmm7, %xmm2
	psrld	$9, %xmm2
	movdqu	272(%rsi), %xmm7
	shufps	$136, %xmm6, %xmm0
	psrld	$9, %xmm0
	movdqu	240(%rsi), %xmm6
	movdqa	%xmm0, %xmm3
	punpcklwd	%xmm2, %xmm0
	punpckhwd	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm3, %xmm2
	punpcklwd	%xmm3, %xmm0
	movdqu	224(%rsi), %xmm3
	punpcklwd	%xmm2, %xmm0
	movdqu	192(%rsi), %xmm2
	shufps	$136, %xmm6, %xmm3
	psrld	$9, %xmm3
	pand	%xmm1, %xmm0
	movdqu	336(%rsi), %xmm6
	shufps	$136, %xmm5, %xmm2
	psrld	$9, %xmm2
	movdqu	304(%rsi), %xmm5
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	pand	%xmm1, %xmm2
	packuswb	%xmm2, %xmm0
	movdqu	288(%rsi), %xmm2
	movups	%xmm0, 16(%rdi)
	movdqu	256(%rsi), %xmm0
	shufps	$136, %xmm5, %xmm2
	psrld	$9, %xmm2
	movdqu	400(%rsi), %xmm5
	shufps	$136, %xmm7, %xmm0
	psrld	$9, %xmm0
	movdqu	368(%rsi), %xmm7
	movdqa	%xmm0, %xmm3
	punpcklwd	%xmm2, %xmm0
	punpckhwd	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm3, %xmm2
	punpcklwd	%xmm3, %xmm0
	movdqu	352(%rsi), %xmm3
	punpcklwd	%xmm2, %xmm0
	movdqu	320(%rsi), %xmm2
	shufps	$136, %xmm7, %xmm3
	psrld	$9, %xmm3
	pand	%xmm1, %xmm0
	shufps	$136, %xmm6, %xmm2
	psrld	$9, %xmm2
	movdqu	432(%rsi), %xmm6
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	pand	%xmm1, %xmm2
	packuswb	%xmm2, %xmm0
	movdqu	416(%rsi), %xmm2
	movups	%xmm0, 32(%rdi)
	movdqu	384(%rsi), %xmm0
	shufps	$136, %xmm6, %xmm2
	psrld	$9, %xmm2
	shufps	$136, %xmm5, %xmm0
	psrld	$9, %xmm0
	movdqa	%xmm0, %xmm3
	punpcklwd	%xmm2, %xmm0
	punpckhwd	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm3, %xmm2
	punpcklwd	%xmm3, %xmm0
	punpcklwd	%xmm2, %xmm0
	movdqu	448(%rsi), %xmm2
	movdqu	464(%rsi), %xmm7
	movdqu	480(%rsi), %xmm3
	movdqu	496(%rsi), %xmm5
	pand	%xmm1, %xmm0
	movq	512(%rsi), %rax
	shufps	$136, %xmm7, %xmm2
	psrld	$9, %xmm2
	shufps	$136, %xmm5, %xmm3
	psrld	$9, %xmm3
	movdqa	%xmm2, %xmm4
	shrq	$9, %rax
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movb	%al, 64(%rdi)
	movq	520(%rsi), %rax
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	shrq	$9, %rax
	punpcklwd	%xmm3, %xmm2
	movb	%al, 65(%rdi)
	movq	528(%rsi), %rax
	pand	%xmm2, %xmm1
	packuswb	%xmm1, %xmm0
	shrq	$9, %rax
	movups	%xmm0, 48(%rdi)
	movb	%al, 66(%rdi)
	ret
	.size	v_64to8_loop, .-v_64to8_loop
	.p2align 4
	.type	v_32to16_loop, @function
v_32to16_loop:
	movdqu	16(%rsi), %xmm3
	movdqu	(%rsi), %xmm0
	movdqu	48(%rsi), %xmm5
	movdqu	80(%rsi), %xmm7
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm3, %xmm0
	movdqu	112(%rsi), %xmm4
	movdqu	144(%rsi), %xmm6
	punpckhwd	%xmm3, %xmm1
	movdqa	%xmm0, %xmm2
	movl	256(%rsi), %eax
	movdqu	176(%rsi), %xmm3
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movw	%ax, 128(%rdi)
	movl	260(%rsi), %eax
	movups	%xmm0, (%rdi)
	movdqu	32(%rsi), %xmm0
	movw	%ax, 130(%rdi)
	movl	264(%rsi), %eax
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm5, %xmm0
	punpckhwd	%xmm5, %xmm1
	movdqa	%xmm0, %xmm2
	movdqu	208(%rsi), %xmm5
	movw	%ax, 132(%rdi)
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	64(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm1
	movdqa	%xmm0, %xmm2
	movdqu	240(%rsi), %xmm7
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	96(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm4, %xmm0
	punpckhwd	%xmm4, %xmm1
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	128(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm6, %xmm0
	punpckhwd	%xmm6, %xmm1
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	160(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm3, %xmm0
	punpckhwd	%xmm3, %xmm1
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	192(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm5, %xmm0
	punpckhwd	%xmm5, %xmm1
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	224(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm1
	movdqa	%xmm0, %xmm2
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm0
	punpcklwd	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	ret
	.size	v_32to16_loop, .-v_32to16_loop
	.p2align 4
	.type	v_clip8_loop, @function
v_clip8_loop:
	movdqu	(%rsi), %xmm1
	movdqu	16(%rsi), %xmm4
	pcmpeqd	%xmm2, %xmm2
	xorl	%eax, %eax
	movdqa	.LC0(%rip), %xmm0
	movzwl	128(%rsi), %edx
	movdqa	%xmm1, %xmm3
	movdqa	%xmm4, %xmm5
	pcmpgtw	%xmm2, %xmm3
	pcmpgtw	%xmm2, %xmm5
	movdqa	%xmm0, %xmm6
	pand	%xmm4, %xmm6
	pcmpgtw	%xmm0, %xmm4
	pand	%xmm0, %xmm5
	pand	%xmm0, %xmm3
	packuswb	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	pand	%xmm0, %xmm4
	pand	%xmm1, %xmm5
	pcmpgtw	%xmm0, %xmm1
	packuswb	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	pand	%xmm5, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm4, %xmm1
	movdqa	%xmm1, %xmm4
	pandn	%xmm3, %xmm4
	por	%xmm4, %xmm1
	movdqu	48(%rsi), %xmm4
	movups	%xmm1, (%rdi)
	movdqu	32(%rsi), %xmm1
	movdqa	%xmm4, %xmm5
	pand	%xmm4, %xmm6
	pcmpgtw	%xmm2, %xmm5
	pcmpgtw	%xmm0, %xmm4
	movdqa	%xmm1, %xmm3
	pcmpgtw	%xmm2, %xmm3
	pand	%xmm0, %xmm5
	pand	%xmm0, %xmm4
	pand	%xmm0, %xmm3
	packuswb	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	pand	%xmm1, %xmm5
	pcmpgtw	%xmm0, %xmm1
	packuswb	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	pand	%xmm5, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm4, %xmm1
	movdqa	%xmm1, %xmm4
	pandn	%xmm3, %xmm4
	por	%xmm4, %xmm1
	movdqu	80(%rsi), %xmm4
	movups	%xmm1, 16(%rdi)
	movdqu	64(%rsi), %xmm1
	movdqa	%xmm4, %xmm5
	pand	%xmm4, %xmm6
	pcmpgtw	%xmm2, %xmm5
	pcmpgtw	%xmm0, %xmm4
	movdqa	%xmm1, %xmm3
	pcmpgtw	%xmm2, %xmm3
	pand	%xmm0, %xmm5
	pand	%xmm0, %xmm4
	pand	%xmm0, %xmm3
	packuswb	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	pand	%xmm1, %xmm5
	pcmpgtw	%xmm0, %xmm1
	packuswb	%xmm6, %xmm5
	pand	%xmm5, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm4, %xmm1
	movdqa	%xmm1, %xmm4
	pandn	%xmm3, %xmm4
	por	%xmm4, %xmm1
	movdqu	112(%rsi), %xmm4
	movups	%xmm1, 32(%rdi)
	movdqu	96(%rsi), %xmm1
	movdqa	%xmm4, %xmm5
	movdqa	%xmm1, %xmm3
	pcmpgtw	%xmm2, %xmm5
	pcmpgtw	%xmm2, %xmm3
	movdqa	%xmm3, %xmm2
	movdqa	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm2
	pand	%xmm4, %xmm5
	packuswb	%xmm3, %xmm2
	pcmpgtw	%xmm0, %xmm4
	movdqa	%xmm0, %xmm3
	pand	%xmm1, %xmm3
	pcmpgtw	%xmm0, %xmm1
	packuswb	%xmm5, %xmm3
	pand	%xmm3, %xmm2
	pand	%xmm0, %xmm1
	pand	%xmm4, %xmm0
	packuswb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	testw	%dx, %dx
	js	.L10
	cmpw	$255, %dx
	movl	$-1, %eax
	cmovle	%edx, %eax
.L10:
	movzwl	130(%rsi), %edx
	movb	%al, 64(%rdi)
	xorl	%eax, %eax
	testw	%dx, %dx
	js	.L11
	cmpw	$255, %dx
	movl	$-1, %eax
	cmovle	%edx, %eax
.L11:
	movb	%al, 65(%rdi)
	movzwl	132(%rsi), %eax
	testw	%ax, %ax
	js	.L20
	cmpw	$255, %ax
	movl	$-1, %edx
	cmovg	%edx, %eax
	movb	%al, 66(%rdi)
	ret
.L20:
	xorl	%eax, %eax
	movb	%al, 66(%rdi)
	ret
	.size	v_clip8_loop, .-v_clip8_loop
	.p2align 4
	.type	v_clip16_loop, @function
v_clip16_loop:
	movdqu	(%rsi), %xmm0
	movdqu	16(%rsi), %xmm6
	movl	$-32768, %eax
	movdqa	.LC1(%rip), %xmm3
	movdqu	48(%rsi), %xmm7
	movdqa	%xmm0, %xmm1
	movdqa	%xmm6, %xmm4
	movl	256(%rsi), %edx
	pcmpgtd	%xmm3, %xmm4
	pcmpgtd	%xmm3, %xmm1
	movdqa	%xmm7, %xmm8
	pcmpgtd	%xmm3, %xmm8
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm4, %xmm1
	punpckhwd	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	punpcklwd	%xmm4, %xmm1
	punpcklwd	%xmm6, %xmm2
	movdqa	%xmm0, %xmm4
	punpckhwd	%xmm6, %xmm4
	movdqa	%xmm2, %xmm5
	punpckhwd	%xmm4, %xmm5
	punpcklwd	%xmm4, %xmm2
	movdqa	.LC2(%rip), %xmm4
	punpcklwd	%xmm5, %xmm2
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm1, %xmm5
	movdqa	.LC3(%rip), %xmm1
	pcmpgtd	%xmm1, %xmm6
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	punpcklwd	%xmm6, %xmm0
	punpckhwd	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	punpckhwd	%xmm2, %xmm6
	punpcklwd	%xmm2, %xmm0
	movdqa	.LC4(%rip), %xmm2
	punpcklwd	%xmm6, %xmm0
	movdqa	%xmm2, %xmm6
	pand	%xmm0, %xmm6
	pandn	%xmm5, %xmm0
	por	%xmm6, %xmm0
	movups	%xmm0, (%rdi)
	movdqu	32(%rsi), %xmm0
	movdqa	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm5
	movdqa	%xmm5, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpckhwd	%xmm8, %xmm6
	movdqa	%xmm5, %xmm8
	punpckhwd	%xmm6, %xmm8
	punpcklwd	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpcklwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm8
	punpckhwd	%xmm7, %xmm8
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm6, %xmm9
	pcmpgtd	%xmm1, %xmm7
	punpckhwd	%xmm8, %xmm9
	punpcklwd	%xmm8, %xmm6
	punpcklwd	%xmm9, %xmm6
	pand	%xmm5, %xmm6
	pandn	%xmm4, %xmm5
	por	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm7
	punpckhwd	%xmm6, %xmm7
	punpcklwd	%xmm6, %xmm0
	movdqa	%xmm2, %xmm6
	punpcklwd	%xmm7, %xmm0
	movdqu	80(%rsi), %xmm7
	pand	%xmm0, %xmm6
	pandn	%xmm5, %xmm0
	por	%xmm6, %xmm0
	movdqa	%xmm7, %xmm8
	movups	%xmm0, 16(%rdi)
	movdqu	64(%rsi), %xmm0
	pcmpgtd	%xmm3, %xmm8
	movdqa	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm5
	movdqa	%xmm5, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpckhwd	%xmm8, %xmm6
	movdqa	%xmm5, %xmm8
	punpckhwd	%xmm6, %xmm8
	punpcklwd	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpcklwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm8
	punpckhwd	%xmm7, %xmm8
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm6, %xmm9
	pcmpgtd	%xmm1, %xmm7
	punpckhwd	%xmm8, %xmm9
	punpcklwd	%xmm8, %xmm6
	punpcklwd	%xmm9, %xmm6
	pand	%xmm5, %xmm6
	pandn	%xmm4, %xmm5
	por	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm7
	punpckhwd	%xmm6, %xmm7
	punpcklwd	%xmm6, %xmm0
	movdqa	%xmm2, %xmm6
	punpcklwd	%xmm7, %xmm0
	movdqu	112(%rsi), %xmm7
	pand	%xmm0, %xmm6
	pandn	%xmm5, %xmm0
	por	%xmm6, %xmm0
	movdqa	%xmm7, %xmm8
	movups	%xmm0, 32(%rdi)
	movdqu	96(%rsi), %xmm0
	pcmpgtd	%xmm3, %xmm8
	movdqa	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm5
	movdqa	%xmm5, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpckhwd	%xmm8, %xmm6
	movdqa	%xmm5, %xmm8
	punpckhwd	%xmm6, %xmm8
	punpcklwd	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpcklwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm8
	punpckhwd	%xmm7, %xmm8
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm6, %xmm9
	pcmpgtd	%xmm1, %xmm7
	punpckhwd	%xmm8, %xmm9
	punpcklwd	%xmm8, %xmm6
	punpcklwd	%xmm9, %xmm6
	pand	%xmm5, %xmm6
	pandn	%xmm4, %xmm5
	por	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm7
	punpckhwd	%xmm6, %xmm7
	punpcklwd	%xmm6, %xmm0
	movdqa	%xmm2, %xmm6
	punpcklwd	%xmm7, %xmm0
	movdqu	144(%rsi), %xmm7
	pand	%xmm0, %xmm6
	pandn	%xmm5, %xmm0
	por	%xmm6, %xmm0
	movdqa	%xmm7, %xmm8
	movups	%xmm0, 48(%rdi)
	movdqu	128(%rsi), %xmm0
	pcmpgtd	%xmm3, %xmm8
	movdqa	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm5
	movdqa	%xmm5, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpckhwd	%xmm8, %xmm6
	movdqa	%xmm5, %xmm8
	punpckhwd	%xmm6, %xmm8
	punpcklwd	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpcklwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm8
	punpckhwd	%xmm7, %xmm8
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm6, %xmm9
	pcmpgtd	%xmm1, %xmm7
	punpckhwd	%xmm8, %xmm9
	punpcklwd	%xmm8, %xmm6
	punpcklwd	%xmm9, %xmm6
	pand	%xmm5, %xmm6
	pandn	%xmm4, %xmm5
	por	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm7
	punpckhwd	%xmm6, %xmm7
	punpcklwd	%xmm6, %xmm0
	movdqa	%xmm2, %xmm6
	punpcklwd	%xmm7, %xmm0
	movdqu	176(%rsi), %xmm7
	pand	%xmm0, %xmm6
	pandn	%xmm5, %xmm0
	por	%xmm6, %xmm0
	movdqa	%xmm7, %xmm8
	movups	%xmm0, 64(%rdi)
	movdqu	160(%rsi), %xmm0
	pcmpgtd	%xmm3, %xmm8
	movdqa	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm5
	movdqa	%xmm5, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpckhwd	%xmm8, %xmm6
	movdqa	%xmm5, %xmm8
	punpckhwd	%xmm6, %xmm8
	punpcklwd	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpcklwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm8
	punpckhwd	%xmm7, %xmm8
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm6, %xmm9
	pcmpgtd	%xmm1, %xmm7
	punpckhwd	%xmm8, %xmm9
	punpcklwd	%xmm8, %xmm6
	punpcklwd	%xmm9, %xmm6
	pand	%xmm5, %xmm6
	pandn	%xmm4, %xmm5
	por	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm7
	punpckhwd	%xmm6, %xmm7
	punpcklwd	%xmm6, %xmm0
	movdqa	%xmm2, %xmm6
	punpcklwd	%xmm7, %xmm0
	movdqu	208(%rsi), %xmm7
	pand	%xmm0, %xmm6
	pandn	%xmm5, %xmm0
	por	%xmm6, %xmm0
	movdqa	%xmm7, %xmm8
	movups	%xmm0, 80(%rdi)
	movdqu	192(%rsi), %xmm0
	pcmpgtd	%xmm3, %xmm8
	movdqa	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm5
	movdqa	%xmm5, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpckhwd	%xmm8, %xmm6
	movdqa	%xmm5, %xmm8
	punpckhwd	%xmm6, %xmm8
	punpcklwd	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm8, %xmm5
	punpcklwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm8
	punpckhwd	%xmm7, %xmm8
	pcmpgtd	%xmm1, %xmm0
	movdqa	%xmm6, %xmm9
	pcmpgtd	%xmm1, %xmm7
	punpckhwd	%xmm8, %xmm9
	punpcklwd	%xmm8, %xmm6
	punpcklwd	%xmm9, %xmm6
	pand	%xmm5, %xmm6
	pandn	%xmm4, %xmm5
	por	%xmm6, %xmm5
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm6
	movdqa	%xmm0, %xmm7
	punpckhwd	%xmm6, %xmm7
	punpcklwd	%xmm6, %xmm0
	movdqa	%xmm2, %xmm6
	punpcklwd	%xmm7, %xmm0
	pand	%xmm0, %xmm6
	pandn	%xmm5, %xmm0
	por	%xmm6, %xmm0
	movdqu	240(%rsi), %xmm6
	movups	%xmm0, 96(%rdi)
	movdqu	224(%rsi), %xmm0
	movdqa	%xmm6, %xmm8
	movdqa	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm8
	pcmpgtd	%xmm3, %xmm5
	movdqa	%xmm5, %xmm3
	movdqa	%xmm5, %xmm7
	punpcklwd	%xmm8, %xmm3
	punpckhwd	%xmm8, %xmm7
	movdqa	%xmm3, %xmm5
	punpcklwd	%xmm7, %xmm3
	punpckhwd	%xmm7, %xmm5
	movdqa	%xmm0, %xmm7
	punpcklwd	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	punpckhwd	%xmm6, %xmm7
	punpcklwd	%xmm6, %xmm5
	pcmpgtd	%xmm1, %xmm0
	pcmpgtd	%xmm1, %xmm6
	movdqa	%xmm5, %xmm8
	punpcklwd	%xmm7, %xmm5
	punpckhwd	%xmm7, %xmm8
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm8, %xmm5
	punpcklwd	%xmm6, %xmm0
	pand	%xmm3, %xmm5
	punpckhwd	%xmm6, %xmm1
	pandn	%xmm4, %xmm3
	movdqa	%xmm0, %xmm4
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm4
	por	%xmm5, %xmm3
	punpcklwd	%xmm4, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm3, %xmm0
	por	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	cmpl	$-32768, %edx
	jl	.L22
	cmpl	$32767, %edx
	movl	$32767, %eax
	cmovle	%edx, %eax
.L22:
	movl	260(%rsi), %edx
	movw	%ax, 128(%rdi)
	movl	$-32768, %eax
	cmpl	$-32768, %edx
	jl	.L23
	cmpl	$32767, %edx
	movl	$32767, %eax
	cmovle	%edx, %eax
.L23:
	movw	%ax, 130(%rdi)
	movl	264(%rsi), %eax
	cmpl	$-32768, %eax
	jge	.L24
	movl	$-32768, %eax
	movw	%ax, 132(%rdi)
	ret
.L24:
	cmpl	$32767, %eax
	movl	$32767, %edx
	cmovg	%edx, %eax
	movw	%ax, 132(%rdi)
	ret
	.size	v_clip16_loop, .-v_clip16_loop
	.p2align 4
	.type	v_itof_loop, @function
v_itof_loop:
	movdqu	(%rsi), %xmm1
	movdqu	16(%rsi), %xmm2
	movdqu	32(%rsi), %xmm3
	movdqu	48(%rsi), %xmm4
	movdqu	64(%rsi), %xmm5
	movdqu	80(%rsi), %xmm6
	cvtdq2ps	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movdqu	96(%rsi), %xmm7
	movdqu	112(%rsi), %xmm1
	cvtdq2ps	%xmm2, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	128(%rsi), %xmm2
	cvtdq2ps	%xmm3, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	144(%rsi), %xmm3
	cvtdq2ps	%xmm4, %xmm0
	movdqu	160(%rsi), %xmm4
	movups	%xmm0, 48(%rdi)
	cvtdq2ps	%xmm5, %xmm0
	movdqu	176(%rsi), %xmm5
	movups	%xmm0, 64(%rdi)
	cvtdq2ps	%xmm6, %xmm0
	movdqu	192(%rsi), %xmm6
	movups	%xmm0, 80(%rdi)
	cvtdq2ps	%xmm7, %xmm0
	movdqu	208(%rsi), %xmm7
	movups	%xmm0, 96(%rdi)
	cvtdq2ps	%xmm1, %xmm0
	movdqu	224(%rsi), %xmm1
	movups	%xmm0, 112(%rdi)
	cvtdq2ps	%xmm2, %xmm0
	movdqu	240(%rsi), %xmm2
	movups	%xmm0, 128(%rdi)
	cvtdq2ps	%xmm3, %xmm0
	movups	%xmm0, 144(%rdi)
	cvtdq2ps	%xmm4, %xmm0
	movups	%xmm0, 160(%rdi)
	cvtdq2ps	%xmm5, %xmm0
	movups	%xmm0, 176(%rdi)
	cvtdq2ps	%xmm6, %xmm0
	movups	%xmm0, 192(%rdi)
	cvtdq2ps	%xmm7, %xmm0
	movups	%xmm0, 208(%rdi)
	cvtdq2ps	%xmm1, %xmm0
	movups	%xmm0, 224(%rdi)
	cvtdq2ps	%xmm2, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	cvtdq2ps	%xmm0, %xmm0
	movlps	%xmm0, 256(%rdi)
	pxor	%xmm0, %xmm0
	cvtsi2ssl	264(%rsi), %xmm0
	movss	%xmm0, 264(%rdi)
	ret
	.size	v_itof_loop, .-v_itof_loop
	.p2align 4
	.type	v_itod_loop, @function
v_itod_loop:
	movdqu	(%rsi), %xmm1
	movdqu	16(%rsi), %xmm2
	cvtdq2pd	(%rsi), %xmm0
	movups	%xmm0, (%rdi)
	movdqu	32(%rsi), %xmm3
	movdqu	48(%rsi), %xmm4
	pshufd	$238, %xmm1, %xmm0
	movdqu	64(%rsi), %xmm5
	movdqu	80(%rsi), %xmm6
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 16(%rdi)
	cvtdq2pd	16(%rsi), %xmm0
	movdqu	96(%rsi), %xmm7
	movups	%xmm0, 32(%rdi)
	pshufd	$238, %xmm2, %xmm0
	movdqu	112(%rsi), %xmm1
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 48(%rdi)
	cvtdq2pd	32(%rsi), %xmm0
	movups	%xmm0, 64(%rdi)
	pshufd	$238, %xmm3, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 80(%rdi)
	cvtdq2pd	48(%rsi), %xmm0
	movups	%xmm0, 96(%rdi)
	pshufd	$238, %xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 112(%rdi)
	cvtdq2pd	64(%rsi), %xmm0
	movups	%xmm0, 128(%rdi)
	pshufd	$238, %xmm5, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 144(%rdi)
	cvtdq2pd	80(%rsi), %xmm0
	movups	%xmm0, 160(%rdi)
	pshufd	$238, %xmm6, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 176(%rdi)
	cvtdq2pd	96(%rsi), %xmm0
	movups	%xmm0, 192(%rdi)
	pshufd	$238, %xmm7, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 208(%rdi)
	cvtdq2pd	112(%rsi), %xmm0
	movups	%xmm0, 224(%rdi)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 240(%rdi)
	cvtdq2pd	128(%rsi), %xmm0
	movdqu	128(%rsi), %xmm2
	movdqu	144(%rsi), %xmm3
	movdqu	160(%rsi), %xmm4
	movups	%xmm0, 256(%rdi)
	pshufd	$238, %xmm2, %xmm0
	movdqu	176(%rsi), %xmm5
	movdqu	192(%rsi), %xmm6
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 272(%rdi)
	cvtdq2pd	144(%rsi), %xmm0
	movdqu	208(%rsi), %xmm7
	movups	%xmm0, 288(%rdi)
	pshufd	$238, %xmm3, %xmm0
	movdqu	224(%rsi), %xmm1
	movdqu	240(%rsi), %xmm2
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 304(%rdi)
	cvtdq2pd	160(%rsi), %xmm0
	movups	%xmm0, 320(%rdi)
	pshufd	$238, %xmm4, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 336(%rdi)
	cvtdq2pd	176(%rsi), %xmm0
	movups	%xmm0, 352(%rdi)
	pshufd	$238, %xmm5, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 368(%rdi)
	cvtdq2pd	192(%rsi), %xmm0
	movups	%xmm0, 384(%rdi)
	pshufd	$238, %xmm6, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 400(%rdi)
	cvtdq2pd	208(%rsi), %xmm0
	movups	%xmm0, 416(%rdi)
	pshufd	$238, %xmm7, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 432(%rdi)
	cvtdq2pd	224(%rsi), %xmm0
	movups	%xmm0, 448(%rdi)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 464(%rdi)
	cvtdq2pd	240(%rsi), %xmm0
	movups	%xmm0, 480(%rdi)
	pshufd	$238, %xmm2, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	movups	%xmm0, 496(%rdi)
	movq	256(%rsi), %xmm3
	cvtdq2pd	%xmm3, %xmm0
	movups	%xmm0, 512(%rdi)
	pxor	%xmm0, %xmm0
	cvtsi2sdl	264(%rsi), %xmm0
	movsd	%xmm0, 528(%rdi)
	ret
	.size	v_itod_loop, .-v_itod_loop
	.p2align 4
	.type	v_ftoi_loop, @function
v_ftoi_loop:
	movups	(%rsi), %xmm1
	movups	16(%rsi), %xmm2
	movups	32(%rsi), %xmm3
	movups	48(%rsi), %xmm4
	movups	64(%rsi), %xmm5
	movups	80(%rsi), %xmm6
	cvttps2dq	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movups	96(%rsi), %xmm7
	movups	112(%rsi), %xmm1
	cvttps2dq	%xmm2, %xmm0
	movups	%xmm0, 16(%rdi)
	movups	128(%rsi), %xmm2
	cvttps2dq	%xmm3, %xmm0
	movups	%xmm0, 32(%rdi)
	movups	144(%rsi), %xmm3
	cvttps2dq	%xmm4, %xmm0
	movups	160(%rsi), %xmm4
	movups	%xmm0, 48(%rdi)
	cvttps2dq	%xmm5, %xmm0
	movups	176(%rsi), %xmm5
	movups	%xmm0, 64(%rdi)
	cvttps2dq	%xmm6, %xmm0
	movups	192(%rsi), %xmm6
	movups	%xmm0, 80(%rdi)
	cvttps2dq	%xmm7, %xmm0
	movups	208(%rsi), %xmm7
	movups	%xmm0, 96(%rdi)
	cvttps2dq	%xmm1, %xmm0
	movups	224(%rsi), %xmm1
	movups	%xmm0, 112(%rdi)
	cvttps2dq	%xmm2, %xmm0
	movups	240(%rsi), %xmm2
	movups	%xmm0, 128(%rdi)
	cvttps2dq	%xmm3, %xmm0
	movups	%xmm0, 144(%rdi)
	cvttps2dq	%xmm4, %xmm0
	movups	%xmm0, 160(%rdi)
	cvttps2dq	%xmm5, %xmm0
	movups	%xmm0, 176(%rdi)
	cvttps2dq	%xmm6, %xmm0
	movups	%xmm0, 192(%rdi)
	cvttps2dq	%xmm7, %xmm0
	movups	%xmm0, 208(%rdi)
	cvttps2dq	%xmm1, %xmm0
	movups	%xmm0, 224(%rdi)
	cvttps2dq	%xmm2, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	cvttss2sil	264(%rsi), %eax
	cvttps2dq	%xmm0, %xmm0
	movq	%xmm0, 256(%rdi)
	movl	%eax, 264(%rdi)
	ret
	.size	v_ftoi_loop, .-v_ftoi_loop
	.p2align 4
	.type	v_dtoi_loop, @function
v_dtoi_loop:
	movupd	(%rsi), %xmm2
	movupd	16(%rsi), %xmm3
	movupd	32(%rsi), %xmm4
	movupd	48(%rsi), %xmm5
	movupd	64(%rsi), %xmm6
	movupd	80(%rsi), %xmm7
	cvttpd2dq	%xmm3, %xmm1
	cvttpd2dq	%xmm2, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	96(%rsi), %xmm2
	movupd	112(%rsi), %xmm3
	cvttpd2dq	%xmm5, %xmm1
	movups	%xmm0, (%rdi)
	cvttpd2dq	%xmm4, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	128(%rsi), %xmm4
	movupd	144(%rsi), %xmm5
	cvttpd2dq	%xmm7, %xmm1
	movups	%xmm0, 16(%rdi)
	cvttpd2dq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	160(%rsi), %xmm6
	cvttpd2dq	%xmm3, %xmm1
	movupd	176(%rsi), %xmm7
	movups	%xmm0, 32(%rdi)
	cvttpd2dq	%xmm2, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	192(%rsi), %xmm2
	movupd	208(%rsi), %xmm3
	cvttpd2dq	%xmm5, %xmm1
	movups	%xmm0, 48(%rdi)
	cvttpd2dq	%xmm4, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	224(%rsi), %xmm4
	cvttpd2dq	%xmm7, %xmm1
	movupd	240(%rsi), %xmm5
	movups	%xmm0, 64(%rdi)
	cvttpd2dq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	256(%rsi), %xmm6
	movupd	272(%rsi), %xmm7
	cvttpd2dq	%xmm3, %xmm1
	movups	%xmm0, 80(%rdi)
	cvttpd2dq	%xmm2, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	288(%rsi), %xmm2
	cvttpd2dq	%xmm5, %xmm1
	movupd	304(%rsi), %xmm3
	movups	%xmm0, 96(%rdi)
	cvttpd2dq	%xmm4, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	320(%rsi), %xmm4
	movupd	336(%rsi), %xmm5
	cvttpd2dq	%xmm7, %xmm1
	movups	%xmm0, 112(%rdi)
	cvttpd2dq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	cvttpd2dq	%xmm3, %xmm1
	movups	%xmm0, 128(%rdi)
	cvttpd2dq	%xmm2, %xmm0
	punpcklqdq	%xmm1, %xmm0
	cvttpd2dq	%xmm5, %xmm1
	movups	%xmm0, 144(%rdi)
	cvttpd2dq	%xmm4, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movups	%xmm0, 160(%rdi)
	movupd	352(%rsi), %xmm6
	movupd	368(%rsi), %xmm7
	movupd	384(%rsi), %xmm2
	movupd	400(%rsi), %xmm3
	cvttpd2dq	%xmm7, %xmm1
	movupd	416(%rsi), %xmm4
	cvttpd2dq	%xmm6, %xmm0
	movupd	432(%rsi), %xmm5
	punpcklqdq	%xmm1, %xmm0
	cvttsd2sil	528(%rsi), %eax
	cvttpd2dq	%xmm3, %xmm1
	movupd	448(%rsi), %xmm6
	movupd	464(%rsi), %xmm7
	movups	%xmm0, 176(%rdi)
	cvttpd2dq	%xmm2, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	480(%rsi), %xmm2
	cvttpd2dq	%xmm5, %xmm1
	movupd	496(%rsi), %xmm3
	movups	%xmm0, 192(%rdi)
	cvttpd2dq	%xmm4, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movupd	512(%rsi), %xmm4
	cvttpd2dq	%xmm7, %xmm1
	movups	%xmm0, 208(%rdi)
	cvttpd2dq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	cvttpd2dq	%xmm3, %xmm1
	movups	%xmm0, 224(%rdi)
	cvttpd2dq	%xmm2, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movups	%xmm0, 240(%rdi)
	cvttpd2dq	%xmm4, %xmm0
	movl	%eax, 264(%rdi)
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_dtoi_loop, .-v_dtoi_loop
	.p2align 4
	.type	v_ftod_loop, @function
v_ftod_loop:
	movups	(%rsi), %xmm1
	movups	16(%rsi), %xmm2
	movups	32(%rsi), %xmm3
	movups	48(%rsi), %xmm4
	cvtps2pd	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	pxor	%xmm0, %xmm0
	movups	64(%rsi), %xmm5
	movhlps	%xmm1, %xmm0
	movups	80(%rsi), %xmm6
	movups	96(%rsi), %xmm7
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 16(%rdi)
	cvtps2pd	%xmm2, %xmm0
	movups	112(%rsi), %xmm1
	movups	%xmm0, 32(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm2, %xmm0
	movups	128(%rsi), %xmm2
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 48(%rdi)
	cvtps2pd	%xmm3, %xmm0
	movups	%xmm0, 64(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm3, %xmm0
	movups	144(%rsi), %xmm3
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 80(%rdi)
	cvtps2pd	%xmm4, %xmm0
	movups	%xmm0, 96(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm4, %xmm0
	movups	160(%rsi), %xmm4
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 112(%rdi)
	cvtps2pd	%xmm5, %xmm0
	movups	%xmm0, 128(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm5, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 144(%rdi)
	cvtps2pd	%xmm6, %xmm0
	movups	%xmm0, 160(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm6, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 176(%rdi)
	cvtps2pd	%xmm7, %xmm0
	movups	%xmm0, 192(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm7, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 208(%rdi)
	cvtps2pd	%xmm1, %xmm0
	movups	%xmm0, 224(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 240(%rdi)
	cvtps2pd	%xmm2, %xmm0
	movups	%xmm0, 256(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm2, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 272(%rdi)
	cvtps2pd	%xmm3, %xmm0
	movups	%xmm0, 288(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm3, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 304(%rdi)
	cvtps2pd	%xmm4, %xmm0
	movups	%xmm0, 320(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm4, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 336(%rdi)
	movups	176(%rsi), %xmm5
	movups	192(%rsi), %xmm6
	movups	208(%rsi), %xmm7
	movups	224(%rsi), %xmm1
	cvtps2pd	%xmm5, %xmm0
	movups	%xmm0, 352(%rdi)
	pxor	%xmm0, %xmm0
	movups	240(%rsi), %xmm2
	movhlps	%xmm5, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 368(%rdi)
	cvtps2pd	%xmm6, %xmm0
	movups	%xmm0, 384(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm6, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 400(%rdi)
	cvtps2pd	%xmm7, %xmm0
	movups	%xmm0, 416(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm7, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 432(%rdi)
	cvtps2pd	%xmm1, %xmm0
	movups	%xmm0, 448(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 464(%rdi)
	cvtps2pd	%xmm2, %xmm0
	movups	%xmm0, 480(%rdi)
	pxor	%xmm0, %xmm0
	movhlps	%xmm2, %xmm0
	cvtps2pd	%xmm0, %xmm0
	movups	%xmm0, 496(%rdi)
	cvtps2pd	256(%rsi), %xmm0
	movups	%xmm0, 512(%rdi)
	pxor	%xmm0, %xmm0
	cvtss2sd	264(%rsi), %xmm0
	movsd	%xmm0, 528(%rdi)
	ret
	.size	v_ftod_loop, .-v_ftod_loop
	.p2align 4
	.type	v_dtof_loop, @function
v_dtof_loop:
	movupd	(%rsi), %xmm2
	movupd	16(%rsi), %xmm3
	movupd	32(%rsi), %xmm4
	movupd	48(%rsi), %xmm5
	movupd	64(%rsi), %xmm6
	movupd	80(%rsi), %xmm7
	cvtpd2ps	%xmm3, %xmm1
	cvtpd2ps	%xmm2, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	96(%rsi), %xmm2
	movupd	112(%rsi), %xmm3
	cvtpd2ps	%xmm5, %xmm1
	movups	%xmm0, (%rdi)
	cvtpd2ps	%xmm4, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	128(%rsi), %xmm4
	movupd	144(%rsi), %xmm5
	cvtpd2ps	%xmm7, %xmm1
	movups	%xmm0, 16(%rdi)
	cvtpd2ps	%xmm6, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	160(%rsi), %xmm6
	cvtpd2ps	%xmm3, %xmm1
	movupd	176(%rsi), %xmm7
	movups	%xmm0, 32(%rdi)
	cvtpd2ps	%xmm2, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	192(%rsi), %xmm2
	movupd	208(%rsi), %xmm3
	cvtpd2ps	%xmm5, %xmm1
	movups	%xmm0, 48(%rdi)
	cvtpd2ps	%xmm4, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	224(%rsi), %xmm4
	cvtpd2ps	%xmm7, %xmm1
	movupd	240(%rsi), %xmm5
	movups	%xmm0, 64(%rdi)
	cvtpd2ps	%xmm6, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	256(%rsi), %xmm6
	movupd	272(%rsi), %xmm7
	cvtpd2ps	%xmm3, %xmm1
	movups	%xmm0, 80(%rdi)
	cvtpd2ps	%xmm2, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	288(%rsi), %xmm2
	cvtpd2ps	%xmm5, %xmm1
	movupd	304(%rsi), %xmm3
	movups	%xmm0, 96(%rdi)
	cvtpd2ps	%xmm4, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	320(%rsi), %xmm4
	movupd	336(%rsi), %xmm5
	cvtpd2ps	%xmm7, %xmm1
	movups	%xmm0, 112(%rdi)
	cvtpd2ps	%xmm6, %xmm0
	movlhps	%xmm1, %xmm0
	cvtpd2ps	%xmm3, %xmm1
	movups	%xmm0, 128(%rdi)
	cvtpd2ps	%xmm2, %xmm0
	movlhps	%xmm1, %xmm0
	cvtpd2ps	%xmm5, %xmm1
	movups	%xmm0, 144(%rdi)
	cvtpd2ps	%xmm4, %xmm0
	movlhps	%xmm1, %xmm0
	movups	%xmm0, 160(%rdi)
	movupd	352(%rsi), %xmm6
	movupd	368(%rsi), %xmm7
	movupd	384(%rsi), %xmm2
	movupd	400(%rsi), %xmm3
	cvtpd2ps	%xmm7, %xmm1
	movupd	416(%rsi), %xmm4
	cvtpd2ps	%xmm6, %xmm0
	movupd	432(%rsi), %xmm5
	movlhps	%xmm1, %xmm0
	movupd	448(%rsi), %xmm6
	cvtpd2ps	%xmm3, %xmm1
	movupd	464(%rsi), %xmm7
	movups	%xmm0, 176(%rdi)
	cvtpd2ps	%xmm2, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	480(%rsi), %xmm2
	cvtpd2ps	%xmm5, %xmm1
	movupd	496(%rsi), %xmm3
	movups	%xmm0, 192(%rdi)
	cvtpd2ps	%xmm4, %xmm0
	movlhps	%xmm1, %xmm0
	movupd	512(%rsi), %xmm4
	cvtpd2ps	%xmm7, %xmm1
	movups	%xmm0, 208(%rdi)
	cvtpd2ps	%xmm6, %xmm0
	movlhps	%xmm1, %xmm0
	cvtpd2ps	%xmm3, %xmm1
	movups	%xmm0, 224(%rdi)
	cvtpd2ps	%xmm2, %xmm0
	movlhps	%xmm1, %xmm0
	movups	%xmm0, 240(%rdi)
	cvtpd2ps	%xmm4, %xmm0
	movlps	%xmm0, 256(%rdi)
	pxor	%xmm0, %xmm0
	cvtsd2ss	528(%rsi), %xmm0
	movss	%xmm0, 264(%rdi)
	ret
	.size	v_dtof_loop, .-v_dtof_loop
	.p2align 4
	.type	v_stof_loop, @function
v_stof_loop:
	pxor	%xmm1, %xmm1
	movdqu	(%rsi), %xmm2
	movss	.LC6(%rip), %xmm0
	movdqa	%xmm1, %xmm4
	movswl	128(%rsi), %eax
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	shufps	$0, %xmm0, %xmm0
	punpckhwd	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm3
	movdqa	%xmm1, %xmm4
	cvtdq2ps	%xmm2, %xmm2
	mulps	%xmm0, %xmm2
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	movups	%xmm2, 16(%rdi)
	movdqu	16(%rsi), %xmm2
	movups	%xmm3, (%rdi)
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm3
	movdqa	%xmm1, %xmm4
	cvtdq2ps	%xmm2, %xmm2
	mulps	%xmm0, %xmm2
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	movups	%xmm2, 48(%rdi)
	movdqu	32(%rsi), %xmm2
	movups	%xmm3, 32(%rdi)
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm3
	movdqa	%xmm1, %xmm4
	cvtdq2ps	%xmm2, %xmm2
	mulps	%xmm0, %xmm2
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	movups	%xmm2, 80(%rdi)
	movdqu	48(%rsi), %xmm2
	movups	%xmm3, 64(%rdi)
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm3
	movdqa	%xmm1, %xmm4
	cvtdq2ps	%xmm2, %xmm2
	mulps	%xmm0, %xmm2
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	movups	%xmm2, 112(%rdi)
	movdqu	64(%rsi), %xmm2
	movups	%xmm3, 96(%rdi)
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm3
	movdqa	%xmm1, %xmm4
	cvtdq2ps	%xmm2, %xmm2
	mulps	%xmm0, %xmm2
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	movups	%xmm2, 144(%rdi)
	movdqu	80(%rsi), %xmm2
	movups	%xmm3, 128(%rdi)
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm3
	movdqa	%xmm1, %xmm4
	cvtdq2ps	%xmm2, %xmm2
	mulps	%xmm0, %xmm2
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	movups	%xmm2, 176(%rdi)
	movdqu	96(%rsi), %xmm2
	movups	%xmm3, 160(%rdi)
	pcmpgtw	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm2
	punpcklwd	%xmm4, %xmm3
	cvtdq2ps	%xmm2, %xmm2
	mulps	%xmm0, %xmm2
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	movups	%xmm2, 208(%rdi)
	movdqu	112(%rsi), %xmm2
	movups	%xmm3, 192(%rdi)
	pcmpgtw	%xmm2, %xmm1
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm1, %xmm3
	punpckhwd	%xmm1, %xmm2
	cvtdq2ps	%xmm2, %xmm1
	cvtdq2ps	%xmm3, %xmm3
	mulps	%xmm0, %xmm3
	mulps	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	movups	%xmm3, 224(%rdi)
	movups	%xmm0, 240(%rdi)
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%eax, %xmm0
	movswl	130(%rsi), %eax
	cvtsi2ssl	%eax, %xmm1
	movswl	132(%rsi), %eax
	unpcklps	%xmm1, %xmm0
	movq	.LC7(%rip), %xmm1
	mulps	%xmm1, %xmm0
	movlps	%xmm0, 256(%rdi)
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%eax, %xmm0
	mulss	.LC6(%rip), %xmm0
	movss	%xmm0, 264(%rdi)
	ret
	.size	v_stof_loop, .-v_stof_loop
	.p2align 4
	.type	v_swap_loop, @function
v_swap_loop:
	movdqu	252(%rsi), %xmm1
	movdqu	236(%rsi), %xmm2
	movdqu	220(%rsi), %xmm3
	movdqu	204(%rsi), %xmm4
	pshufd	$27, %xmm1, %xmm0
	movdqu	188(%rsi), %xmm5
	movdqu	172(%rsi), %xmm6
	movups	%xmm0, (%rdi)
	pshufd	$27, %xmm2, %xmm0
	movdqu	156(%rsi), %xmm7
	movdqu	140(%rsi), %xmm1
	movups	%xmm0, 16(%rdi)
	pshufd	$27, %xmm3, %xmm0
	movdqu	124(%rsi), %xmm2
	movdqu	108(%rsi), %xmm3
	movups	%xmm0, 32(%rdi)
	pshufd	$27, %xmm4, %xmm0
	movdqu	92(%rsi), %xmm4
	movups	%xmm0, 48(%rdi)
	pshufd	$27, %xmm5, %xmm0
	movdqu	76(%rsi), %xmm5
	movups	%xmm0, 64(%rdi)
	pshufd	$27, %xmm6, %xmm0
	movdqu	60(%rsi), %xmm6
	movups	%xmm0, 80(%rdi)
	pshufd	$27, %xmm7, %xmm0
	movdqu	44(%rsi), %xmm7
	movups	%xmm0, 96(%rdi)
	pshufd	$27, %xmm1, %xmm0
	movdqu	28(%rsi), %xmm1
	movups	%xmm0, 112(%rdi)
	pshufd	$27, %xmm2, %xmm0
	movdqu	12(%rsi), %xmm2
	movups	%xmm0, 128(%rdi)
	pshufd	$27, %xmm3, %xmm0
	movups	%xmm0, 144(%rdi)
	pshufd	$27, %xmm4, %xmm0
	movups	%xmm0, 160(%rdi)
	pshufd	$27, %xmm5, %xmm0
	movups	%xmm0, 176(%rdi)
	pshufd	$27, %xmm6, %xmm0
	movups	%xmm0, 192(%rdi)
	pshufd	$27, %xmm7, %xmm0
	movups	%xmm0, 208(%rdi)
	pshufd	$27, %xmm1, %xmm0
	movups	%xmm0, 224(%rdi)
	pshufd	$27, %xmm2, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	4(%rsi), %xmm0
	movl	(%rsi), %eax
	pshufd	$225, %xmm0, %xmm0
	movl	%eax, 264(%rdi)
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_swap_loop, .-v_swap_loop
	.p2align 4
	.type	v_swap8_loop, @function
v_swap8_loop:
	leaq	66(%rsi), %rax
	.p2align 4,,10
	.p2align 3
.L41:
	movzbl	(%rax), %edx
	addq	$1, %rdi
	movb	%dl, -1(%rdi)
	movq	%rax, %rdx
	subq	$1, %rax
	cmpq	%rsi, %rdx
	jne	.L41
	ret
	.size	v_swap8_loop, .-v_swap8_loop
	.p2align 4
	.type	v_pairs_loop, @function
v_pairs_loop:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L44:
	movl	%eax, %edx
	xorl	$1, %edx
	movslq	%edx, %rdx
	movzwl	(%rsi,%rdx,2), %edx
	movw	%dx, (%rdi,%rax,2)
	addq	$1, %rax
	cmpq	$67, %rax
	jne	.L44
	ret
	.size	v_pairs_loop, .-v_pairs_loop
	.p2align 4
	.type	v_dot16_loop, @function
v_dot16_loop:
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rsi), %xmm4
	movdqu	48(%rsi), %xmm5
	pmaddwd	%xmm3, %xmm1
	pmaddwd	%xmm2, %xmm0
	movdqu	64(%rsi), %xmm6
	movdqu	80(%rsi), %xmm7
	paddd	%xmm1, %xmm0
	movdqu	32(%rdi), %xmm1
	movdqu	96(%rsi), %xmm2
	movdqu	112(%rsi), %xmm3
	movswl	128(%rdi), %eax
	pmaddwd	%xmm4, %xmm1
	movswl	128(%rsi), %edx
	movswl	130(%rsi), %ecx
	paddd	%xmm1, %xmm0
	movdqu	48(%rdi), %xmm1
	imull	%eax, %edx
	pmaddwd	%xmm5, %xmm1
	paddd	%xmm1, %xmm0
	movdqu	64(%rdi), %xmm1
	pmaddwd	%xmm6, %xmm1
	paddd	%xmm1, %xmm0
	movdqu	80(%rdi), %xmm1
	pmaddwd	%xmm7, %xmm1
	paddd	%xmm1, %xmm0
	movdqu	96(%rdi), %xmm1
	pmaddwd	%xmm2, %xmm1
	paddd	%xmm1, %xmm0
	movdqu	112(%rdi), %xmm1
	pmaddwd	%xmm3, %xmm1
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	addl	%edx, %eax
	movswl	130(%rdi), %edx
	imull	%ecx, %edx
	movswl	132(%rdi), %ecx
	addl	%eax, %edx
	movswl	132(%rsi), %eax
	imull	%ecx, %eax
	addl	%edx, %eax
	ret
	.size	v_dot16_loop, .-v_dot16_loop
	.p2align 4
	.type	v_dot8_loop, @function
v_dot8_loop:
	pxor	%xmm3, %xmm3
	movdqu	(%rdi), %xmm2
	movdqu	(%rsi), %xmm1
	movdqa	%xmm3, %xmm5
	movdqa	%xmm3, %xmm4
	movdqa	%xmm3, %xmm7
	movsbl	64(%rdi), %eax
	pcmpgtb	%xmm1, %xmm5
	pcmpgtb	%xmm2, %xmm4
	movdqa	%xmm1, %xmm6
	movsbl	64(%rsi), %edx
	movdqa	%xmm2, %xmm0
	movsbl	65(%rdi), %ecx
	imull	%eax, %edx
	punpcklbw	%xmm5, %xmm6
	punpcklbw	%xmm4, %xmm0
	punpckhbw	%xmm5, %xmm1
	pmullw	%xmm6, %xmm0
	punpckhbw	%xmm4, %xmm2
	movdqa	%xmm3, %xmm6
	pmullw	%xmm1, %xmm2
	pxor	%xmm1, %xmm1
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm0, %xmm4
	movdqa	%xmm0, %xmm5
	punpckhwd	%xmm4, %xmm5
	punpcklwd	%xmm4, %xmm0
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	paddd	%xmm5, %xmm0
	movdqa	%xmm2, %xmm5
	punpcklwd	%xmm4, %xmm5
	punpckhwd	%xmm4, %xmm2
	paddd	%xmm5, %xmm0
	movdqu	16(%rdi), %xmm5
	paddd	%xmm2, %xmm0
	movdqu	16(%rsi), %xmm2
	pcmpgtb	%xmm5, %xmm7
	movdqa	%xmm5, %xmm8
	pcmpgtb	%xmm2, %xmm6
	movdqa	%xmm2, %xmm4
	punpcklbw	%xmm7, %xmm8
	punpckhbw	%xmm7, %xmm5
	movdqa	%xmm3, %xmm7
	punpcklbw	%xmm6, %xmm4
	punpckhbw	%xmm6, %xmm2
	pmullw	%xmm8, %xmm4
	pmullw	%xmm5, %xmm2
	movdqa	%xmm1, %xmm5
	pcmpgtw	%xmm4, %xmm5
	movdqa	%xmm4, %xmm6
	punpcklwd	%xmm5, %xmm6
	punpckhwd	%xmm5, %xmm4
	movdqa	%xmm2, %xmm5
	paddd	%xmm6, %xmm0
	movdqa	%xmm3, %xmm6
	paddd	%xmm4, %xmm0
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	punpcklwd	%xmm4, %xmm5
	punpckhwd	%xmm4, %xmm2
	paddd	%xmm5, %xmm0
	movdqu	32(%rdi), %xmm5
	paddd	%xmm2, %xmm0
	movdqu	32(%rsi), %xmm2
	pcmpgtb	%xmm5, %xmm7
	movdqa	%xmm5, %xmm8
	pcmpgtb	%xmm2, %xmm6
	movdqa	%xmm2, %xmm4
	punpcklbw	%xmm7, %xmm8
	punpckhbw	%xmm7, %xmm5
	punpcklbw	%xmm6, %xmm4
	punpckhbw	%xmm6, %xmm2
	pmullw	%xmm8, %xmm4
	pmullw	%xmm5, %xmm2
	movdqa	%xmm1, %xmm5
	pcmpgtw	%xmm4, %xmm5
	movdqa	%xmm4, %xmm6
	punpcklwd	%xmm5, %xmm6
	punpckhwd	%xmm5, %xmm4
	movdqa	%xmm2, %xmm5
	paddd	%xmm6, %xmm0
	movdqa	%xmm3, %xmm6
	paddd	%xmm4, %xmm0
	movdqa	%xmm1, %xmm4
	pcmpgtw	%xmm2, %xmm4
	punpcklwd	%xmm4, %xmm5
	punpckhwd	%xmm4, %xmm2
	paddd	%xmm5, %xmm0
	movdqu	48(%rdi), %xmm5
	paddd	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm2
	pcmpgtb	%xmm5, %xmm6
	movdqa	%xmm5, %xmm7
	pcmpgtb	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklbw	%xmm6, %xmm7
	punpckhbw	%xmm6, %xmm5
	punpcklbw	%xmm3, %xmm4
	punpckhbw	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	pmullw	%xmm7, %xmm4
	pmullw	%xmm5, %xmm2
	pcmpgtw	%xmm4, %xmm3
	pcmpgtw	%xmm2, %xmm1
	movdqa	%xmm4, %xmm5
	punpcklwd	%xmm3, %xmm5
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	paddd	%xmm5, %xmm0
	punpcklwd	%xmm1, %xmm3
	punpckhwd	%xmm1, %xmm2
	paddd	%xmm4, %xmm0
	paddd	%xmm3, %xmm0
	paddd	%xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	addl	%edx, %eax
	movsbl	65(%rsi), %edx
	imull	%ecx, %edx
	movsbl	66(%rsi), %ecx
	addl	%eax, %edx
	movsbl	66(%rdi), %eax
	imull	%ecx, %eax
	addl	%edx, %eax
	ret
	.size	v_dot8_loop, .-v_dot8_loop
	.p2align 4
	.type	v_dot32_loop, @function
v_dot32_loop:
	movdqu	(%rdi), %xmm4
	movdqu	(%rsi), %xmm13
	movdqu	16(%rdi), %xmm6
	movdqu	16(%rsi), %xmm12
	movdqa	%xmm4, %xmm15
	movdqa	%xmm13, %xmm14
	movdqu	32(%rdi), %xmm3
	movdqu	32(%rsi), %xmm11
	punpckldq	%xmm4, %xmm15
	punpckldq	%xmm13, %xmm14
	punpckhdq	%xmm4, %xmm4
	movdqu	48(%rdi), %xmm5
	punpckhdq	%xmm13, %xmm13
	pmuludq	%xmm15, %xmm14
	movdqu	64(%rdi), %xmm2
	movdqu	48(%rsi), %xmm9
	pmuludq	%xmm13, %xmm4
	movdqa	%xmm12, %xmm13
	movdqu	64(%rsi), %xmm10
	movdqu	80(%rdi), %xmm1
	punpckldq	%xmm12, %xmm13
	punpckhdq	%xmm12, %xmm12
	movdqu	80(%rsi), %xmm8
	movdqu	112(%rdi), %xmm0
	movdqu	112(%rsi), %xmm7
	paddq	%xmm14, %xmm4
	movdqa	%xmm6, %xmm14
	punpckldq	%xmm6, %xmm14
	punpckhdq	%xmm6, %xmm6
	pmuludq	%xmm12, %xmm6
	pmuludq	%xmm14, %xmm13
	paddq	%xmm6, %xmm13
	movdqa	%xmm3, %xmm6
	paddq	%xmm4, %xmm13
	movdqa	%xmm11, %xmm4
	punpckldq	%xmm3, %xmm6
	punpckldq	%xmm11, %xmm4
	punpckhdq	%xmm3, %xmm3
	punpckhdq	%xmm11, %xmm11
	pmuludq	%xmm11, %xmm3
	pmuludq	%xmm4, %xmm6
	paddq	%xmm3, %xmm6
	movdqa	%xmm5, %xmm3
	movdqa	%xmm6, %xmm4
	movdqa	%xmm9, %xmm6
	punpckldq	%xmm5, %xmm3
	punpckldq	%xmm9, %xmm6
	punpckhdq	%xmm5, %xmm5
	punpckhdq	%xmm9, %xmm9
	pmuludq	%xmm6, %xmm3
	pmuludq	%xmm9, %xmm5
	movdqa	%xmm2, %xmm6
	punpckldq	%xmm2, %xmm6
	punpckhdq	%xmm2, %xmm2
	paddq	%xmm3, %xmm4
	movdqa	%xmm10, %xmm3
	punpckldq	%xmm10, %xmm3
	punpckhdq	%xmm10, %xmm10
	paddq	%xmm13, %xmm4
	pmuludq	%xmm6, %xmm3
	pmuludq	%xmm10, %xmm2
	paddq	%xmm3, %xmm2
	movdqa	%xmm8, %xmm3
	paddq	%xmm5, %xmm2
	punpckldq	%xmm8, %xmm3
	punpckhdq	%xmm8, %xmm8
	paddq	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm4
	punpckhdq	%xmm1, %xmm1
	pmuludq	%xmm8, %xmm1
	pmuludq	%xmm3, %xmm4
	paddq	%xmm1, %xmm4
	movdqu	96(%rdi), %xmm1
	movdqa	%xmm4, %xmm3
	movdqu	96(%rsi), %xmm4
	punpckldq	%xmm1, %xmm1
	movdqa	%xmm4, %xmm5
	punpckldq	%xmm4, %xmm4
	pmuludq	%xmm4, %xmm1
	paddq	%xmm1, %xmm3
	movdqa	%xmm7, %xmm1
	paddq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	punpckldq	%xmm7, %xmm1
	punpckldq	%xmm0, %xmm2
	punpckhdq	%xmm7, %xmm7
	punpckhdq	%xmm0, %xmm0
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm7, %xmm0
	movdqa	%xmm5, %xmm2
	punpckhdq	%xmm5, %xmm2
	paddq	%xmm1, %xmm0
	movdqu	96(%rdi), %xmm1
	punpckhdq	%xmm1, %xmm1
	pmuludq	%xmm2, %xmm1
	movdqu	128(%rdi), %xmm2
	movdqa	%xmm2, %xmm7
	punpckldq	%xmm2, %xmm2
	paddq	%xmm1, %xmm0
	movdqu	128(%rsi), %xmm1
	paddq	%xmm3, %xmm0
	movdqa	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm1
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm5, %xmm3
	movdqa	%xmm7, %xmm1
	punpckhdq	%xmm5, %xmm3
	punpckhdq	%xmm7, %xmm1
	pmuludq	%xmm3, %xmm1
	movdqu	144(%rsi), %xmm3
	punpckldq	%xmm3, %xmm3
	paddq	%xmm2, %xmm1
	movdqu	144(%rdi), %xmm2
	punpckldq	%xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	paddq	%xmm2, %xmm1
	movdqu	160(%rdi), %xmm2
	paddq	%xmm0, %xmm1
	movdqu	160(%rsi), %xmm0
	movdqa	%xmm2, %xmm7
	punpckldq	%xmm2, %xmm2
	movdqa	%xmm0, %xmm5
	punpckldq	%xmm0, %xmm0
	pmuludq	%xmm2, %xmm0
	movdqa	%xmm5, %xmm3
	movdqa	%xmm7, %xmm2
	punpckhdq	%xmm5, %xmm3
	punpckhdq	%xmm7, %xmm2
	pmuludq	%xmm3, %xmm2
	movdqu	144(%rsi), %xmm3
	punpckhdq	%xmm3, %xmm3
	paddq	%xmm2, %xmm0
	movdqu	144(%rdi), %xmm2
	punpckhdq	%xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	paddq	%xmm2, %xmm0
	movdqu	176(%rsi), %xmm2
	paddq	%xmm1, %xmm0
	movdqu	176(%rdi), %xmm1
	movdqa	%xmm2, %xmm5
	punpckldq	%xmm2, %xmm2
	movdqa	%xmm1, %xmm7
	punpckldq	%xmm1, %xmm1
	movdqa	%xmm5, %xmm3
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm7, %xmm1
	punpckhdq	%xmm5, %xmm3
	punpckhdq	%xmm7, %xmm1
	pmuludq	%xmm3, %xmm1
	movdqu	192(%rsi), %xmm3
	punpckldq	%xmm3, %xmm3
	paddq	%xmm2, %xmm1
	movdqu	192(%rdi), %xmm2
	punpckldq	%xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	paddq	%xmm2, %xmm1
	movdqu	208(%rdi), %xmm2
	paddq	%xmm1, %xmm0
	movdqu	208(%rsi), %xmm1
	movdqa	%xmm2, %xmm6
	punpckldq	%xmm2, %xmm2
	movdqa	%xmm1, %xmm7
	punpckldq	%xmm1, %xmm1
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm7, %xmm3
	movdqa	%xmm6, %xmm1
	punpckhdq	%xmm7, %xmm3
	punpckhdq	%xmm6, %xmm1
	pmuludq	%xmm3, %xmm1
	paddq	%xmm1, %xmm2
	movdqu	192(%rdi), %xmm1
	movdqu	192(%rsi), %xmm3
	movl	256(%rsi), %edx
	movl	256(%rdi), %eax
	punpckhdq	%xmm3, %xmm3
	punpckhdq	%xmm1, %xmm1
	movl	260(%rsi), %ecx
	pmuludq	%xmm3, %xmm1
	imulq	%rdx, %rax
	movl	260(%rdi), %edx
	imulq	%rcx, %rdx
	movl	264(%rdi), %ecx
	paddq	%xmm2, %xmm1
	movdqu	224(%rsi), %xmm2
	addq	%rdx, %rax
	movl	264(%rsi), %edx
	paddq	%xmm1, %xmm0
	movdqu	224(%rdi), %xmm1
	movdqa	%xmm2, %xmm7
	imulq	%rcx, %rdx
	punpckldq	%xmm2, %xmm2
	movdqa	%xmm1, %xmm6
	punpckldq	%xmm1, %xmm1
	movdqa	%xmm7, %xmm3
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm6, %xmm1
	punpckhdq	%xmm7, %xmm3
	punpckhdq	%xmm6, %xmm1
	addq	%rax, %rdx
	pmuludq	%xmm3, %xmm1
	movdqu	240(%rsi), %xmm3
	movdqa	%xmm3, %xmm4
	punpckldq	%xmm3, %xmm3
	paddq	%xmm2, %xmm1
	movdqu	240(%rdi), %xmm2
	movdqa	%xmm2, %xmm7
	punpckldq	%xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	paddq	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	paddq	%xmm1, %xmm0
	movdqa	%xmm7, %xmm1
	punpckhdq	%xmm4, %xmm2
	punpckhdq	%xmm7, %xmm1
	pmuludq	%xmm2, %xmm1
	paddq	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddq	%xmm1, %xmm0
	movq	%xmm0, %rax
	addq	%rdx, %rax
	ret
	.size	v_dot32_loop, .-v_dot32_loop
	.p2align 4
	.type	v_sad_loop, @function
v_sad_loop:
	movdqu	(%rdi), %xmm14
	movdqu	(%rsi), %xmm2
	pxor	%xmm1, %xmm1
	movq	%rsi, %rdx
	pxor	%xmm0, %xmm0
	movzbl	64(%rdx), %r9d
	movdqa	%xmm2, %xmm12
	movdqa	%xmm2, %xmm3
	psubusb	%xmm14, %xmm2
	pcmpeqb	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm12
	punpckhbw	%xmm1, %xmm3
	movl	%r9d, %r10d
	movdqa	%xmm14, %xmm6
	movdqa	%xmm12, %xmm11
	punpckhwd	%xmm0, %xmm12
	punpcklbw	%xmm1, %xmm6
	movdqa	%xmm12, %xmm10
	movdqa	%xmm14, %xmm4
	pcmpeqb	%xmm1, %xmm2
	movdqa	%xmm6, %xmm9
	punpckhwd	%xmm0, %xmm6
	psubd	%xmm6, %xmm10
	psubd	%xmm12, %xmm6
	movdqa	%xmm1, %xmm12
	punpckhbw	%xmm1, %xmm4
	movdqa	%xmm3, %xmm13
	punpckhwd	%xmm0, %xmm3
	pcmpgtb	%xmm2, %xmm12
	punpcklwd	%xmm0, %xmm13
	movdqa	%xmm4, %xmm8
	movdqa	%xmm3, %xmm5
	punpckhwd	%xmm0, %xmm4
	punpcklwd	%xmm0, %xmm8
	movdqa	%xmm13, %xmm7
	psubd	%xmm4, %xmm5
	psubd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	psubd	%xmm8, %xmm7
	psubd	%xmm13, %xmm8
	punpcklbw	%xmm12, %xmm3
	movdqa	%xmm0, %xmm13
	punpcklwd	%xmm0, %xmm11
	pcmpgtw	%xmm3, %xmm13
	punpcklwd	%xmm0, %xmm9
	movdqa	%xmm11, %xmm14
	punpckhbw	%xmm12, %xmm2
	psubd	%xmm9, %xmm14
	movdqa	%xmm3, %xmm12
	psubd	%xmm11, %xmm9
	movdqa	%xmm14, %xmm11
	punpckhwd	%xmm13, %xmm3
	punpcklwd	%xmm13, %xmm12
	pand	%xmm3, %xmm10
	pandn	%xmm6, %xmm3
	movdqa	%xmm0, %xmm6
	pcmpgtw	%xmm2, %xmm6
	pand	%xmm12, %xmm11
	pandn	%xmm9, %xmm12
	por	%xmm10, %xmm3
	por	%xmm11, %xmm12
	paddd	%xmm3, %xmm12
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm6, %xmm3
	punpckhwd	%xmm6, %xmm2
	movdqu	16(%rdi), %xmm6
	pand	%xmm3, %xmm7
	pand	%xmm2, %xmm5
	pandn	%xmm8, %xmm3
	pandn	%xmm4, %xmm2
	por	%xmm7, %xmm3
	movdqu	16(%rdi), %xmm7
	punpckhbw	%xmm1, %xmm6
	por	%xmm5, %xmm2
	movdqa	%xmm6, %xmm9
	punpckhwd	%xmm0, %xmm6
	paddd	%xmm2, %xmm3
	movdqu	16(%rsi), %xmm2
	punpcklbw	%xmm1, %xmm7
	punpcklwd	%xmm0, %xmm9
	movdqa	%xmm3, %xmm5
	movdqa	%xmm7, %xmm11
	punpckhwd	%xmm0, %xmm7
	movdqa	%xmm2, %xmm14
	movdqa	%xmm2, %xmm4
	movdqa	%xmm2, %xmm3
	movdqu	16(%rdi), %xmm2
	punpckhbw	%xmm1, %xmm4
	punpcklbw	%xmm1, %xmm14
	paddd	%xmm12, %xmm5
	psubusb	%xmm2, %xmm3
	movdqa	%xmm1, %xmm2
	movdqa	%xmm4, %xmm15
	pcmpeqb	%xmm1, %xmm3
	punpckhwd	%xmm0, %xmm4
	movdqa	%xmm14, %xmm13
	movdqa	%xmm4, %xmm8
	punpckhwd	%xmm0, %xmm14
	punpcklwd	%xmm0, %xmm15
	movdqa	%xmm14, %xmm12
	psubd	%xmm6, %xmm8
	psubd	%xmm4, %xmm6
	pcmpeqb	%xmm1, %xmm3
	psubd	%xmm7, %xmm12
	psubd	%xmm14, %xmm7
	movdqa	%xmm0, %xmm14
	punpcklwd	%xmm0, %xmm13
	movdqa	%xmm15, %xmm10
	punpcklwd	%xmm0, %xmm11
	psubd	%xmm9, %xmm10
	psubd	%xmm15, %xmm9
	pcmpgtb	%xmm3, %xmm2
	movdqa	%xmm3, %xmm4
	movdqa	%xmm13, %xmm15
	psubd	%xmm11, %xmm15
	psubd	%xmm13, %xmm11
	punpcklbw	%xmm2, %xmm4
	punpckhbw	%xmm2, %xmm3
	pcmpgtw	%xmm4, %xmm14
	movdqa	%xmm4, %xmm2
	punpckhwd	%xmm14, %xmm4
	punpcklwd	%xmm14, %xmm2
	movdqu	32(%rdi), %xmm14
	pand	%xmm4, %xmm12
	pandn	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	pcmpgtw	%xmm3, %xmm7
	pand	%xmm2, %xmm15
	pandn	%xmm11, %xmm2
	por	%xmm12, %xmm4
	por	%xmm15, %xmm2
	paddd	%xmm4, %xmm2
	movdqa	%xmm3, %xmm4
	punpcklwd	%xmm7, %xmm4
	punpckhwd	%xmm7, %xmm3
	movdqa	%xmm14, %xmm7
	pand	%xmm4, %xmm10
	pandn	%xmm9, %xmm4
	pand	%xmm3, %xmm8
	por	%xmm10, %xmm4
	pandn	%xmm6, %xmm3
	movdqa	%xmm14, %xmm6
	paddd	%xmm4, %xmm2
	punpckhbw	%xmm1, %xmm6
	por	%xmm8, %xmm3
	paddd	%xmm5, %xmm2
	movdqa	%xmm6, %xmm8
	punpckhwd	%xmm0, %xmm6
	movaps	%xmm2, -24(%rsp)
	movdqu	32(%rsi), %xmm2
	punpcklbw	%xmm1, %xmm7
	punpcklwd	%xmm0, %xmm8
	movdqa	%xmm7, %xmm9
	punpckhwd	%xmm0, %xmm7
	movdqa	%xmm2, %xmm5
	movdqa	%xmm2, %xmm4
	psubusb	%xmm14, %xmm2
	pcmpeqb	%xmm1, %xmm2
	punpckhbw	%xmm1, %xmm4
	punpcklbw	%xmm1, %xmm5
	movdqa	%xmm4, %xmm13
	punpckhwd	%xmm0, %xmm4
	movdqa	%xmm5, %xmm15
	movdqa	%xmm4, %xmm10
	punpckhwd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm14
	pcmpeqb	%xmm1, %xmm2
	psubd	%xmm6, %xmm10
	psubd	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	movdqa	%xmm5, %xmm12
	punpcklwd	%xmm0, %xmm13
	psubd	%xmm7, %xmm12
	psubd	%xmm5, %xmm7
	punpcklwd	%xmm0, %xmm15
	pcmpgtb	%xmm2, %xmm4
	movdqa	%xmm2, %xmm5
	movdqa	%xmm13, %xmm11
	punpcklwd	%xmm0, %xmm9
	psubd	%xmm8, %xmm11
	psubd	%xmm13, %xmm8
	movdqa	%xmm15, %xmm13
	punpcklbw	%xmm4, %xmm5
	punpckhbw	%xmm4, %xmm2
	psubd	%xmm9, %xmm13
	pcmpgtw	%xmm5, %xmm14
	movdqa	%xmm5, %xmm4
	psubd	%xmm15, %xmm9
	punpckhwd	%xmm14, %xmm5
	punpcklwd	%xmm14, %xmm4
	pand	%xmm5, %xmm12
	pandn	%xmm7, %xmm5
	movdqa	%xmm0, %xmm7
	pcmpgtw	%xmm2, %xmm7
	pand	%xmm4, %xmm13
	pandn	%xmm9, %xmm4
	por	%xmm12, %xmm5
	por	%xmm13, %xmm4
	paddd	%xmm5, %xmm4
	movdqa	%xmm2, %xmm5
	punpcklwd	%xmm7, %xmm5
	punpckhwd	%xmm7, %xmm2
	paddd	%xmm3, %xmm4
	movdqa	%xmm5, %xmm3
	pand	%xmm5, %xmm11
	pand	%xmm2, %xmm10
	movdqu	48(%rdi), %xmm5
	pandn	%xmm8, %xmm3
	pandn	%xmm6, %xmm2
	paddd	-24(%rsp), %xmm4
	movdqu	48(%rdi), %xmm6
	por	%xmm10, %xmm2
	por	%xmm11, %xmm3
	punpckhbw	%xmm1, %xmm5
	paddd	%xmm2, %xmm3
	movdqu	48(%rsi), %xmm2
	punpcklbw	%xmm1, %xmm6
	movdqa	%xmm5, %xmm9
	movaps	%xmm3, -24(%rsp)
	movdqu	48(%rdi), %xmm3
	punpckhwd	%xmm0, %xmm5
	movdqa	%xmm6, %xmm10
	movdqa	%xmm2, %xmm8
	movdqa	%xmm2, %xmm7
	punpcklwd	%xmm0, %xmm10
	movzbl	64(%rdi), %esi
	psubusb	%xmm3, %xmm2
	punpckhbw	%xmm1, %xmm7
	punpcklbw	%xmm1, %xmm8
	movdqa	-24(%rsp), %xmm3
	pcmpeqb	%xmm1, %xmm2
	movdqa	%xmm7, %xmm15
	punpckhwd	%xmm0, %xmm7
	movl	%esi, %r8d
	movdqa	%xmm7, %xmm11
	movdqa	%xmm8, %xmm14
	punpckhwd	%xmm0, %xmm6
	subl	%esi, %r10d
	psubd	%xmm5, %xmm11
	psubd	%xmm7, %xmm5
	punpckhwd	%xmm0, %xmm8
	subl	%r9d, %esi
	pcmpeqb	%xmm1, %xmm2
	punpcklwd	%xmm0, %xmm14
	punpcklwd	%xmm0, %xmm15
	cmpb	%r9b, %r8b
	punpcklwd	%xmm0, %xmm9
	movdqa	%xmm8, %xmm13
	movdqa	%xmm15, %xmm12
	cmovb	%r10d, %esi
	psubd	%xmm6, %xmm13
	psubd	%xmm8, %xmm6
	movzbl	65(%rdx), %r9d
	movzbl	66(%rdx), %edx
	pcmpgtb	%xmm2, %xmm1
	movdqa	%xmm2, %xmm7
	psubd	%xmm9, %xmm12
	psubd	%xmm15, %xmm9
	movdqa	%xmm14, %xmm15
	movl	%r9d, %r10d
	movl	%edx, %ecx
	psubd	%xmm10, %xmm15
	psubd	%xmm14, %xmm10
	punpcklbw	%xmm1, %xmm7
	punpckhbw	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pcmpgtw	%xmm7, %xmm1
	pcmpgtw	%xmm2, %xmm0
	movdqa	%xmm7, %xmm8
	punpcklwd	%xmm1, %xmm8
	punpckhwd	%xmm1, %xmm7
	movdqa	%xmm2, %xmm1
	punpcklwd	%xmm0, %xmm1
	pand	%xmm7, %xmm13
	pandn	%xmm6, %xmm7
	pand	%xmm1, %xmm12
	pandn	%xmm9, %xmm1
	pand	%xmm8, %xmm15
	por	%xmm12, %xmm1
	punpckhwd	%xmm0, %xmm2
	pandn	%xmm10, %xmm8
	por	%xmm13, %xmm7
	pand	%xmm2, %xmm11
	por	%xmm15, %xmm8
	paddd	%xmm1, %xmm7
	pandn	%xmm5, %xmm2
	paddd	%xmm8, %xmm3
	por	%xmm11, %xmm2
	movdqa	%xmm7, %xmm0
	paddd	%xmm4, %xmm3
	paddd	%xmm2, %xmm0
	paddd	%xmm3, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	addl	%eax, %esi
	movzbl	65(%rdi), %eax
	movzbl	66(%rdi), %edi
	movl	%eax, %r8d
	subl	%eax, %r10d
	subl	%r9d, %eax
	cmpb	%r9b, %r8b
	movl	%edi, %r8d
	cmovb	%r10d, %eax
	subl	%edx, %r8d
	subl	%edi, %edx
	addl	%esi, %eax
	cmpb	%cl, %dil
	cmovnb	%r8d, %edx
	addl	%edx, %eax
	ret
	.size	v_sad_loop, .-v_sad_loop
	.p2align 4
	.type	v_xor_loop, @function
v_xor_loop:
	movdqu	(%rdi), %xmm0
	movdqu	(%rsi), %xmm3
	movdqu	16(%rdi), %xmm1
	movdqu	16(%rsi), %xmm4
	pand	%xmm3, %xmm0
	movdqu	48(%rsi), %xmm5
	movdqu	32(%rdi), %xmm2
	pand	%xmm4, %xmm1
	movdqu	32(%rsi), %xmm6
	movzbl	64(%rdi), %eax
	pxor	%xmm1, %xmm0
	movdqu	48(%rdi), %xmm1
	andb	64(%rsi), %al
	pand	%xmm6, %xmm2
	movzbl	65(%rdi), %edx
	andb	65(%rsi), %dl
	pand	%xmm5, %xmm1
	xorl	%eax, %edx
	pxor	%xmm2, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$2, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$1, %xmm1
	pxor	%xmm1, %xmm0
	movd	%xmm0, %eax
	xorl	%edx, %eax
	movzbl	66(%rsi), %edx
	andb	66(%rdi), %dl
	xorl	%edx, %eax
	xorl	$1, %eax
	ret
	.size	v_xor_loop, .-v_xor_loop
	.p2align 4
	.type	v_count_loop, @function
v_count_loop:
	movdqu	(%rsi), %xmm7
	movdqu	(%rdi), %xmm4
	pxor	%xmm2, %xmm2
	pxor	%xmm1, %xmm1
	movdqa	.LC8(%rip), %xmm3
	movzwl	128(%rdi), %eax
	psubusw	%xmm7, %xmm4
	movdqu	16(%rsi), %xmm7
	cmpw	%ax, 128(%rsi)
	pcmpeqw	%xmm2, %xmm4
	movzwl	130(%rdi), %edx
	movzwl	132(%rdi), %ecx
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm0
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm0
	movdqa	%xmm0, %xmm5
	punpckhdq	%xmm1, %xmm0
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	movdqa	%xmm4, %xmm5
	punpckhdq	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	paddq	%xmm4, %xmm0
	movdqu	16(%rdi), %xmm4
	psubusw	%xmm7, %xmm4
	movdqu	32(%rsi), %xmm7
	pcmpeqw	%xmm2, %xmm4
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm6
	punpckhdq	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm6
	paddq	%xmm6, %xmm0
	paddq	%xmm5, %xmm0
	movdqa	%xmm4, %xmm5
	punpckhdq	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	paddq	%xmm4, %xmm0
	movdqu	32(%rdi), %xmm4
	psubusw	%xmm7, %xmm4
	movdqu	48(%rsi), %xmm7
	pcmpeqw	%xmm2, %xmm4
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm6
	punpckhdq	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm6
	paddq	%xmm6, %xmm0
	paddq	%xmm5, %xmm0
	movdqa	%xmm4, %xmm5
	punpckhdq	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	paddq	%xmm4, %xmm0
	movdqu	48(%rdi), %xmm4
	psubusw	%xmm7, %xmm4
	movdqu	64(%rsi), %xmm7
	pcmpeqw	%xmm2, %xmm4
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm6
	punpckhdq	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm6
	paddq	%xmm6, %xmm0
	paddq	%xmm5, %xmm0
	movdqa	%xmm4, %xmm5
	punpckhdq	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	paddq	%xmm4, %xmm0
	movdqu	64(%rdi), %xmm4
	psubusw	%xmm7, %xmm4
	movdqu	80(%rsi), %xmm7
	pcmpeqw	%xmm2, %xmm4
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm6
	punpckhdq	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm6
	paddq	%xmm6, %xmm0
	paddq	%xmm5, %xmm0
	movdqa	%xmm4, %xmm5
	punpckhdq	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	paddq	%xmm4, %xmm0
	movdqu	80(%rdi), %xmm4
	psubusw	%xmm7, %xmm4
	movdqu	96(%rsi), %xmm7
	pcmpeqw	%xmm2, %xmm4
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm6
	punpckhdq	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm6
	paddq	%xmm6, %xmm0
	paddq	%xmm5, %xmm0
	movdqa	%xmm4, %xmm5
	punpckhdq	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	paddq	%xmm4, %xmm0
	movdqu	96(%rdi), %xmm4
	psubusw	%xmm7, %xmm4
	movdqu	112(%rsi), %xmm7
	pcmpeqw	%xmm2, %xmm4
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm4
	punpcklwd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm6
	punpckhdq	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm6
	paddq	%xmm6, %xmm0
	paddq	%xmm5, %xmm0
	movdqa	%xmm4, %xmm5
	punpckhdq	%xmm1, %xmm4
	punpckldq	%xmm1, %xmm5
	paddq	%xmm5, %xmm0
	paddq	%xmm4, %xmm0
	movdqu	112(%rdi), %xmm4
	psubusw	%xmm7, %xmm4
	pcmpeqw	%xmm2, %xmm4
	pandn	%xmm3, %xmm4
	movdqa	%xmm4, %xmm5
	movdqa	%xmm4, %xmm3
	punpcklwd	%xmm2, %xmm5
	punpckhwd	%xmm2, %xmm3
	movdqa	%xmm5, %xmm2
	punpckhdq	%xmm1, %xmm5
	punpckldq	%xmm1, %xmm2
	paddq	%xmm2, %xmm0
	movdqa	%xmm3, %xmm2
	punpckhdq	%xmm1, %xmm3
	punpckldq	%xmm1, %xmm2
	paddq	%xmm5, %xmm0
	paddq	%xmm2, %xmm0
	paddq	%xmm3, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddq	%xmm1, %xmm0
	movq	%xmm0, %rax
	adcq	$0, %rax
	cmpw	%dx, 130(%rsi)
	adcq	$0, %rax
	cmpw	%cx, 132(%rsi)
	adcq	$0, %rax
	ret
	.size	v_count_loop, .-v_count_loop
	.p2align 4
	.type	fill, @function
fill:
	pushq	%r15
	movabsq	$6364136223846793005, %r15
	pushq	%r14
	pushq	%r13
	movl	$2863311531, %r13d
	pushq	%r12
	movq	%rcx, %r12
	xorl	%ecx, %ecx
	pushq	%rbp
	movl	%esi, %ebp
	movq	%rdi, %rsi
	pushq	%rbx
	leal	-1(%rbp), %ebx
	andl	$-8, %ebx
	addl	$8, %ebx
	movq	%rdx, -8(%rsp)
	leaq	-8(%rsp), %r10
	.p2align 4,,10
	.p2align 3
.L69:
	movl	%ebp, %eax
	movl	$8, %edi
	subl	%ecx, %eax
	cmpl	%edi, %eax
	cmovg	%rdi, %rax
	cmpl	$8, %eax
	jnb	.L60
	testb	$4, %al
	jne	.L78
	leaq	8(%rsi), %r8
	testl	%eax, %eax
	je	.L61
	movzbl	(%r10), %edi
	movb	%dil, (%rsi)
	testb	$2, %al
	jne	.L79
.L61:
	movl	%ecx, %eax
	movl	%ecx, %esi
	imulq	%r13, %rax
	shrq	$36, %rax
	leal	(%rax,%rax,2), %eax
	sall	$3, %eax
	subl	%eax, %esi
	cmpl	$16, %esi
	je	.L80
	rolq	$7, %rdx
	addl	$8, %ecx
	movq	%r8, %rsi
	xorq	%r12, %rdx
	movq	%rdx, -8(%rsp)
	cmpl	%ebx, %ecx
	jne	.L69
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L60:
	movq	(%r10), %rdi
	movq	%r10, %r11
	movq	%rdi, (%rsi)
	movl	%eax, %edi
	movq	-8(%r10,%rdi), %r8
	movq	%r8, -8(%rsi,%rdi)
	leaq	8(%rsi), %r8
	movq	%r8, %r9
	andq	$-8, %r9
	subq	%r9, %rsi
	subq	%rsi, %r11
	addl	%eax, %esi
	andl	$-8, %esi
	cmpl	$8, %esi
	jb	.L61
	andl	$-8, %esi
	xorl	%eax, %eax
.L64:
	movl	%eax, %edi
	addl	$8, %eax
	movq	(%r11,%rdi), %r14
	movq	%r14, (%r9,%rdi)
	cmpl	%esi, %eax
	jb	.L64
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L80:
	imulq	%r15, %rdx
	addl	$8, %ecx
	movq	%r8, %rsi
	movabsq	$1442695040888963407, %rax
	addq	%rax, %rdx
	xorq	%r12, %rdx
	movq	%rdx, -8(%rsp)
	cmpl	%ecx, %ebx
	jne	.L69
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L78:
	movl	(%r10), %edi
	leaq	8(%rsi), %r8
	movl	%edi, (%rsi)
	movl	-4(%r10,%rax), %edi
	movl	%edi, -4(%rsi,%rax)
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L79:
	movzwl	-2(%r10,%rax), %edi
	movw	%di, -2(%rsi,%rax)
	jmp	.L61
	.size	fill, .-fill
	.p2align 4
	.type	sum.constprop.0, @function
sum.constprop.0:
	movzbl	(%rdi), %ecx
	movzbl	15(%rdi), %eax
	movabsq	$17592186051376, %rdx
	addq	%rdx, %rcx
	movabsq	$1099511628211, %rdx
	movq	%rcx, %rsi
	movzbl	1(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	2(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	3(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	4(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	5(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	6(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	7(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	8(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	9(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	10(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	11(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	12(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	13(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	movq	%rcx, %rsi
	movzbl	14(%rdi), %ecx
	imulq	%rdx, %rsi
	addq	%rsi, %rcx
	imulq	%rdx, %rcx
	addq	%rcx, %rax
	ret
	.size	sum.constprop.0, .-sum.constprop.0
	.p2align 4
	.type	sum.constprop.1, @function
sum.constprop.1:
	leaq	134(%rdi), %rsi
	movl	$134, %eax
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L83:
	imulq	%rcx, %rax
	movzbl	(%rdi), %edx
	addq	$1, %rdi
	addq	%rdx, %rax
	cmpq	%rdi, %rsi
	jne	.L83
	ret
	.size	sum.constprop.1, .-sum.constprop.1
	.p2align 4
	.type	sum.constprop.2, @function
sum.constprop.2:
	leaq	67(%rdi), %rsi
	movl	$67, %eax
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L86:
	imulq	%rcx, %rax
	movzbl	(%rdi), %edx
	addq	$1, %rdi
	addq	%rdx, %rax
	cmpq	%rdi, %rsi
	jne	.L86
	ret
	.size	sum.constprop.2, .-sum.constprop.2
	.p2align 4
	.type	sum.constprop.3, @function
sum.constprop.3:
	leaq	268(%rdi), %rsi
	movl	$268, %eax
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L89:
	imulq	%rcx, %rax
	movzbl	(%rdi), %edx
	addq	$1, %rdi
	addq	%rdx, %rax
	cmpq	%rdi, %rsi
	jne	.L89
	ret
	.size	sum.constprop.3, .-sum.constprop.3
	.p2align 4
	.type	sum.constprop.4, @function
sum.constprop.4:
	leaq	536(%rdi), %rsi
	movl	$536, %eax
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L92:
	imulq	%rcx, %rax
	movzbl	(%rdi), %edx
	addq	$1, %rdi
	addq	%rdx, %rax
	cmpq	%rdi, %rsi
	jne	.L92
	ret
	.size	sum.constprop.4, .-sum.constprop.4
	.p2align 4
	.type	v_max32_loop.isra.0, @function
v_max32_loop.isra.0:
	movdqu	16(%rdi), %xmm0
	movdqu	32(%rdi), %xmm4
	movdqa	.LC9(%rip), %xmm3
	movdqu	64(%rdi), %xmm6
	movdqa	%xmm0, %xmm1
	movdqu	160(%rdi), %xmm5
	movdqu	176(%rdi), %xmm7
	pcmpgtd	%xmm4, %xmm1
	movl	260(%rdi), %ecx
	movl	256(%rdi), %eax
	cmpl	%ecx, %eax
	pand	%xmm1, %xmm0
	pandn	%xmm4, %xmm1
	movdqu	80(%rdi), %xmm4
	cmovl	%ecx, %eax
	por	%xmm0, %xmm1
	movdqu	(%rdi), %xmm0
	movl	264(%rdi), %ecx
	movdqa	%xmm0, %xmm2
	cmpl	%ecx, %eax
	pcmpgtd	%xmm3, %xmm2
	cmovl	%ecx, %eax
	pand	%xmm2, %xmm0
	pandn	%xmm3, %xmm2
	movdqu	128(%rdi), %xmm3
	por	%xmm0, %xmm2
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	movdqu	48(%rdi), %xmm2
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm6, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	112(%rdi), %xmm6
	por	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm4, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm4, %xmm2
	movdqu	208(%rdi), %xmm4
	por	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm2, %xmm1
	movdqu	96(%rdi), %xmm2
	por	%xmm0, %xmm1
	movdqa	%xmm2, %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm6, %xmm0
	movdqu	224(%rdi), %xmm6
	por	%xmm2, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm3, %xmm2
	movdqu	240(%rdi), %xmm3
	por	%xmm0, %xmm2
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	movdqu	144(%rdi), %xmm2
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm5, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm7, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm7, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm2, %xmm1
	movdqu	192(%rdi), %xmm2
	por	%xmm0, %xmm1
	movdqa	%xmm2, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm4, %xmm0
	por	%xmm2, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm6, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm6, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm3, %xmm1
	por	%xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	psrldq	$8, %xmm2
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm0, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	psrldq	$4, %xmm2
	movdqa	%xmm2, %xmm0
	pcmpgtd	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm0
	movd	%xmm0, %edx
	cmpl	%edx, %eax
	cmovl	%edx, %eax
	ret
	.size	v_max32_loop.isra.0, .-v_max32_loop.isra.0
	.p2align 4
	.type	v_min8_loop.isra.0, @function
v_min8_loop.isra.0:
	movdqu	16(%rdi), %xmm0
	movdqu	32(%rdi), %xmm2
	pcmpeqd	%xmm1, %xmm1
	movdqu	(%rdi), %xmm3
	movdqu	48(%rdi), %xmm4
	pminub	%xmm2, %xmm0
	movzbl	65(%rdi), %eax
	movzbl	64(%rdi), %edx
	pminub	%xmm3, %xmm1
	pminub	%xmm1, %xmm0
	cmpb	%al, %dl
	pminub	%xmm4, %xmm0
	cmova	%eax, %edx
	movzbl	66(%rdi), %eax
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	cmpb	%al, %dl
	pminub	%xmm1, %xmm0
	cmova	%eax, %edx
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$2, %xmm1
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$1, %xmm1
	pminub	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpb	%al, %dl
	cmovbe	%edx, %eax
	ret
	.size	v_min8_loop.isra.0, .-v_min8_loop.isra.0
	.p2align 4
	.type	v_max16_loop.isra.0, @function
v_max16_loop.isra.0:
	movdqu	16(%rdi), %xmm0
	movdqu	32(%rdi), %xmm2
	movdqu	(%rdi), %xmm1
	pmaxsw	.LC2(%rip), %xmm1
	pmaxsw	%xmm2, %xmm0
	movdqu	64(%rdi), %xmm3
	movdqu	80(%rdi), %xmm4
	pmaxsw	%xmm1, %xmm0
	movdqu	48(%rdi), %xmm1
	movdqu	96(%rdi), %xmm5
	movzwl	130(%rdi), %ecx
	movzwl	128(%rdi), %eax
	pmaxsw	%xmm3, %xmm1
	pmaxsw	%xmm4, %xmm1
	cmpw	%cx, %ax
	pmaxsw	%xmm1, %xmm0
	movdqu	112(%rdi), %xmm1
	cmovl	%ecx, %eax
	movzwl	132(%rdi), %ecx
	pmaxsw	%xmm5, %xmm1
	cmpw	%cx, %ax
	pmaxsw	%xmm1, %xmm0
	cmovl	%ecx, %eax
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	pmaxsw	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	pmaxsw	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$2, %xmm1
	pmaxsw	%xmm1, %xmm0
	pextrw	$0, %xmm0, %edx
	cmpw	%dx, %ax
	cmovl	%edx, %eax
	ret
	.size	v_max16_loop.isra.0, .-v_max16_loop.isra.0
	.p2align 4
	.type	v_sum32_loop.isra.0, @function
v_sum32_loop.isra.0:
	pxor	%xmm1, %xmm1
	movdqu	(%rdi), %xmm0
	movslq	256(%rdi), %rdx
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	movdqa	%xmm0, %xmm3
	punpckldq	%xmm2, %xmm3
	punpckhdq	%xmm2, %xmm0
	movdqu	16(%rdi), %xmm2
	paddq	%xmm3, %xmm0
	movdqa	%xmm1, %xmm3
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	32(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	48(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	64(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	80(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	96(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	112(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	128(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	144(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	160(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	176(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	192(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	208(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	224(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	punpckhdq	%xmm3, %xmm2
	paddq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	movdqu	240(%rdi), %xmm2
	pcmpgtd	%xmm2, %xmm1
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm1, %xmm3
	punpckhdq	%xmm1, %xmm2
	paddq	%xmm3, %xmm0
	paddq	%xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddq	%xmm1, %xmm0
	movq	%xmm0, %rax
	addq	%rdx, %rax
	movslq	260(%rdi), %rdx
	addq	%rax, %rdx
	movslq	264(%rdi), %rax
	addq	%rdx, %rax
	ret
	.size	v_sum32_loop.isra.0, .-v_sum32_loop.isra.0
	.p2align 4
	.type	v_sum16_loop.isra.0, @function
v_sum16_loop.isra.0:
	pxor	%xmm1, %xmm1
	movdqu	(%rdi), %xmm0
	movswl	128(%rdi), %edx
	movdqa	%xmm1, %xmm2
	pcmpgtw	%xmm0, %xmm2
	movdqa	%xmm0, %xmm3
	punpcklwd	%xmm2, %xmm3
	punpckhwd	%xmm2, %xmm0
	movdqu	16(%rdi), %xmm2
	paddd	%xmm3, %xmm0
	movdqa	%xmm1, %xmm3
	pcmpgtw	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	punpckhwd	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	32(%rdi), %xmm2
	pcmpgtw	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	punpckhwd	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	48(%rdi), %xmm2
	pcmpgtw	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	punpckhwd	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	64(%rdi), %xmm2
	pcmpgtw	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	punpckhwd	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	80(%rdi), %xmm2
	pcmpgtw	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	punpckhwd	%xmm3, %xmm2
	movdqa	%xmm1, %xmm3
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	96(%rdi), %xmm2
	pcmpgtw	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	punpckhwd	%xmm3, %xmm2
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	112(%rdi), %xmm2
	pcmpgtw	%xmm2, %xmm1
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm1, %xmm3
	punpckhwd	%xmm1, %xmm2
	paddd	%xmm3, %xmm0
	paddd	%xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	addl	%edx, %eax
	movswl	130(%rdi), %edx
	addl	%eax, %edx
	movswl	132(%rdi), %eax
	addl	%edx, %eax
	ret
	.size	v_sum16_loop.isra.0, .-v_sum16_loop.isra.0
	.p2align 4
	.type	v_sum8_loop.isra.0, @function
v_sum8_loop.isra.0:
	movdqu	(%rdi), %xmm3
	movdqu	16(%rdi), %xmm7
	pxor	%xmm1, %xmm1
	movdqu	32(%rdi), %xmm2
	movdqu	48(%rdi), %xmm5
	movdqa	%xmm3, %xmm0
	punpckhbw	%xmm1, %xmm3
	movzbl	65(%rdi), %edx
	movzbl	64(%rdi), %eax
	punpcklbw	%xmm1, %xmm0
	movdqa	%xmm7, %xmm9
	movdqa	%xmm2, %xmm4
	movdqa	%xmm5, %xmm6
	punpcklbw	%xmm1, %xmm9
	punpckhbw	%xmm1, %xmm7
	addl	%edx, %eax
	punpcklbw	%xmm1, %xmm4
	punpckhbw	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm6
	movzbl	66(%rdi), %edx
	punpckhbw	%xmm1, %xmm5
	movdqa	%xmm0, %xmm8
	pxor	%xmm1, %xmm1
	punpcklwd	%xmm1, %xmm8
	punpckhwd	%xmm1, %xmm0
	movdqa	%xmm3, %xmm10
	addl	%eax, %edx
	paddd	%xmm8, %xmm0
	movdqa	%xmm3, %xmm8
	punpcklwd	%xmm1, %xmm10
	punpckhwd	%xmm1, %xmm8
	movdqa	%xmm9, %xmm3
	paddd	%xmm10, %xmm8
	punpckhwd	%xmm1, %xmm3
	paddd	%xmm8, %xmm0
	movdqa	%xmm9, %xmm8
	punpcklwd	%xmm1, %xmm8
	paddd	%xmm8, %xmm3
	movdqa	%xmm7, %xmm8
	punpckhwd	%xmm1, %xmm7
	punpcklwd	%xmm1, %xmm8
	paddd	%xmm8, %xmm3
	paddd	%xmm3, %xmm0
	movdqa	%xmm4, %xmm3
	punpckhwd	%xmm1, %xmm4
	punpcklwd	%xmm1, %xmm3
	paddd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm1, %xmm2
	punpcklwd	%xmm1, %xmm3
	paddd	%xmm7, %xmm4
	paddd	%xmm3, %xmm2
	movdqa	%xmm6, %xmm3
	paddd	%xmm4, %xmm0
	punpcklwd	%xmm1, %xmm3
	punpckhwd	%xmm1, %xmm6
	paddd	%xmm3, %xmm2
	paddd	%xmm2, %xmm0
	movdqa	%xmm5, %xmm2
	punpckhwd	%xmm1, %xmm5
	punpcklwd	%xmm1, %xmm2
	paddd	%xmm2, %xmm6
	paddd	%xmm6, %xmm5
	paddd	%xmm5, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	addl	%edx, %eax
	ret
	.size	v_sum8_loop.isra.0, .-v_sum8_loop.isra.0
	.p2align 4
	.type	v_u64_div_loop.isra.0, @function
v_u64_div_loop.isra.0:
	movabsq	$-3689348814741910323, %r8
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L101:
	movq	%r8, %rax
	mulq	(%rsi,%rcx)
	shrq	$3, %rdx
	movq	%rdx, (%rdi,%rcx)
	addq	$8, %rcx
	cmpq	$536, %rcx
	jne	.L101
	ret
	.size	v_u64_div_loop.isra.0, .-v_u64_div_loop.isra.0
	.p2align 4
	.type	v_u64_mulc_loop.isra.0, @function
v_u64_mulc_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L104:
	movq	(%rsi,%rax,8), %rdx
	leaq	(%rdx,%rdx,2), %rcx
	leaq	(%rdx,%rcx,4), %rdx
	addq	%rax, %rdx
	movq	%rdx, (%rdi,%rax,8)
	addq	$1, %rax
	cmpq	$67, %rax
	jne	.L104
	ret
	.size	v_u64_mulc_loop.isra.0, .-v_u64_mulc_loop.isra.0
	.p2align 4
	.type	v_u64_mean_loop.isra.0, @function
v_u64_mean_loop.isra.0:
	movdqa	.LC10(%rip), %xmm1
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L107:
	movdqu	(%rsi,%rax), %xmm0
	movdqu	(%rdx,%rax), %xmm2
	paddq	%xmm2, %xmm0
	paddq	%xmm1, %xmm0
	psrlq	$1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L107
	movq	528(%rdx), %rdx
	movq	528(%rsi), %rax
	leaq	1(%rdx,%rax), %rax
	shrq	%rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_mean_loop.isra.0, .-v_u64_mean_loop.isra.0
	.p2align 4
	.type	v_u64_abs_loop.isra.0, @function
v_u64_abs_loop.isra.0:
	movl	$67, %ecx
	rep movsq
	ret
	.size	v_u64_abs_loop.isra.0, .-v_u64_abs_loop.isra.0
	.p2align 4
	.type	v_u64_neg_loop.isra.0, @function
v_u64_neg_loop.isra.0:
	movdqa	.LC11(%rip), %xmm1
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L111:
	movdqu	(%rsi,%rax), %xmm2
	movdqa	%xmm1, %xmm0
	psubq	%xmm2, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L111
	movl	$3, %eax
	subq	528(%rsi), %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_neg_loop.isra.0, .-v_u64_neg_loop.isra.0
	.p2align 4
	.type	v_u64_eq_loop.isra.0, @function
v_u64_eq_loop.isra.0:
	movdqa	.LC12(%rip), %xmm3
	xorl	%eax, %eax
	pxor	%xmm2, %xmm2
	.p2align 4,,10
	.p2align 3
.L114:
	movdqu	(%rdx,%rax), %xmm1
	movdqu	(%rsi,%rax), %xmm4
	pcmpeqd	%xmm4, %xmm1
	pcmpeqd	%xmm2, %xmm1
	pshufd	$177, %xmm1, %xmm0
	por	%xmm1, %xmm0
	movdqu	(%rsi,%rax), %xmm1
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L114
	movq	528(%rsi), %rax
	cmpq	528(%rdx), %rax
	jne	.L115
	movl	$7, %eax
.L115:
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_eq_loop.isra.0, .-v_u64_eq_loop.isra.0
	.p2align 4
	.type	v_u64_max_loop.isra.0, @function
v_u64_max_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L119:
	movq	(%rdx,%rax), %rcx
	movq	(%rsi,%rax), %r8
	cmpq	%r8, %rcx
	cmovb	%r8, %rcx
	movq	%rcx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$536, %rax
	jne	.L119
	ret
	.size	v_u64_max_loop.isra.0, .-v_u64_max_loop.isra.0
	.p2align 4
	.type	v_u64_min_loop.isra.0, @function
v_u64_min_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L122:
	movq	(%rdx,%rax), %rcx
	movq	(%rsi,%rax), %r8
	cmpq	%r8, %rcx
	cmova	%r8, %rcx
	movq	%rcx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$536, %rax
	jne	.L122
	ret
	.size	v_u64_min_loop.isra.0, .-v_u64_min_loop.isra.0
	.p2align 4
	.type	v_u64_shrs_loop.isra.0, @function
v_u64_shrs_loop.isra.0:
	movd	%edx, %xmm1
	xorl	%eax, %eax
	movq	%xmm1, %rcx
	.p2align 4,,10
	.p2align 3
.L125:
	movdqu	(%rsi,%rax), %xmm0
	psrlq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L125
	movq	528(%rsi), %rax
	shrq	%cl, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_shrs_loop.isra.0, .-v_u64_shrs_loop.isra.0
	.p2align 4
	.type	v_u64_shls_loop.isra.0, @function
v_u64_shls_loop.isra.0:
	movd	%edx, %xmm1
	xorl	%eax, %eax
	movq	%xmm1, %rcx
	.p2align 4,,10
	.p2align 3
.L128:
	movdqu	(%rsi,%rax), %xmm0
	psllq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L128
	movq	528(%rsi), %rax
	salq	%cl, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_shls_loop.isra.0, .-v_u64_shls_loop.isra.0
	.p2align 4
	.type	v_u64_shr_loop.isra.0, @function
v_u64_shr_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L131:
	movdqu	(%rsi,%rax), %xmm0
	psrlq	$5, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L131
	movq	528(%rsi), %rax
	shrq	$5, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_shr_loop.isra.0, .-v_u64_shr_loop.isra.0
	.p2align 4
	.type	v_u64_shl_loop.isra.0, @function
v_u64_shl_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L134:
	movdqu	(%rsi,%rax), %xmm0
	psllq	$3, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L134
	movq	528(%rsi), %rax
	salq	$3, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_shl_loop.isra.0, .-v_u64_shl_loop.isra.0
	.p2align 4
	.type	v_u64_and_loop.isra.0, @function
v_u64_and_loop.isra.0:
	movdqa	.LC13(%rip), %xmm2
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L137:
	movdqu	(%rsi,%rax), %xmm3
	movdqu	(%rdx,%rax), %xmm0
	movdqa	%xmm3, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm2, %xmm1
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L137
	movq	528(%rdx), %rax
	movq	528(%rsi), %rcx
	notq	%rax
	andq	%rcx, %rax
	orq	$5, %rcx
	xorq	%rcx, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_and_loop.isra.0, .-v_u64_and_loop.isra.0
	.p2align 4
	.type	v_u64_mul_loop.isra.0, @function
v_u64_mul_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L140:
	movq	(%rsi,%rax), %rcx
	imulq	(%rdx,%rax), %rcx
	movq	%rcx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$536, %rax
	jne	.L140
	ret
	.size	v_u64_mul_loop.isra.0, .-v_u64_mul_loop.isra.0
	.p2align 4
	.type	v_u64_sub_loop.isra.0, @function
v_u64_sub_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L143:
	movdqu	(%rsi,%rax), %xmm0
	movdqu	(%rdx,%rax), %xmm1
	psubq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L143
	movq	528(%rsi), %rax
	subq	528(%rdx), %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_sub_loop.isra.0, .-v_u64_sub_loop.isra.0
	.p2align 4
	.type	v_u64_add_loop.isra.0, @function
v_u64_add_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L146:
	movdqu	(%rsi,%rax), %xmm0
	movdqu	(%rdx,%rax), %xmm1
	paddq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L146
	movq	528(%rdx), %rax
	addq	528(%rsi), %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_u64_add_loop.isra.0, .-v_u64_add_loop.isra.0
	.p2align 4
	.type	v_i64_div_loop.isra.0, @function
v_i64_div_loop.isra.0:
	movabsq	$7378697629483820647, %r9
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L149:
	movq	(%rsi,%rcx), %r8
	movq	%r8, %rax
	sarq	$63, %r8
	imulq	%r9
	sarq	$2, %rdx
	subq	%r8, %rdx
	movq	%rdx, (%rdi,%rcx)
	addq	$8, %rcx
	cmpq	$536, %rcx
	jne	.L149
	ret
	.size	v_i64_div_loop.isra.0, .-v_i64_div_loop.isra.0
	.p2align 4
	.type	v_i64_mulc_loop.isra.0, @function
v_i64_mulc_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L152:
	movq	(%rsi,%rax,8), %rdx
	leaq	(%rdx,%rdx,2), %rcx
	leaq	(%rdx,%rcx,4), %rdx
	addq	%rax, %rdx
	movq	%rdx, (%rdi,%rax,8)
	addq	$1, %rax
	cmpq	$67, %rax
	jne	.L152
	ret
	.size	v_i64_mulc_loop.isra.0, .-v_i64_mulc_loop.isra.0
	.p2align 4
	.type	v_i64_mean_loop.isra.0, @function
v_i64_mean_loop.isra.0:
	movdqa	.LC10(%rip), %xmm2
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L155:
	movdqu	(%rsi,%rax), %xmm0
	movdqu	(%rdx,%rax), %xmm3
	paddq	%xmm3, %xmm0
	paddq	%xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$1, %xmm0
	psrlq	$1, %xmm1
	shufps	$216, %xmm0, %xmm1
	pshufd	$216, %xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L155
	movq	528(%rdx), %rax
	addq	528(%rsi), %rax
	addq	$1, %rax
	sarq	%rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_mean_loop.isra.0, .-v_i64_mean_loop.isra.0
	.p2align 4
	.type	v_i64_abs_loop.isra.0, @function
v_i64_abs_loop.isra.0:
	xorl	%eax, %eax
	pxor	%xmm3, %xmm3
	.p2align 4,,10
	.p2align 3
.L158:
	movdqu	(%rsi,%rax), %xmm0
	movdqa	%xmm3, %xmm1
	movdqa	%xmm0, %xmm2
	psrlq	$63, %xmm2
	psubq	%xmm2, %xmm1
	pxor	%xmm1, %xmm0
	psubq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L158
	movq	528(%rsi), %rdx
	movq	%rdx, %rax
	negq	%rax
	cmovs	%rdx, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_abs_loop.isra.0, .-v_i64_abs_loop.isra.0
	.p2align 4
	.type	v_i64_neg_loop.isra.0, @function
v_i64_neg_loop.isra.0:
	movdqa	.LC11(%rip), %xmm1
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L161:
	movdqu	(%rsi,%rax), %xmm2
	movdqa	%xmm1, %xmm0
	psubq	%xmm2, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L161
	movl	$3, %eax
	subq	528(%rsi), %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_neg_loop.isra.0, .-v_i64_neg_loop.isra.0
	.p2align 4
	.type	v_i64_eq_loop.isra.0, @function
v_i64_eq_loop.isra.0:
	movdqa	.LC12(%rip), %xmm3
	xorl	%eax, %eax
	pxor	%xmm2, %xmm2
	.p2align 4,,10
	.p2align 3
.L164:
	movdqu	(%rdx,%rax), %xmm1
	movdqu	(%rsi,%rax), %xmm4
	pcmpeqd	%xmm4, %xmm1
	pcmpeqd	%xmm2, %xmm1
	pshufd	$177, %xmm1, %xmm0
	por	%xmm1, %xmm0
	movdqu	(%rsi,%rax), %xmm1
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L164
	movq	528(%rsi), %rax
	cmpq	528(%rdx), %rax
	jne	.L165
	movl	$7, %eax
.L165:
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_eq_loop.isra.0, .-v_i64_eq_loop.isra.0
	.p2align 4
	.type	v_i64_max_loop.isra.0, @function
v_i64_max_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L169:
	movq	(%rdx,%rax), %rcx
	movq	(%rsi,%rax), %r8
	cmpq	%r8, %rcx
	cmovl	%r8, %rcx
	movq	%rcx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$536, %rax
	jne	.L169
	ret
	.size	v_i64_max_loop.isra.0, .-v_i64_max_loop.isra.0
	.p2align 4
	.type	v_i64_min_loop.isra.0, @function
v_i64_min_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L172:
	movq	(%rdx,%rax), %rcx
	movq	(%rsi,%rax), %r8
	cmpq	%r8, %rcx
	cmovg	%r8, %rcx
	movq	%rcx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$536, %rax
	jne	.L172
	ret
	.size	v_i64_min_loop.isra.0, .-v_i64_min_loop.isra.0
	.p2align 4
	.type	v_i64_shrs_loop.isra.0, @function
v_i64_shrs_loop.isra.0:
	movslq	%edx, %rdx
	xorl	%eax, %eax
	movq	%rdx, %rcx
	movq	%rdx, %xmm3
	movl	$64, %edx
	subq	%rcx, %rdx
	movq	%rdx, %xmm2
	.p2align 4,,10
	.p2align 3
.L175:
	movdqu	(%rsi,%rax), %xmm0
	movdqa	%xmm0, %xmm1
	psrlq	%xmm3, %xmm0
	psrad	$31, %xmm1
	pshufd	$245, %xmm1, %xmm1
	psllq	%xmm2, %xmm1
	por	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L175
	movq	528(%rsi), %rax
	sarq	%cl, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_shrs_loop.isra.0, .-v_i64_shrs_loop.isra.0
	.p2align 4
	.type	v_i64_shls_loop.isra.0, @function
v_i64_shls_loop.isra.0:
	movslq	%edx, %rdx
	xorl	%eax, %eax
	movq	%rdx, %rcx
	movq	%rdx, %xmm1
	.p2align 4,,10
	.p2align 3
.L178:
	movdqu	(%rsi,%rax), %xmm0
	psllq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L178
	movq	528(%rsi), %rax
	salq	%cl, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_shls_loop.isra.0, .-v_i64_shls_loop.isra.0
	.p2align 4
	.type	v_i64_shr_loop.isra.0, @function
v_i64_shr_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L181:
	movdqu	(%rsi,%rax), %xmm1
	movdqa	%xmm1, %xmm0
	psrad	$5, %xmm1
	psrlq	$5, %xmm0
	shufps	$216, %xmm1, %xmm0
	pshufd	$216, %xmm0, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L181
	movq	528(%rsi), %rax
	sarq	$5, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_shr_loop.isra.0, .-v_i64_shr_loop.isra.0
	.p2align 4
	.type	v_i64_shl_loop.isra.0, @function
v_i64_shl_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L184:
	movdqu	(%rsi,%rax), %xmm0
	psllq	$3, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L184
	movq	528(%rsi), %rax
	salq	$3, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_shl_loop.isra.0, .-v_i64_shl_loop.isra.0
	.p2align 4
	.type	v_i64_and_loop.isra.0, @function
v_i64_and_loop.isra.0:
	movdqa	.LC13(%rip), %xmm2
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L187:
	movdqu	(%rsi,%rax), %xmm3
	movdqu	(%rdx,%rax), %xmm0
	movdqa	%xmm3, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm2, %xmm1
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L187
	movq	528(%rdx), %rax
	movq	528(%rsi), %rcx
	notq	%rax
	andq	%rcx, %rax
	orq	$5, %rcx
	xorq	%rcx, %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_and_loop.isra.0, .-v_i64_and_loop.isra.0
	.p2align 4
	.type	v_i64_mul_loop.isra.0, @function
v_i64_mul_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L190:
	movq	(%rsi,%rax), %rcx
	imulq	(%rdx,%rax), %rcx
	movq	%rcx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$536, %rax
	jne	.L190
	ret
	.size	v_i64_mul_loop.isra.0, .-v_i64_mul_loop.isra.0
	.p2align 4
	.type	v_i64_sub_loop.isra.0, @function
v_i64_sub_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L193:
	movdqu	(%rsi,%rax), %xmm0
	movdqu	(%rdx,%rax), %xmm1
	psubq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L193
	movq	528(%rsi), %rax
	subq	528(%rdx), %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_sub_loop.isra.0, .-v_i64_sub_loop.isra.0
	.p2align 4
	.type	v_i64_add_loop.isra.0, @function
v_i64_add_loop.isra.0:
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L196:
	movdqu	(%rsi,%rax), %xmm0
	movdqu	(%rdx,%rax), %xmm1
	paddq	%xmm1, %xmm0
	movups	%xmm0, (%rdi,%rax)
	addq	$16, %rax
	cmpq	$528, %rax
	jne	.L196
	movq	528(%rdx), %rax
	addq	528(%rsi), %rax
	movq	%rax, 528(%rdi)
	ret
	.size	v_i64_add_loop.isra.0, .-v_i64_add_loop.isra.0
	.p2align 4
	.type	v_u32_div_loop.isra.0, @function
v_u32_div_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqu	(%rsi), %xmm1
	movl	$3435973837, %edx
	movdqa	.LC14(%rip), %xmm0
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	16(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	32(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	48(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	64(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	80(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	96(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	112(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	128(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	144(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	psrld	$3, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	movdqu	160(%rsi), %xmm2
	movl	256(%rsi), %eax
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm0, %xmm2
	imulq	%rdx, %rax
	shrq	$35, %rax
	movl	%eax, 256(%rdi)
	movl	260(%rsi), %eax
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	176(%rsi), %xmm2
	psrld	$3, %xmm1
	imulq	%rdx, %rax
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shrq	$35, %rax
	movl	%eax, 260(%rdi)
	movl	264(%rsi), %eax
	imulq	%rdx, %rax
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	192(%rsi), %xmm2
	psrld	$3, %xmm1
	shrq	$35, %rax
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	movl	%eax, 264(%rdi)
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	208(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	224(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	shufps	$221, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	movdqu	240(%rsi), %xmm2
	psrld	$3, %xmm1
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	psrlq	$32, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	shufps	$221, %xmm2, %xmm0
	pshufd	$216, %xmm0, %xmm0
	psrld	$3, %xmm0
	movups	%xmm0, 240(%rdi)
	ret
	.size	v_u32_div_loop.isra.0, .-v_u32_div_loop.isra.0
	.p2align 4
	.type	v_u32_mulc_loop.isra.0, @function
v_u32_mulc_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	16(%rsi), %xmm1
	paddd	.LC15(%rip), %xmm0
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rsi), %xmm1
	paddd	.LC16(%rip), %xmm0
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	48(%rsi), %xmm1
	paddd	.LC17(%rip), %xmm0
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	64(%rsi), %xmm1
	paddd	.LC18(%rip), %xmm0
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	80(%rsi), %xmm1
	paddd	.LC19(%rip), %xmm0
	movups	%xmm0, 64(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	96(%rsi), %xmm1
	paddd	.LC20(%rip), %xmm0
	movups	%xmm0, 80(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	112(%rsi), %xmm1
	paddd	.LC21(%rip), %xmm0
	movups	%xmm0, 96(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	128(%rsi), %xmm1
	paddd	.LC22(%rip), %xmm0
	movups	%xmm0, 112(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	144(%rsi), %xmm1
	paddd	.LC23(%rip), %xmm0
	movups	%xmm0, 128(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	160(%rsi), %xmm1
	paddd	.LC24(%rip), %xmm0
	movups	%xmm0, 144(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	paddd	.LC25(%rip), %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	movq	.LC31(%rip), %xmm2
	movl	264(%rsi), %eax
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	leal	(%rax,%rax,2), %edx
	paddd	%xmm1, %xmm0
	leal	66(%rax,%rdx,4), %eax
	pslld	$2, %xmm0
	movl	%eax, 264(%rdi)
	paddd	%xmm1, %xmm0
	movdqu	192(%rsi), %xmm1
	paddd	.LC26(%rip), %xmm0
	movups	%xmm0, 176(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	208(%rsi), %xmm1
	paddd	.LC27(%rip), %xmm0
	movups	%xmm0, 192(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	224(%rsi), %xmm1
	paddd	.LC28(%rip), %xmm0
	movups	%xmm0, 208(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	240(%rsi), %xmm1
	paddd	.LC29(%rip), %xmm0
	movups	%xmm0, 224(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	paddd	.LC30(%rip), %xmm0
	movq	256(%rsi), %xmm1
	movups	%xmm0, 240(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	paddd	%xmm2, %xmm1
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_u32_mulc_loop.isra.0, .-v_u32_mulc_loop.isra.0
	.p2align 4
	.type	v_u32_mean_loop.isra.0, @function
v_u32_mean_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movdqu	(%rdx), %xmm0
	movdqu	(%rdx), %xmm4
	movdqu	16(%rdx), %xmm5
	psrld	$1, %xmm1
	psrld	$1, %xmm0
	movdqu	32(%rsi), %xmm6
	movdqu	48(%rsi), %xmm7
	movdqa	%xmm1, %xmm2
	movdqu	(%rsi), %xmm1
	paddd	%xmm0, %xmm2
	movdqa	.LC32(%rip), %xmm0
	por	%xmm4, %xmm1
	movdqu	64(%rdx), %xmm4
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	16(%rdx), %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	16(%rsi), %xmm1
	por	%xmm5, %xmm1
	movdqu	80(%rdx), %xmm5
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	32(%rdx), %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	32(%rdx), %xmm1
	por	%xmm6, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	48(%rdx), %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	48(%rdx), %xmm1
	por	%xmm7, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	64(%rdx), %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	64(%rsi), %xmm1
	por	%xmm4, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	80(%rdx), %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	80(%rsi), %xmm1
	por	%xmm5, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	movdqu	96(%rdx), %xmm2
	movdqu	96(%rdx), %xmm6
	movdqu	112(%rdx), %xmm7
	psrld	$1, %xmm1
	psrld	$1, %xmm2
	movdqu	128(%rdx), %xmm4
	movdqu	144(%rdx), %xmm5
	paddd	%xmm1, %xmm2
	movdqu	96(%rsi), %xmm1
	por	%xmm6, %xmm1
	movdqu	160(%rdx), %xmm6
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	112(%rdx), %xmm2
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	112(%rsi), %xmm1
	por	%xmm7, %xmm1
	movdqu	176(%rdx), %xmm7
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	128(%rdx), %xmm2
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	128(%rsi), %xmm1
	por	%xmm4, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	144(%rdx), %xmm2
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	144(%rsi), %xmm1
	por	%xmm5, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	160(%rdx), %xmm2
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	160(%rsi), %xmm1
	por	%xmm6, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	176(%rdx), %xmm2
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	176(%rsi), %xmm1
	por	%xmm7, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	192(%rdx), %xmm2
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	192(%rsi), %xmm1
	movdqu	192(%rdx), %xmm3
	movdqu	208(%rdx), %xmm4
	movdqu	224(%rdx), %xmm5
	por	%xmm3, %xmm1
	movdqu	240(%rdx), %xmm6
	movl	264(%rdx), %ecx
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	208(%rdx), %xmm2
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	208(%rsi), %xmm1
	por	%xmm4, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	224(%rdx), %xmm2
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	224(%rsi), %xmm1
	por	%xmm5, %xmm1
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	240(%rsi), %xmm2
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rdx), %xmm1
	psrld	$1, %xmm2
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm2
	movdqu	240(%rsi), %xmm1
	por	%xmm6, %xmm1
	pand	%xmm1, %xmm0
	paddd	%xmm2, %xmm0
	movq	256(%rdx), %xmm2
	movl	264(%rsi), %edx
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	movdqa	%xmm2, %xmm3
	leaq	1(%rcx,%rdx), %rdx
	movdqa	%xmm0, %xmm1
	psrld	$1, %xmm3
	por	%xmm2, %xmm0
	shrq	%rdx
	psrld	$1, %xmm1
	movl	%edx, 264(%rdi)
	movq	.LC33(%rip), %xmm2
	paddd	%xmm3, %xmm1
	pand	%xmm2, %xmm0
	paddd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_u32_mean_loop.isra.0, .-v_u32_mean_loop.isra.0
	.p2align 4
	.type	v_u32_abs_loop.isra.0, @function
v_u32_abs_loop.isra.0:
	movq	(%rsi), %rdx
	movq	%rdi, %rax
	leaq	8(%rdi), %rdi
	movq	%rdx, -8(%rdi)
	movq	260(%rsi), %rdx
	movq	%rdx, 252(%rdi)
	andq	$-8, %rdi
	subq	%rdi, %rax
	subq	%rax, %rsi
	addl	$268, %eax
	shrl	$3, %eax
	movl	%eax, %ecx
	rep movsq
	ret
	.size	v_u32_abs_loop.isra.0, .-v_u32_abs_loop.isra.0
	.p2align 4
	.type	v_u32_neg_loop.isra.0, @function
v_u32_neg_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movl	$3, %eax
	movdqa	.LC34(%rip), %xmm0
	movdqu	32(%rsi), %xmm4
	movdqu	48(%rsi), %xmm5
	movdqu	64(%rsi), %xmm6
	movdqa	%xmm0, %xmm1
	movdqu	80(%rsi), %xmm7
	psubd	%xmm2, %xmm1
	movdqu	96(%rsi), %xmm2
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm4, %xmm1
	movdqu	128(%rsi), %xmm4
	movups	%xmm1, 32(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm5, %xmm1
	movdqu	144(%rsi), %xmm5
	movups	%xmm1, 48(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm6, %xmm1
	movdqu	160(%rsi), %xmm6
	movups	%xmm1, 64(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm7, %xmm1
	movdqu	176(%rsi), %xmm7
	movups	%xmm1, 80(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movdqu	192(%rsi), %xmm2
	movups	%xmm1, 96(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	208(%rsi), %xmm3
	movups	%xmm1, 112(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm4, %xmm1
	movdqu	224(%rsi), %xmm4
	movups	%xmm1, 128(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm5, %xmm1
	movdqu	240(%rsi), %xmm5
	movups	%xmm1, 144(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm6, %xmm1
	movups	%xmm1, 160(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm7, %xmm1
	movups	%xmm1, 176(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm3, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm5, %xmm0
	psubd	%xmm4, %xmm1
	movups	%xmm1, 224(%rdi)
	movups	%xmm0, 240(%rdi)
	subl	264(%rsi), %eax
	movq	256(%rsi), %xmm1
	movq	.LC35(%rip), %xmm0
	movl	%eax, 264(%rdi)
	psubd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_u32_neg_loop.isra.0, .-v_u32_neg_loop.isra.0
	.p2align 4
	.type	v_u32_eq_loop.isra.0, @function
v_u32_eq_loop.isra.0:
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm1
	movdqa	.LC36(%rip), %xmm0
	movdqu	(%rsi), %xmm4
	pcmpeqd	%xmm3, %xmm1
	movdqu	16(%rdx), %xmm5
	movdqu	16(%rsi), %xmm6
	movdqa	%xmm0, %xmm2
	movdqu	32(%rsi), %xmm7
	movdqu	80(%rdx), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	48(%rsi), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	pcmpeqd	%xmm5, %xmm1
	movdqu	96(%rdx), %xmm5
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	64(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rdx), %xmm1
	pcmpeqd	%xmm7, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	64(%rsi), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rdx), %xmm1
	pcmpeqd	%xmm4, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	80(%rsi), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	pcmpeqd	%xmm6, %xmm1
	movdqu	96(%rsi), %xmm6
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	112(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	pcmpeqd	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	pcmpeqd	%xmm5, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	pcmpeqd	%xmm7, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	movdqu	128(%rdx), %xmm4
	movdqu	128(%rsi), %xmm5
	movdqu	144(%rdx), %xmm6
	pcmpeqd	%xmm4, %xmm1
	movdqu	144(%rsi), %xmm7
	movdqu	160(%rdx), %xmm3
	movdqu	160(%rsi), %xmm4
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	176(%rdx), %xmm5
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	pcmpeqd	%xmm6, %xmm1
	movdqu	176(%rsi), %xmm6
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	192(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	pcmpeqd	%xmm3, %xmm1
	movdqu	192(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	208(%rdx), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	pcmpeqd	%xmm5, %xmm1
	movdqu	208(%rsi), %xmm5
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	224(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	pcmpeqd	%xmm7, %xmm1
	movdqu	224(%rsi), %xmm7
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	240(%rdx), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	pcmpeqd	%xmm4, %xmm1
	movdqu	240(%rsi), %xmm4
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	pcmpeqd	%xmm6, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	por	%xmm2, %xmm1
	movq	256(%rsi), %xmm2
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	pcmpeqd	%xmm3, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm4, %xmm1
	por	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	movq	256(%rdx), %xmm0
	movl	264(%rsi), %eax
	movq	.LC37(%rip), %xmm1
	pcmpeqd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	cmpl	264(%rdx), %eax
	jne	.L204
	movl	$7, %eax
.L204:
	movl	%eax, 264(%rdi)
	ret
	.size	v_u32_eq_loop.isra.0, .-v_u32_eq_loop.isra.0
	.p2align 4
	.type	v_u32_max_loop.isra.0, @function
v_u32_max_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqa	.LC9(%rip), %xmm0
	movq	%rdi, %rax
	movdqu	(%rsi), %xmm3
	movdqu	(%rsi), %xmm4
	movdqa	%xmm2, %xmm1
	movdqu	16(%rsi), %xmm5
	movdqu	32(%rsi), %xmm6
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	movdqu	48(%rsi), %xmm7
	pcmpgtd	%xmm3, %xmm1
	movdqu	16(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	64(%rsi), %xmm4
	por	%xmm2, %xmm1
	movdqu	16(%rdx), %xmm2
	movups	%xmm1, (%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	32(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	80(%rsi), %xmm5
	por	%xmm2, %xmm1
	movdqu	32(%rdx), %xmm2
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	48(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	96(%rsi), %xmm6
	por	%xmm2, %xmm1
	movdqu	48(%rdx), %xmm2
	movups	%xmm1, 32(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	64(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	112(%rsi), %xmm7
	por	%xmm2, %xmm1
	movdqu	64(%rdx), %xmm2
	movups	%xmm1, 48(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	80(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqu	80(%rdx), %xmm2
	movups	%xmm1, 64(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	96(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqu	96(%rdx), %xmm2
	movups	%xmm1, 80(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movdqu	112(%rdx), %xmm2
	movups	%xmm1, 96(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	por	%xmm2, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rdx), %xmm2
	movdqu	128(%rsi), %xmm3
	movdqu	128(%rsi), %xmm4
	movdqu	144(%rsi), %xmm5
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm3
	movdqu	160(%rsi), %xmm6
	movdqu	176(%rsi), %xmm7
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	144(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	192(%rsi), %xmm4
	por	%xmm2, %xmm1
	movdqu	144(%rdx), %xmm2
	movups	%xmm1, 128(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	160(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	208(%rsi), %xmm5
	por	%xmm2, %xmm1
	movdqu	160(%rdx), %xmm2
	movups	%xmm1, 144(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	176(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	224(%rsi), %xmm6
	por	%xmm2, %xmm1
	movdqu	176(%rdx), %xmm2
	movups	%xmm1, 160(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	192(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	240(%rsi), %xmm7
	por	%xmm2, %xmm1
	movdqu	192(%rdx), %xmm2
	movups	%xmm1, 176(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	208(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqu	208(%rdx), %xmm2
	movups	%xmm1, 192(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	224(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqu	224(%rdx), %xmm2
	movups	%xmm1, 208(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	movdqu	240(%rsi), %xmm3
	psubd	%xmm0, %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movdqu	240(%rdx), %xmm2
	movups	%xmm1, 224(%rdi)
	movdqa	%xmm2, %xmm1
	psubd	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm7, %xmm0
	por	%xmm2, %xmm0
	movups	%xmm0, 240(%rdi)
	movl	256(%rdx), %ecx
	movl	256(%rsi), %edi
	cmpl	%edi, %ecx
	cmovb	%edi, %ecx
	movl	260(%rsi), %edi
	movl	%ecx, 256(%rax)
	movl	260(%rdx), %ecx
	movl	264(%rdx), %edx
	cmpl	%edi, %ecx
	cmovb	%edi, %ecx
	movl	%ecx, 260(%rax)
	movl	264(%rsi), %ecx
	cmpl	%ecx, %edx
	cmovb	%ecx, %edx
	movl	%edx, 264(%rax)
	ret
	.size	v_u32_max_loop.isra.0, .-v_u32_max_loop.isra.0
	.p2align 4
	.type	v_u32_min_loop.isra.0, @function
v_u32_min_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqa	.LC9(%rip), %xmm0
	movq	%rdi, %rax
	movdqu	(%rdx), %xmm1
	movdqu	(%rdx), %xmm4
	movdqa	%xmm2, %xmm3
	movdqu	16(%rdx), %xmm5
	movdqu	32(%rdx), %xmm6
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	movdqu	48(%rdx), %xmm7
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	64(%rdx), %xmm4
	por	%xmm2, %xmm1
	movdqu	16(%rsi), %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	80(%rdx), %xmm5
	por	%xmm2, %xmm1
	movdqu	32(%rsi), %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	96(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqu	48(%rsi), %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	112(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqu	64(%rsi), %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqu	80(%rsi), %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqu	96(%rsi), %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movdqu	112(%rsi), %xmm2
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	por	%xmm2, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm2
	movdqu	128(%rdx), %xmm1
	movdqu	128(%rdx), %xmm4
	movdqu	144(%rdx), %xmm5
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm1
	movdqu	160(%rdx), %xmm6
	movdqu	176(%rdx), %xmm7
	psubd	%xmm0, %xmm3
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	192(%rdx), %xmm4
	por	%xmm2, %xmm1
	movdqu	144(%rsi), %xmm2
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	208(%rdx), %xmm5
	por	%xmm2, %xmm1
	movdqu	160(%rsi), %xmm2
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	224(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqu	176(%rsi), %xmm2
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	240(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqu	192(%rsi), %xmm2
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqu	208(%rsi), %xmm2
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqu	224(%rsi), %xmm2
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movdqu	240(%rsi), %xmm2
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rdx), %xmm1
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm3
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm7, %xmm0
	por	%xmm2, %xmm0
	movups	%xmm0, 240(%rdi)
	movl	256(%rdx), %ecx
	movl	256(%rsi), %edi
	cmpl	%edi, %ecx
	cmova	%edi, %ecx
	movl	260(%rsi), %edi
	movl	%ecx, 256(%rax)
	movl	260(%rdx), %ecx
	movl	264(%rdx), %edx
	cmpl	%edi, %ecx
	cmova	%edi, %ecx
	movl	%ecx, 260(%rax)
	movl	264(%rsi), %ecx
	cmpl	%ecx, %edx
	cmova	%ecx, %edx
	movl	%edx, 264(%rax)
	ret
	.size	v_u32_min_loop.isra.0, .-v_u32_min_loop.isra.0
	.p2align 4
	.type	v_u32_shrs_loop.isra.0, @function
v_u32_shrs_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movd	%edx, %xmm0
	movq	%xmm0, %rcx
	psrld	%xmm0, %xmm1
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	psrld	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	movq	256(%rsi), %xmm1
	movl	264(%rsi), %eax
	psrld	%xmm0, %xmm1
	shrl	%cl, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm1, 256(%rdi)
	ret
	.size	v_u32_shrs_loop.isra.0, .-v_u32_shrs_loop.isra.0
	.p2align 4
	.type	v_u32_shls_loop.isra.0, @function
v_u32_shls_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movd	%edx, %xmm0
	movq	%xmm0, %rcx
	pslld	%xmm0, %xmm1
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	movq	256(%rsi), %xmm1
	movl	264(%rsi), %eax
	pslld	%xmm0, %xmm1
	sall	%cl, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm1, 256(%rdi)
	ret
	.size	v_u32_shls_loop.isra.0, .-v_u32_shls_loop.isra.0
	.p2align 4
	.type	v_u32_shr_loop.isra.0, @function
v_u32_shr_loop.isra.0:
	movdqu	(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	psrld	$5, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	movl	264(%rsi), %eax
	psrld	$5, %xmm0
	shrl	$5, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_u32_shr_loop.isra.0, .-v_u32_shr_loop.isra.0
	.p2align 4
	.type	v_u32_shl_loop.isra.0, @function
v_u32_shl_loop.isra.0:
	movdqu	(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	movl	264(%rsi), %eax
	pslld	$3, %xmm0
	sall	$3, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_u32_shl_loop.isra.0, .-v_u32_shl_loop.isra.0
	.p2align 4
	.type	v_u32_and_loop.isra.0, @function
v_u32_and_loop.isra.0:
	movdqu	(%rsi), %xmm3
	movdqa	.LC38(%rip), %xmm0
	movdqu	(%rdx), %xmm1
	movdqu	16(%rsi), %xmm4
	movdqa	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm5
	movdqu	48(%rsi), %xmm6
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	64(%rsi), %xmm7
	movdqu	80(%rsi), %xmm3
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	96(%rsi), %xmm4
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	112(%rsi), %xmm5
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	128(%rsi), %xmm6
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	144(%rsi), %xmm7
	pxor	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm4, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm5, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm7, %xmm1
	pxor	%xmm2, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rdx), %xmm1
	movdqu	160(%rsi), %xmm3
	movdqu	176(%rsi), %xmm4
	movdqu	192(%rsi), %xmm5
	movdqa	%xmm3, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	208(%rsi), %xmm6
	movdqu	224(%rsi), %xmm7
	por	%xmm0, %xmm2
	movdqu	240(%rsi), %xmm3
	movl	264(%rsi), %ecx
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm4, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm5, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rdx), %xmm1
	por	%xmm0, %xmm2
	por	%xmm3, %xmm0
	pandn	%xmm7, %xmm1
	pxor	%xmm2, %xmm1
	movq	.LC40(%rip), %xmm2
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rdx), %xmm1
	pandn	%xmm3, %xmm1
	pxor	%xmm1, %xmm0
	movq	256(%rsi), %xmm1
	movups	%xmm0, 240(%rdi)
	movq	256(%rdx), %xmm0
	movl	264(%rdx), %edx
	notl	%edx
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm1
	andl	%ecx, %edx
	orl	$5, %ecx
	pxor	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	xorl	%ecx, %edx
	movl	%edx, 264(%rdi)
	ret
	.size	v_u32_and_loop.isra.0, .-v_u32_and_loop.isra.0
	.p2align 4
	.type	v_u32_mul_loop.isra.0, @function
v_u32_mul_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	(%rdx), %xmm2
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm1
	psrlq	$32, %xmm2
	psrlq	$32, %xmm0
	movdqu	16(%rdx), %xmm4
	movdqu	32(%rdx), %xmm5
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	16(%rdx), %xmm2
	movdqu	48(%rdx), %xmm6
	movdqu	64(%rdx), %xmm7
	movdqu	80(%rdx), %xmm3
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	16(%rsi), %xmm0
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm4, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	32(%rdx), %xmm2
	movdqu	96(%rdx), %xmm4
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	32(%rsi), %xmm0
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm5, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	48(%rsi), %xmm0
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm6, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	64(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	64(%rsi), %xmm0
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	80(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	80(%rsi), %xmm0
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	movdqu	96(%rsi), %xmm0
	movdqu	96(%rdx), %xmm2
	movdqu	112(%rdx), %xmm5
	psrlq	$32, %xmm0
	pmuludq	%xmm4, %xmm1
	movdqu	128(%rdx), %xmm6
	movdqu	144(%rdx), %xmm7
	psrlq	$32, %xmm2
	movdqu	160(%rdx), %xmm3
	movdqu	176(%rdx), %xmm4
	pmuludq	%xmm2, %xmm0
	movdqu	112(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqu	112(%rsi), %xmm0
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm5, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	128(%rdx), %xmm2
	movdqu	192(%rdx), %xmm5
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	128(%rsi), %xmm0
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm6, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	144(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	144(%rsi), %xmm0
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	160(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	160(%rsi), %xmm0
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	176(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	176(%rsi), %xmm0
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm4, %xmm1
	movdqu	192(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	192(%rsi), %xmm0
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm5, %xmm1
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	movdqu	208(%rdx), %xmm2
	movdqu	208(%rsi), %xmm1
	movdqu	208(%rdx), %xmm6
	psrlq	$32, %xmm2
	psrlq	$32, %xmm0
	movdqu	224(%rdx), %xmm7
	movdqu	240(%rdx), %xmm3
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm6, %xmm1
	movl	256(%rsi), %eax
	movdqu	224(%rdx), %xmm2
	imull	256(%rdx), %eax
	psrlq	$32, %xmm2
	movl	%eax, 256(%rdi)
	movl	260(%rsi), %eax
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	224(%rsi), %xmm0
	imull	260(%rdx), %eax
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm7, %xmm1
	movl	%eax, 260(%rdi)
	movdqu	240(%rdx), %xmm2
	movl	264(%rsi), %eax
	imull	264(%rdx), %eax
	psrlq	$32, %xmm2
	movl	%eax, 264(%rdi)
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	240(%rsi), %xmm0
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	ret
	.size	v_u32_mul_loop.isra.0, .-v_u32_mul_loop.isra.0
	.p2align 4
	.type	v_u32_sub_loop.isra.0, @function
v_u32_sub_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	psubd	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	psubd	%xmm3, %xmm0
	movdqu	128(%rdx), %xmm3
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psubd	%xmm4, %xmm0
	movdqu	144(%rdx), %xmm4
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psubd	%xmm5, %xmm0
	movdqu	160(%rdx), %xmm5
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psubd	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psubd	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psubd	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	psubd	%xmm3, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	psubd	%xmm4, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	psubd	%xmm5, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	movdqu	176(%rdx), %xmm6
	movdqu	192(%rdx), %xmm7
	movdqu	208(%rdx), %xmm1
	psubd	%xmm6, %xmm0
	movdqu	224(%rdx), %xmm2
	movdqu	240(%rdx), %xmm3
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	movl	264(%rsi), %eax
	subl	264(%rdx), %eax
	psubd	%xmm7, %xmm0
	movl	%eax, 264(%rdi)
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	psubd	%xmm1, %xmm0
	movq	256(%rdx), %xmm1
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	psubd	%xmm2, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	psubd	%xmm3, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	psubd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_u32_sub_loop.isra.0, .-v_u32_sub_loop.isra.0
	.p2align 4
	.type	v_u32_add_loop.isra.0, @function
v_u32_add_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	paddd	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	paddd	%xmm3, %xmm0
	movdqu	128(%rdx), %xmm3
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	144(%rdx), %xmm4
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddd	%xmm5, %xmm0
	movdqu	160(%rdx), %xmm5
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	paddd	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	paddd	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	paddd	%xmm1, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	paddd	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	paddd	%xmm3, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	paddd	%xmm4, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	paddd	%xmm5, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	movdqu	176(%rdx), %xmm6
	movdqu	192(%rdx), %xmm7
	movdqu	208(%rdx), %xmm1
	paddd	%xmm6, %xmm0
	movdqu	224(%rdx), %xmm2
	movdqu	240(%rdx), %xmm3
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	movl	264(%rdx), %eax
	addl	264(%rsi), %eax
	paddd	%xmm7, %xmm0
	movl	%eax, 264(%rdi)
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	paddd	%xmm1, %xmm0
	movq	256(%rdx), %xmm1
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	paddd	%xmm2, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	paddd	%xmm3, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	paddd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_u32_add_loop.isra.0, .-v_u32_add_loop.isra.0
	.p2align 4
	.type	v_i32_div_loop.isra.0, @function
v_i32_div_loop.isra.0:
	movdqa	.LC41(%rip), %xmm0
	pxor	%xmm1, %xmm1
	movdqu	(%rsi), %xmm4
	movdqa	%xmm1, %xmm2
	movdqa	%xmm1, %xmm5
	pcmpgtd	%xmm0, %xmm2
	pcmpgtd	%xmm4, %xmm5
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	movdqa	%xmm2, %xmm6
	pmuludq	%xmm0, %xmm5
	movdqa	%xmm2, %xmm7
	pmuludq	%xmm4, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	16(%rsi), %xmm4
	movups	%xmm3, (%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	32(%rsi), %xmm4
	movups	%xmm3, 16(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	48(%rsi), %xmm4
	movups	%xmm3, 32(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	64(%rsi), %xmm4
	movups	%xmm3, 48(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	80(%rsi), %xmm4
	movups	%xmm3, 64(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	96(%rsi), %xmm4
	movups	%xmm3, 80(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	112(%rsi), %xmm4
	movups	%xmm3, 96(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	128(%rsi), %xmm4
	movups	%xmm3, 112(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	144(%rsi), %xmm4
	movups	%xmm3, 128(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	160(%rsi), %xmm4
	movups	%xmm3, 144(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	176(%rsi), %xmm4
	movups	%xmm3, 160(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	192(%rsi), %xmm4
	movups	%xmm3, 176(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	208(%rsi), %xmm4
	movups	%xmm3, 192(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	movdqa	%xmm2, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	224(%rsi), %xmm4
	movups	%xmm3, 208(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm6
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm6
	paddq	%xmm7, %xmm6
	psllq	$32, %xmm6
	paddq	%xmm6, %xmm5
	movdqa	%xmm2, %xmm6
	shufps	$221, %xmm5, %xmm3
	pshufd	$216, %xmm3, %xmm3
	movdqa	%xmm1, %xmm5
	psrad	$2, %xmm3
	psubd	%xmm4, %xmm3
	movdqu	240(%rsi), %xmm4
	movups	%xmm3, 224(%rdi)
	pcmpgtd	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm5
	paddq	%xmm6, %xmm5
	psllq	$32, %xmm5
	paddq	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrlq	$32, %xmm5
	psrad	$31, %xmm4
	pcmpgtd	%xmm5, %xmm1
	pmuludq	%xmm5, %xmm2
	pmuludq	%xmm0, %xmm5
	pmuludq	%xmm0, %xmm1
	movdqa	%xmm3, %xmm0
	paddq	%xmm2, %xmm1
	psllq	$32, %xmm1
	paddq	%xmm1, %xmm5
	shufps	$221, %xmm5, %xmm0
	pshufd	$216, %xmm0, %xmm0
	psrad	$2, %xmm0
	psubd	%xmm4, %xmm0
	movups	%xmm0, 240(%rdi)
	movslq	256(%rsi), %rdx
	movq	%rdx, %rcx
	imulq	$1717986919, %rdx, %rdx
	sarl	$31, %ecx
	sarq	$34, %rdx
	subl	%ecx, %edx
	movl	%edx, 256(%rdi)
	movslq	260(%rsi), %rdx
	movq	%rdx, %rcx
	imulq	$1717986919, %rdx, %rdx
	sarl	$31, %ecx
	sarq	$34, %rdx
	subl	%ecx, %edx
	movl	%edx, 260(%rdi)
	movslq	264(%rsi), %rdx
	movq	%rdx, %rcx
	imulq	$1717986919, %rdx, %rdx
	sarl	$31, %ecx
	sarq	$34, %rdx
	subl	%ecx, %edx
	movl	%edx, 264(%rdi)
	ret
	.size	v_i32_div_loop.isra.0, .-v_i32_div_loop.isra.0
	.p2align 4
	.type	v_i32_mulc_loop.isra.0, @function
v_i32_mulc_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	16(%rsi), %xmm1
	paddd	.LC15(%rip), %xmm0
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rsi), %xmm1
	paddd	.LC16(%rip), %xmm0
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	48(%rsi), %xmm1
	paddd	.LC17(%rip), %xmm0
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	64(%rsi), %xmm1
	paddd	.LC18(%rip), %xmm0
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	80(%rsi), %xmm1
	paddd	.LC19(%rip), %xmm0
	movups	%xmm0, 64(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	96(%rsi), %xmm1
	paddd	.LC20(%rip), %xmm0
	movups	%xmm0, 80(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	112(%rsi), %xmm1
	paddd	.LC21(%rip), %xmm0
	movups	%xmm0, 96(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	128(%rsi), %xmm1
	paddd	.LC22(%rip), %xmm0
	movups	%xmm0, 112(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	144(%rsi), %xmm1
	paddd	.LC23(%rip), %xmm0
	movups	%xmm0, 128(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	160(%rsi), %xmm1
	paddd	.LC24(%rip), %xmm0
	movups	%xmm0, 144(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	paddd	.LC25(%rip), %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	movl	264(%rsi), %eax
	movdqa	%xmm1, %xmm0
	leal	(%rax,%rax,2), %edx
	pslld	$1, %xmm0
	leal	66(%rax,%rdx,4), %eax
	paddd	%xmm1, %xmm0
	movl	%eax, 264(%rdi)
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	192(%rsi), %xmm1
	paddd	.LC26(%rip), %xmm0
	movups	%xmm0, 176(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	208(%rsi), %xmm1
	paddd	.LC27(%rip), %xmm0
	movups	%xmm0, 192(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	224(%rsi), %xmm1
	paddd	.LC28(%rip), %xmm0
	movups	%xmm0, 208(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movdqu	240(%rsi), %xmm1
	paddd	.LC29(%rip), %xmm0
	movups	%xmm0, 224(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	paddd	.LC30(%rip), %xmm0
	movq	256(%rsi), %xmm1
	movups	%xmm0, 240(%rdi)
	movdqa	%xmm1, %xmm0
	pslld	$1, %xmm0
	paddd	%xmm1, %xmm0
	pslld	$2, %xmm0
	paddd	%xmm1, %xmm0
	movq	.LC31(%rip), %xmm1
	paddd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_i32_mulc_loop.isra.0, .-v_i32_mulc_loop.isra.0
	.p2align 4
	.type	v_i32_mean_loop.isra.0, @function
v_i32_mean_loop.isra.0:
	pxor	%xmm0, %xmm0
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm5
	movq	%rdi, %rax
	movdqa	%xmm0, %xmm7
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm5, %xmm7
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm5, %xmm1
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm1
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm7, %xmm5
	paddq	%xmm1, %xmm3
	movdqa	.LC10(%rip), %xmm1
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm7
	paddq	%xmm5, %xmm2
	movdqu	16(%rsi), %xmm5
	movdqa	%xmm0, %xmm6
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	16(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, (%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	32(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	32(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 16(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	48(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	48(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 32(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	64(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	64(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 48(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	80(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	80(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 64(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	96(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	96(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 80(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	112(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	112(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 96(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	128(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	128(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 112(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	144(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqu	144(%rdx), %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movdqa	%xmm5, %xmm4
	movups	%xmm3, 128(%rdi)
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm7, %xmm4
	movdqa	%xmm0, %xmm7
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	160(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm3
	movups	%xmm3, 144(%rdi)
	movdqa	%xmm5, %xmm4
	movdqu	160(%rdx), %xmm2
	punpckldq	%xmm7, %xmm4
	punpckhdq	%xmm7, %xmm5
	movdqa	%xmm0, %xmm7
	movslq	256(%rdx), %rcx
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	176(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm2
	movups	%xmm2, 160(%rdi)
	movdqa	%xmm5, %xmm4
	movdqu	176(%rdx), %xmm2
	punpckldq	%xmm7, %xmm4
	punpckhdq	%xmm7, %xmm5
	movdqa	%xmm0, %xmm7
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	192(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm2
	movups	%xmm2, 176(%rdi)
	movdqa	%xmm5, %xmm4
	movdqu	192(%rdx), %xmm2
	punpckldq	%xmm7, %xmm4
	punpckhdq	%xmm7, %xmm5
	movdqa	%xmm0, %xmm7
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	208(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm2
	movups	%xmm2, 192(%rdi)
	movdqa	%xmm5, %xmm4
	movdqu	208(%rdx), %xmm2
	punpckldq	%xmm7, %xmm4
	punpckhdq	%xmm7, %xmm5
	movdqa	%xmm0, %xmm7
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	224(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm7
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm2
	movups	%xmm2, 208(%rdi)
	movdqa	%xmm5, %xmm4
	movdqu	224(%rdx), %xmm2
	punpckldq	%xmm7, %xmm4
	punpckhdq	%xmm7, %xmm5
	pcmpgtd	%xmm2, %xmm6
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm6, %xmm3
	punpckhdq	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	movdqu	240(%rsi), %xmm5
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	psrlq	$1, %xmm4
	pcmpgtd	%xmm5, %xmm6
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrlq	$1, %xmm4
	psrad	$1, %xmm2
	shufps	$216, %xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pshufd	$216, %xmm4, %xmm4
	shufps	$136, %xmm4, %xmm2
	movups	%xmm2, 224(%rdi)
	movdqa	%xmm5, %xmm4
	movdqu	240(%rdx), %xmm2
	punpckldq	%xmm6, %xmm4
	punpckhdq	%xmm6, %xmm5
	pcmpgtd	%xmm2, %xmm0
	movdqa	%xmm2, %xmm3
	punpckldq	%xmm0, %xmm3
	punpckhdq	%xmm0, %xmm2
	paddq	%xmm4, %xmm3
	paddq	%xmm5, %xmm2
	paddq	%xmm1, %xmm3
	paddq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$1, %xmm3
	movdqa	%xmm2, %xmm1
	psrlq	$1, %xmm4
	psrlq	$1, %xmm1
	psrad	$1, %xmm2
	shufps	$216, %xmm3, %xmm4
	pshufd	$216, %xmm4, %xmm3
	movdqa	%xmm3, %xmm0
	shufps	$216, %xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	shufps	$136, %xmm1, %xmm0
	movups	%xmm0, 240(%rdi)
	movslq	256(%rsi), %rdi
	leaq	1(%rdi,%rcx), %rcx
	movslq	260(%rsi), %rdi
	sarq	%rcx
	movl	%ecx, 256(%rax)
	movslq	260(%rdx), %rcx
	leaq	1(%rdi,%rcx), %rcx
	sarq	%rcx
	movl	%ecx, 260(%rax)
	movslq	264(%rdx), %rcx
	movslq	264(%rsi), %rdx
	leaq	1(%rcx,%rdx), %rdx
	sarq	%rdx
	movl	%edx, 264(%rax)
	ret
	.size	v_i32_mean_loop.isra.0, .-v_i32_mean_loop.isra.0
	.p2align 4
	.type	v_i32_abs_loop.isra.0, @function
v_i32_abs_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	movdqa	%xmm0, %xmm1
	psrad	$31, %xmm1
	pxor	%xmm1, %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 240(%rdi)
	movl	256(%rsi), %edx
	movl	%edx, %eax
	negl	%eax
	cmovs	%edx, %eax
	movl	260(%rsi), %edx
	movl	%eax, 256(%rdi)
	movl	%edx, %eax
	negl	%eax
	cmovs	%edx, %eax
	movl	264(%rsi), %edx
	movl	%eax, 260(%rdi)
	movl	%edx, %eax
	negl	%eax
	cmovs	%edx, %eax
	movl	%eax, 264(%rdi)
	ret
	.size	v_i32_abs_loop.isra.0, .-v_i32_abs_loop.isra.0
	.p2align 4
	.type	v_i32_neg_loop.isra.0, @function
v_i32_neg_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movl	$3, %eax
	movdqa	.LC34(%rip), %xmm0
	movdqu	32(%rsi), %xmm4
	movdqu	48(%rsi), %xmm5
	movdqu	64(%rsi), %xmm6
	movdqa	%xmm0, %xmm1
	movdqu	80(%rsi), %xmm7
	psubd	%xmm2, %xmm1
	movdqu	96(%rsi), %xmm2
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm4, %xmm1
	movdqu	128(%rsi), %xmm4
	movups	%xmm1, 32(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm5, %xmm1
	movdqu	144(%rsi), %xmm5
	movups	%xmm1, 48(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm6, %xmm1
	movdqu	160(%rsi), %xmm6
	movups	%xmm1, 64(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm7, %xmm1
	movdqu	176(%rsi), %xmm7
	movups	%xmm1, 80(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movdqu	192(%rsi), %xmm2
	movups	%xmm1, 96(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	208(%rsi), %xmm3
	movups	%xmm1, 112(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm4, %xmm1
	movdqu	224(%rsi), %xmm4
	movups	%xmm1, 128(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm5, %xmm1
	movdqu	240(%rsi), %xmm5
	movups	%xmm1, 144(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm6, %xmm1
	movups	%xmm1, 160(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm7, %xmm1
	movups	%xmm1, 176(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm3, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqa	%xmm0, %xmm1
	psubd	%xmm5, %xmm0
	psubd	%xmm4, %xmm1
	movups	%xmm1, 224(%rdi)
	movups	%xmm0, 240(%rdi)
	subl	264(%rsi), %eax
	movq	256(%rsi), %xmm1
	movq	.LC35(%rip), %xmm0
	movl	%eax, 264(%rdi)
	psubd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_i32_neg_loop.isra.0, .-v_i32_neg_loop.isra.0
	.p2align 4
	.type	v_i32_eq_loop.isra.0, @function
v_i32_eq_loop.isra.0:
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm1
	movdqa	.LC36(%rip), %xmm0
	movdqu	(%rsi), %xmm4
	pcmpeqd	%xmm3, %xmm1
	movdqu	16(%rdx), %xmm5
	movdqu	16(%rsi), %xmm6
	movdqa	%xmm0, %xmm2
	movdqu	32(%rsi), %xmm7
	movdqu	80(%rdx), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	48(%rsi), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	pcmpeqd	%xmm5, %xmm1
	movdqu	96(%rdx), %xmm5
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	64(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rdx), %xmm1
	pcmpeqd	%xmm7, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	64(%rsi), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rdx), %xmm1
	pcmpeqd	%xmm4, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	80(%rsi), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	pcmpeqd	%xmm6, %xmm1
	movdqu	96(%rsi), %xmm6
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	112(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	pcmpeqd	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	pcmpeqd	%xmm5, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	pcmpeqd	%xmm7, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	movdqu	128(%rdx), %xmm4
	movdqu	128(%rsi), %xmm5
	movdqu	144(%rdx), %xmm6
	pcmpeqd	%xmm4, %xmm1
	movdqu	144(%rsi), %xmm7
	movdqu	160(%rdx), %xmm3
	movdqu	160(%rsi), %xmm4
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	176(%rdx), %xmm5
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	pcmpeqd	%xmm6, %xmm1
	movdqu	176(%rsi), %xmm6
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	192(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	pcmpeqd	%xmm3, %xmm1
	movdqu	192(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	208(%rdx), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	pcmpeqd	%xmm5, %xmm1
	movdqu	208(%rsi), %xmm5
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	224(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	pcmpeqd	%xmm7, %xmm1
	movdqu	224(%rsi), %xmm7
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	240(%rdx), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	pcmpeqd	%xmm4, %xmm1
	movdqu	240(%rsi), %xmm4
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	pcmpeqd	%xmm6, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	por	%xmm2, %xmm1
	movq	256(%rsi), %xmm2
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	pcmpeqd	%xmm3, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm4, %xmm1
	por	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	movq	256(%rdx), %xmm0
	movl	264(%rsi), %eax
	movq	.LC37(%rip), %xmm1
	pcmpeqd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	cmpl	264(%rdx), %eax
	jne	.L222
	movl	$7, %eax
.L222:
	movl	%eax, 264(%rdi)
	ret
	.size	v_i32_eq_loop.isra.0, .-v_i32_eq_loop.isra.0
	.p2align 4
	.type	v_i32_max_loop.isra.0, @function
v_i32_max_loop.isra.0:
	movdqu	(%rdx), %xmm1
	movdqu	(%rsi), %xmm2
	movq	%rdi, %rax
	movdqu	16(%rsi), %xmm4
	movdqu	32(%rsi), %xmm6
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm2
	por	%xmm1, %xmm0
	movdqu	16(%rdx), %xmm1
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm4, %xmm0
	movdqu	64(%rsi), %xmm4
	por	%xmm1, %xmm0
	movdqu	32(%rdx), %xmm1
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm6, %xmm0
	movdqu	80(%rsi), %xmm6
	por	%xmm1, %xmm0
	movdqu	48(%rdx), %xmm1
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	movdqu	96(%rsi), %xmm2
	por	%xmm1, %xmm0
	movdqu	64(%rdx), %xmm1
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm4, %xmm0
	movdqu	112(%rsi), %xmm4
	por	%xmm1, %xmm0
	movdqu	80(%rdx), %xmm1
	movups	%xmm0, 64(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm6, %xmm0
	movdqu	128(%rsi), %xmm6
	por	%xmm1, %xmm0
	movdqu	96(%rdx), %xmm1
	movups	%xmm0, 80(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	movdqu	144(%rsi), %xmm2
	por	%xmm1, %xmm0
	movdqu	112(%rdx), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm4, %xmm0
	movdqu	160(%rsi), %xmm4
	por	%xmm1, %xmm0
	movdqu	128(%rdx), %xmm1
	movups	%xmm0, 112(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm6, %xmm0
	por	%xmm1, %xmm0
	movdqu	144(%rdx), %xmm1
	movups	%xmm0, 128(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movdqu	160(%rdx), %xmm1
	movups	%xmm0, 144(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm4, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rdx), %xmm1
	movdqu	176(%rsi), %xmm6
	movdqu	192(%rsi), %xmm2
	movdqu	208(%rsi), %xmm4
	movdqa	%xmm1, %xmm0
	movl	256(%rdx), %ecx
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm6, %xmm0
	movdqu	224(%rsi), %xmm6
	por	%xmm1, %xmm0
	movdqu	192(%rdx), %xmm1
	movups	%xmm0, 176(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	movdqu	240(%rsi), %xmm2
	por	%xmm1, %xmm0
	movdqu	208(%rdx), %xmm1
	movups	%xmm0, 192(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm4, %xmm0
	por	%xmm1, %xmm0
	movdqu	224(%rdx), %xmm1
	movups	%xmm0, 208(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm6, %xmm0
	por	%xmm1, %xmm0
	movdqu	240(%rdx), %xmm1
	movups	%xmm0, 224(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 240(%rdi)
	movl	256(%rsi), %edi
	cmpl	%edi, %ecx
	cmovl	%edi, %ecx
	movl	260(%rsi), %edi
	movl	%ecx, 256(%rax)
	movl	260(%rdx), %ecx
	movl	264(%rdx), %edx
	cmpl	%edi, %ecx
	cmovl	%edi, %ecx
	movl	%ecx, 260(%rax)
	movl	264(%rsi), %ecx
	cmpl	%ecx, %edx
	cmovl	%ecx, %edx
	movl	%edx, 264(%rax)
	ret
	.size	v_i32_max_loop.isra.0, .-v_i32_max_loop.isra.0
	.p2align 4
	.type	v_i32_min_loop.isra.0, @function
v_i32_min_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqu	(%rdx), %xmm0
	movq	%rdi, %rax
	movdqu	(%rdx), %xmm3
	movdqu	16(%rsi), %xmm4
	pcmpgtd	%xmm2, %xmm0
	movdqa	%xmm2, %xmm1
	movdqu	16(%rdx), %xmm5
	movdqu	32(%rsi), %xmm6
	movdqu	32(%rdx), %xmm7
	movdqu	48(%rsi), %xmm2
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	movdqu	48(%rdx), %xmm3
	por	%xmm1, %xmm0
	movdqa	%xmm4, %xmm1
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	pcmpgtd	%xmm4, %xmm0
	movdqu	64(%rsi), %xmm4
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	movdqu	64(%rdx), %xmm5
	por	%xmm1, %xmm0
	movdqa	%xmm6, %xmm1
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	pcmpgtd	%xmm6, %xmm0
	movdqu	80(%rsi), %xmm6
	pand	%xmm0, %xmm1
	pandn	%xmm7, %xmm0
	movdqu	80(%rdx), %xmm7
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	pcmpgtd	%xmm2, %xmm0
	movdqu	96(%rsi), %xmm2
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	movdqu	96(%rdx), %xmm3
	por	%xmm1, %xmm0
	movdqa	%xmm4, %xmm1
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rdx), %xmm0
	pcmpgtd	%xmm4, %xmm0
	movdqu	112(%rsi), %xmm4
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	movdqu	112(%rdx), %xmm5
	por	%xmm1, %xmm0
	movdqa	%xmm6, %xmm1
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rdx), %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm7, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rdx), %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm4, %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rdx), %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rdx), %xmm0
	movdqu	128(%rsi), %xmm6
	movdqu	128(%rdx), %xmm7
	movdqu	144(%rsi), %xmm2
	pcmpgtd	%xmm6, %xmm0
	movdqa	%xmm6, %xmm1
	movdqu	144(%rdx), %xmm3
	movdqu	160(%rsi), %xmm4
	movdqu	160(%rdx), %xmm5
	movdqu	176(%rsi), %xmm6
	pand	%xmm0, %xmm1
	pandn	%xmm7, %xmm0
	movdqu	176(%rdx), %xmm7
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rdx), %xmm0
	pcmpgtd	%xmm2, %xmm0
	movdqu	192(%rsi), %xmm2
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	movdqu	192(%rdx), %xmm3
	por	%xmm1, %xmm0
	movdqa	%xmm4, %xmm1
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rdx), %xmm0
	pcmpgtd	%xmm4, %xmm0
	movdqu	208(%rsi), %xmm4
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	movdqu	208(%rdx), %xmm5
	por	%xmm1, %xmm0
	movdqa	%xmm6, %xmm1
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rdx), %xmm0
	pcmpgtd	%xmm6, %xmm0
	movdqu	224(%rsi), %xmm6
	pand	%xmm0, %xmm1
	pandn	%xmm7, %xmm0
	movdqu	224(%rdx), %xmm7
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rdx), %xmm0
	pcmpgtd	%xmm2, %xmm0
	movdqu	240(%rsi), %xmm2
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	movdqu	240(%rdx), %xmm3
	por	%xmm1, %xmm0
	movdqa	%xmm4, %xmm1
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rdx), %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm6, %xmm1
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rdx), %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm7, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rdx), %xmm0
	pcmpgtd	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 240(%rdi)
	movl	256(%rdx), %ecx
	movl	256(%rsi), %edi
	cmpl	%edi, %ecx
	cmovg	%edi, %ecx
	movl	260(%rsi), %edi
	movl	%ecx, 256(%rax)
	movl	260(%rdx), %ecx
	movl	264(%rdx), %edx
	cmpl	%edi, %ecx
	cmovg	%edi, %ecx
	movl	%ecx, 260(%rax)
	movl	264(%rsi), %ecx
	cmpl	%ecx, %edx
	cmovg	%ecx, %edx
	movl	%edx, 264(%rax)
	ret
	.size	v_i32_min_loop.isra.0, .-v_i32_min_loop.isra.0
	.p2align 4
	.type	v_i32_shrs_loop.isra.0, @function
v_i32_shrs_loop.isra.0:
	movslq	%edx, %rax
	movdqu	(%rsi), %xmm1
	movq	%rax, %xmm0
	movq	%rax, %rcx
	psrad	%xmm0, %xmm1
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	psrad	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	movq	256(%rsi), %xmm1
	movl	264(%rsi), %eax
	psrad	%xmm0, %xmm1
	sarl	%cl, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm1, 256(%rdi)
	ret
	.size	v_i32_shrs_loop.isra.0, .-v_i32_shrs_loop.isra.0
	.p2align 4
	.type	v_i32_shls_loop.isra.0, @function
v_i32_shls_loop.isra.0:
	movslq	%edx, %rax
	movdqu	(%rsi), %xmm1
	movq	%rax, %xmm0
	movq	%rax, %rcx
	pslld	%xmm0, %xmm1
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	pslld	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	movq	256(%rsi), %xmm1
	movl	264(%rsi), %eax
	pslld	%xmm0, %xmm1
	sall	%cl, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm1, 256(%rdi)
	ret
	.size	v_i32_shls_loop.isra.0, .-v_i32_shls_loop.isra.0
	.p2align 4
	.type	v_i32_shr_loop.isra.0, @function
v_i32_shr_loop.isra.0:
	movdqu	(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	psrad	$5, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	movl	264(%rsi), %eax
	psrad	$5, %xmm0
	sarl	$5, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_i32_shr_loop.isra.0, .-v_i32_shr_loop.isra.0
	.p2align 4
	.type	v_i32_shl_loop.isra.0, @function
v_i32_shl_loop.isra.0:
	movdqu	(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	pslld	$3, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	movl	264(%rsi), %eax
	pslld	$3, %xmm0
	sall	$3, %eax
	movl	%eax, 264(%rdi)
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_i32_shl_loop.isra.0, .-v_i32_shl_loop.isra.0
	.p2align 4
	.type	v_i32_and_loop.isra.0, @function
v_i32_and_loop.isra.0:
	movdqu	(%rsi), %xmm3
	movdqa	.LC38(%rip), %xmm0
	movdqu	(%rdx), %xmm1
	movdqu	16(%rsi), %xmm4
	movdqa	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm5
	movdqu	48(%rsi), %xmm6
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	64(%rsi), %xmm7
	movdqu	80(%rsi), %xmm3
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	96(%rsi), %xmm4
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	112(%rsi), %xmm5
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	128(%rsi), %xmm6
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	144(%rsi), %xmm7
	pxor	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm4, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm5, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm7, %xmm1
	pxor	%xmm2, %xmm1
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rdx), %xmm1
	movdqu	160(%rsi), %xmm3
	movdqu	176(%rsi), %xmm4
	movdqu	192(%rsi), %xmm5
	movdqa	%xmm3, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	208(%rsi), %xmm6
	movdqu	224(%rsi), %xmm7
	por	%xmm0, %xmm2
	movdqu	240(%rsi), %xmm3
	movl	264(%rsi), %ecx
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm4, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm5, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rdx), %xmm1
	por	%xmm0, %xmm2
	por	%xmm3, %xmm0
	pandn	%xmm7, %xmm1
	pxor	%xmm2, %xmm1
	movq	.LC40(%rip), %xmm2
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rdx), %xmm1
	pandn	%xmm3, %xmm1
	pxor	%xmm1, %xmm0
	movq	256(%rsi), %xmm1
	movups	%xmm0, 240(%rdi)
	movq	256(%rdx), %xmm0
	movl	264(%rdx), %edx
	notl	%edx
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm1
	andl	%ecx, %edx
	orl	$5, %ecx
	pxor	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	xorl	%ecx, %edx
	movl	%edx, 264(%rdi)
	ret
	.size	v_i32_and_loop.isra.0, .-v_i32_and_loop.isra.0
	.p2align 4
	.type	v_i32_mul_loop.isra.0, @function
v_i32_mul_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	(%rdx), %xmm2
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm1
	psrlq	$32, %xmm2
	psrlq	$32, %xmm0
	movdqu	16(%rdx), %xmm4
	movdqu	32(%rdx), %xmm5
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	16(%rdx), %xmm2
	movdqu	48(%rdx), %xmm6
	movdqu	64(%rdx), %xmm7
	movdqu	80(%rdx), %xmm3
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	16(%rsi), %xmm0
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm4, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	32(%rdx), %xmm2
	movdqu	96(%rdx), %xmm4
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	32(%rsi), %xmm0
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm5, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	48(%rsi), %xmm0
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm6, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	64(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	64(%rsi), %xmm0
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	80(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	80(%rsi), %xmm0
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	movdqu	96(%rsi), %xmm0
	movdqu	96(%rdx), %xmm2
	movdqu	112(%rdx), %xmm5
	psrlq	$32, %xmm0
	pmuludq	%xmm4, %xmm1
	movdqu	128(%rdx), %xmm6
	movdqu	144(%rdx), %xmm7
	psrlq	$32, %xmm2
	movdqu	160(%rdx), %xmm3
	movdqu	176(%rdx), %xmm4
	pmuludq	%xmm2, %xmm0
	movdqu	112(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqu	112(%rsi), %xmm0
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm5, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	128(%rdx), %xmm2
	movdqu	192(%rdx), %xmm5
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	128(%rsi), %xmm0
	movups	%xmm1, 112(%rdi)
	movdqu	128(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm6, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	144(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	144(%rsi), %xmm0
	movups	%xmm1, 128(%rdi)
	movdqu	144(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	160(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	160(%rsi), %xmm0
	movups	%xmm1, 144(%rdi)
	movdqu	160(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	movdqu	176(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	176(%rsi), %xmm0
	movups	%xmm1, 160(%rdi)
	movdqu	176(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm4, %xmm1
	movdqu	192(%rdx), %xmm2
	psrlq	$32, %xmm2
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	192(%rsi), %xmm0
	movups	%xmm1, 176(%rdi)
	movdqu	192(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm5, %xmm1
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movups	%xmm1, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	movdqu	208(%rdx), %xmm2
	movdqu	208(%rsi), %xmm1
	movdqu	208(%rdx), %xmm6
	psrlq	$32, %xmm2
	psrlq	$32, %xmm0
	movdqu	224(%rdx), %xmm7
	movdqu	240(%rdx), %xmm3
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm6, %xmm1
	movl	256(%rsi), %eax
	movdqu	224(%rdx), %xmm2
	imull	256(%rdx), %eax
	psrlq	$32, %xmm2
	movl	%eax, 256(%rdi)
	movl	260(%rsi), %eax
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	224(%rsi), %xmm0
	imull	260(%rdx), %eax
	movups	%xmm1, 208(%rdi)
	movdqu	224(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm7, %xmm1
	movl	%eax, 260(%rdi)
	movdqu	240(%rdx), %xmm2
	movl	264(%rsi), %eax
	imull	264(%rdx), %eax
	psrlq	$32, %xmm2
	movl	%eax, 264(%rdi)
	pshufd	$8, %xmm0, %xmm0
	pshufd	$8, %xmm1, %xmm1
	punpckldq	%xmm0, %xmm1
	movdqu	240(%rsi), %xmm0
	movups	%xmm1, 224(%rdi)
	movdqu	240(%rsi), %xmm1
	psrlq	$32, %xmm0
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movups	%xmm1, 240(%rdi)
	ret
	.size	v_i32_mul_loop.isra.0, .-v_i32_mul_loop.isra.0
	.p2align 4
	.type	v_i32_sub_loop.isra.0, @function
v_i32_sub_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	psubd	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	psubd	%xmm3, %xmm0
	movdqu	128(%rdx), %xmm3
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psubd	%xmm4, %xmm0
	movdqu	144(%rdx), %xmm4
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psubd	%xmm5, %xmm0
	movdqu	160(%rdx), %xmm5
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psubd	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psubd	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psubd	%xmm1, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psubd	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	psubd	%xmm3, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	psubd	%xmm4, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	psubd	%xmm5, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	movdqu	176(%rdx), %xmm6
	movdqu	192(%rdx), %xmm7
	movdqu	208(%rdx), %xmm1
	psubd	%xmm6, %xmm0
	movdqu	224(%rdx), %xmm2
	movdqu	240(%rdx), %xmm3
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	movl	264(%rsi), %eax
	subl	264(%rdx), %eax
	psubd	%xmm7, %xmm0
	movl	%eax, 264(%rdi)
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	psubd	%xmm1, %xmm0
	movq	256(%rdx), %xmm1
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	psubd	%xmm2, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	psubd	%xmm3, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	psubd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_i32_sub_loop.isra.0, .-v_i32_sub_loop.isra.0
	.p2align 4
	.type	v_i32_add_loop.isra.0, @function
v_i32_add_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	paddd	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	paddd	%xmm3, %xmm0
	movdqu	128(%rdx), %xmm3
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	144(%rdx), %xmm4
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddd	%xmm5, %xmm0
	movdqu	160(%rdx), %xmm5
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	paddd	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	paddd	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	paddd	%xmm1, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	paddd	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movdqu	128(%rsi), %xmm0
	paddd	%xmm3, %xmm0
	movups	%xmm0, 128(%rdi)
	movdqu	144(%rsi), %xmm0
	paddd	%xmm4, %xmm0
	movups	%xmm0, 144(%rdi)
	movdqu	160(%rsi), %xmm0
	paddd	%xmm5, %xmm0
	movups	%xmm0, 160(%rdi)
	movdqu	176(%rsi), %xmm0
	movdqu	176(%rdx), %xmm6
	movdqu	192(%rdx), %xmm7
	movdqu	208(%rdx), %xmm1
	paddd	%xmm6, %xmm0
	movdqu	224(%rdx), %xmm2
	movdqu	240(%rdx), %xmm3
	movups	%xmm0, 176(%rdi)
	movdqu	192(%rsi), %xmm0
	movl	264(%rdx), %eax
	addl	264(%rsi), %eax
	paddd	%xmm7, %xmm0
	movl	%eax, 264(%rdi)
	movups	%xmm0, 192(%rdi)
	movdqu	208(%rsi), %xmm0
	paddd	%xmm1, %xmm0
	movq	256(%rdx), %xmm1
	movups	%xmm0, 208(%rdi)
	movdqu	224(%rsi), %xmm0
	paddd	%xmm2, %xmm0
	movups	%xmm0, 224(%rdi)
	movdqu	240(%rsi), %xmm0
	paddd	%xmm3, %xmm0
	movups	%xmm0, 240(%rdi)
	movq	256(%rsi), %xmm0
	paddd	%xmm1, %xmm0
	movq	%xmm0, 256(%rdi)
	ret
	.size	v_i32_add_loop.isra.0, .-v_i32_add_loop.isra.0
	.p2align 4
	.type	v_u16_div_loop.isra.0, @function
v_u16_div_loop.isra.0:
	movdqa	.LC42(%rip), %xmm0
	movdqu	(%rsi), %xmm1
	movdqu	112(%rsi), %xmm2
	movzwl	132(%rsi), %eax
	pmulhuw	%xmm0, %xmm1
	imull	$52429, %eax, %eax
	shrl	$19, %eax
	psrlw	$3, %xmm1
	movw	%ax, 132(%rdi)
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	pmulhuw	%xmm0, %xmm1
	psrlw	$3, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	pmulhuw	%xmm0, %xmm1
	psrlw	$3, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	pmulhuw	%xmm0, %xmm1
	psrlw	$3, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	pmulhuw	%xmm0, %xmm1
	psrlw	$3, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	pmulhuw	%xmm0, %xmm1
	psrlw	$3, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	pmulhuw	%xmm0, %xmm1
	pmulhuw	%xmm2, %xmm0
	psrlw	$3, %xmm1
	psrlw	$3, %xmm0
	movups	%xmm1, 96(%rdi)
	movd	.LC43(%rip), %xmm1
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	pmulhuw	%xmm1, %xmm0
	psrlw	$3, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_div_loop.isra.0, .-v_u16_div_loop.isra.0
	.p2align 4
	.type	v_u16_mulc_loop.isra.0, @function
v_u16_mulc_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movzwl	132(%rsi), %edx
	movdqa	%xmm1, %xmm0
	leal	(%rdx,%rdx,2), %eax
	psllw	$1, %xmm0
	leal	66(%rdx,%rax,4), %eax
	paddw	%xmm1, %xmm0
	movw	%ax, 132(%rdi)
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	16(%rsi), %xmm1
	paddw	.LC44(%rip), %xmm0
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	32(%rsi), %xmm1
	paddw	.LC45(%rip), %xmm0
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	48(%rsi), %xmm1
	paddw	.LC46(%rip), %xmm0
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	64(%rsi), %xmm1
	paddw	.LC47(%rip), %xmm0
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	80(%rsi), %xmm1
	paddw	.LC48(%rip), %xmm0
	movups	%xmm0, 64(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	96(%rsi), %xmm1
	paddw	.LC49(%rip), %xmm0
	movups	%xmm0, 80(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	112(%rsi), %xmm1
	paddw	.LC50(%rip), %xmm0
	movups	%xmm0, 96(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movd	128(%rsi), %xmm1
	paddw	.LC51(%rip), %xmm0
	movups	%xmm0, 112(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movd	.LC52(%rip), %xmm1
	paddw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_mulc_loop.isra.0, .-v_u16_mulc_loop.isra.0
	.p2align 4
	.type	v_u16_mean_loop.isra.0, @function
v_u16_mean_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	pavgw	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	pavgw	%xmm3, %xmm0
	movzwl	132(%rsi), %eax
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pavgw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pavgw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	pavgw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	pavgw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	pavgw	%xmm1, %xmm0
	movd	128(%rsi), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	pavgw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rdx), %xmm0
	movzwl	132(%rdx), %edx
	leal	1(%rdx,%rax), %eax
	pavgw	%xmm1, %xmm0
	shrl	%eax
	movd	%xmm0, 128(%rdi)
	movw	%ax, 132(%rdi)
	ret
	.size	v_u16_mean_loop.isra.0, .-v_u16_mean_loop.isra.0
	.p2align 4
	.type	v_u16_abs_loop.isra.0, @function
v_u16_abs_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	16(%rsi), %xmm1
	movdqu	32(%rsi), %xmm2
	movdqu	48(%rsi), %xmm3
	movdqu	64(%rsi), %xmm4
	movdqu	80(%rsi), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	96(%rsi), %xmm6
	movdqu	112(%rsi), %xmm7
	movups	%xmm1, 16(%rdi)
	movq	126(%rsi), %rax
	movups	%xmm2, 32(%rdi)
	movups	%xmm7, 112(%rdi)
	movups	%xmm3, 48(%rdi)
	movq	%rax, 126(%rdi)
	movups	%xmm4, 64(%rdi)
	movups	%xmm5, 80(%rdi)
	movups	%xmm6, 96(%rdi)
	ret
	.size	v_u16_abs_loop.isra.0, .-v_u16_abs_loop.isra.0
	.p2align 4
	.type	v_u16_neg_loop.isra.0, @function
v_u16_neg_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movl	$3, %eax
	movdqa	.LC53(%rip), %xmm0
	movdqu	32(%rsi), %xmm4
	movdqu	48(%rsi), %xmm5
	movdqu	64(%rsi), %xmm6
	movdqa	%xmm0, %xmm1
	movdqu	80(%rsi), %xmm7
	subw	132(%rsi), %ax
	psubw	%xmm2, %xmm1
	movdqu	96(%rsi), %xmm2
	movw	%ax, 132(%rdi)
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm4, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm5, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm6, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm7, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm0
	psubw	%xmm2, %xmm1
	movups	%xmm0, 112(%rdi)
	movd	.LC54(%rip), %xmm0
	movups	%xmm1, 96(%rdi)
	movd	128(%rsi), %xmm1
	psubw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_neg_loop.isra.0, .-v_u16_neg_loop.isra.0
	.p2align 4
	.type	v_u16_eq_loop.isra.0, @function
v_u16_eq_loop.isra.0:
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm1
	movdqa	.LC55(%rip), %xmm0
	movdqu	(%rsi), %xmm4
	pcmpeqw	%xmm3, %xmm1
	movdqu	16(%rdx), %xmm5
	movdqu	16(%rsi), %xmm6
	movdqa	%xmm0, %xmm2
	movdqu	32(%rdx), %xmm7
	movdqu	32(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	48(%rdx), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	pcmpeqw	%xmm5, %xmm1
	movdqu	48(%rsi), %xmm5
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	64(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	pcmpeqw	%xmm7, %xmm1
	movdqu	64(%rsi), %xmm7
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	80(%rdx), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	pcmpeqw	%xmm4, %xmm1
	movdqu	80(%rsi), %xmm4
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	96(%rdx), %xmm5
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	pcmpeqw	%xmm6, %xmm1
	movdqu	96(%rsi), %xmm6
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	112(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	pcmpeqw	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	pcmpeqw	%xmm5, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	pcmpeqw	%xmm7, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm3, %xmm1
	por	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	movzwl	128(%rsi), %eax
	cmpw	128(%rdx), %ax
	jne	.L240
	movl	$7, %eax
.L240:
	movw	%ax, 128(%rdi)
	movzwl	130(%rsi), %eax
	cmpw	%ax, 130(%rdx)
	jne	.L241
	movl	$7, %eax
.L241:
	movw	%ax, 130(%rdi)
	movzwl	132(%rsi), %eax
	cmpw	132(%rdx), %ax
	jne	.L242
	movl	$7, %eax
.L242:
	movw	%ax, 132(%rdi)
	ret
	.size	v_u16_eq_loop.isra.0, .-v_u16_eq_loop.isra.0
	.p2align 4
	.type	v_u16_max_loop.isra.0, @function
v_u16_max_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movdqu	(%rdx), %xmm0
	movq	%rdi, %rax
	movdqu	16(%rsi), %xmm3
	movdqu	32(%rsi), %xmm5
	psubusw	%xmm1, %xmm0
	movdqu	48(%rsi), %xmm7
	movdqu	64(%rsi), %xmm2
	paddw	%xmm1, %xmm0
	movdqu	80(%rsi), %xmm4
	movdqu	96(%rsi), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	movdqu	112(%rsi), %xmm1
	movzwl	128(%rdx), %ecx
	psubusw	%xmm3, %xmm0
	paddw	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	psubusw	%xmm5, %xmm0
	paddw	%xmm5, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	psubusw	%xmm7, %xmm0
	paddw	%xmm7, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rdx), %xmm0
	psubusw	%xmm2, %xmm0
	paddw	%xmm2, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rdx), %xmm0
	psubusw	%xmm4, %xmm0
	paddw	%xmm4, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rdx), %xmm0
	psubusw	%xmm6, %xmm0
	paddw	%xmm6, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rdx), %xmm0
	psubusw	%xmm1, %xmm0
	paddw	%xmm1, %xmm0
	movups	%xmm0, 112(%rdi)
	movzwl	128(%rsi), %edi
	cmpw	%di, %cx
	cmovb	%edi, %ecx
	movzwl	130(%rsi), %edi
	movw	%cx, 128(%rax)
	movzwl	130(%rdx), %ecx
	movzwl	132(%rdx), %edx
	cmpw	%di, %cx
	cmovb	%edi, %ecx
	movw	%cx, 130(%rax)
	movzwl	132(%rsi), %ecx
	cmpw	%cx, %dx
	cmovb	%ecx, %edx
	movw	%dx, 132(%rax)
	ret
	.size	v_u16_max_loop.isra.0, .-v_u16_max_loop.isra.0
	.p2align 4
	.type	v_u16_min_loop.isra.0, @function
v_u16_min_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm3
	pxor	%xmm1, %xmm1
	movq	%rdi, %rax
	movdqu	16(%rsi), %xmm5
	movdqu	32(%rsi), %xmm7
	movdqa	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm4
	movdqu	64(%rsi), %xmm6
	psubusw	%xmm3, %xmm0
	movzwl	128(%rdx), %ecx
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm3, %xmm0
	movdqu	80(%rsi), %xmm3
	por	%xmm2, %xmm0
	movdqu	16(%rdx), %xmm2
	movups	%xmm0, (%rdi)
	movdqa	%xmm2, %xmm0
	psubusw	%xmm5, %xmm0
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm5, %xmm0
	movdqu	96(%rsi), %xmm5
	por	%xmm2, %xmm0
	movdqu	32(%rdx), %xmm2
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm2, %xmm0
	psubusw	%xmm7, %xmm0
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm7, %xmm0
	movdqu	112(%rsi), %xmm7
	por	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm2
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm2, %xmm0
	psubusw	%xmm4, %xmm0
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm4, %xmm0
	por	%xmm2, %xmm0
	movdqu	64(%rdx), %xmm2
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm2, %xmm0
	psubusw	%xmm6, %xmm0
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm6, %xmm0
	por	%xmm2, %xmm0
	movdqu	80(%rdx), %xmm2
	movups	%xmm0, 64(%rdi)
	movdqa	%xmm2, %xmm0
	psubusw	%xmm3, %xmm0
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm3, %xmm0
	por	%xmm2, %xmm0
	movdqu	96(%rdx), %xmm2
	movups	%xmm0, 80(%rdi)
	movdqa	%xmm2, %xmm0
	psubusw	%xmm5, %xmm0
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm5, %xmm0
	por	%xmm2, %xmm0
	movdqu	112(%rdx), %xmm2
	movups	%xmm0, 96(%rdi)
	movdqa	%xmm2, %xmm0
	psubusw	%xmm7, %xmm0
	pcmpeqw	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm7, %xmm0
	por	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movzwl	128(%rsi), %edi
	cmpw	%di, %cx
	cmova	%edi, %ecx
	movzwl	130(%rsi), %edi
	movw	%cx, 128(%rax)
	movzwl	130(%rdx), %ecx
	movzwl	132(%rdx), %edx
	cmpw	%di, %cx
	cmova	%edi, %ecx
	movw	%cx, 130(%rax)
	movzwl	132(%rsi), %ecx
	cmpw	%cx, %dx
	cmova	%ecx, %edx
	movw	%dx, 132(%rax)
	ret
	.size	v_u16_min_loop.isra.0, .-v_u16_min_loop.isra.0
	.p2align 4
	.type	v_u16_shrs_loop.isra.0, @function
v_u16_shrs_loop.isra.0:
	movzwl	%dx, %eax
	movdqu	(%rsi), %xmm1
	movl	%edx, %ecx
	movq	%rax, %xmm0
	movzwl	128(%rsi), %eax
	psrlw	%xmm0, %xmm1
	sarl	%cl, %eax
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	movw	%ax, 128(%rdi)
	movzwl	130(%rsi), %eax
	psrlw	%xmm0, %xmm1
	sarl	%cl, %eax
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	movw	%ax, 130(%rdi)
	movzwl	132(%rsi), %eax
	psrlw	%xmm0, %xmm1
	sarl	%cl, %eax
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	movw	%ax, 132(%rdi)
	psrlw	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psrlw	%xmm0, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psrlw	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	psrlw	%xmm0, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psrlw	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	ret
	.size	v_u16_shrs_loop.isra.0, .-v_u16_shrs_loop.isra.0
	.p2align 4
	.type	v_u16_shls_loop.isra.0, @function
v_u16_shls_loop.isra.0:
	movdqu	(%rsi), %xmm3
	pxor	%xmm1, %xmm1
	movslq	%edx, %rax
	movq	%rax, %xmm0
	movq	%rax, %rcx
	movzwl	128(%rsi), %eax
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	punpcklwd	%xmm1, %xmm2
	pslld	%xmm0, %xmm3
	sall	%cl, %eax
	pslld	%xmm0, %xmm2
	movw	%ax, 128(%rdi)
	movzwl	130(%rsi), %eax
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	sall	%cl, %eax
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	movw	%ax, 130(%rdi)
	movzwl	132(%rsi), %eax
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	16(%rsi), %xmm3
	sall	%cl, %eax
	movups	%xmm2, (%rdi)
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	movw	%ax, 132(%rdi)
	punpcklwd	%xmm1, %xmm2
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm3
	movups	%xmm2, 16(%rdi)
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	punpcklwd	%xmm1, %xmm2
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	48(%rsi), %xmm3
	movups	%xmm2, 32(%rdi)
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	punpcklwd	%xmm1, %xmm2
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	64(%rsi), %xmm3
	movups	%xmm2, 48(%rdi)
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	punpcklwd	%xmm1, %xmm2
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	80(%rsi), %xmm3
	movups	%xmm2, 64(%rdi)
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	punpcklwd	%xmm1, %xmm2
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	96(%rsi), %xmm3
	movups	%xmm2, 80(%rdi)
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	punpcklwd	%xmm1, %xmm2
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	112(%rsi), %xmm3
	movups	%xmm2, 96(%rdi)
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm1, %xmm3
	punpcklwd	%xmm1, %xmm2
	movdqa	%xmm3, %xmm1
	pslld	%xmm0, %xmm2
	pslld	%xmm0, %xmm1
	movdqa	%xmm2, %xmm0
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm3, %xmm0
	punpckhwd	%xmm3, %xmm1
	punpcklwd	%xmm1, %xmm0
	movups	%xmm0, 112(%rdi)
	ret
	.size	v_u16_shls_loop.isra.0, .-v_u16_shls_loop.isra.0
	.p2align 4
	.type	v_u16_shr_loop.isra.0, @function
v_u16_shr_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movzwl	132(%rsi), %eax
	psrlw	$5, %xmm0
	shrw	$5, %ax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	psrlw	$5, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psrlw	$5, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psrlw	$5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psrlw	$5, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psrlw	$5, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psrlw	$5, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psrlw	$5, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	psrlw	$5, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_shr_loop.isra.0, .-v_u16_shr_loop.isra.0
	.p2align 4
	.type	v_u16_shl_loop.isra.0, @function
v_u16_shl_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movzwl	132(%rsi), %eax
	psllw	$3, %xmm0
	sall	$3, %eax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	psllw	$3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	psllw	$3, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_shl_loop.isra.0, .-v_u16_shl_loop.isra.0
	.p2align 4
	.type	v_u16_and_loop.isra.0, @function
v_u16_and_loop.isra.0:
	movdqu	(%rsi), %xmm3
	movdqa	.LC56(%rip), %xmm0
	movdqu	(%rdx), %xmm1
	movdqu	16(%rsi), %xmm4
	movdqa	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm5
	movdqu	48(%rsi), %xmm6
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	64(%rsi), %xmm7
	movdqu	80(%rsi), %xmm3
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movzwl	132(%rdx), %eax
	movzwl	132(%rsi), %ecx
	movups	%xmm1, (%rdi)
	movdqu	16(%rdx), %xmm1
	por	%xmm0, %xmm2
	notl	%eax
	pandn	%xmm4, %xmm1
	movdqu	96(%rsi), %xmm4
	andl	%ecx, %eax
	orl	$5, %ecx
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	xorl	%ecx, %eax
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rdx), %xmm1
	por	%xmm0, %xmm2
	movw	%ax, 132(%rdi)
	pandn	%xmm5, %xmm1
	movdqu	112(%rsi), %xmm5
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm7, %xmm1
	movd	128(%rsi), %xmm7
	pxor	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	movd	.LC57(%rip), %xmm3
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rdx), %xmm1
	por	%xmm0, %xmm2
	por	%xmm5, %xmm0
	pandn	%xmm4, %xmm1
	pxor	%xmm2, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rdx), %xmm1
	pandn	%xmm5, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm7, %xmm1
	movups	%xmm0, 112(%rdi)
	movd	128(%rdx), %xmm0
	por	%xmm3, %xmm1
	pandn	%xmm7, %xmm0
	pxor	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_and_loop.isra.0, .-v_u16_and_loop.isra.0
	.p2align 4
	.type	v_u16_mul_loop.isra.0, @function
v_u16_mul_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	pmullw	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	movzwl	132(%rsi), %eax
	imulw	132(%rdx), %ax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	pmullw	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pmullw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pmullw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	pmullw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	pmullw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	pmullw	%xmm1, %xmm0
	movd	128(%rdx), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	pmullw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	pmullw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_mul_loop.isra.0, .-v_u16_mul_loop.isra.0
	.p2align 4
	.type	v_u16_sub_loop.isra.0, @function
v_u16_sub_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	psubw	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	psubw	%xmm3, %xmm0
	movzwl	132(%rsi), %eax
	subw	132(%rdx), %ax
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	psubw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psubw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psubw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psubw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psubw	%xmm1, %xmm0
	movd	128(%rdx), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psubw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	psubw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_sub_loop.isra.0, .-v_u16_sub_loop.isra.0
	.p2align 4
	.type	v_u16_add_loop.isra.0, @function
v_u16_add_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	paddw	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	paddw	%xmm3, %xmm0
	movzwl	132(%rdx), %eax
	addw	132(%rsi), %ax
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	paddw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	paddw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	paddw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	paddw	%xmm1, %xmm0
	movd	128(%rdx), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	paddw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	paddw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_u16_add_loop.isra.0, .-v_u16_add_loop.isra.0
	.p2align 4
	.type	v_i16_div_loop.isra.0, @function
v_i16_div_loop.isra.0:
	movdqa	.LC58(%rip), %xmm0
	movdqu	(%rsi), %xmm1
	movdqu	(%rsi), %xmm2
	movdqu	112(%rsi), %xmm3
	pmulhw	%xmm0, %xmm1
	movswl	132(%rsi), %eax
	psraw	$15, %xmm2
	movl	%eax, %edx
	imull	$26215, %eax, %eax
	sarw	$15, %dx
	psraw	$2, %xmm1
	sarl	$18, %eax
	psubw	%xmm2, %xmm1
	movdqu	16(%rsi), %xmm2
	subl	%edx, %eax
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	psraw	$15, %xmm2
	movw	%ax, 132(%rdi)
	pmulhw	%xmm0, %xmm1
	psraw	$2, %xmm1
	psubw	%xmm2, %xmm1
	movdqu	32(%rsi), %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psraw	$15, %xmm2
	pmulhw	%xmm0, %xmm1
	psraw	$2, %xmm1
	psubw	%xmm2, %xmm1
	movdqu	48(%rsi), %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psraw	$15, %xmm2
	pmulhw	%xmm0, %xmm1
	psraw	$2, %xmm1
	psubw	%xmm2, %xmm1
	movdqu	64(%rsi), %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psraw	$15, %xmm2
	pmulhw	%xmm0, %xmm1
	psraw	$2, %xmm1
	psubw	%xmm2, %xmm1
	movdqu	80(%rsi), %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psraw	$15, %xmm2
	pmulhw	%xmm0, %xmm1
	psraw	$2, %xmm1
	psubw	%xmm2, %xmm1
	movdqu	96(%rsi), %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	psraw	$15, %xmm2
	pmulhw	%xmm0, %xmm1
	pmulhw	%xmm3, %xmm0
	psraw	$2, %xmm1
	psraw	$2, %xmm0
	psubw	%xmm2, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqa	%xmm3, %xmm1
	psraw	$15, %xmm1
	psubw	%xmm1, %xmm0
	movd	128(%rsi), %xmm1
	movups	%xmm0, 112(%rdi)
	movd	.LC59(%rip), %xmm0
	pmulhw	%xmm1, %xmm0
	psraw	$15, %xmm1
	psraw	$2, %xmm0
	psubw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_div_loop.isra.0, .-v_i16_div_loop.isra.0
	.p2align 4
	.type	v_i16_mulc_loop.isra.0, @function
v_i16_mulc_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movzwl	132(%rsi), %edx
	movdqa	%xmm1, %xmm0
	leal	(%rdx,%rdx,2), %eax
	psllw	$1, %xmm0
	leal	66(%rdx,%rax,4), %eax
	paddw	%xmm1, %xmm0
	movw	%ax, 132(%rdi)
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	16(%rsi), %xmm1
	paddw	.LC44(%rip), %xmm0
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	32(%rsi), %xmm1
	paddw	.LC45(%rip), %xmm0
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	48(%rsi), %xmm1
	paddw	.LC46(%rip), %xmm0
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	64(%rsi), %xmm1
	paddw	.LC47(%rip), %xmm0
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	80(%rsi), %xmm1
	paddw	.LC48(%rip), %xmm0
	movups	%xmm0, 64(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	96(%rsi), %xmm1
	paddw	.LC49(%rip), %xmm0
	movups	%xmm0, 80(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movdqu	112(%rsi), %xmm1
	paddw	.LC50(%rip), %xmm0
	movups	%xmm0, 96(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movd	128(%rsi), %xmm1
	paddw	.LC51(%rip), %xmm0
	movups	%xmm0, 112(%rdi)
	movdqa	%xmm1, %xmm0
	psllw	$1, %xmm0
	paddw	%xmm1, %xmm0
	psllw	$2, %xmm0
	paddw	%xmm1, %xmm0
	movd	.LC52(%rip), %xmm1
	paddw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_mulc_loop.isra.0, .-v_i16_mulc_loop.isra.0
	.p2align 4
	.type	v_i16_mean_loop.isra.0, @function
v_i16_mean_loop.isra.0:
	pxor	%xmm0, %xmm0
	movdqu	(%rsi), %xmm4
	movdqu	(%rdx), %xmm3
	movq	%rdi, %rax
	movdqa	%xmm0, %xmm6
	movdqa	%xmm0, %xmm5
	movswl	128(%rdx), %ecx
	pcmpgtw	%xmm4, %xmm6
	pcmpgtw	%xmm3, %xmm5
	movdqa	%xmm4, %xmm1
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm6, %xmm1
	punpcklwd	%xmm5, %xmm2
	punpckhwd	%xmm6, %xmm4
	paddd	%xmm1, %xmm2
	punpckhwd	%xmm5, %xmm3
	movdqa	.LC32(%rip), %xmm1
	movdqa	%xmm0, %xmm6
	paddd	%xmm4, %xmm3
	movdqa	%xmm0, %xmm5
	paddd	%xmm1, %xmm2
	paddd	%xmm1, %xmm3
	psrad	$1, %xmm3
	psrad	$1, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqu	16(%rsi), %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	16(%rdx), %xmm3
	pcmpgtw	%xmm4, %xmm6
	movups	%xmm2, (%rdi)
	movdqa	%xmm4, %xmm7
	pcmpgtw	%xmm3, %xmm5
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm6, %xmm7
	punpckhwd	%xmm6, %xmm4
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm5, %xmm2
	punpckhwd	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	paddd	%xmm7, %xmm2
	paddd	%xmm4, %xmm3
	paddd	%xmm1, %xmm2
	paddd	%xmm1, %xmm3
	psrad	$1, %xmm3
	psrad	$1, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqu	32(%rsi), %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	32(%rdx), %xmm3
	pcmpgtw	%xmm4, %xmm6
	movups	%xmm2, 16(%rdi)
	movdqa	%xmm4, %xmm7
	pcmpgtw	%xmm3, %xmm5
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm6, %xmm7
	punpckhwd	%xmm6, %xmm4
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm5, %xmm2
	punpckhwd	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	paddd	%xmm7, %xmm2
	paddd	%xmm4, %xmm3
	paddd	%xmm1, %xmm2
	paddd	%xmm1, %xmm3
	psrad	$1, %xmm3
	psrad	$1, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqu	48(%rsi), %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	48(%rdx), %xmm3
	pcmpgtw	%xmm4, %xmm6
	movups	%xmm2, 32(%rdi)
	movdqa	%xmm4, %xmm7
	pcmpgtw	%xmm3, %xmm5
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm6, %xmm7
	punpckhwd	%xmm6, %xmm4
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm5, %xmm2
	punpckhwd	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	paddd	%xmm7, %xmm2
	paddd	%xmm4, %xmm3
	paddd	%xmm1, %xmm2
	paddd	%xmm1, %xmm3
	psrad	$1, %xmm3
	psrad	$1, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqu	64(%rsi), %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	64(%rdx), %xmm3
	pcmpgtw	%xmm4, %xmm6
	movups	%xmm2, 48(%rdi)
	movdqa	%xmm4, %xmm7
	pcmpgtw	%xmm3, %xmm5
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm6, %xmm7
	punpckhwd	%xmm6, %xmm4
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm5, %xmm2
	punpckhwd	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	paddd	%xmm7, %xmm2
	paddd	%xmm4, %xmm3
	paddd	%xmm1, %xmm2
	paddd	%xmm1, %xmm3
	psrad	$1, %xmm3
	psrad	$1, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqu	80(%rsi), %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	80(%rdx), %xmm3
	pcmpgtw	%xmm4, %xmm6
	movups	%xmm2, 64(%rdi)
	movdqa	%xmm4, %xmm7
	pcmpgtw	%xmm3, %xmm5
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm6, %xmm7
	punpckhwd	%xmm6, %xmm4
	movdqa	%xmm0, %xmm6
	punpcklwd	%xmm5, %xmm2
	punpckhwd	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	paddd	%xmm7, %xmm2
	paddd	%xmm4, %xmm3
	paddd	%xmm1, %xmm2
	paddd	%xmm1, %xmm3
	psrad	$1, %xmm3
	psrad	$1, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqu	96(%rsi), %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	96(%rdx), %xmm3
	pcmpgtw	%xmm4, %xmm6
	movups	%xmm2, 80(%rdi)
	movdqa	%xmm4, %xmm7
	pcmpgtw	%xmm3, %xmm5
	movdqa	%xmm3, %xmm2
	punpckhwd	%xmm6, %xmm4
	punpcklwd	%xmm6, %xmm7
	punpcklwd	%xmm5, %xmm2
	punpckhwd	%xmm5, %xmm3
	movdqa	%xmm0, %xmm5
	paddd	%xmm4, %xmm3
	paddd	%xmm7, %xmm2
	paddd	%xmm1, %xmm2
	paddd	%xmm1, %xmm3
	psrad	$1, %xmm3
	psrad	$1, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqu	112(%rsi), %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	112(%rdx), %xmm3
	pcmpgtw	%xmm4, %xmm5
	movups	%xmm2, 96(%rdi)
	movdqa	%xmm4, %xmm6
	pcmpgtw	%xmm3, %xmm0
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm5, %xmm6
	punpckhwd	%xmm5, %xmm4
	punpcklwd	%xmm0, %xmm2
	punpckhwd	%xmm0, %xmm3
	paddd	%xmm6, %xmm2
	paddd	%xmm4, %xmm3
	paddd	%xmm1, %xmm2
	paddd	%xmm3, %xmm1
	psrad	$1, %xmm2
	psrad	$1, %xmm1
	movdqa	%xmm2, %xmm0
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm3, %xmm0
	punpckhwd	%xmm3, %xmm1
	punpcklwd	%xmm1, %xmm0
	movups	%xmm0, 112(%rdi)
	movswl	128(%rsi), %edi
	leal	1(%rdi,%rcx), %ecx
	movswl	130(%rsi), %edi
	sarl	%ecx
	movw	%cx, 128(%rax)
	movswl	130(%rdx), %ecx
	leal	1(%rdi,%rcx), %ecx
	sarl	%ecx
	movw	%cx, 130(%rax)
	movswl	132(%rdx), %ecx
	movswl	132(%rsi), %edx
	leal	1(%rcx,%rdx), %edx
	sarl	%edx
	movw	%dx, 132(%rax)
	ret
	.size	v_i16_mean_loop.isra.0, .-v_i16_mean_loop.isra.0
	.p2align 4
	.type	v_i16_abs_loop.isra.0, @function
v_i16_abs_loop.isra.0:
	pxor	%xmm0, %xmm0
	movdqu	(%rsi), %xmm3
	movzwl	128(%rsi), %edx
	movdqa	%xmm0, %xmm1
	movdqa	%xmm0, %xmm2
	pcmpgtw	%xmm3, %xmm1
	psubw	%xmm3, %xmm2
	movl	%edx, %eax
	negw	%ax
	cmovs	%edx, %eax
	movzwl	130(%rsi), %edx
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	16(%rsi), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movw	%ax, 128(%rdi)
	movl	%edx, %eax
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm2
	negw	%ax
	pcmpgtw	%xmm3, %xmm1
	cmovs	%edx, %eax
	movzwl	132(%rsi), %edx
	movw	%ax, 130(%rdi)
	movl	%edx, %eax
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	32(%rsi), %xmm3
	negw	%ax
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	cmovs	%edx, %eax
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm2
	pcmpgtw	%xmm3, %xmm1
	movw	%ax, 132(%rdi)
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	48(%rsi), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm2
	pcmpgtw	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	64(%rsi), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm2
	pcmpgtw	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	80(%rsi), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm2
	pcmpgtw	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	96(%rsi), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm2
	pcmpgtw	%xmm3, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	por	%xmm2, %xmm1
	movdqu	112(%rsi), %xmm2
	movups	%xmm1, 96(%rdi)
	movdqa	%xmm0, %xmm1
	pcmpgtw	%xmm2, %xmm0
	psubw	%xmm2, %xmm1
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 112(%rdi)
	ret
	.size	v_i16_abs_loop.isra.0, .-v_i16_abs_loop.isra.0
	.p2align 4
	.type	v_i16_neg_loop.isra.0, @function
v_i16_neg_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movl	$3, %eax
	movdqa	.LC53(%rip), %xmm0
	movdqu	32(%rsi), %xmm4
	movdqu	48(%rsi), %xmm5
	movdqu	64(%rsi), %xmm6
	movdqa	%xmm0, %xmm1
	movdqu	80(%rsi), %xmm7
	subw	132(%rsi), %ax
	psubw	%xmm2, %xmm1
	movdqu	96(%rsi), %xmm2
	movw	%ax, 132(%rdi)
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm4, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm5, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm6, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm7, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqa	%xmm0, %xmm1
	psubw	%xmm3, %xmm0
	psubw	%xmm2, %xmm1
	movups	%xmm0, 112(%rdi)
	movd	.LC54(%rip), %xmm0
	movups	%xmm1, 96(%rdi)
	movd	128(%rsi), %xmm1
	psubw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_neg_loop.isra.0, .-v_i16_neg_loop.isra.0
	.p2align 4
	.type	v_i16_eq_loop.isra.0, @function
v_i16_eq_loop.isra.0:
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm1
	movdqa	.LC55(%rip), %xmm0
	movdqu	(%rsi), %xmm4
	pcmpeqw	%xmm3, %xmm1
	movdqu	16(%rdx), %xmm5
	movdqu	16(%rsi), %xmm6
	movdqa	%xmm0, %xmm2
	movdqu	32(%rdx), %xmm7
	movdqu	32(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	movdqu	48(%rdx), %xmm4
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	pcmpeqw	%xmm5, %xmm1
	movdqu	48(%rsi), %xmm5
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	movdqu	64(%rdx), %xmm6
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	pcmpeqw	%xmm7, %xmm1
	movdqu	64(%rsi), %xmm7
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	80(%rdx), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	pcmpeqw	%xmm4, %xmm1
	movdqu	80(%rsi), %xmm4
	pand	%xmm1, %xmm2
	pandn	%xmm5, %xmm1
	movdqu	96(%rdx), %xmm5
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	pcmpeqw	%xmm6, %xmm1
	movdqu	96(%rsi), %xmm6
	pand	%xmm1, %xmm2
	pandn	%xmm7, %xmm1
	movdqu	112(%rdx), %xmm7
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	pcmpeqw	%xmm3, %xmm1
	movdqu	112(%rsi), %xmm3
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	pcmpeqw	%xmm5, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm6, %xmm1
	por	%xmm2, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	pcmpeqw	%xmm7, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm3, %xmm1
	por	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	movzwl	128(%rsi), %eax
	cmpw	128(%rdx), %ax
	jne	.L266
	movl	$7, %eax
.L266:
	movw	%ax, 128(%rdi)
	movzwl	130(%rsi), %eax
	cmpw	%ax, 130(%rdx)
	jne	.L267
	movl	$7, %eax
.L267:
	movw	%ax, 130(%rdi)
	movzwl	132(%rsi), %eax
	cmpw	132(%rdx), %ax
	jne	.L268
	movl	$7, %eax
.L268:
	movw	%ax, 132(%rdi)
	ret
	.size	v_i16_eq_loop.isra.0, .-v_i16_eq_loop.isra.0
	.p2align 4
	.type	v_i16_max_loop.isra.0, @function
v_i16_max_loop.isra.0:
	movdqu	(%rdx), %xmm0
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movdqu	32(%rsi), %xmm4
	pmaxsw	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm5
	movdqu	64(%rsi), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	movdqu	80(%rsi), %xmm7
	movdqu	96(%rsi), %xmm1
	movdqu	112(%rsi), %xmm2
	pmaxsw	%xmm3, %xmm0
	movzwl	132(%rdx), %eax
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	pmaxsw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	pmaxsw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rdx), %xmm0
	pmaxsw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rdx), %xmm0
	pmaxsw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rdx), %xmm0
	pmaxsw	%xmm1, %xmm0
	movd	128(%rsi), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rdx), %xmm0
	pmaxsw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rdx), %xmm0
	movzwl	132(%rsi), %edx
	cmpw	%dx, %ax
	pmaxsw	%xmm1, %xmm0
	cmovl	%edx, %eax
	movd	%xmm0, 128(%rdi)
	movw	%ax, 132(%rdi)
	ret
	.size	v_i16_max_loop.isra.0, .-v_i16_max_loop.isra.0
	.p2align 4
	.type	v_i16_min_loop.isra.0, @function
v_i16_min_loop.isra.0:
	movdqu	(%rdx), %xmm0
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movdqu	32(%rsi), %xmm4
	pminsw	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm5
	movdqu	64(%rsi), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	movdqu	80(%rsi), %xmm7
	movdqu	96(%rsi), %xmm1
	movdqu	112(%rsi), %xmm2
	pminsw	%xmm3, %xmm0
	movzwl	132(%rdx), %eax
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	pminsw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	pminsw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rdx), %xmm0
	pminsw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rdx), %xmm0
	pminsw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rdx), %xmm0
	pminsw	%xmm1, %xmm0
	movd	128(%rsi), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rdx), %xmm0
	pminsw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rdx), %xmm0
	movzwl	132(%rsi), %edx
	cmpw	%dx, %ax
	pminsw	%xmm1, %xmm0
	cmovg	%edx, %eax
	movd	%xmm0, 128(%rdi)
	movw	%ax, 132(%rdi)
	ret
	.size	v_i16_min_loop.isra.0, .-v_i16_min_loop.isra.0
	.p2align 4
	.type	v_i16_shrs_loop.isra.0, @function
v_i16_shrs_loop.isra.0:
	movswq	%dx, %rax
	movdqu	(%rsi), %xmm1
	movl	%edx, %ecx
	movq	%rax, %xmm0
	movswl	128(%rsi), %eax
	psraw	%xmm0, %xmm1
	sarl	%cl, %eax
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	movw	%ax, 128(%rdi)
	movswl	130(%rsi), %eax
	psraw	%xmm0, %xmm1
	sarl	%cl, %eax
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	movw	%ax, 130(%rdi)
	movswl	132(%rsi), %eax
	psraw	%xmm0, %xmm1
	sarl	%cl, %eax
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	movw	%ax, 132(%rdi)
	psraw	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rsi), %xmm1
	psraw	%xmm0, %xmm1
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rsi), %xmm1
	psraw	%xmm0, %xmm1
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rsi), %xmm1
	psraw	%xmm0, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rsi), %xmm1
	psraw	%xmm0, %xmm1
	movups	%xmm1, 112(%rdi)
	ret
	.size	v_i16_shrs_loop.isra.0, .-v_i16_shrs_loop.isra.0
	.p2align 4
	.type	v_i16_shls_loop.isra.0, @function
v_i16_shls_loop.isra.0:
	pxor	%xmm1, %xmm1
	movdqu	(%rsi), %xmm3
	movslq	%edx, %rax
	movdqa	%xmm1, %xmm4
	movq	%rax, %xmm0
	movq	%rax, %rcx
	movswl	128(%rsi), %eax
	pcmpgtw	%xmm3, %xmm4
	movdqa	%xmm3, %xmm2
	sall	%cl, %eax
	movw	%ax, 128(%rdi)
	movswl	130(%rsi), %eax
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	sall	%cl, %eax
	movw	%ax, 130(%rdi)
	movswl	132(%rsi), %eax
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	sall	%cl, %eax
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	movw	%ax, 132(%rdi)
	punpcklwd	%xmm3, %xmm2
	movdqu	16(%rsi), %xmm3
	movups	%xmm2, (%rdi)
	pcmpgtw	%xmm3, %xmm4
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm3
	movups	%xmm2, 16(%rdi)
	pcmpgtw	%xmm3, %xmm4
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	48(%rsi), %xmm3
	movups	%xmm2, 32(%rdi)
	pcmpgtw	%xmm3, %xmm4
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	64(%rsi), %xmm3
	movups	%xmm2, 48(%rdi)
	pcmpgtw	%xmm3, %xmm4
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	80(%rsi), %xmm3
	movups	%xmm2, 64(%rdi)
	pcmpgtw	%xmm3, %xmm4
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	movdqa	%xmm1, %xmm4
	punpcklwd	%xmm3, %xmm2
	movdqu	96(%rsi), %xmm3
	movups	%xmm2, 80(%rdi)
	pcmpgtw	%xmm3, %xmm4
	movdqa	%xmm3, %xmm2
	punpcklwd	%xmm4, %xmm2
	punpckhwd	%xmm4, %xmm3
	pslld	%xmm0, %xmm3
	pslld	%xmm0, %xmm2
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm2
	punpckhwd	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm4, %xmm3
	punpcklwd	%xmm4, %xmm2
	punpcklwd	%xmm3, %xmm2
	movdqu	112(%rsi), %xmm3
	movups	%xmm2, 96(%rdi)
	pcmpgtw	%xmm3, %xmm1
	movdqa	%xmm1, %xmm2
	movdqa	%xmm3, %xmm1
	punpcklwd	%xmm2, %xmm1
	punpckhwd	%xmm2, %xmm3
	pslld	%xmm0, %xmm1
	pslld	%xmm0, %xmm3
	movdqa	%xmm1, %xmm0
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm3, %xmm0
	punpckhwd	%xmm3, %xmm2
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm2, %xmm0
	punpckhwd	%xmm2, %xmm1
	punpcklwd	%xmm1, %xmm0
	movups	%xmm0, 112(%rdi)
	ret
	.size	v_i16_shls_loop.isra.0, .-v_i16_shls_loop.isra.0
	.p2align 4
	.type	v_i16_shr_loop.isra.0, @function
v_i16_shr_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movzwl	132(%rsi), %eax
	psraw	$5, %xmm0
	sarw	$5, %ax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	psraw	$5, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psraw	$5, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psraw	$5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psraw	$5, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psraw	$5, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psraw	$5, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psraw	$5, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	psraw	$5, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_shr_loop.isra.0, .-v_i16_shr_loop.isra.0
	.p2align 4
	.type	v_i16_shl_loop.isra.0, @function
v_i16_shl_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movzwl	132(%rsi), %eax
	psllw	$3, %xmm0
	sall	$3, %eax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	psllw	$3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psllw	$3, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	psllw	$3, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_shl_loop.isra.0, .-v_i16_shl_loop.isra.0
	.p2align 4
	.type	v_i16_and_loop.isra.0, @function
v_i16_and_loop.isra.0:
	movdqu	(%rsi), %xmm3
	movdqa	.LC56(%rip), %xmm0
	movdqu	(%rdx), %xmm1
	movdqu	16(%rsi), %xmm4
	movdqa	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm5
	movdqu	48(%rsi), %xmm6
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	64(%rsi), %xmm7
	movdqu	80(%rsi), %xmm3
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movzwl	132(%rdx), %eax
	movzwl	132(%rsi), %ecx
	movups	%xmm1, (%rdi)
	movdqu	16(%rdx), %xmm1
	por	%xmm0, %xmm2
	notl	%eax
	pandn	%xmm4, %xmm1
	movdqu	96(%rsi), %xmm4
	andl	%ecx, %eax
	orl	$5, %ecx
	pxor	%xmm2, %xmm1
	movdqa	%xmm5, %xmm2
	xorl	%ecx, %eax
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rdx), %xmm1
	por	%xmm0, %xmm2
	movw	%ax, 132(%rdi)
	pandn	%xmm5, %xmm1
	movdqu	112(%rsi), %xmm5
	pxor	%xmm2, %xmm1
	movdqa	%xmm6, %xmm2
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm6, %xmm1
	pxor	%xmm2, %xmm1
	movdqa	%xmm7, %xmm2
	movups	%xmm1, 48(%rdi)
	movdqu	64(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm7, %xmm1
	movd	128(%rsi), %xmm7
	pxor	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	movups	%xmm1, 64(%rdi)
	movdqu	80(%rdx), %xmm1
	por	%xmm0, %xmm2
	pandn	%xmm3, %xmm1
	movd	.LC57(%rip), %xmm3
	pxor	%xmm2, %xmm1
	movdqa	%xmm4, %xmm2
	movups	%xmm1, 80(%rdi)
	movdqu	96(%rdx), %xmm1
	por	%xmm0, %xmm2
	por	%xmm5, %xmm0
	pandn	%xmm4, %xmm1
	pxor	%xmm2, %xmm1
	movups	%xmm1, 96(%rdi)
	movdqu	112(%rdx), %xmm1
	pandn	%xmm5, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm7, %xmm1
	movups	%xmm0, 112(%rdi)
	movd	128(%rdx), %xmm0
	por	%xmm3, %xmm1
	pandn	%xmm7, %xmm0
	pxor	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_and_loop.isra.0, .-v_i16_and_loop.isra.0
	.p2align 4
	.type	v_i16_mul_loop.isra.0, @function
v_i16_mul_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	pmullw	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	movzwl	132(%rsi), %eax
	imulw	132(%rdx), %ax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	pmullw	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pmullw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pmullw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	pmullw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	pmullw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	pmullw	%xmm1, %xmm0
	movd	128(%rdx), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	pmullw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	pmullw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_mul_loop.isra.0, .-v_i16_mul_loop.isra.0
	.p2align 4
	.type	v_i16_sub_loop.isra.0, @function
v_i16_sub_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	psubw	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	psubw	%xmm3, %xmm0
	movzwl	132(%rsi), %eax
	subw	132(%rdx), %ax
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	psubw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psubw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	psubw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	psubw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	psubw	%xmm1, %xmm0
	movd	128(%rdx), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	psubw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	psubw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_sub_loop.isra.0, .-v_i16_sub_loop.isra.0
	.p2align 4
	.type	v_i16_add_loop.isra.0, @function
v_i16_add_loop.isra.0:
	movdqu	(%rdx), %xmm2
	movdqu	(%rsi), %xmm0
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	paddw	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movdqu	64(%rdx), %xmm6
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	movdqu	80(%rdx), %xmm7
	movdqu	96(%rdx), %xmm1
	movdqu	112(%rdx), %xmm2
	paddw	%xmm3, %xmm0
	movzwl	132(%rdx), %eax
	addw	132(%rsi), %ax
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	movw	%ax, 132(%rdi)
	paddw	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddw	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	movdqu	64(%rsi), %xmm0
	paddw	%xmm6, %xmm0
	movups	%xmm0, 64(%rdi)
	movdqu	80(%rsi), %xmm0
	paddw	%xmm7, %xmm0
	movups	%xmm0, 80(%rdi)
	movdqu	96(%rsi), %xmm0
	paddw	%xmm1, %xmm0
	movd	128(%rdx), %xmm1
	movups	%xmm0, 96(%rdi)
	movdqu	112(%rsi), %xmm0
	paddw	%xmm2, %xmm0
	movups	%xmm0, 112(%rdi)
	movd	128(%rsi), %xmm0
	paddw	%xmm1, %xmm0
	movd	%xmm0, 128(%rdi)
	ret
	.size	v_i16_add_loop.isra.0, .-v_i16_add_loop.isra.0
	.p2align 4
	.type	v_u8_div_loop.isra.0, @function
v_u8_div_loop.isra.0:
	movdqu	(%rsi), %xmm3
	pxor	%xmm2, %xmm2
	movdqu	16(%rsi), %xmm4
	movl	$-51, %edx
	movdqa	.LC60(%rip), %xmm1
	movl	%edx, %eax
	mulb	64(%rsi)
	movdqa	%xmm3, %xmm0
	punpckhbw	%xmm2, %xmm3
	punpcklbw	%xmm2, %xmm1
	punpcklbw	%xmm2, %xmm0
	pmullw	%xmm1, %xmm0
	pmullw	%xmm1, %xmm3
	shrw	$11, %ax
	movb	%al, 64(%rdi)
	movl	%edx, %eax
	mulb	65(%rsi)
	shrw	$11, %ax
	psrlw	$8, %xmm3
	psrlw	$8, %xmm0
	movb	%al, 65(%rdi)
	movl	%edx, %eax
	packuswb	%xmm3, %xmm0
	movdqa	.LC61(%rip), %xmm3
	mulb	66(%rsi)
	psrlw	$3, %xmm0
	pand	%xmm3, %xmm0
	movups	%xmm0, (%rdi)
	movdqa	%xmm4, %xmm0
	punpckhbw	%xmm2, %xmm4
	shrw	$11, %ax
	punpcklbw	%xmm2, %xmm0
	pmullw	%xmm1, %xmm4
	movb	%al, 66(%rdi)
	pmullw	%xmm1, %xmm0
	psrlw	$8, %xmm4
	psrlw	$8, %xmm0
	packuswb	%xmm4, %xmm0
	movdqu	32(%rsi), %xmm4
	psrlw	$3, %xmm0
	pand	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm4, %xmm0
	punpckhbw	%xmm2, %xmm4
	punpcklbw	%xmm2, %xmm0
	pmullw	%xmm1, %xmm4
	pmullw	%xmm1, %xmm0
	psrlw	$8, %xmm4
	psrlw	$8, %xmm0
	packuswb	%xmm4, %xmm0
	movdqu	48(%rsi), %xmm4
	psrlw	$3, %xmm0
	pand	%xmm3, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm4, %xmm0
	punpckhbw	%xmm2, %xmm4
	punpcklbw	%xmm2, %xmm0
	pmullw	%xmm1, %xmm4
	pmullw	%xmm1, %xmm0
	psrlw	$8, %xmm4
	psrlw	$8, %xmm0
	packuswb	%xmm4, %xmm0
	psrlw	$3, %xmm0
	pand	%xmm0, %xmm3
	movups	%xmm3, 48(%rdi)
	ret
	.size	v_u8_div_loop.isra.0, .-v_u8_div_loop.isra.0
	.p2align 4
	.type	v_u8_mulc_loop.isra.0, @function
v_u8_mulc_loop.isra.0:
	movdqu	(%rsi), %xmm1
	pinsrw	$0, .LC67(%rip), %xmm2
	movzbl	66(%rsi), %edx
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movdqu	16(%rsi), %xmm1
	paddb	.LC63(%rip), %xmm0
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movdqu	32(%rsi), %xmm1
	paddb	.LC64(%rip), %xmm0
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movdqu	48(%rsi), %xmm1
	paddb	.LC65(%rip), %xmm0
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	paddb	.LC66(%rip), %xmm0
	pinsrw	$0, 64(%rsi), %xmm1
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm2, %xmm1
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movd	%xmm0, %eax
	movw	%ax, 64(%rdi)
	leal	(%rdx,%rdx,2), %eax
	leal	66(%rdx,%rax,4), %eax
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_mulc_loop.isra.0, .-v_u8_mulc_loop.isra.0
	.p2align 4
	.type	v_u8_mean_loop.isra.0, @function
v_u8_mean_loop.isra.0:
	movdqu	(%rdx), %xmm0
	movdqu	(%rsi), %xmm2
	pinsrw	$0, 64(%rsi), %xmm1
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	pavgb	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	pavgb	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pavgb	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pavgb	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rdx), %xmm0
	pavgb	%xmm0, %xmm1
	movzbl	66(%rdx), %edx
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	leal	1(%rdx,%rax), %eax
	shrl	%eax
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_mean_loop.isra.0, .-v_u8_mean_loop.isra.0
	.p2align 4
	.type	v_u8_abs_loop.isra.0, @function
v_u8_abs_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	16(%rsi), %xmm1
	movdqu	32(%rsi), %xmm2
	movdqu	48(%rsi), %xmm3
	movl	63(%rsi), %eax
	movups	%xmm0, (%rdi)
	movups	%xmm3, 48(%rdi)
	movups	%xmm1, 16(%rdi)
	movl	%eax, 63(%rdi)
	movups	%xmm2, 32(%rdi)
	ret
	.size	v_u8_abs_loop.isra.0, .-v_u8_abs_loop.isra.0
	.p2align 4
	.type	v_u8_neg_loop.isra.0, @function
v_u8_neg_loop.isra.0:
	movdqa	.LC68(%rip), %xmm0
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movdqu	32(%rsi), %xmm4
	movdqa	%xmm0, %xmm1
	movdqu	48(%rsi), %xmm5
	psubb	%xmm2, %xmm1
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubb	%xmm3, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubb	%xmm5, %xmm0
	psubb	%xmm4, %xmm1
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rsi), %xmm0
	movups	%xmm1, 32(%rdi)
	pinsrw	$0, .LC69(%rip), %xmm1
	psubb	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movl	$3, %eax
	subb	66(%rsi), %al
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_neg_loop.isra.0, .-v_u8_neg_loop.isra.0
	.p2align 4
	.type	v_u8_eq_loop.isra.0, @function
v_u8_eq_loop.isra.0:
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm0
	movdqa	.LC70(%rip), %xmm1
	movdqu	(%rsi), %xmm4
	pcmpeqb	%xmm3, %xmm0
	movdqu	16(%rdx), %xmm5
	movdqu	16(%rsi), %xmm6
	movdqa	%xmm1, %xmm2
	movdqu	32(%rdx), %xmm7
	movdqu	32(%rsi), %xmm3
	movzbl	64(%rsi), %eax
	pand	%xmm0, %xmm2
	pandn	%xmm4, %xmm0
	movdqu	48(%rdx), %xmm4
	por	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	pcmpeqb	%xmm5, %xmm0
	movdqu	48(%rsi), %xmm5
	pand	%xmm0, %xmm2
	pandn	%xmm6, %xmm0
	por	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pcmpeqb	%xmm7, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm3, %xmm0
	por	%xmm2, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pcmpeqb	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	cmpb	64(%rdx), %al
	jne	.L288
	movl	$7, %eax
.L288:
	movb	%al, 64(%rdi)
	movzbl	65(%rsi), %eax
	cmpb	%al, 65(%rdx)
	jne	.L289
	movl	$7, %eax
.L289:
	movb	%al, 65(%rdi)
	movzbl	66(%rsi), %eax
	cmpb	66(%rdx), %al
	jne	.L290
	movl	$7, %eax
.L290:
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_eq_loop.isra.0, .-v_u8_eq_loop.isra.0
	.p2align 4
	.type	v_u8_max_loop.isra.0, @function
v_u8_max_loop.isra.0:
	movdqu	(%rdx), %xmm0
	movdqu	(%rsi), %xmm2
	pinsrw	$0, 64(%rdx), %xmm1
	movdqu	16(%rsi), %xmm3
	movdqu	32(%rsi), %xmm4
	pmaxub	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	pmaxub	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	pmaxub	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	pmaxub	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rsi), %xmm0
	pmaxub	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movzbl	66(%rdx), %eax
	movzbl	66(%rsi), %edx
	cmpb	%dl, %al
	cmovb	%edx, %eax
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_max_loop.isra.0, .-v_u8_max_loop.isra.0
	.p2align 4
	.type	v_u8_min_loop.isra.0, @function
v_u8_min_loop.isra.0:
	movdqu	(%rdx), %xmm0
	movdqu	(%rsi), %xmm2
	pinsrw	$0, 64(%rdx), %xmm1
	movdqu	16(%rsi), %xmm3
	movdqu	32(%rsi), %xmm4
	pminub	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	pminub	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	pminub	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	pminub	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rsi), %xmm0
	pminub	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movzbl	66(%rdx), %eax
	movzbl	66(%rsi), %edx
	cmpb	%dl, %al
	cmova	%edx, %eax
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_min_loop.isra.0, .-v_u8_min_loop.isra.0
	.p2align 4
	.type	v_u8_shrs_loop.isra.0, @function
v_u8_shrs_loop.isra.0:
	movdqu	(%rsi), %xmm0
	pxor	%xmm2, %xmm2
	movzbl	%dl, %eax
	movl	%edx, %ecx
	movq	%rax, %xmm1
	movzbl	64(%rsi), %eax
	movdqa	%xmm0, %xmm4
	punpckhbw	%xmm2, %xmm0
	punpcklbw	%xmm2, %xmm4
	movdqa	%xmm0, %xmm3
	movdqa	.LC0(%rip), %xmm0
	sarl	%cl, %eax
	psrlw	%xmm1, %xmm4
	psrlw	%xmm1, %xmm3
	movb	%al, 64(%rdi)
	movzbl	65(%rsi), %eax
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm4
	sarl	%cl, %eax
	packuswb	%xmm3, %xmm4
	movdqu	16(%rsi), %xmm3
	movb	%al, 65(%rdi)
	movups	%xmm4, (%rdi)
	movzbl	66(%rsi), %eax
	movdqa	%xmm3, %xmm4
	punpckhbw	%xmm2, %xmm3
	punpcklbw	%xmm2, %xmm4
	psrlw	%xmm1, %xmm3
	sarl	%cl, %eax
	psrlw	%xmm1, %xmm4
	movb	%al, 66(%rdi)
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm4
	packuswb	%xmm3, %xmm4
	movdqu	32(%rsi), %xmm3
	movups	%xmm4, 16(%rdi)
	movdqa	%xmm3, %xmm4
	punpckhbw	%xmm2, %xmm3
	punpcklbw	%xmm2, %xmm4
	psrlw	%xmm1, %xmm3
	psrlw	%xmm1, %xmm4
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm4
	packuswb	%xmm3, %xmm4
	movups	%xmm4, 32(%rdi)
	movdqu	48(%rsi), %xmm4
	movdqa	%xmm4, %xmm3
	punpckhbw	%xmm2, %xmm4
	punpcklbw	%xmm2, %xmm3
	psrlw	%xmm1, %xmm4
	movdqa	%xmm3, %xmm2
	psrlw	%xmm1, %xmm2
	movdqa	%xmm2, %xmm1
	pand	%xmm0, %xmm1
	pand	%xmm4, %xmm0
	packuswb	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	ret
	.size	v_u8_shrs_loop.isra.0, .-v_u8_shrs_loop.isra.0
	.p2align 4
	.type	v_u8_shls_loop.isra.0, @function
v_u8_shls_loop.isra.0:
	movdqu	(%rsi), %xmm0
	pxor	%xmm2, %xmm2
	movzwl	%dx, %eax
	movl	%edx, %ecx
	movq	%rax, %xmm1
	movzbl	64(%rsi), %eax
	movdqa	%xmm0, %xmm4
	punpckhbw	%xmm2, %xmm0
	movdqa	%xmm0, %xmm3
	punpcklbw	%xmm2, %xmm4
	movdqa	.LC0(%rip), %xmm0
	sall	%cl, %eax
	psllw	%xmm1, %xmm4
	psllw	%xmm1, %xmm3
	movb	%al, 64(%rdi)
	movzbl	65(%rsi), %eax
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm4
	sall	%cl, %eax
	packuswb	%xmm3, %xmm4
	movdqu	16(%rsi), %xmm3
	movb	%al, 65(%rdi)
	movups	%xmm4, (%rdi)
	movzbl	66(%rsi), %eax
	movdqa	%xmm3, %xmm4
	punpckhbw	%xmm2, %xmm3
	punpcklbw	%xmm2, %xmm4
	psllw	%xmm1, %xmm3
	sall	%cl, %eax
	psllw	%xmm1, %xmm4
	movb	%al, 66(%rdi)
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm4
	packuswb	%xmm3, %xmm4
	movdqu	32(%rsi), %xmm3
	movups	%xmm4, 16(%rdi)
	movdqa	%xmm3, %xmm4
	punpckhbw	%xmm2, %xmm3
	punpcklbw	%xmm2, %xmm4
	psllw	%xmm1, %xmm3
	psllw	%xmm1, %xmm4
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm4
	packuswb	%xmm3, %xmm4
	movups	%xmm4, 32(%rdi)
	movdqu	48(%rsi), %xmm4
	movdqa	%xmm4, %xmm3
	punpckhbw	%xmm2, %xmm4
	punpcklbw	%xmm2, %xmm3
	psllw	%xmm1, %xmm4
	psllw	%xmm1, %xmm3
	movdqa	%xmm3, %xmm1
	pand	%xmm0, %xmm1
	pand	%xmm4, %xmm0
	packuswb	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	ret
	.size	v_u8_shls_loop.isra.0, .-v_u8_shls_loop.isra.0
	.p2align 4
	.type	v_u8_shr_loop.isra.0, @function
v_u8_shr_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movdqa	.LC70(%rip), %xmm0
	movzwl	64(%rsi), %eax
	psrlw	$5, %xmm1
	pand	%xmm0, %xmm1
	shrb	$5, %ah
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	shrb	$5, %al
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	psrlw	$5, %xmm1
	pand	%xmm0, %xmm1
	shrb	$5, %al
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	movb	%al, 66(%rdi)
	psrlw	$5, %xmm1
	pand	%xmm0, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psrlw	$5, %xmm1
	pand	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	ret
	.size	v_u8_shr_loop.isra.0, .-v_u8_shr_loop.isra.0
	.p2align 4
	.type	v_u8_shl_loop.isra.0, @function
v_u8_shl_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movzwl	64(%rsi), %eax
	paddb	%xmm0, %xmm0
	salb	$3, %ah
	paddb	%xmm0, %xmm0
	salb	$3, %al
	paddb	%xmm0, %xmm0
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	sall	$3, %eax
	paddb	%xmm0, %xmm0
	movb	%al, 66(%rdi)
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	movups	%xmm0, 48(%rdi)
	ret
	.size	v_u8_shl_loop.isra.0, .-v_u8_shl_loop.isra.0
	.p2align 4
	.type	v_u8_and_loop.isra.0, @function
v_u8_and_loop.isra.0:
	movdqu	(%rsi), %xmm3
	movdqa	.LC71(%rip), %xmm1
	movq	%rdi, %rax
	movdqu	(%rdx), %xmm0
	movdqu	16(%rsi), %xmm4
	movdqa	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm5
	movzwl	64(%rdx), %ecx
	por	%xmm1, %xmm2
	pandn	%xmm3, %xmm0
	movdqu	48(%rsi), %xmm6
	movzwl	.LC72(%rip), %r8d
	pxor	%xmm2, %xmm0
	movdqa	%xmm4, %xmm2
	notl	%ecx
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	por	%xmm1, %xmm2
	pandn	%xmm4, %xmm0
	pxor	%xmm2, %xmm0
	movdqa	%xmm5, %xmm2
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	por	%xmm1, %xmm2
	por	%xmm6, %xmm1
	pandn	%xmm5, %xmm0
	pxor	%xmm2, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	movzbl	66(%rdx), %edx
	pandn	%xmm6, %xmm0
	notl	%edx
	pxor	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	movzwl	64(%rsi), %edi
	andl	%edi, %ecx
	orl	%r8d, %edi
	xorl	%edi, %ecx
	movw	%cx, 64(%rax)
	movzbl	66(%rsi), %ecx
	andl	%ecx, %edx
	orl	$5, %ecx
	xorl	%ecx, %edx
	movb	%dl, 66(%rax)
	ret
	.size	v_u8_and_loop.isra.0, .-v_u8_and_loop.isra.0
	.p2align 4
	.type	v_u8_mul_loop.isra.0, @function
v_u8_mul_loop.isra.0:
	movdqu	(%rdx), %xmm0
	movdqu	(%rsi), %xmm3
	movzbl	64(%rsi), %eax
	mulb	64(%rdx)
	movdqa	%xmm0, %xmm2
	punpcklbw	%xmm0, %xmm2
	punpckhbw	%xmm0, %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	%xmm3, %xmm0
	movb	%al, 64(%rdi)
	movzbl	65(%rsi), %eax
	punpcklbw	%xmm3, %xmm0
	mulb	65(%rdx)
	punpckhbw	%xmm3, %xmm3
	pmullw	%xmm0, %xmm2
	pmullw	%xmm3, %xmm1
	movdqa	.LC0(%rip), %xmm0
	movdqu	16(%rsi), %xmm3
	movdqa	%xmm3, %xmm4
	movb	%al, 65(%rdi)
	movzbl	66(%rsi), %eax
	punpcklbw	%xmm3, %xmm4
	mulb	66(%rdx)
	punpckhbw	%xmm3, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm0, %xmm2
	packuswb	%xmm1, %xmm2
	movdqu	16(%rdx), %xmm1
	movb	%al, 66(%rdi)
	movups	%xmm2, (%rdi)
	movdqa	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm2
	punpckhbw	%xmm1, %xmm1
	pmullw	%xmm4, %xmm2
	pmullw	%xmm3, %xmm1
	movdqu	32(%rsi), %xmm3
	movdqa	%xmm3, %xmm4
	punpcklbw	%xmm3, %xmm4
	punpckhbw	%xmm3, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm0, %xmm2
	packuswb	%xmm1, %xmm2
	movdqu	32(%rdx), %xmm1
	movups	%xmm2, 16(%rdi)
	movdqa	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm2
	punpckhbw	%xmm1, %xmm1
	pmullw	%xmm4, %xmm2
	pmullw	%xmm3, %xmm1
	movdqu	48(%rsi), %xmm3
	movdqa	%xmm3, %xmm4
	punpcklbw	%xmm3, %xmm4
	punpckhbw	%xmm3, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm0, %xmm2
	packuswb	%xmm1, %xmm2
	movdqu	48(%rdx), %xmm1
	movups	%xmm2, 32(%rdi)
	movdqa	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm2
	punpckhbw	%xmm1, %xmm1
	pmullw	%xmm4, %xmm2
	pmullw	%xmm3, %xmm1
	pand	%xmm0, %xmm2
	pand	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	packuswb	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	ret
	.size	v_u8_mul_loop.isra.0, .-v_u8_mul_loop.isra.0
	.p2align 4
	.type	v_u8_sub_loop.isra.0, @function
v_u8_sub_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	(%rdx), %xmm2
	pinsrw	$0, 64(%rsi), %xmm1
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	psubb	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	psubb	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psubb	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psubb	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rdx), %xmm0
	psubb	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	subb	66(%rdx), %al
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_sub_loop.isra.0, .-v_u8_sub_loop.isra.0
	.p2align 4
	.type	v_u8_add_loop.isra.0, @function
v_u8_add_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	(%rdx), %xmm2
	pinsrw	$0, 64(%rsi), %xmm1
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	paddb	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	paddb	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddb	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rdx), %xmm0
	paddb	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movzbl	66(%rdx), %eax
	addb	66(%rsi), %al
	movb	%al, 66(%rdi)
	ret
	.size	v_u8_add_loop.isra.0, .-v_u8_add_loop.isra.0
	.p2align 4
	.type	v_i8_div_loop.isra.0, @function
v_i8_div_loop.isra.0:
	movdqu	(%rsi), %xmm2
	pxor	%xmm5, %xmm5
	movzbl	64(%rsi), %r8d
	movq	%rdi, %rdx
	movdqa	.LC73(%rip), %xmm4
	movdqa	%xmm5, %xmm7
	movdqa	%xmm5, %xmm3
	movdqa	%xmm5, %xmm9
	pcmpgtb	%xmm2, %xmm7
	movdqa	%xmm2, %xmm0
	movdqa	%xmm2, %xmm1
	movl	%r8d, %eax
	pcmpgtb	%xmm4, %xmm3
	movdqa	%xmm4, %xmm6
	movl	$103, %ecx
	sarb	$7, %r8b
	imulb	%cl
	punpcklbw	%xmm7, %xmm0
	punpckhbw	%xmm7, %xmm1
	movdqa	%xmm2, %xmm7
	movdqa	.LC76(%rip), %xmm2
	punpcklbw	%xmm3, %xmm6
	psraw	$7, %xmm7
	punpckhbw	%xmm3, %xmm4
	movdqa	.LC75(%rip), %xmm3
	pmullw	%xmm6, %xmm0
	pmullw	%xmm4, %xmm1
	pand	%xmm2, %xmm7
	psrlw	$8, %xmm1
	psrlw	$8, %xmm0
	packuswb	%xmm1, %xmm0
	movdqa	.LC74(%rip), %xmm1
	psraw	$2, %xmm0
	pand	%xmm1, %xmm0
	pxor	%xmm3, %xmm0
	psubb	%xmm3, %xmm0
	paddb	%xmm7, %xmm0
	movdqu	16(%rsi), %xmm7
	movups	%xmm0, (%rdi)
	pcmpgtb	%xmm7, %xmm9
	movdqa	%xmm7, %xmm0
	movdqa	%xmm7, %xmm8
	psraw	$7, %xmm7
	pand	%xmm2, %xmm7
	punpcklbw	%xmm9, %xmm0
	punpckhbw	%xmm9, %xmm8
	movdqa	%xmm5, %xmm9
	pmullw	%xmm6, %xmm0
	pmullw	%xmm4, %xmm8
	psrlw	$8, %xmm0
	psrlw	$8, %xmm8
	packuswb	%xmm8, %xmm0
	psraw	$2, %xmm0
	pand	%xmm1, %xmm0
	pxor	%xmm3, %xmm0
	psubb	%xmm3, %xmm0
	paddb	%xmm0, %xmm7
	movups	%xmm7, 16(%rdi)
	movdqu	32(%rsi), %xmm7
	pcmpgtb	%xmm7, %xmm9
	movdqa	%xmm7, %xmm0
	movdqa	%xmm7, %xmm8
	psraw	$7, %xmm7
	pand	%xmm2, %xmm7
	punpcklbw	%xmm9, %xmm0
	punpckhbw	%xmm9, %xmm8
	pmullw	%xmm6, %xmm0
	pmullw	%xmm4, %xmm8
	psrlw	$8, %xmm0
	psrlw	$8, %xmm8
	packuswb	%xmm8, %xmm0
	psraw	$2, %xmm0
	pand	%xmm1, %xmm0
	pxor	%xmm3, %xmm0
	psubb	%xmm3, %xmm0
	paddb	%xmm0, %xmm7
	movups	%xmm7, 32(%rdi)
	movdqu	48(%rsi), %xmm7
	pcmpgtb	%xmm7, %xmm5
	movdqa	%xmm7, %xmm0
	punpcklbw	%xmm5, %xmm0
	pmullw	%xmm6, %xmm0
	movdqa	%xmm7, %xmm6
	punpckhbw	%xmm5, %xmm6
	psraw	$7, %xmm7
	pmullw	%xmm6, %xmm4
	pand	%xmm7, %xmm2
	psrlw	$8, %xmm0
	psrlw	$8, %xmm4
	packuswb	%xmm4, %xmm0
	psraw	$2, %xmm0
	pand	%xmm0, %xmm1
	pxor	%xmm3, %xmm1
	psubb	%xmm3, %xmm1
	paddb	%xmm1, %xmm2
	movups	%xmm2, 48(%rdi)
	movl	%eax, %edi
	sarw	$10, %di
	subl	%r8d, %edi
	movzbl	65(%rsi), %r8d
	movzbl	66(%rsi), %esi
	movb	%dil, 64(%rdx)
	movl	%r8d, %eax
	sarb	$7, %r8b
	imulb	%cl
	movl	%eax, %edi
	movl	%ecx, %eax
	imulb	%sil
	sarw	$10, %di
	sarb	$7, %sil
	subl	%r8d, %edi
	movb	%dil, 65(%rdx)
	sarw	$10, %ax
	subl	%esi, %eax
	movb	%al, 66(%rdx)
	ret
	.size	v_i8_div_loop.isra.0, .-v_i8_div_loop.isra.0
	.p2align 4
	.type	v_i8_mulc_loop.isra.0, @function
v_i8_mulc_loop.isra.0:
	movdqu	(%rsi), %xmm1
	pinsrw	$0, .LC67(%rip), %xmm2
	movzbl	66(%rsi), %edx
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movdqu	16(%rsi), %xmm1
	paddb	.LC63(%rip), %xmm0
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movdqu	32(%rsi), %xmm1
	paddb	.LC64(%rip), %xmm0
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movdqu	48(%rsi), %xmm1
	paddb	.LC65(%rip), %xmm0
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	paddb	.LC66(%rip), %xmm0
	pinsrw	$0, 64(%rsi), %xmm1
	movups	%xmm0, 48(%rdi)
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm2, %xmm1
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm1, %xmm0
	movd	%xmm0, %eax
	movw	%ax, 64(%rdi)
	leal	(%rdx,%rdx,2), %eax
	leal	66(%rdx,%rax,4), %eax
	movb	%al, 66(%rdi)
	ret
	.size	v_i8_mulc_loop.isra.0, .-v_i8_mulc_loop.isra.0
	.p2align 4
	.type	v_i8_mean_loop.isra.0, @function
v_i8_mean_loop.isra.0:
	pxor	%xmm3, %xmm3
	movdqu	(%rdx), %xmm1
	movdqu	(%rsi), %xmm2
	movq	%rdi, %rax
	movdqa	%xmm3, %xmm6
	movdqa	%xmm3, %xmm5
	movdqa	.LC8(%rip), %xmm0
	movsbl	64(%rdx), %ecx
	pcmpgtb	%xmm1, %xmm6
	pcmpgtb	%xmm2, %xmm5
	movdqa	%xmm1, %xmm4
	movdqa	%xmm2, %xmm7
	punpcklbw	%xmm6, %xmm4
	punpckhbw	%xmm6, %xmm1
	punpcklbw	%xmm5, %xmm7
	punpckhbw	%xmm5, %xmm2
	paddw	%xmm0, %xmm4
	paddw	%xmm0, %xmm1
	movdqu	16(%rsi), %xmm5
	paddw	%xmm7, %xmm4
	paddw	%xmm2, %xmm1
	movdqa	.LC0(%rip), %xmm2
	movdqa	%xmm3, %xmm7
	psraw	$1, %xmm4
	psraw	$1, %xmm1
	movdqa	%xmm3, %xmm6
	pand	%xmm2, %xmm1
	pand	%xmm2, %xmm4
	movdqa	%xmm5, %xmm8
	packuswb	%xmm1, %xmm4
	movdqu	16(%rdx), %xmm1
	pcmpgtb	%xmm5, %xmm6
	movups	%xmm4, (%rdi)
	pcmpgtb	%xmm1, %xmm7
	movdqa	%xmm1, %xmm4
	punpcklbw	%xmm6, %xmm8
	punpckhbw	%xmm6, %xmm5
	movdqa	%xmm3, %xmm6
	punpcklbw	%xmm7, %xmm4
	punpckhbw	%xmm7, %xmm1
	movdqa	%xmm3, %xmm7
	paddw	%xmm0, %xmm4
	paddw	%xmm0, %xmm1
	paddw	%xmm8, %xmm4
	paddw	%xmm5, %xmm1
	movdqu	32(%rsi), %xmm5
	psraw	$1, %xmm4
	psraw	$1, %xmm1
	pand	%xmm2, %xmm1
	pand	%xmm2, %xmm4
	movdqa	%xmm5, %xmm8
	packuswb	%xmm1, %xmm4
	movdqu	32(%rdx), %xmm1
	pcmpgtb	%xmm5, %xmm6
	movups	%xmm4, 16(%rdi)
	pcmpgtb	%xmm1, %xmm7
	movdqa	%xmm1, %xmm4
	punpckhbw	%xmm6, %xmm5
	punpcklbw	%xmm6, %xmm8
	movdqa	%xmm3, %xmm6
	punpcklbw	%xmm7, %xmm4
	punpckhbw	%xmm7, %xmm1
	paddw	%xmm0, %xmm4
	paddw	%xmm0, %xmm1
	paddw	%xmm5, %xmm1
	paddw	%xmm8, %xmm4
	movdqu	48(%rdx), %xmm5
	psraw	$1, %xmm4
	psraw	$1, %xmm1
	pand	%xmm2, %xmm1
	pcmpgtb	%xmm5, %xmm6
	pand	%xmm2, %xmm4
	packuswb	%xmm1, %xmm4
	movdqa	%xmm5, %xmm1
	movups	%xmm4, 32(%rdi)
	movdqu	48(%rsi), %xmm4
	punpcklbw	%xmm6, %xmm1
	punpckhbw	%xmm6, %xmm5
	pcmpgtb	%xmm4, %xmm3
	movdqa	%xmm4, %xmm7
	paddw	%xmm0, %xmm1
	paddw	%xmm5, %xmm0
	punpcklbw	%xmm3, %xmm7
	punpckhbw	%xmm3, %xmm4
	paddw	%xmm7, %xmm1
	paddw	%xmm4, %xmm0
	psraw	$1, %xmm1
	psraw	$1, %xmm0
	pand	%xmm2, %xmm1
	pand	%xmm0, %xmm2
	movdqa	%xmm1, %xmm0
	packuswb	%xmm2, %xmm0
	movups	%xmm0, 48(%rdi)
	movsbl	64(%rsi), %edi
	leal	1(%rdi,%rcx), %ecx
	movsbl	65(%rsi), %edi
	sarl	%ecx
	movb	%cl, 64(%rax)
	movsbl	65(%rdx), %ecx
	movsbl	66(%rdx), %edx
	leal	1(%rdi,%rcx), %ecx
	sarl	%ecx
	movb	%cl, 65(%rax)
	movsbl	66(%rsi), %ecx
	leal	1(%rcx,%rdx), %edx
	sarl	%edx
	movb	%dl, 66(%rax)
	ret
	.size	v_i8_mean_loop.isra.0, .-v_i8_mean_loop.isra.0
	.p2align 4
	.type	v_i8_abs_loop.isra.0, @function
v_i8_abs_loop.isra.0:
	pxor	%xmm0, %xmm0
	movdqu	(%rsi), %xmm3
	movzbl	64(%rsi), %edx
	movdqa	%xmm0, %xmm1
	movdqa	%xmm0, %xmm2
	pcmpgtb	%xmm3, %xmm1
	psubb	%xmm3, %xmm2
	movl	%edx, %eax
	negb	%al
	cmovs	%edx, %eax
	movzbl	65(%rsi), %edx
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	16(%rsi), %xmm3
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	movb	%al, 64(%rdi)
	movl	%edx, %eax
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubb	%xmm3, %xmm2
	negb	%al
	pcmpgtb	%xmm3, %xmm1
	cmovs	%edx, %eax
	movzbl	66(%rsi), %edx
	movb	%al, 65(%rdi)
	movl	%edx, %eax
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	movdqu	32(%rsi), %xmm3
	negb	%al
	por	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	cmovs	%edx, %eax
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubb	%xmm3, %xmm2
	pcmpgtb	%xmm3, %xmm1
	movb	%al, 66(%rdi)
	pand	%xmm1, %xmm2
	pandn	%xmm3, %xmm1
	por	%xmm2, %xmm1
	movdqu	48(%rsi), %xmm2
	movups	%xmm1, 32(%rdi)
	movdqa	%xmm0, %xmm1
	pcmpgtb	%xmm2, %xmm0
	psubb	%xmm2, %xmm1
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	ret
	.size	v_i8_abs_loop.isra.0, .-v_i8_abs_loop.isra.0
	.p2align 4
	.type	v_i8_neg_loop.isra.0, @function
v_i8_neg_loop.isra.0:
	movdqa	.LC68(%rip), %xmm0
	movdqu	(%rsi), %xmm2
	movdqu	16(%rsi), %xmm3
	movdqu	32(%rsi), %xmm4
	movdqa	%xmm0, %xmm1
	movdqu	48(%rsi), %xmm5
	psubb	%xmm2, %xmm1
	movups	%xmm1, (%rdi)
	movdqa	%xmm0, %xmm1
	psubb	%xmm3, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqa	%xmm0, %xmm1
	psubb	%xmm5, %xmm0
	psubb	%xmm4, %xmm1
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rsi), %xmm0
	movups	%xmm1, 32(%rdi)
	pinsrw	$0, .LC69(%rip), %xmm1
	psubb	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movl	$3, %eax
	subb	66(%rsi), %al
	movb	%al, 66(%rdi)
	ret
	.size	v_i8_neg_loop.isra.0, .-v_i8_neg_loop.isra.0
	.p2align 4
	.type	v_i8_eq_loop.isra.0, @function
v_i8_eq_loop.isra.0:
	movdqu	(%rdx), %xmm3
	movdqu	(%rsi), %xmm0
	movdqa	.LC70(%rip), %xmm1
	movdqu	(%rsi), %xmm4
	pcmpeqb	%xmm3, %xmm0
	movdqu	16(%rdx), %xmm5
	movdqu	16(%rsi), %xmm6
	movdqa	%xmm1, %xmm2
	movdqu	32(%rdx), %xmm7
	movdqu	32(%rsi), %xmm3
	movzbl	64(%rsi), %eax
	pand	%xmm0, %xmm2
	pandn	%xmm4, %xmm0
	movdqu	48(%rdx), %xmm4
	por	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	pcmpeqb	%xmm5, %xmm0
	movdqu	48(%rsi), %xmm5
	pand	%xmm0, %xmm2
	pandn	%xmm6, %xmm0
	por	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	pcmpeqb	%xmm7, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm3, %xmm0
	por	%xmm2, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	pcmpeqb	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	cmpb	64(%rdx), %al
	jne	.L314
	movl	$7, %eax
.L314:
	movb	%al, 64(%rdi)
	movzbl	65(%rsi), %eax
	cmpb	%al, 65(%rdx)
	jne	.L315
	movl	$7, %eax
.L315:
	movb	%al, 65(%rdi)
	movzbl	66(%rsi), %eax
	cmpb	66(%rdx), %al
	jne	.L316
	movl	$7, %eax
.L316:
	movb	%al, 66(%rdi)
	ret
	.size	v_i8_eq_loop.isra.0, .-v_i8_eq_loop.isra.0
	.p2align 4
	.type	v_i8_max_loop.isra.0, @function
v_i8_max_loop.isra.0:
	movdqu	(%rdx), %xmm1
	movdqu	(%rsi), %xmm2
	movq	%rdi, %rax
	movdqu	16(%rsi), %xmm4
	movdqu	32(%rsi), %xmm6
	movdqa	%xmm1, %xmm0
	movzbl	64(%rdx), %ecx
	pcmpgtb	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	movdqu	48(%rsi), %xmm2
	por	%xmm1, %xmm0
	movdqu	16(%rdx), %xmm1
	movups	%xmm0, (%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtb	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm4, %xmm0
	por	%xmm1, %xmm0
	movdqu	32(%rdx), %xmm1
	movups	%xmm0, 16(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtb	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm6, %xmm0
	por	%xmm1, %xmm0
	movdqu	48(%rdx), %xmm1
	movups	%xmm0, 32(%rdi)
	movdqa	%xmm1, %xmm0
	pcmpgtb	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm2, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	movzbl	64(%rsi), %edi
	cmpb	%dil, %cl
	cmovl	%edi, %ecx
	movzbl	65(%rsi), %edi
	movb	%cl, 64(%rax)
	movzbl	65(%rdx), %ecx
	movzbl	66(%rdx), %edx
	cmpb	%dil, %cl
	cmovl	%edi, %ecx
	movb	%cl, 65(%rax)
	movzbl	66(%rsi), %ecx
	cmpb	%cl, %dl
	cmovl	%ecx, %edx
	movb	%dl, 66(%rax)
	ret
	.size	v_i8_max_loop.isra.0, .-v_i8_max_loop.isra.0
	.p2align 4
	.type	v_i8_min_loop.isra.0, @function
v_i8_min_loop.isra.0:
	movdqu	(%rsi), %xmm2
	movdqu	(%rdx), %xmm0
	movq	%rdi, %rax
	movdqu	(%rdx), %xmm3
	movdqu	16(%rsi), %xmm4
	pcmpgtb	%xmm2, %xmm0
	movdqa	%xmm2, %xmm1
	movdqu	16(%rdx), %xmm5
	movdqu	32(%rsi), %xmm6
	movdqu	32(%rdx), %xmm7
	movdqu	48(%rsi), %xmm2
	movzbl	64(%rdx), %ecx
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	movdqu	48(%rdx), %xmm3
	por	%xmm1, %xmm0
	movdqa	%xmm4, %xmm1
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	pcmpgtb	%xmm4, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm5, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm6, %xmm1
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	pcmpgtb	%xmm6, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm7, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	pcmpgtb	%xmm2, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	movzbl	64(%rsi), %edi
	cmpb	%dil, %cl
	cmovg	%edi, %ecx
	movzbl	65(%rsi), %edi
	movb	%cl, 64(%rax)
	movzbl	65(%rdx), %ecx
	movzbl	66(%rdx), %edx
	cmpb	%dil, %cl
	cmovg	%edi, %ecx
	movb	%cl, 65(%rax)
	movzbl	66(%rsi), %ecx
	cmpb	%cl, %dl
	cmovg	%ecx, %edx
	movb	%dl, 66(%rax)
	ret
	.size	v_i8_min_loop.isra.0, .-v_i8_min_loop.isra.0
	.p2align 4
	.type	v_i8_shrs_loop.isra.0, @function
v_i8_shrs_loop.isra.0:
	pxor	%xmm4, %xmm4
	movdqu	(%rsi), %xmm0
	movsbl	%dl, %eax
	movl	%edx, %ecx
	movdqa	%xmm4, %xmm2
	movdqa	%xmm4, %xmm5
	pcmpgtb	%xmm0, %xmm2
	movdqa	%xmm0, %xmm3
	punpckhbw	%xmm2, %xmm0
	punpcklbw	%xmm2, %xmm3
	movq	%rax, %xmm2
	movsbl	64(%rsi), %eax
	movdqa	%xmm0, %xmm1
	psraw	%xmm2, %xmm3
	movdqa	.LC0(%rip), %xmm0
	psraw	%xmm2, %xmm1
	sarl	%cl, %eax
	pand	%xmm0, %xmm3
	movb	%al, 64(%rdi)
	movsbl	65(%rsi), %eax
	pand	%xmm0, %xmm1
	packuswb	%xmm1, %xmm3
	movdqu	16(%rsi), %xmm1
	sarl	%cl, %eax
	movups	%xmm3, (%rdi)
	pcmpgtb	%xmm1, %xmm5
	movdqa	%xmm1, %xmm3
	movb	%al, 65(%rdi)
	movsbl	66(%rsi), %eax
	sarl	%cl, %eax
	punpcklbw	%xmm5, %xmm3
	punpckhbw	%xmm5, %xmm1
	movdqa	%xmm4, %xmm5
	movb	%al, 66(%rdi)
	psraw	%xmm2, %xmm3
	psraw	%xmm2, %xmm1
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm1, %xmm3
	movdqu	32(%rsi), %xmm1
	movups	%xmm3, 16(%rdi)
	pcmpgtb	%xmm1, %xmm5
	movdqa	%xmm1, %xmm3
	punpcklbw	%xmm5, %xmm3
	punpckhbw	%xmm5, %xmm1
	psraw	%xmm2, %xmm3
	psraw	%xmm2, %xmm1
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm1, %xmm3
	movups	%xmm3, 32(%rdi)
	movdqu	48(%rsi), %xmm3
	pcmpgtb	%xmm3, %xmm4
	movdqa	%xmm3, %xmm1
	punpcklbw	%xmm4, %xmm1
	punpckhbw	%xmm4, %xmm3
	psraw	%xmm2, %xmm1
	psraw	%xmm2, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm3, %xmm0
	packuswb	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	ret
	.size	v_i8_shrs_loop.isra.0, .-v_i8_shrs_loop.isra.0
	.p2align 4
	.type	v_i8_shls_loop.isra.0, @function
v_i8_shls_loop.isra.0:
	pxor	%xmm4, %xmm4
	movdqu	(%rsi), %xmm0
	movswq	%dx, %rax
	movl	%edx, %ecx
	movdqa	%xmm4, %xmm5
	movq	%rax, %xmm2
	movsbl	64(%rsi), %eax
	pcmpgtb	%xmm0, %xmm5
	movdqa	%xmm0, %xmm3
	sall	%cl, %eax
	movb	%al, 64(%rdi)
	movsbl	65(%rsi), %eax
	punpckhbw	%xmm5, %xmm0
	punpcklbw	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	movdqa	%xmm0, %xmm1
	psllw	%xmm2, %xmm3
	movdqa	.LC0(%rip), %xmm0
	sall	%cl, %eax
	psllw	%xmm2, %xmm1
	movb	%al, 65(%rdi)
	movsbl	66(%rsi), %eax
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm1
	sall	%cl, %eax
	packuswb	%xmm1, %xmm3
	movdqu	16(%rsi), %xmm1
	movb	%al, 66(%rdi)
	movups	%xmm3, (%rdi)
	pcmpgtb	%xmm1, %xmm5
	movdqa	%xmm1, %xmm3
	punpcklbw	%xmm5, %xmm3
	punpckhbw	%xmm5, %xmm1
	movdqa	%xmm4, %xmm5
	psllw	%xmm2, %xmm3
	psllw	%xmm2, %xmm1
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm1, %xmm3
	movdqu	32(%rsi), %xmm1
	movups	%xmm3, 16(%rdi)
	pcmpgtb	%xmm1, %xmm5
	movdqa	%xmm1, %xmm3
	punpcklbw	%xmm5, %xmm3
	punpckhbw	%xmm5, %xmm1
	psllw	%xmm2, %xmm3
	psllw	%xmm2, %xmm1
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm1, %xmm3
	movups	%xmm3, 32(%rdi)
	movdqu	48(%rsi), %xmm3
	pcmpgtb	%xmm3, %xmm4
	movdqa	%xmm3, %xmm1
	punpcklbw	%xmm4, %xmm1
	punpckhbw	%xmm4, %xmm3
	psllw	%xmm2, %xmm1
	psllw	%xmm2, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm3, %xmm0
	packuswb	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	ret
	.size	v_i8_shls_loop.isra.0, .-v_i8_shls_loop.isra.0
	.p2align 4
	.type	v_i8_shr_loop.isra.0, @function
v_i8_shr_loop.isra.0:
	movdqu	(%rsi), %xmm1
	movdqa	.LC70(%rip), %xmm0
	movdqa	.LC77(%rip), %xmm2
	movzwl	64(%rsi), %eax
	psraw	$5, %xmm1
	pand	%xmm0, %xmm1
	sarb	$5, %ah
	pxor	%xmm2, %xmm1
	sarb	$5, %al
	psubb	%xmm2, %xmm1
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	movups	%xmm1, (%rdi)
	movdqu	16(%rsi), %xmm1
	sarb	$5, %al
	psraw	$5, %xmm1
	movb	%al, 66(%rdi)
	pand	%xmm0, %xmm1
	pxor	%xmm2, %xmm1
	psubb	%xmm2, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqu	32(%rsi), %xmm1
	psraw	$5, %xmm1
	pand	%xmm0, %xmm1
	pxor	%xmm2, %xmm1
	psubb	%xmm2, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqu	48(%rsi), %xmm1
	psraw	$5, %xmm1
	pand	%xmm1, %xmm0
	pxor	%xmm2, %xmm0
	psubb	%xmm2, %xmm0
	movups	%xmm0, 48(%rdi)
	ret
	.size	v_i8_shr_loop.isra.0, .-v_i8_shr_loop.isra.0
	.p2align 4
	.type	v_i8_shl_loop.isra.0, @function
v_i8_shl_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movzwl	64(%rsi), %eax
	paddb	%xmm0, %xmm0
	salb	$3, %ah
	paddb	%xmm0, %xmm0
	salb	$3, %al
	paddb	%xmm0, %xmm0
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	sall	$3, %eax
	paddb	%xmm0, %xmm0
	movb	%al, 66(%rdi)
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	movups	%xmm0, 48(%rdi)
	ret
	.size	v_i8_shl_loop.isra.0, .-v_i8_shl_loop.isra.0
	.p2align 4
	.type	v_i8_and_loop.isra.0, @function
v_i8_and_loop.isra.0:
	movdqu	(%rsi), %xmm3
	movdqa	.LC71(%rip), %xmm1
	movq	%rdi, %rax
	movdqu	(%rdx), %xmm0
	movdqu	16(%rsi), %xmm4
	movdqa	%xmm3, %xmm2
	movdqu	32(%rsi), %xmm5
	movzwl	64(%rdx), %ecx
	por	%xmm1, %xmm2
	pandn	%xmm3, %xmm0
	movdqu	48(%rsi), %xmm6
	movzwl	.LC72(%rip), %r8d
	pxor	%xmm2, %xmm0
	movdqa	%xmm4, %xmm2
	notl	%ecx
	movups	%xmm0, (%rdi)
	movdqu	16(%rdx), %xmm0
	por	%xmm1, %xmm2
	pandn	%xmm4, %xmm0
	pxor	%xmm2, %xmm0
	movdqa	%xmm5, %xmm2
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rdx), %xmm0
	por	%xmm1, %xmm2
	por	%xmm6, %xmm1
	pandn	%xmm5, %xmm0
	pxor	%xmm2, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rdx), %xmm0
	movzbl	66(%rdx), %edx
	pandn	%xmm6, %xmm0
	notl	%edx
	pxor	%xmm1, %xmm0
	movups	%xmm0, 48(%rdi)
	movzwl	64(%rsi), %edi
	andl	%edi, %ecx
	orl	%r8d, %edi
	xorl	%edi, %ecx
	movw	%cx, 64(%rax)
	movzbl	66(%rsi), %ecx
	andl	%ecx, %edx
	orl	$5, %ecx
	xorl	%ecx, %edx
	movb	%dl, 66(%rax)
	ret
	.size	v_i8_and_loop.isra.0, .-v_i8_and_loop.isra.0
	.p2align 4
	.type	v_i8_mul_loop.isra.0, @function
v_i8_mul_loop.isra.0:
	movdqu	(%rdx), %xmm0
	movdqu	(%rsi), %xmm3
	movzbl	64(%rsi), %eax
	mulb	64(%rdx)
	movdqa	%xmm0, %xmm2
	punpcklbw	%xmm0, %xmm2
	punpckhbw	%xmm0, %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	%xmm3, %xmm0
	movb	%al, 64(%rdi)
	movzbl	65(%rsi), %eax
	punpcklbw	%xmm3, %xmm0
	mulb	65(%rdx)
	punpckhbw	%xmm3, %xmm3
	pmullw	%xmm0, %xmm2
	pmullw	%xmm3, %xmm1
	movdqa	.LC0(%rip), %xmm0
	movdqu	16(%rsi), %xmm3
	movdqa	%xmm3, %xmm4
	movb	%al, 65(%rdi)
	movzbl	66(%rdx), %eax
	punpcklbw	%xmm3, %xmm4
	mulb	66(%rsi)
	punpckhbw	%xmm3, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm0, %xmm2
	packuswb	%xmm1, %xmm2
	movdqu	16(%rdx), %xmm1
	movb	%al, 66(%rdi)
	movups	%xmm2, (%rdi)
	movdqa	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm2
	punpckhbw	%xmm1, %xmm1
	pmullw	%xmm4, %xmm2
	pmullw	%xmm3, %xmm1
	movdqu	32(%rsi), %xmm3
	movdqa	%xmm3, %xmm4
	punpcklbw	%xmm3, %xmm4
	punpckhbw	%xmm3, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm0, %xmm2
	packuswb	%xmm1, %xmm2
	movdqu	32(%rdx), %xmm1
	movups	%xmm2, 16(%rdi)
	movdqa	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm2
	punpckhbw	%xmm1, %xmm1
	pmullw	%xmm4, %xmm2
	pmullw	%xmm3, %xmm1
	movdqu	48(%rsi), %xmm3
	movdqa	%xmm3, %xmm4
	punpcklbw	%xmm3, %xmm4
	punpckhbw	%xmm3, %xmm3
	pand	%xmm0, %xmm1
	pand	%xmm0, %xmm2
	packuswb	%xmm1, %xmm2
	movdqu	48(%rdx), %xmm1
	movups	%xmm2, 32(%rdi)
	movdqa	%xmm1, %xmm2
	punpcklbw	%xmm1, %xmm2
	punpckhbw	%xmm1, %xmm1
	pmullw	%xmm4, %xmm2
	pmullw	%xmm3, %xmm1
	pand	%xmm0, %xmm2
	pand	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	packuswb	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	ret
	.size	v_i8_mul_loop.isra.0, .-v_i8_mul_loop.isra.0
	.p2align 4
	.type	v_i8_sub_loop.isra.0, @function
v_i8_sub_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	(%rdx), %xmm2
	pinsrw	$0, 64(%rsi), %xmm1
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	psubb	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	psubb	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	psubb	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	psubb	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rdx), %xmm0
	psubb	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	subb	66(%rdx), %al
	movb	%al, 66(%rdi)
	ret
	.size	v_i8_sub_loop.isra.0, .-v_i8_sub_loop.isra.0
	.p2align 4
	.type	v_i8_add_loop.isra.0, @function
v_i8_add_loop.isra.0:
	movdqu	(%rsi), %xmm0
	movdqu	(%rdx), %xmm2
	pinsrw	$0, 64(%rdx), %xmm1
	movdqu	16(%rdx), %xmm3
	movdqu	32(%rdx), %xmm4
	paddb	%xmm2, %xmm0
	movdqu	48(%rdx), %xmm5
	movups	%xmm0, (%rdi)
	movdqu	16(%rsi), %xmm0
	paddb	%xmm3, %xmm0
	movups	%xmm0, 16(%rdi)
	movdqu	32(%rsi), %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, 32(%rdi)
	movdqu	48(%rsi), %xmm0
	paddb	%xmm5, %xmm0
	movups	%xmm0, 48(%rdi)
	pinsrw	$0, 64(%rsi), %xmm0
	paddb	%xmm0, %xmm1
	movd	%xmm1, %eax
	movw	%ax, 64(%rdi)
	movzbl	66(%rsi), %eax
	addb	66(%rdx), %al
	movb	%al, 66(%rdi)
	ret
	.size	v_i8_add_loop.isra.0, .-v_i8_add_loop.isra.0
	.p2align 4
	.globl	v_i8_add
	.type	v_i8_add, @function
v_i8_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i8_add_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_add, .-v_i8_add
	.p2align 4
	.globl	v_i8_sub
	.type	v_i8_sub, @function
v_i8_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i8_sub_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_sub, .-v_i8_sub
	.p2align 4
	.globl	v_i8_mul
	.type	v_i8_mul, @function
v_i8_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i8_mul_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_mul, .-v_i8_mul
	.p2align 4
	.globl	v_i8_and
	.type	v_i8_and, @function
v_i8_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %r9
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r9, %rdi
	call	v_i8_and_loop.isra.0
	movq	%r9, %rdi
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_and, .-v_i8_and
	.p2align 4
	.globl	v_i8_shl
	.type	v_i8_shl, @function
v_i8_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i8_shl_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_shl, .-v_i8_shl
	.p2align 4
	.globl	v_i8_shr
	.type	v_i8_shr, @function
v_i8_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i8_shr_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_shr, .-v_i8_shr
	.p2align 4
	.globl	v_i8_shls
	.type	v_i8_shls, @function
v_i8_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$67, %esi
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rdx
	movl	$67, %esi
	call	fill
	movl	%ebx, %edx
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	andl	$7, %edx
	call	v_i8_shls_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_shls, .-v_i8_shls
	.p2align 4
	.globl	v_i8_shrs
	.type	v_i8_shrs, @function
v_i8_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$67, %esi
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rdx
	movl	$67, %esi
	call	fill
	movl	%ebx, %edx
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	andl	$7, %edx
	call	v_i8_shrs_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_shrs, .-v_i8_shrs
	.p2align 4
	.globl	v_i8_min
	.type	v_i8_min, @function
v_i8_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_i8_min_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_min, .-v_i8_min
	.p2align 4
	.globl	v_i8_max
	.type	v_i8_max, @function
v_i8_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_i8_max_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_max, .-v_i8_max
	.p2align 4
	.globl	v_i8_eq
	.type	v_i8_eq, @function
v_i8_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i8_eq_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_eq, .-v_i8_eq
	.p2align 4
	.globl	v_i8_neg
	.type	v_i8_neg, @function
v_i8_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i8_neg_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_neg, .-v_i8_neg
	.p2align 4
	.globl	v_i8_abs
	.type	v_i8_abs, @function
v_i8_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i8_abs_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_abs, .-v_i8_abs
	.p2align 4
	.globl	v_i8_mean
	.type	v_i8_mean, @function
v_i8_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_i8_mean_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i8_mean, .-v_i8_mean
	.p2align 4
	.globl	v_i8_mulc
	.type	v_i8_mulc, @function
v_i8_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i8_mulc_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_mulc, .-v_i8_mulc
	.p2align 4
	.globl	v_i8_div
	.type	v_i8_div, @function
v_i8_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	leaq	80(%rsp), %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %r9
	movq	%r12, %rsi
	movq	%r9, %rdi
	call	v_i8_div_loop.isra.0
	movq	%r9, %rdi
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i8_div, .-v_i8_div
	.p2align 4
	.globl	v_u8_add
	.type	v_u8_add, @function
v_u8_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u8_add_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_add, .-v_u8_add
	.p2align 4
	.globl	v_u8_sub
	.type	v_u8_sub, @function
v_u8_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u8_sub_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_sub, .-v_u8_sub
	.p2align 4
	.globl	v_u8_mul
	.type	v_u8_mul, @function
v_u8_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u8_mul_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_mul, .-v_u8_mul
	.p2align 4
	.globl	v_u8_and
	.type	v_u8_and, @function
v_u8_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %r9
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r9, %rdi
	call	v_u8_and_loop.isra.0
	movq	%r9, %rdi
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_and, .-v_u8_and
	.p2align 4
	.globl	v_u8_shl
	.type	v_u8_shl, @function
v_u8_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u8_shl_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_shl, .-v_u8_shl
	.p2align 4
	.globl	v_u8_shr
	.type	v_u8_shr, @function
v_u8_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u8_shr_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_shr, .-v_u8_shr
	.p2align 4
	.globl	v_u8_shls
	.type	v_u8_shls, @function
v_u8_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$67, %esi
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rdx
	movl	$67, %esi
	call	fill
	movl	%ebx, %edx
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	andl	$7, %edx
	call	v_u8_shls_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_shls, .-v_u8_shls
	.p2align 4
	.globl	v_u8_shrs
	.type	v_u8_shrs, @function
v_u8_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$67, %esi
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rdx
	movl	$67, %esi
	call	fill
	movl	%ebx, %edx
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	andl	$7, %edx
	call	v_u8_shrs_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_shrs, .-v_u8_shrs
	.p2align 4
	.globl	v_u8_min
	.type	v_u8_min, @function
v_u8_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u8_min_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_min, .-v_u8_min
	.p2align 4
	.globl	v_u8_max
	.type	v_u8_max, @function
v_u8_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u8_max_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_max, .-v_u8_max
	.p2align 4
	.globl	v_u8_eq
	.type	v_u8_eq, @function
v_u8_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u8_eq_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_eq, .-v_u8_eq
	.p2align 4
	.globl	v_u8_neg
	.type	v_u8_neg, @function
v_u8_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u8_neg_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_neg, .-v_u8_neg
	.p2align 4
	.globl	v_u8_abs
	.type	v_u8_abs, @function
v_u8_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u8_abs_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_abs, .-v_u8_abs
	.p2align 4
	.globl	v_u8_mean
	.type	v_u8_mean, @function
v_u8_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$248, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u8_mean_loop.isra.0
	call	sum.constprop.2
	addq	$248, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u8_mean, .-v_u8_mean
	.p2align 4
	.globl	v_u8_mulc
	.type	v_u8_mulc, @function
v_u8_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u8_mulc_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_mulc, .-v_u8_mulc
	.p2align 4
	.globl	v_u8_div
	.type	v_u8_div, @function
v_u8_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$240, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	leaq	80(%rsp), %rdi
	movq	%rbp, %rcx
	movl	$67, %esi
	call	fill
	leaq	160(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u8_div_loop.isra.0
	call	sum.constprop.2
	addq	$240, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u8_div, .-v_u8_div
	.p2align 4
	.globl	v_i16_add
	.type	v_i16_add, @function
v_i16_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i16_add_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_add, .-v_i16_add
	.p2align 4
	.globl	v_i16_sub
	.type	v_i16_sub, @function
v_i16_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i16_sub_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_sub, .-v_i16_sub
	.p2align 4
	.globl	v_i16_mul
	.type	v_i16_mul, @function
v_i16_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i16_mul_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_mul, .-v_i16_mul
	.p2align 4
	.globl	v_i16_and
	.type	v_i16_and, @function
v_i16_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i16_and_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_and, .-v_i16_and
	.p2align 4
	.globl	v_i16_shl
	.type	v_i16_shl, @function
v_i16_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i16_shl_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_shl, .-v_i16_shl
	.p2align 4
	.globl	v_i16_shr
	.type	v_i16_shr, @function
v_i16_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i16_shr_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_shr, .-v_i16_shr
	.p2align 4
	.globl	v_i16_shls
	.type	v_i16_shls, @function
v_i16_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$134, %esi
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	andl	$15, %edx
	call	v_i16_shls_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_shls, .-v_i16_shls
	.p2align 4
	.globl	v_i16_shrs
	.type	v_i16_shrs, @function
v_i16_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$134, %esi
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	andl	$15, %edx
	call	v_i16_shrs_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_shrs, .-v_i16_shrs
	.p2align 4
	.globl	v_i16_min
	.type	v_i16_min, @function
v_i16_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i16_min_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_min, .-v_i16_min
	.p2align 4
	.globl	v_i16_max
	.type	v_i16_max, @function
v_i16_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i16_max_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_max, .-v_i16_max
	.p2align 4
	.globl	v_i16_eq
	.type	v_i16_eq, @function
v_i16_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i16_eq_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_eq, .-v_i16_eq
	.p2align 4
	.globl	v_i16_neg
	.type	v_i16_neg, @function
v_i16_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i16_neg_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_neg, .-v_i16_neg
	.p2align 4
	.globl	v_i16_abs
	.type	v_i16_abs, @function
v_i16_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i16_abs_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_abs, .-v_i16_abs
	.p2align 4
	.globl	v_i16_mean
	.type	v_i16_mean, @function
v_i16_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_i16_mean_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i16_mean, .-v_i16_mean
	.p2align 4
	.globl	v_i16_mulc
	.type	v_i16_mulc, @function
v_i16_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i16_mulc_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_mulc, .-v_i16_mulc
	.p2align 4
	.globl	v_i16_div
	.type	v_i16_div, @function
v_i16_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i16_div_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i16_div, .-v_i16_div
	.p2align 4
	.globl	v_u16_add
	.type	v_u16_add, @function
v_u16_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u16_add_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_add, .-v_u16_add
	.p2align 4
	.globl	v_u16_sub
	.type	v_u16_sub, @function
v_u16_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u16_sub_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_sub, .-v_u16_sub
	.p2align 4
	.globl	v_u16_mul
	.type	v_u16_mul, @function
v_u16_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u16_mul_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_mul, .-v_u16_mul
	.p2align 4
	.globl	v_u16_and
	.type	v_u16_and, @function
v_u16_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u16_and_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_and, .-v_u16_and
	.p2align 4
	.globl	v_u16_shl
	.type	v_u16_shl, @function
v_u16_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u16_shl_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_shl, .-v_u16_shl
	.p2align 4
	.globl	v_u16_shr
	.type	v_u16_shr, @function
v_u16_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u16_shr_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_shr, .-v_u16_shr
	.p2align 4
	.globl	v_u16_shls
	.type	v_u16_shls, @function
v_u16_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$134, %esi
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	andl	$15, %edx
	call	v_u16_shls_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_shls, .-v_u16_shls
	.p2align 4
	.globl	v_u16_shrs
	.type	v_u16_shrs, @function
v_u16_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$134, %esi
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	andl	$15, %edx
	call	v_u16_shrs_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_shrs, .-v_u16_shrs
	.p2align 4
	.globl	v_u16_min
	.type	v_u16_min, @function
v_u16_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_u16_min_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_min, .-v_u16_min
	.p2align 4
	.globl	v_u16_max
	.type	v_u16_max, @function
v_u16_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_u16_max_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_max, .-v_u16_max
	.p2align 4
	.globl	v_u16_eq
	.type	v_u16_eq, @function
v_u16_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u16_eq_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_eq, .-v_u16_eq
	.p2align 4
	.globl	v_u16_neg
	.type	v_u16_neg, @function
v_u16_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u16_neg_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_neg, .-v_u16_neg
	.p2align 4
	.globl	v_u16_abs
	.type	v_u16_abs, @function
v_u16_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u16_abs_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_abs, .-v_u16_abs
	.p2align 4
	.globl	v_u16_mean
	.type	v_u16_mean, @function
v_u16_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$440, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u16_mean_loop.isra.0
	call	sum.constprop.1
	addq	$440, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u16_mean, .-v_u16_mean
	.p2align 4
	.globl	v_u16_mulc
	.type	v_u16_mulc, @function
v_u16_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u16_mulc_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_mulc, .-v_u16_mulc
	.p2align 4
	.globl	v_u16_div
	.type	v_u16_div, @function
v_u16_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$432, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	leaq	288(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u16_div_loop.isra.0
	call	sum.constprop.1
	addq	$432, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u16_div, .-v_u16_div
	.p2align 4
	.globl	v_i32_add
	.type	v_i32_add, @function
v_i32_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i32_add_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_add, .-v_i32_add
	.p2align 4
	.globl	v_i32_sub
	.type	v_i32_sub, @function
v_i32_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i32_sub_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_sub, .-v_i32_sub
	.p2align 4
	.globl	v_i32_mul
	.type	v_i32_mul, @function
v_i32_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i32_mul_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_mul, .-v_i32_mul
	.p2align 4
	.globl	v_i32_and
	.type	v_i32_and, @function
v_i32_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i32_and_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_and, .-v_i32_and
	.p2align 4
	.globl	v_i32_shl
	.type	v_i32_shl, @function
v_i32_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i32_shl_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_shl, .-v_i32_shl
	.p2align 4
	.globl	v_i32_shr
	.type	v_i32_shr, @function
v_i32_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i32_shr_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_shr, .-v_i32_shr
	.p2align 4
	.globl	v_i32_shls
	.type	v_i32_shls, @function
v_i32_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$268, %esi
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	andl	$31, %edx
	call	v_i32_shls_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_shls, .-v_i32_shls
	.p2align 4
	.globl	v_i32_shrs
	.type	v_i32_shrs, @function
v_i32_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$268, %esi
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	andl	$31, %edx
	call	v_i32_shrs_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_shrs, .-v_i32_shrs
	.p2align 4
	.globl	v_i32_min
	.type	v_i32_min, @function
v_i32_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_i32_min_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_min, .-v_i32_min
	.p2align 4
	.globl	v_i32_max
	.type	v_i32_max, @function
v_i32_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_i32_max_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_max, .-v_i32_max
	.p2align 4
	.globl	v_i32_eq
	.type	v_i32_eq, @function
v_i32_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i32_eq_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_eq, .-v_i32_eq
	.p2align 4
	.globl	v_i32_neg
	.type	v_i32_neg, @function
v_i32_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i32_neg_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_neg, .-v_i32_neg
	.p2align 4
	.globl	v_i32_abs
	.type	v_i32_abs, @function
v_i32_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i32_abs_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_abs, .-v_i32_abs
	.p2align 4
	.globl	v_i32_mean
	.type	v_i32_mean, @function
v_i32_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_i32_mean_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i32_mean, .-v_i32_mean
	.p2align 4
	.globl	v_i32_mulc
	.type	v_i32_mulc, @function
v_i32_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i32_mulc_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_mulc, .-v_i32_mulc
	.p2align 4
	.globl	v_i32_div
	.type	v_i32_div, @function
v_i32_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i32_div_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i32_div, .-v_i32_div
	.p2align 4
	.globl	v_u32_add
	.type	v_u32_add, @function
v_u32_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u32_add_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_add, .-v_u32_add
	.p2align 4
	.globl	v_u32_sub
	.type	v_u32_sub, @function
v_u32_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u32_sub_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_sub, .-v_u32_sub
	.p2align 4
	.globl	v_u32_mul
	.type	v_u32_mul, @function
v_u32_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u32_mul_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_mul, .-v_u32_mul
	.p2align 4
	.globl	v_u32_and
	.type	v_u32_and, @function
v_u32_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u32_and_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_and, .-v_u32_and
	.p2align 4
	.globl	v_u32_shl
	.type	v_u32_shl, @function
v_u32_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u32_shl_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_shl, .-v_u32_shl
	.p2align 4
	.globl	v_u32_shr
	.type	v_u32_shr, @function
v_u32_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u32_shr_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_shr, .-v_u32_shr
	.p2align 4
	.globl	v_u32_shls
	.type	v_u32_shls, @function
v_u32_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$268, %esi
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	andl	$31, %edx
	call	v_u32_shls_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_shls, .-v_u32_shls
	.p2align 4
	.globl	v_u32_shrs
	.type	v_u32_shrs, @function
v_u32_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$268, %esi
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	andl	$31, %edx
	call	v_u32_shrs_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_shrs, .-v_u32_shrs
	.p2align 4
	.globl	v_u32_min
	.type	v_u32_min, @function
v_u32_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_u32_min_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_min, .-v_u32_min
	.p2align 4
	.globl	v_u32_max
	.type	v_u32_max, @function
v_u32_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %r8
	movq	%r13, %rdx
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_u32_max_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_max, .-v_u32_max
	.p2align 4
	.globl	v_u32_eq
	.type	v_u32_eq, @function
v_u32_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u32_eq_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_eq, .-v_u32_eq
	.p2align 4
	.globl	v_u32_neg
	.type	v_u32_neg, @function
v_u32_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u32_neg_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_neg, .-v_u32_neg
	.p2align 4
	.globl	v_u32_abs
	.type	v_u32_abs, @function
v_u32_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %r8
	movq	%r12, %rsi
	movq	%r8, %rdi
	call	v_u32_abs_loop.isra.0
	movq	%r8, %rdi
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_abs, .-v_u32_abs
	.p2align 4
	.globl	v_u32_mean
	.type	v_u32_mean, @function
v_u32_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$824, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u32_mean_loop.isra.0
	call	sum.constprop.3
	addq	$824, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u32_mean, .-v_u32_mean
	.p2align 4
	.globl	v_u32_mulc
	.type	v_u32_mulc, @function
v_u32_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u32_mulc_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_mulc, .-v_u32_mulc
	.p2align 4
	.globl	v_u32_div
	.type	v_u32_div, @function
v_u32_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$816, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	leaq	544(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u32_div_loop.isra.0
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u32_div, .-v_u32_div
	.p2align 4
	.globl	v_i64_add
	.type	v_i64_add, @function
v_i64_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_add_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_add, .-v_i64_add
	.p2align 4
	.globl	v_i64_sub
	.type	v_i64_sub, @function
v_i64_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_sub_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_sub, .-v_i64_sub
	.p2align 4
	.globl	v_i64_mul
	.type	v_i64_mul, @function
v_i64_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_mul_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_mul, .-v_i64_mul
	.p2align 4
	.globl	v_i64_and
	.type	v_i64_and, @function
v_i64_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_and_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_and, .-v_i64_and
	.p2align 4
	.globl	v_i64_shl
	.type	v_i64_shl, @function
v_i64_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i64_shl_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_shl, .-v_i64_shl
	.p2align 4
	.globl	v_i64_shr
	.type	v_i64_shr, @function
v_i64_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i64_shr_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_shr, .-v_i64_shr
	.p2align 4
	.globl	v_i64_shls
	.type	v_i64_shls, @function
v_i64_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$536, %esi
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	andl	$63, %edx
	call	v_i64_shls_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_shls, .-v_i64_shls
	.p2align 4
	.globl	v_i64_shrs
	.type	v_i64_shrs, @function
v_i64_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$536, %esi
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	andl	$63, %edx
	call	v_i64_shrs_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_shrs, .-v_i64_shrs
	.p2align 4
	.globl	v_i64_min
	.type	v_i64_min, @function
v_i64_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_min_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_min, .-v_i64_min
	.p2align 4
	.globl	v_i64_max
	.type	v_i64_max, @function
v_i64_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_max_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_max, .-v_i64_max
	.p2align 4
	.globl	v_i64_eq
	.type	v_i64_eq, @function
v_i64_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_eq_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_eq, .-v_i64_eq
	.p2align 4
	.globl	v_i64_neg
	.type	v_i64_neg, @function
v_i64_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i64_neg_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_neg, .-v_i64_neg
	.p2align 4
	.globl	v_i64_abs
	.type	v_i64_abs, @function
v_i64_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i64_abs_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_abs, .-v_i64_abs
	.p2align 4
	.globl	v_i64_mean
	.type	v_i64_mean, @function
v_i64_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_i64_mean_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_i64_mean, .-v_i64_mean
	.p2align 4
	.globl	v_i64_mulc
	.type	v_i64_mulc, @function
v_i64_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i64_mulc_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_mulc, .-v_i64_mulc
	.p2align 4
	.globl	v_i64_div
	.type	v_i64_div, @function
v_i64_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_i64_div_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_i64_div, .-v_i64_div
	.p2align 4
	.globl	v_u64_add
	.type	v_u64_add, @function
v_u64_add:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_add_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_add, .-v_u64_add
	.p2align 4
	.globl	v_u64_sub
	.type	v_u64_sub, @function
v_u64_sub:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_sub_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_sub, .-v_u64_sub
	.p2align 4
	.globl	v_u64_mul
	.type	v_u64_mul, @function
v_u64_mul:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_mul_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_mul, .-v_u64_mul
	.p2align 4
	.globl	v_u64_and
	.type	v_u64_and, @function
v_u64_and:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_and_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_and, .-v_u64_and
	.p2align 4
	.globl	v_u64_shl
	.type	v_u64_shl, @function
v_u64_shl:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u64_shl_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_shl, .-v_u64_shl
	.p2align 4
	.globl	v_u64_shr
	.type	v_u64_shr, @function
v_u64_shr:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u64_shr_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_shr, .-v_u64_shr
	.p2align 4
	.globl	v_u64_shls
	.type	v_u64_shls, @function
v_u64_shls:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$536, %esi
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	andl	$63, %edx
	call	v_u64_shls_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_shls, .-v_u64_shls
	.p2align 4
	.globl	v_u64_shrs
	.type	v_u64_shrs, @function
v_u64_shrs:
	pushq	%r12
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	pushq	%rbx
	movq	%rcx, %rbx
	movq	%rsi, %rcx
	movl	$536, %esi
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	movl	%ebx, %edx
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	andl	$63, %edx
	call	v_u64_shrs_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_shrs, .-v_u64_shrs
	.p2align 4
	.globl	v_u64_min
	.type	v_u64_min, @function
v_u64_min:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_min_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_min, .-v_u64_min
	.p2align 4
	.globl	v_u64_max
	.type	v_u64_max, @function
v_u64_max:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_max_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_max, .-v_u64_max
	.p2align 4
	.globl	v_u64_eq
	.type	v_u64_eq, @function
v_u64_eq:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_eq_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_eq, .-v_u64_eq
	.p2align 4
	.globl	v_u64_neg
	.type	v_u64_neg, @function
v_u64_neg:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u64_neg_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_neg, .-v_u64_neg
	.p2align 4
	.globl	v_u64_abs
	.type	v_u64_abs, @function
v_u64_abs:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rax
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	v_u64_abs_loop.isra.0
	movq	%rax, %rdi
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_abs, .-v_u64_abs
	.p2align 4
	.globl	v_u64_mean
	.type	v_u64_mean, @function
v_u64_mean:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1640, %rsp
	movq	%rsp, %r12
	leaq	544(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$536, %esi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r13, %rdx
	movq	%r12, %rsi
	call	v_u64_mean_loop.isra.0
	call	sum.constprop.4
	addq	$1640, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_u64_mean, .-v_u64_mean
	.p2align 4
	.globl	v_u64_mulc
	.type	v_u64_mulc, @function
v_u64_mulc:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u64_mulc_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_mulc, .-v_u64_mulc
	.p2align 4
	.globl	v_u64_div
	.type	v_u64_div, @function
v_u64_div:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$536, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$1632, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$536, %esi
	leaq	544(%rsp), %rdi
	call	fill
	leaq	1088(%rsp), %rdi
	movq	%r12, %rsi
	call	v_u64_div_loop.isra.0
	call	sum.constprop.4
	addq	$1632, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_u64_div, .-v_u64_div
	.p2align 4
	.globl	v_8to16
	.type	v_8to16, @function
v_8to16:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$68, %esi
	subq	$224, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_8to16_loop
	call	sum.constprop.1
	addq	$224, %rsp
	popq	%rbx
	ret
	.size	v_8to16, .-v_8to16
	.p2align 4
	.globl	v_u8to32
	.type	v_u8to32, @function
v_u8to32:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$68, %esi
	subq	$352, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_u8to32_loop
	call	sum.constprop.3
	addq	$352, %rsp
	popq	%rbx
	ret
	.size	v_u8to32, .-v_u8to32
	.p2align 4
	.globl	v_16to64
	.type	v_16to64, @function
v_16to64:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$136, %esi
	subq	$688, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	144(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_16to64_loop
	call	sum.constprop.4
	addq	$688, %rsp
	popq	%rbx
	ret
	.size	v_16to64, .-v_16to64
	.p2align 4
	.globl	v_u32to64
	.type	v_u32to64, @function
v_u32to64:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$816, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	272(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_u32to64_loop
	call	sum.constprop.4
	addq	$816, %rsp
	popq	%rbx
	ret
	.size	v_u32to64, .-v_u32to64
	.p2align 4
	.globl	v_32to64
	.type	v_32to64, @function
v_32to64:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$816, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	272(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_32to64_loop
	call	sum.constprop.4
	addq	$816, %rsp
	popq	%rbx
	ret
	.size	v_32to64, .-v_32to64
	.p2align 4
	.globl	v_64to8
	.type	v_64to8, @function
v_64to8:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$544, %esi
	subq	$624, %rsp
	leaq	80(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_64to8_loop
	call	sum.constprop.2
	addq	$624, %rsp
	popq	%rbx
	ret
	.size	v_64to8, .-v_64to8
	.p2align 4
	.globl	v_32to16
	.type	v_32to16, @function
v_32to16:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$416, %rsp
	leaq	144(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_32to16_loop
	call	sum.constprop.1
	addq	$416, %rsp
	popq	%rbx
	ret
	.size	v_32to16, .-v_32to16
	.p2align 4
	.globl	v_clip8
	.type	v_clip8, @function
v_clip8:
	pushq	%rbx
	xorq	%rdi, %rdx
	xorq	%rsi, %rcx
	movl	$136, %esi
	subq	$224, %rsp
	leaq	80(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_clip8_loop
	call	sum.constprop.2
	addq	$224, %rsp
	popq	%rbx
	ret
	.size	v_clip8, .-v_clip8
	.p2align 4
	.globl	v_clip16
	.type	v_clip16, @function
v_clip16:
	pushq	%rbx
	xorq	%rdi, %rdx
	xorq	%rsi, %rcx
	movl	$272, %esi
	subq	$416, %rsp
	leaq	144(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_clip16_loop
	call	sum.constprop.1
	addq	$416, %rsp
	popq	%rbx
	ret
	.size	v_clip16, .-v_clip16
	.p2align 4
	.globl	v_itof
	.type	v_itof, @function
v_itof:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$544, %rsp
	leaq	272(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_itof_loop
	call	sum.constprop.3
	addq	$544, %rsp
	popq	%rbx
	ret
	.size	v_itof, .-v_itof
	.p2align 4
	.globl	v_itod
	.type	v_itod, @function
v_itod:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$816, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	272(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_itod_loop
	call	sum.constprop.4
	addq	$816, %rsp
	popq	%rbx
	ret
	.size	v_itod, .-v_itod
	.p2align 4
	.globl	v_ftoi
	.type	v_ftoi, @function
v_ftoi:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$544, %rsp
	leaq	272(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_ftoi_loop
	call	sum.constprop.3
	addq	$544, %rsp
	popq	%rbx
	ret
	.size	v_ftoi, .-v_ftoi
	.p2align 4
	.globl	v_dtoi
	.type	v_dtoi, @function
v_dtoi:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$544, %esi
	subq	$816, %rsp
	leaq	272(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_dtoi_loop
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	ret
	.size	v_dtoi, .-v_dtoi
	.p2align 4
	.globl	v_ftod
	.type	v_ftod, @function
v_ftod:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$816, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	272(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_ftod_loop
	call	sum.constprop.4
	addq	$816, %rsp
	popq	%rbx
	ret
	.size	v_ftod, .-v_ftod
	.p2align 4
	.globl	v_dtof
	.type	v_dtof, @function
v_dtof:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$544, %esi
	subq	$816, %rsp
	leaq	272(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_dtof_loop
	call	sum.constprop.3
	addq	$816, %rsp
	popq	%rbx
	ret
	.size	v_dtof, .-v_dtof
	.p2align 4
	.globl	v_stof
	.type	v_stof, @function
v_stof:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$136, %esi
	subq	$416, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	leaq	144(%rsp), %rdi
	movq	%rbx, %rsi
	call	v_stof_loop
	call	sum.constprop.3
	addq	$416, %rsp
	popq	%rbx
	ret
	.size	v_stof, .-v_stof
	.p2align 4
	.globl	v_swap
	.type	v_swap, @function
v_swap:
	pushq	%rbx
	xorq	%rsi, %rcx
	xorq	%rdi, %rdx
	movl	$272, %esi
	subq	$544, %rsp
	leaq	272(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_swap_loop
	call	sum.constprop.3
	addq	$544, %rsp
	popq	%rbx
	ret
	.size	v_swap, .-v_swap
	.p2align 4
	.globl	v_swap8
	.type	v_swap8, @function
v_swap8:
	pushq	%rbx
	xorq	%rdi, %rdx
	xorq	%rsi, %rcx
	movl	$68, %esi
	subq	$160, %rsp
	leaq	80(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rcx
	movq	%rbx, %rsi
	movq	%rcx, %rdi
	call	v_swap8_loop
	movq	%rcx, %rdi
	call	sum.constprop.2
	addq	$160, %rsp
	popq	%rbx
	ret
	.size	v_swap8, .-v_swap8
	.p2align 4
	.globl	v_pairs
	.type	v_pairs, @function
v_pairs:
	pushq	%rbx
	xorq	%rdi, %rdx
	xorq	%rsi, %rcx
	movl	$136, %esi
	subq	$288, %rsp
	leaq	144(%rsp), %rbx
	movq	%rbx, %rdi
	call	fill
	movq	%rsp, %rdi
	movq	%rbx, %rsi
	call	v_pairs_loop
	call	sum.constprop.1
	addq	$288, %rsp
	popq	%rbx
	ret
	.size	v_pairs, .-v_pairs
	.p2align 4
	.globl	v_sum8
	.type	v_sum8, @function
v_sum8:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$160, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$67, %esi
	call	fill
	movq	%r12, %rdi
	call	v_sum8_loop.isra.0
	addq	$160, %rsp
	popq	%rbx
	movl	%eax, %eax
	popq	%rbp
	popq	%r12
	ret
	.size	v_sum8, .-v_sum8
	.p2align 4
	.globl	v_sum16
	.type	v_sum16, @function
v_sum16:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$288, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	movq	%r12, %rdi
	call	v_sum16_loop.isra.0
	addq	$288, %rsp
	popq	%rbx
	cltq
	popq	%rbp
	popq	%r12
	ret
	.size	v_sum16, .-v_sum16
	.p2align 4
	.globl	v_sum32
	.type	v_sum32, @function
v_sum32:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$544, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	movq	%r12, %rdi
	call	v_sum32_loop.isra.0
	addq	$544, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
	.size	v_sum32, .-v_sum32
	.p2align 4
	.globl	v_dot16
	.type	v_dot16, @function
v_dot16:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$296, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	v_dot16_loop
	addq	$296, %rsp
	popq	%rbx
	cltq
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_dot16, .-v_dot16
	.p2align 4
	.globl	v_dot8
	.type	v_dot8, @function
v_dot8:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$168, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	v_dot8_loop
	addq	$168, %rsp
	popq	%rbx
	cltq
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_dot8, .-v_dot8
	.p2align 4
	.globl	v_dot32
	.type	v_dot32, @function
v_dot32:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$552, %rsp
	movq	%rsp, %r12
	leaq	272(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$268, %esi
	call	fill
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	v_dot32_loop
	addq	$552, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_dot32, .-v_dot32
	.p2align 4
	.globl	v_sad
	.type	v_sad, @function
v_sad:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$168, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$67, %esi
	call	fill
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	v_sad_loop
	addq	$168, %rsp
	popq	%rbx
	movl	%eax, %eax
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_sad, .-v_sad
	.p2align 4
	.globl	v_xor
	.type	v_xor, @function
v_xor:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$168, %rsp
	movq	%rsp, %r12
	leaq	80(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movq	%rbp, %rcx
	movl	$67, %esi
	call	fill
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	v_xor_loop
	addq	$168, %rsp
	popq	%rbx
	movzbl	%al, %eax
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_xor, .-v_xor
	.p2align 4
	.globl	v_max16
	.type	v_max16, @function
v_max16:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$288, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$134, %esi
	leaq	144(%rsp), %rdi
	call	fill
	movq	%r12, %rdi
	call	v_max16_loop.isra.0
	addq	$288, %rsp
	popq	%rbx
	movswq	%ax, %rax
	popq	%rbp
	popq	%r12
	ret
	.size	v_max16, .-v_max16
	.p2align 4
	.globl	v_min8
	.type	v_min8, @function
v_min8:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$67, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$160, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	leaq	80(%rsp), %rdi
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movl	$67, %esi
	call	fill
	movq	%r12, %rdi
	call	v_min8_loop.isra.0
	addq	$160, %rsp
	popq	%rbx
	movzbl	%al, %eax
	popq	%rbp
	popq	%r12
	ret
	.size	v_min8, .-v_min8
	.p2align 4
	.globl	v_max32
	.type	v_max32, @function
v_max32:
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$268, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$544, %rsp
	movq	%rsp, %r12
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$268, %esi
	leaq	272(%rsp), %rdi
	call	fill
	movq	%r12, %rdi
	call	v_max32_loop.isra.0
	addq	$544, %rsp
	popq	%rbx
	cltq
	popq	%rbp
	popq	%r12
	ret
	.size	v_max32, .-v_max32
	.p2align 4
	.globl	v_count
	.type	v_count, @function
v_count:
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	movq	%rcx, %rbp
	movq	%rsi, %rcx
	movl	$134, %esi
	pushq	%rbx
	movq	%rdx, %rbx
	movq	%rdi, %rdx
	subq	$296, %rsp
	movq	%rsp, %r12
	leaq	144(%rsp), %r13
	movq	%r12, %rdi
	call	fill
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
	movl	$134, %esi
	call	fill
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	v_count_loop
	addq	$296, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_count, .-v_count
	.p2align 4
	.globl	v_adds
	.type	v_adds, @function
v_adds:
	movq	%rdi, %xmm0
	movq	%rsi, %xmm3
	movq	%rdx, %xmm1
	subq	$24, %rsp
	punpcklqdq	%xmm3, %xmm0
	movq	%rcx, %xmm4
	movq	%rsp, %rdi
	punpcklqdq	%xmm4, %xmm1
	movdqa	%xmm0, %xmm2
	psubsw	%xmm1, %xmm2
	paddsb	%xmm1, %xmm0
	pxor	%xmm2, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_adds, .-v_adds
	.p2align 4
	.globl	v_addus
	.type	v_addus, @function
v_addus:
	movq	%rdi, %xmm0
	movq	%rsi, %xmm3
	movq	%rdx, %xmm1
	subq	$24, %rsp
	punpcklqdq	%xmm3, %xmm0
	movq	%rcx, %xmm4
	movq	%rsp, %rdi
	punpcklqdq	%xmm4, %xmm1
	movdqa	%xmm0, %xmm2
	psubusb	%xmm1, %xmm2
	paddusw	%xmm1, %xmm0
	psubq	%xmm2, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_addus, .-v_addus
	.p2align 4
	.globl	v_avg
	.type	v_avg, @function
v_avg:
	movq	%rdx, %xmm1
	movq	%rcx, %xmm4
	movq	%rdi, %xmm0
	subq	$24, %rsp
	movq	%rsi, %xmm3
	punpcklqdq	%xmm4, %xmm1
	movq	%rsp, %rdi
	punpcklqdq	%xmm3, %xmm0
	movdqa	%xmm1, %xmm2
	pavgw	%xmm0, %xmm2
	pavgb	%xmm1, %xmm0
	paddb	%xmm2, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_avg, .-v_avg
	.p2align 4
	.globl	v_mulhi
	.type	v_mulhi, @function
v_mulhi:
	movq	%rdi, %xmm0
	movq	%rsi, %xmm4
	movq	%rdx, %xmm1
	subq	$24, %rsp
	movq	%rcx, %xmm3
	punpcklqdq	%xmm4, %xmm0
	movq	%rsp, %rdi
	punpcklqdq	%xmm3, %xmm1
	movdqa	%xmm0, %xmm2
	pmulhuw	%xmm1, %xmm2
	pmulhw	%xmm1, %xmm0
	paddd	%xmm2, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_mulhi, .-v_mulhi
	.p2align 4
	.globl	v_madd
	.type	v_madd, @function
v_madd:
	movq	%rdi, %xmm0
	movq	%rsi, %xmm2
	movq	%rdx, %xmm1
	subq	$24, %rsp
	movq	%rcx, %xmm3
	punpcklqdq	%xmm2, %xmm0
	movq	%rsp, %rdi
	punpcklqdq	%xmm3, %xmm1
	pmaddwd	%xmm1, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_madd, .-v_madd
	.p2align 4
	.globl	v_sadw
	.type	v_sadw, @function
v_sadw:
	movq	%rdi, %xmm0
	movq	%rsi, %xmm2
	movq	%rdx, %xmm1
	subq	$24, %rsp
	movq	%rcx, %xmm3
	punpcklqdq	%xmm2, %xmm0
	movq	%rsp, %rdi
	punpcklqdq	%xmm3, %xmm1
	psadbw	%xmm1, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_sadw, .-v_sadw
	.p2align 4
	.globl	v_pack
	.type	v_pack, @function
v_pack:
	movq	%rdx, %xmm1
	movq	%rcx, %xmm4
	movq	%rdi, %xmm0
	subq	$24, %rsp
	movq	%rsi, %xmm3
	punpcklqdq	%xmm4, %xmm1
	movq	%rsp, %rdi
	punpcklqdq	%xmm3, %xmm0
	movdqa	%xmm1, %xmm2
	packuswb	%xmm0, %xmm2
	packsswb	%xmm1, %xmm0
	paddb	%xmm2, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_pack, .-v_pack
	.p2align 4
	.globl	v_packd
	.type	v_packd, @function
v_packd:
	movq	%rdi, %xmm0
	movq	%rsi, %xmm2
	movq	%rdx, %xmm1
	subq	$24, %rsp
	movq	%rcx, %xmm3
	punpcklqdq	%xmm2, %xmm0
	movq	%rsp, %rdi
	psrad	$12, %xmm0
	punpcklqdq	%xmm3, %xmm1
	packssdw	%xmm1, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_packd, .-v_packd
	.p2align 4
	.globl	v_bytes
	.type	v_bytes, @function
v_bytes:
	movq	%rdx, %xmm0
	movq	%rcx, %xmm2
	movq	%rdi, %xmm1
	subq	$24, %rsp
	movq	%rsi, %xmm3
	punpcklqdq	%xmm2, %xmm0
	movq	%rsp, %rdi
	punpcklqdq	%xmm3, %xmm1
	psrldq	$9, %xmm0
	pslldq	$5, %xmm1
	por	%xmm1, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_bytes, .-v_bytes
	.p2align 4
	.globl	v_words
	.type	v_words, @function
v_words:
	movq	%rdi, %xmm0
	movq	%rsi, %xmm1
	subq	$24, %rsp
	punpcklqdq	%xmm1, %xmm0
	movq	%rsp, %rdi
	pshufhw	$147, %xmm0, %xmm0
	pshuflw	$30, %xmm0, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_words, .-v_words
	.p2align 4
	.globl	v_insert
	.type	v_insert, @function
v_insert:
	movq	%rdx, %xmm0
	movq	%rcx, %xmm1
	movswl	%dx, %edx
	subq	$24, %rsp
	punpcklqdq	%xmm1, %xmm0
	movq	%rsi, %xmm2
	pextrw	$6, %xmm0, %eax
	movq	%rdi, %xmm0
	movq	%rsp, %rdi
	punpcklqdq	%xmm2, %xmm0
	pinsrw	$3, %edx, %xmm0
	pinsrw	$7, %eax, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_insert, .-v_insert
	.p2align 4
	.globl	v_count2
	.type	v_count2, @function
v_count2:
	movq	%rdx, %xmm1
	movq	%rcx, %xmm3
	subq	$24, %rsp
	punpcklqdq	%xmm3, %xmm1
	movq	%rdi, %xmm0
	movq	%rsi, %xmm4
	movq	%rsp, %rdi
	movdqa	%xmm1, %xmm2
	pand	.LC78(%rip), %xmm1
	punpcklqdq	%xmm4, %xmm0
	psrlq	$60, %xmm2
	psrad	%xmm1, %xmm0
	psllw	%xmm2, %xmm0
	movaps	%xmm0, (%rsp)
	call	sum.constprop.0
	addq	$24, %rsp
	ret
	.size	v_count2, .-v_count2
	.p2align 4
	.globl	v_mask
	.type	v_mask, @function
v_mask:
	movq	%rdi, %xmm1
	movq	%rsi, %xmm3
	movq	%rdx, %xmm0
	punpcklqdq	%xmm3, %xmm1
	movq	%rcx, %xmm4
	punpcklqdq	%xmm4, %xmm0
	movdqa	%xmm1, %xmm2
	pcmpgtb	%xmm0, %xmm2
	pcmpeqw	%xmm1, %xmm0
	pmovmskb	%xmm2, %eax
	pmovmskb	%xmm0, %edx
	salq	$32, %rdx
	salq	$16, %rax
	addq	%rdx, %rax
	pmovmskb	%xmm1, %edx
	addq	%rdx, %rax
	ret
	.size	v_mask, .-v_mask
	.p2align 4
	.globl	v_length
	.type	v_length, @function
v_length:
	movabsq	$72340172838076673, %rax
	pushq	%r13
	movq	%rsi, %r13
	movl	$96, %esi
	pushq	%r12
	orq	%rax, %rdi
	movq	%rcx, %r12
	xorl	%ecx, %ecx
	pushq	%rbp
	movq	%rdx, %rbp
	movq	%rdi, %rdx
	andl	$15, %r12d
	pushq	%rbx
	subq	$104, %rsp
	movq	%rsp, %rbx
	movq	%rbx, %rdi
	call	fill
	movdqa	.LC76(%rip), %xmm0
	movdqa	(%rsp), %xmm1
	movq	%r13, %rax
	movabsq	$-3689348814741910323, %rcx
	mulq	%rcx
	por	%xmm0, %xmm1
	movaps	%xmm1, (%rsp)
	movdqa	16(%rsp), %xmm1
	shrq	$6, %rdx
	por	%xmm0, %xmm1
	movaps	%xmm1, 16(%rsp)
	leaq	(%rdx,%rdx,4), %rax
	movdqa	32(%rsp), %xmm1
	salq	$4, %rax
	por	%xmm0, %xmm1
	subq	%rax, %r13
	movq	%rbp, %rax
	movaps	%xmm1, 32(%rsp)
	mulq	%rcx
	movdqa	48(%rsp), %xmm1
	leaq	(%rbx,%r12), %rcx
	por	%xmm0, %xmm1
	movaps	%xmm1, 48(%rsp)
	shrq	$6, %rdx
	movdqa	64(%rsp), %xmm1
	leaq	(%rdx,%rdx,4), %rax
	por	%xmm0, %xmm1
	salq	$4, %rax
	por	80(%rsp), %xmm0
	subq	%rax, %rbp
	movaps	%xmm1, 64(%rsp)
	xorl	%eax, %eax
	movaps	%xmm0, 80(%rsp)
	pxor	%xmm0, %xmm0
	movb	$0, 16(%rsp,%r13)
	movb	$0, 16(%rsp,%rbp)
	movb	$0, 95(%rsp)
	movdqu	(%rcx), %xmm2
	pcmpeqb	%xmm2, %xmm0
	pmovmskb	%xmm0, %edx
	testl	%edx, %edx
	jne	.L675
	pxor	%xmm1, %xmm1
	.p2align 4,,10
	.p2align 3
.L674:
	addq	$16, %rax
	movdqu	(%rcx,%rax), %xmm0
	pcmpeqb	%xmm1, %xmm0
	pmovmskb	%xmm0, %edx
	testl	%edx, %edx
	je	.L674
.L675:
	addq	$104, %rsp
	rep bsfl	%edx, %edx
	popq	%rbx
	addq	%rdx, %rax
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.size	v_length, .-v_length
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.align 16
.LC1:
	.long	-32769
	.long	-32769
	.long	-32769
	.long	-32769
	.align 16
.LC2:
	.value	-32768
	.value	-32768
	.value	-32768
	.value	-32768
	.value	-32768
	.value	-32768
	.value	-32768
	.value	-32768
	.align 16
.LC3:
	.long	32767
	.long	32767
	.long	32767
	.long	32767
	.align 16
.LC4:
	.value	32767
	.value	32767
	.value	32767
	.value	32767
	.value	32767
	.value	32767
	.value	32767
	.value	32767
	.set	.LC6,.LC7
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC7:
	.long	1056964608
	.long	1056964608
	.section	.rodata.cst16
	.align 16
.LC8:
	.value	1
	.value	1
	.value	1
	.value	1
	.value	1
	.value	1
	.value	1
	.value	1
	.align 16
.LC9:
	.long	-2147483648
	.long	-2147483648
	.long	-2147483648
	.long	-2147483648
	.align 16
.LC10:
	.quad	1
	.quad	1
	.align 16
.LC11:
	.quad	3
	.quad	3
	.align 16
.LC12:
	.quad	7
	.quad	7
	.align 16
.LC13:
	.quad	5
	.quad	5
	.align 16
.LC14:
	.long	-858993459
	.long	-858993459
	.long	-858993459
	.long	-858993459
	.align 16
.LC15:
	.long	0
	.long	1
	.long	2
	.long	3
	.align 16
.LC16:
	.long	4
	.long	5
	.long	6
	.long	7
	.align 16
.LC17:
	.long	8
	.long	9
	.long	10
	.long	11
	.align 16
.LC18:
	.long	12
	.long	13
	.long	14
	.long	15
	.align 16
.LC19:
	.long	16
	.long	17
	.long	18
	.long	19
	.align 16
.LC20:
	.long	20
	.long	21
	.long	22
	.long	23
	.align 16
.LC21:
	.long	24
	.long	25
	.long	26
	.long	27
	.align 16
.LC22:
	.long	28
	.long	29
	.long	30
	.long	31
	.align 16
.LC23:
	.long	32
	.long	33
	.long	34
	.long	35
	.align 16
.LC24:
	.long	36
	.long	37
	.long	38
	.long	39
	.align 16
.LC25:
	.long	40
	.long	41
	.long	42
	.long	43
	.align 16
.LC26:
	.long	44
	.long	45
	.long	46
	.long	47
	.align 16
.LC27:
	.long	48
	.long	49
	.long	50
	.long	51
	.align 16
.LC28:
	.long	52
	.long	53
	.long	54
	.long	55
	.align 16
.LC29:
	.long	56
	.long	57
	.long	58
	.long	59
	.align 16
.LC30:
	.long	60
	.long	61
	.long	62
	.long	63
	.section	.rodata.cst8
	.align 8
.LC31:
	.long	64
	.long	65
	.section	.rodata.cst16
	.align 16
.LC32:
	.long	1
	.long	1
	.long	1
	.long	1
	.set	.LC33,.LC32
	.align 16
.LC34:
	.long	3
	.long	3
	.long	3
	.long	3
	.set	.LC35,.LC34
	.align 16
.LC36:
	.long	7
	.long	7
	.long	7
	.long	7
	.set	.LC37,.LC36
	.align 16
.LC38:
	.long	5
	.long	5
	.long	5
	.long	5
	.set	.LC40,.LC38
	.align 16
.LC41:
	.long	1717986919
	.long	1717986919
	.long	1717986919
	.long	1717986919
	.align 16
.LC42:
	.value	-13107
	.value	-13107
	.value	-13107
	.value	-13107
	.value	-13107
	.value	-13107
	.value	-13107
	.value	-13107
	.set	.LC43,.LC42
	.align 16
.LC44:
	.value	0
	.value	1
	.value	2
	.value	3
	.value	4
	.value	5
	.value	6
	.value	7
	.align 16
.LC45:
	.value	8
	.value	9
	.value	10
	.value	11
	.value	12
	.value	13
	.value	14
	.value	15
	.align 16
.LC46:
	.value	16
	.value	17
	.value	18
	.value	19
	.value	20
	.value	21
	.value	22
	.value	23
	.align 16
.LC47:
	.value	24
	.value	25
	.value	26
	.value	27
	.value	28
	.value	29
	.value	30
	.value	31
	.align 16
.LC48:
	.value	32
	.value	33
	.value	34
	.value	35
	.value	36
	.value	37
	.value	38
	.value	39
	.align 16
.LC49:
	.value	40
	.value	41
	.value	42
	.value	43
	.value	44
	.value	45
	.value	46
	.value	47
	.align 16
.LC50:
	.value	48
	.value	49
	.value	50
	.value	51
	.value	52
	.value	53
	.value	54
	.value	55
	.align 16
.LC51:
	.value	56
	.value	57
	.value	58
	.value	59
	.value	60
	.value	61
	.value	62
	.value	63
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC52:
	.value	64
	.value	65
	.section	.rodata.cst16
	.align 16
.LC53:
	.value	3
	.value	3
	.value	3
	.value	3
	.value	3
	.value	3
	.value	3
	.value	3
	.set	.LC54,.LC53
	.align 16
.LC55:
	.value	7
	.value	7
	.value	7
	.value	7
	.value	7
	.value	7
	.value	7
	.value	7
	.align 16
.LC56:
	.value	5
	.value	5
	.value	5
	.value	5
	.value	5
	.value	5
	.value	5
	.value	5
	.set	.LC57,.LC56
	.align 16
.LC58:
	.value	26215
	.value	26215
	.value	26215
	.value	26215
	.value	26215
	.value	26215
	.value	26215
	.value	26215
	.set	.LC59,.LC58
	.align 16
.LC60:
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.byte	-51
	.align 16
.LC61:
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.byte	31
	.align 16
.LC63:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.byte	4
	.byte	5
	.byte	6
	.byte	7
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.align 16
.LC64:
	.byte	16
	.byte	17
	.byte	18
	.byte	19
	.byte	20
	.byte	21
	.byte	22
	.byte	23
	.byte	24
	.byte	25
	.byte	26
	.byte	27
	.byte	28
	.byte	29
	.byte	30
	.byte	31
	.align 16
.LC65:
	.byte	32
	.byte	33
	.byte	34
	.byte	35
	.byte	36
	.byte	37
	.byte	38
	.byte	39
	.byte	40
	.byte	41
	.byte	42
	.byte	43
	.byte	44
	.byte	45
	.byte	46
	.byte	47
	.align 16
.LC66:
	.byte	48
	.byte	49
	.byte	50
	.byte	51
	.byte	52
	.byte	53
	.byte	54
	.byte	55
	.byte	56
	.byte	57
	.byte	58
	.byte	59
	.byte	60
	.byte	61
	.byte	62
	.byte	63
	.section	.rodata.cst2,"aM",@progbits,2
	.align 2
.LC67:
	.byte	64
	.byte	65
	.section	.rodata.cst16
	.align 16
.LC68:
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.set	.LC69,.LC68
	.align 16
.LC70:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.align 16
.LC71:
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.byte	5
	.set	.LC72,.LC71
	.align 16
.LC73:
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.byte	103
	.align 16
.LC74:
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.byte	63
	.align 16
.LC75:
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.byte	32
	.align 16
.LC76:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.align 16
.LC77:
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.align 16
.LC78:
	.quad	63
	.quad	-1
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

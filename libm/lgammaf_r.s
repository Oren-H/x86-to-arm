	.file	"lgammaf_r.c"
	.text
	.p2align 4
	.globl	__musl_lgammaf_r
	.hidden	__musl_lgammaf_r
	.type	__musl_lgammaf_r, @function
__musl_lgammaf_r:
	pushq	%r14
	movaps	%xmm0, %xmm1
	pushq	%r12
	movd	%xmm0, %r12d
	pushq	%rbp
	movl	%r12d, %ebp
	pushq	%rbx
	andl	$2147483647, %ebp
	subq	$56, %rsp
	movl	$1, (%rdi)
	cmpl	$2139095039, %ebp
	ja	.L58
	movl	%r12d, %ebx
	shrl	$31, %ebx
	cmpl	$889192447, %ebp
	jbe	.L59
	testl	%ebx, %ebx
	jne	.L60
	leal	-1065353216(%rbp), %eax
	pxor	%xmm2, %xmm2
	testl	$-8388609, %eax
	je	.L1
.L37:
	andl	$1073741824, %r12d
	jne	.L20
	cmpl	$1063675494, %ebp
	jbe	.L61
	cmpl	$1071490583, %ebp
	jbe	.L26
	movss	.LC11(%rip), %xmm3
	pxor	%xmm2, %xmm2
	subss	%xmm1, %xmm3
.L23:
	movaps	%xmm3, %xmm4
	movss	.LC13(%rip), %xmm0
	movss	.LC19(%rip), %xmm1
	mulss	%xmm3, %xmm4
	mulss	%xmm4, %xmm0
	mulss	%xmm4, %xmm1
	addss	.LC14(%rip), %xmm0
	addss	.LC20(%rip), %xmm1
	mulss	%xmm4, %xmm0
	mulss	%xmm4, %xmm1
	addss	.LC15(%rip), %xmm0
	addss	.LC21(%rip), %xmm1
	mulss	%xmm4, %xmm0
	mulss	%xmm4, %xmm1
	addss	.LC16(%rip), %xmm0
	addss	.LC22(%rip), %xmm1
	mulss	%xmm4, %xmm0
	mulss	%xmm4, %xmm1
	addss	.LC17(%rip), %xmm0
	addss	.LC23(%rip), %xmm1
	mulss	%xmm4, %xmm0
	mulss	%xmm4, %xmm1
	addss	.LC18(%rip), %xmm0
	addss	.LC24(%rip), %xmm1
	mulss	%xmm3, %xmm0
	mulss	%xmm4, %xmm1
	mulss	.LC3(%rip), %xmm3
	addss	%xmm1, %xmm0
	subss	%xmm3, %xmm0
	addss	%xmm0, %xmm2
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L59:
	movss	.LC2(%rip), %xmm2
	testl	%ebx, %ebx
	jne	.L62
.L5:
	movaps	%xmm1, %xmm0
	movaps	%xmm2, (%rsp)
	call	logf@PLT
	movaps	(%rsp), %xmm2
	xorps	%xmm0, %xmm2
.L1:
	addq	$56, %rsp
	movaps	%xmm2, %xmm0
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L58:
	movaps	%xmm0, %xmm2
	addq	$56, %rsp
	mulss	%xmm0, %xmm2
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r14
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L62:
	movss	.LC2(%rip), %xmm2
	movl	$-1, (%rdi)
	xorps	%xmm2, %xmm1
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L60:
	movaps	%xmm0, %xmm6
	movss	.LC2(%rip), %xmm2
	movss	.LC75(%rip), %xmm5
	movss	.LC4(%rip), %xmm7
	xorps	%xmm2, %xmm6
	movaps	%xmm6, %xmm0
	movss	%xmm6, (%rsp)
	movss	.LC3(%rip), %xmm6
	mulss	%xmm6, %xmm0
	movaps	%xmm0, %xmm4
	movaps	%xmm0, %xmm3
	andps	%xmm5, %xmm4
	ucomiss	%xmm4, %xmm7
	jbe	.L7
	cvttss2sil	%xmm0, %eax
	pxor	%xmm4, %xmm4
	movss	.LC1(%rip), %xmm3
	andnps	%xmm0, %xmm5
	cvtsi2ssl	%eax, %xmm4
	movaps	%xmm4, %xmm7
	cmpnless	%xmm0, %xmm7
	andps	%xmm3, %xmm7
	subss	%xmm7, %xmm4
	orps	%xmm5, %xmm4
	movaps	%xmm4, %xmm3
.L7:
	subss	%xmm3, %xmm0
	movss	.LC6(%rip), %xmm3
	movq	%rdi, 24(%rsp)
	movaps	%xmm2, 32(%rsp)
	movss	%xmm1, 20(%rsp)
	addss	%xmm0, %xmm0
	mulss	%xmm0, %xmm3
	cvttss2sil	%xmm3, %edx
	pxor	%xmm3, %xmm3
	addl	$1, %edx
	movl	%edx, %eax
	shrl	$31, %eax
	addl	%edx, %eax
	sarl	%eax
	cvtsi2ssl	%eax, %xmm3
	mulss	%xmm6, %xmm3
	subss	%xmm3, %xmm0
	cvtss2sd	%xmm0, %xmm0
	mulsd	.LC7(%rip), %xmm0
	cmpl	$2, %eax
	je	.L8
	cmpl	$3, %eax
	je	.L9
	cmpl	$1, %eax
	je	.L10
.L56:
	call	__musl_sindf
	movss	20(%rsp), %xmm1
	movq	24(%rsp), %rdi
	movaps	32(%rsp), %xmm2
.L11:
	pxor	%xmm3, %xmm3
	comiss	%xmm3, %xmm0
	jp	.L17
	je	.L12
	ja	.L13
.L17:
	xorps	%xmm2, %xmm0
.L18:
	mulss	(%rsp), %xmm0
	movss	.LC9(%rip), %xmm1
	divss	%xmm0, %xmm1
	movaps	%xmm1, %xmm0
	call	logf@PLT
	leal	-1065353216(%rbp), %eax
	movaps	%xmm0, %xmm2
	testl	$-8388609, %eax
	je	.L1
	movss	(%rsp), %xmm1
	movd	%xmm0, %r14d
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L20:
	cmpl	$1090519039, %ebp
	jbe	.L63
	movaps	%xmm1, %xmm0
	movss	%xmm1, (%rsp)
	call	logf@PLT
	cmpl	$1551892479, %ebp
	movss	(%rsp), %xmm1
	movss	.LC1(%rip), %xmm3
	movaps	%xmm0, %xmm2
	subss	%xmm3, %xmm2
	ja	.L36
	movaps	%xmm3, %xmm4
	movss	.LC68(%rip), %xmm3
	divss	%xmm1, %xmm4
	subss	.LC3(%rip), %xmm1
	mulss	%xmm2, %xmm1
	movaps	%xmm4, %xmm0
	mulss	%xmm4, %xmm0
	mulss	%xmm0, %xmm3
	addss	.LC69(%rip), %xmm3
	mulss	%xmm0, %xmm3
	subss	.LC70(%rip), %xmm3
	mulss	%xmm0, %xmm3
	addss	.LC71(%rip), %xmm3
	mulss	%xmm0, %xmm3
	subss	.LC72(%rip), %xmm3
	mulss	%xmm3, %xmm0
	addss	.LC73(%rip), %xmm0
	mulss	%xmm4, %xmm0
	addss	.LC74(%rip), %xmm0
	movaps	%xmm0, %xmm2
	addss	%xmm1, %xmm2
	.p2align 4,,10
	.p2align 3
.L28:
	testl	%ebx, %ebx
	je	.L1
	movd	%r14d, %xmm5
	addq	$56, %rsp
	subss	%xmm2, %xmm5
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r14
	movaps	%xmm5, %xmm2
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	movl	$-1, (%rdi)
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L63:
	cvttss2sil	%xmm1, %eax
	pxor	%xmm0, %xmm0
	movss	.LC53(%rip), %xmm2
	movss	.LC1(%rip), %xmm3
	cvtsi2ssl	%eax, %xmm0
	subl	$3, %eax
	subss	%xmm0, %xmm1
	movss	.LC59(%rip), %xmm0
	mulss	%xmm1, %xmm2
	mulss	%xmm1, %xmm0
	addss	.LC54(%rip), %xmm2
	addss	.LC60(%rip), %xmm0
	mulss	%xmm1, %xmm2
	mulss	%xmm1, %xmm0
	addss	.LC55(%rip), %xmm2
	addss	.LC61(%rip), %xmm0
	mulss	%xmm1, %xmm2
	mulss	%xmm1, %xmm0
	addss	.LC56(%rip), %xmm2
	addss	.LC62(%rip), %xmm0
	mulss	%xmm1, %xmm2
	mulss	%xmm1, %xmm0
	addss	.LC57(%rip), %xmm2
	addss	.LC63(%rip), %xmm0
	mulss	%xmm1, %xmm2
	mulss	%xmm1, %xmm0
	addss	.LC58(%rip), %xmm2
	addss	.LC64(%rip), %xmm0
	mulss	%xmm1, %xmm2
	mulss	%xmm1, %xmm0
	subss	.LC18(%rip), %xmm2
	mulss	%xmm1, %xmm2
	addss	%xmm3, %xmm0
	divss	%xmm0, %xmm2
	movss	.LC3(%rip), %xmm0
	mulss	%xmm1, %xmm0
	addss	%xmm0, %xmm2
	cmpl	$4, %eax
	ja	.L28
	leaq	.L31(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L31:
	.long	.L35-.L31
	.long	.L39-.L31
	.long	.L33-.L31
	.long	.L41-.L31
	.long	.L30-.L31
	.text
	.p2align 4,,10
	.p2align 3
.L61:
	movaps	%xmm1, %xmm0
	movss	%xmm1, (%rsp)
	call	logf@PLT
	cmpl	$1060850207, %ebp
	movss	(%rsp), %xmm1
	movaps	%xmm0, %xmm2
	xorps	.LC2(%rip), %xmm2
	jbe	.L22
	movss	.LC1(%rip), %xmm3
	subss	%xmm1, %xmm3
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L10:
	call	__musl_cosdf
	movss	20(%rsp), %xmm1
	movq	24(%rsp), %rdi
	movaps	32(%rsp), %xmm2
	jmp	.L11
.L41:
	movaps	%xmm3, %xmm0
.L32:
	movss	.LC66(%rip), %xmm3
	addss	%xmm1, %xmm3
	mulss	%xmm0, %xmm3
.L33:
	movss	.LC6(%rip), %xmm0
	addss	%xmm1, %xmm0
	mulss	%xmm3, %xmm0
.L34:
	movss	.LC67(%rip), %xmm3
	addss	%xmm1, %xmm3
	mulss	%xmm0, %xmm3
.L35:
	addss	.LC11(%rip), %xmm1
	movss	%xmm2, (%rsp)
	mulss	%xmm3, %xmm1
	movaps	%xmm1, %xmm0
	call	logf@PLT
	movss	(%rsp), %xmm2
	addss	%xmm0, %xmm2
	jmp	.L28
.L39:
	movaps	%xmm3, %xmm0
	jmp	.L34
.L30:
	movss	.LC65(%rip), %xmm0
	addss	%xmm1, %xmm0
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L8:
	xorpd	.LC8(%rip), %xmm0
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L9:
	call	__musl_cosdf
	movaps	32(%rsp), %xmm2
	movq	24(%rsp), %rdi
	movss	20(%rsp), %xmm1
	xorps	%xmm2, %xmm0
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L12:
	subss	%xmm1, %xmm1
	movss	.LC1(%rip), %xmm2
	divss	%xmm1, %xmm2
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L26:
	cmpl	$1067296287, %ebp
	jbe	.L27
	movaps	%xmm1, %xmm4
	subss	.LC12(%rip), %xmm4
	pxor	%xmm2, %xmm2
.L25:
	movaps	%xmm4, %xmm1
	movss	.LC25(%rip), %xmm0
	mulss	%xmm4, %xmm1
	movaps	%xmm1, %xmm3
	mulss	%xmm4, %xmm3
	mulss	%xmm3, %xmm0
	subss	.LC26(%rip), %xmm0
	mulss	%xmm3, %xmm0
	addss	.LC27(%rip), %xmm0
	mulss	%xmm3, %xmm0
	subss	.LC28(%rip), %xmm0
	mulss	%xmm3, %xmm0
	addss	.LC29(%rip), %xmm0
	mulss	%xmm1, %xmm0
	movss	.LC30(%rip), %xmm1
	mulss	%xmm3, %xmm1
	subss	.LC31(%rip), %xmm1
	mulss	%xmm3, %xmm1
	addss	.LC32(%rip), %xmm1
	mulss	%xmm3, %xmm1
	subss	.LC33(%rip), %xmm1
	mulss	%xmm3, %xmm1
	addss	.LC34(%rip), %xmm1
	mulss	%xmm4, %xmm1
	movss	.LC35(%rip), %xmm4
	mulss	%xmm3, %xmm4
	addss	.LC36(%rip), %xmm4
	mulss	%xmm3, %xmm4
	subss	.LC37(%rip), %xmm4
	mulss	%xmm3, %xmm4
	addss	.LC38(%rip), %xmm4
	mulss	%xmm3, %xmm4
	subss	.LC39(%rip), %xmm4
	addss	%xmm4, %xmm1
	mulss	%xmm3, %xmm1
	movss	.LC40(%rip), %xmm3
	subss	%xmm1, %xmm3
	subss	%xmm3, %xmm0
	subss	.LC41(%rip), %xmm0
	addss	%xmm0, %xmm2
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L36:
	mulss	%xmm1, %xmm2
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L22:
	movss	.LC1(%rip), %xmm3
	cmpl	$1047343879, %ebp
	jbe	.L24
	movaps	%xmm1, %xmm4
	subss	.LC10(%rip), %xmm4
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L27:
	movss	.LC1(%rip), %xmm3
	pxor	%xmm2, %xmm2
	subss	%xmm3, %xmm1
.L24:
	movss	.LC42(%rip), %xmm0
	movss	.LC47(%rip), %xmm4
	mulss	%xmm1, %xmm0
	mulss	%xmm1, %xmm4
	addss	.LC43(%rip), %xmm0
	addss	.LC48(%rip), %xmm4
	mulss	%xmm1, %xmm0
	mulss	%xmm1, %xmm4
	addss	.LC44(%rip), %xmm0
	addss	.LC49(%rip), %xmm4
	mulss	%xmm1, %xmm0
	mulss	%xmm1, %xmm4
	addss	.LC45(%rip), %xmm0
	addss	.LC50(%rip), %xmm4
	mulss	%xmm1, %xmm0
	mulss	%xmm1, %xmm4
	addss	.LC46(%rip), %xmm0
	addss	.LC51(%rip), %xmm4
	mulss	%xmm1, %xmm0
	mulss	%xmm1, %xmm4
	subss	.LC18(%rip), %xmm0
	mulss	%xmm1, %xmm0
	mulss	.LC52(%rip), %xmm1
	addss	%xmm4, %xmm3
	divss	%xmm3, %xmm0
	addss	%xmm0, %xmm1
	addss	%xmm1, %xmm2
	jmp	.L28
	.size	__musl_lgammaf_r, .-__musl_lgammaf_r
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1065353216
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC3:
	.long	1056964608
	.align 4
.LC4:
	.long	1258291200
	.align 4
.LC6:
	.long	1082130432
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC7:
	.long	1413754136
	.long	1074340347
	.section	.rodata.cst16
	.align 16
.LC8:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC9:
	.long	1078530011
	.align 4
.LC10:
	.long	1055677196
	.align 4
.LC11:
	.long	1073741824
	.align 4
.LC12:
	.long	1069225667
	.align 4
.LC13:
	.long	936608674
	.align 4
.LC14:
	.long	963090279
	.align 4
.LC15:
	.long	983323809
	.align 4
.LC16:
	.long	1005716094
	.align 4
.LC17:
	.long	1032450049
	.align 4
.LC18:
	.long	1033773887
	.align 4
.LC19:
	.long	943467637
	.align 4
.LC20:
	.long	954369093
	.align 4
.LC21:
	.long	973452852
	.align 4
.LC22:
	.long	993881798
	.align 4
.LC23:
	.long	1017682197
	.align 4
.LC24:
	.long	1051007590
	.align 4
.LC25:
	.long	967146347
	.align 4
.LC26:
	.long	985134198
	.align 4
.LC27:
	.long	1002956551
	.align 4
.LC28:
	.long	1023823175
	.align 4
.LC29:
	.long	1056422238
	.align 4
.LC30:
	.long	967830007
	.align 4
.LC31:
	.long	973942917
	.align 4
.LC32:
	.long	991172249
	.align 4
.LC33:
	.long	1009319166
	.align 4
.LC34:
	.long	1032083989
	.align 4
.LC35:
	.long	-1180436185
	.align 4
.LC36:
	.long	979826791
	.align 4
.LC37:
	.long	997292030
	.align 4
.LC38:
	.long	1016280893
	.align 4
.LC39:
	.long	1041703228
	.align 4
.LC40:
	.long	837164114
	.align 4
.LC41:
	.long	1039715789
	.align 4
.LC42:
	.long	1012612190
	.align 4
.LC43:
	.long	1047164280
	.align 4
.LC44:
	.long	1064979378
	.align 4
.LC45:
	.long	1069169383
	.align 4
.LC46:
	.long	1059193076
	.align 4
.LC47:
	.long	995284443
	.align 4
.LC48:
	.long	1037398703
	.align 4
.LC49:
	.long	1061482463
	.align 4
.LC50:
	.long	1074280749
	.align 4
.LC51:
	.long	1075654334
	.align 4
.LC52:
	.long	-1090519040
	.align 4
.LC53:
	.long	939917159
	.align 4
.LC54:
	.long	988886452
	.align 4
.LC55:
	.long	1020936420
	.align 4
.LC56:
	.long	1041620198
	.align 4
.LC57:
	.long	1051118714
	.align 4
.LC58:
	.long	1046226010
	.align 4
.LC59:
	.long	922081213
	.align 4
.LC60:
	.long	978054870
	.align 4
.LC61:
	.long	1016643412
	.align 4
.LC62:
	.long	1043337070
	.align 4
.LC63:
	.long	1060688069
	.align 4
.LC64:
	.long	1068641595
	.align 4
.LC65:
	.long	1086324736
	.align 4
.LC66:
	.long	1084227584
	.align 4
.LC67:
	.long	1077936128
	.align 4
.LC68:
	.long	-1160395544
	.align 4
.LC69:
	.long	979058130
	.align 4
.LC70:
	.long	974915164
	.align 4
.LC71:
	.long	978324733
	.align 4
.LC72:
	.long	993397601
	.align 4
.LC73:
	.long	1034594987
	.align 4
.LC74:
	.long	1054244637
	.align 4
.LC75:
	.long	2147483647
	.hidden	__musl_cosdf
	.hidden	__musl_sindf
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

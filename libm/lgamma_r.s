	.file	"lgamma_r.c"
	.text
	.p2align 4
	.globl	__musl_lgamma_r
	.hidden	__musl_lgamma_r
	.type	__musl_lgamma_r, @function
__musl_lgamma_r:
	pushq	%r15
	movapd	%xmm0, %xmm2
	pushq	%r14
	pushq	%r13
	movq	%xmm0, %r13
	movq	%r13, %r14
	pushq	%r12
	shrq	$32, %r14
	pushq	%rbp
	pushq	%rbx
	movl	%r14d, %r12d
	andl	$2147483647, %r12d
	subq	$56, %rsp
	movl	$1, (%rdi)
	cmpl	$2146435071, %r12d
	ja	.L57
	movq	%r13, %rbx
	movq	%rdi, %rbp
	shrq	$63, %rbx
	cmpl	$999292927, %r12d
	jbe	.L58
	testq	%rbx, %rbx
	jne	.L59
.L6:
	leal	-1072693248(%r12), %eax
	testl	$-1048577, %eax
	je	.L60
	testl	$1073741824, %r14d
	jne	.L24
	cmpl	$1072483532, %r12d
	ja	.L25
	movapd	%xmm2, %xmm0
	movsd	%xmm2, (%rsp)
	call	log@PLT
	cmpl	$1072130371, %r12d
	movsd	(%rsp), %xmm2
	movapd	%xmm0, %xmm1
	xorpd	.LC2(%rip), %xmm1
	ja	.L61
	movsd	.LC1(%rip), %xmm3
	cmpl	$1070442080, %r12d
	jbe	.L28
	movapd	%xmm2, %xmm4
	subsd	.LC9(%rip), %xmm4
.L29:
	movapd	%xmm4, %xmm2
	movsd	.LC24(%rip), %xmm0
	mulsd	%xmm4, %xmm2
	movapd	%xmm2, %xmm3
	mulsd	%xmm4, %xmm3
	mulsd	%xmm3, %xmm0
	subsd	.LC25(%rip), %xmm0
	mulsd	%xmm3, %xmm0
	addsd	.LC26(%rip), %xmm0
	mulsd	%xmm3, %xmm0
	subsd	.LC27(%rip), %xmm0
	mulsd	%xmm3, %xmm0
	addsd	.LC28(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	movsd	.LC29(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	subsd	.LC30(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	addsd	.LC31(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	subsd	.LC32(%rip), %xmm2
	mulsd	%xmm3, %xmm2
	addsd	.LC33(%rip), %xmm2
	mulsd	%xmm4, %xmm2
	movsd	.LC34(%rip), %xmm4
	mulsd	%xmm3, %xmm4
	addsd	.LC35(%rip), %xmm4
	mulsd	%xmm3, %xmm4
	subsd	.LC36(%rip), %xmm4
	mulsd	%xmm3, %xmm4
	addsd	.LC37(%rip), %xmm4
	mulsd	%xmm3, %xmm4
	subsd	.LC38(%rip), %xmm4
	addsd	%xmm4, %xmm2
	mulsd	%xmm3, %xmm2
	movsd	.LC39(%rip), %xmm3
	subsd	%xmm2, %xmm3
	subsd	%xmm3, %xmm0
	subsd	.LC40(%rip), %xmm0
	addsd	%xmm0, %xmm1
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L58:
	movq	.LC2(%rip), %xmm4
	testq	%rbx, %rbx
	jne	.L53
.L5:
	movapd	%xmm2, %xmm0
	movaps	%xmm4, (%rsp)
	call	log@PLT
	movapd	(%rsp), %xmm4
	movapd	%xmm0, %xmm1
	xorpd	%xmm4, %xmm1
.L1:
	addq	$56, %rsp
	movapd	%xmm1, %xmm0
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L57:
	movapd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L60:
	pxor	%xmm1, %xmm1
	testl	%r13d, %r13d
	je	.L20
	testl	$1073741824, %r14d
	jne	.L21
	cmpl	$1073460418, %r12d
	ja	.L22
.L23:
	movsd	.LC1(%rip), %xmm3
	pxor	%xmm1, %xmm1
	subsd	%xmm3, %xmm2
.L28:
	movsd	.LC41(%rip), %xmm0
	movsd	.LC46(%rip), %xmm4
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm4
	addsd	.LC42(%rip), %xmm0
	addsd	.LC47(%rip), %xmm4
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm4
	addsd	.LC43(%rip), %xmm0
	addsd	.LC48(%rip), %xmm4
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm4
	addsd	.LC44(%rip), %xmm0
	addsd	.LC49(%rip), %xmm4
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm4
	addsd	.LC45(%rip), %xmm0
	addsd	.LC50(%rip), %xmm4
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm4
	subsd	.LC17(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	mulsd	.LC51(%rip), %xmm2
	addsd	%xmm4, %xmm3
	divsd	%xmm3, %xmm0
	addsd	%xmm0, %xmm2
	addsd	%xmm2, %xmm1
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L53:
	movl	$-1, (%rdi)
	xorpd	%xmm4, %xmm2
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L21:
	cvttsd2sil	%xmm2, %eax
	pxor	%xmm0, %xmm0
	movsd	.LC52(%rip), %xmm1
	movsd	.LC1(%rip), %xmm3
	cvtsi2sdl	%eax, %xmm0
	subl	$3, %eax
	subsd	%xmm0, %xmm2
	movsd	.LC58(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC53(%rip), %xmm1
	addsd	.LC59(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC54(%rip), %xmm1
	addsd	.LC60(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC55(%rip), %xmm1
	addsd	.LC61(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC56(%rip), %xmm1
	addsd	.LC62(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC57(%rip), %xmm1
	addsd	.LC63(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	mulsd	%xmm2, %xmm0
	subsd	.LC17(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	addsd	%xmm3, %xmm0
	divsd	%xmm0, %xmm1
	movsd	.LC3(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm0, %xmm1
	cmpl	$4, %eax
	ja	.L20
	leaq	.L33(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L33:
	.long	.L37-.L33
	.long	.L41-.L33
	.long	.L35-.L33
	.long	.L43-.L33
	.long	.L32-.L33
	.text
	.p2align 4,,10
	.p2align 3
.L43:
	movapd	%xmm3, %xmm0
.L34:
	movsd	.LC65(%rip), %xmm3
	addsd	%xmm2, %xmm3
	mulsd	%xmm0, %xmm3
.L35:
	movsd	.LC6(%rip), %xmm0
	addsd	%xmm2, %xmm0
	mulsd	%xmm3, %xmm0
.L36:
	movsd	.LC66(%rip), %xmm3
	addsd	%xmm2, %xmm3
	mulsd	%xmm0, %xmm3
.L37:
	addsd	.LC10(%rip), %xmm2
	movsd	%xmm1, (%rsp)
	mulsd	%xmm3, %xmm2
	movapd	%xmm2, %xmm0
	call	log@PLT
	movsd	(%rsp), %xmm1
	addsd	%xmm0, %xmm1
	.p2align 4,,10
	.p2align 3
.L20:
	testq	%rbx, %rbx
	je	.L1
	movq	%r15, %xmm5
	subsd	%xmm1, %xmm5
	movapd	%xmm5, %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L59:
	movq	.LC2(%rip), %xmm4
	movapd	%xmm0, %xmm7
	movsd	.LC3(%rip), %xmm0
	movsd	.LC74(%rip), %xmm5
	movsd	.LC4(%rip), %xmm6
	xorpd	%xmm4, %xmm7
	mulsd	%xmm7, %xmm0
	movsd	%xmm7, (%rsp)
	movapd	%xmm0, %xmm1
	movapd	%xmm0, %xmm3
	andpd	%xmm5, %xmm1
	ucomisd	%xmm1, %xmm6
	jbe	.L7
	cvttsd2siq	%xmm0, %rax
	pxor	%xmm1, %xmm1
	movsd	.LC1(%rip), %xmm3
	andnpd	%xmm0, %xmm5
	cvtsi2sdq	%rax, %xmm1
	movapd	%xmm1, %xmm6
	cmpnlesd	%xmm0, %xmm6
	andpd	%xmm3, %xmm6
	subsd	%xmm6, %xmm1
	movapd	%xmm1, %xmm3
	orpd	%xmm5, %xmm3
.L7:
	subsd	%xmm3, %xmm0
	movsd	.LC6(%rip), %xmm1
	addsd	%xmm0, %xmm0
	mulsd	%xmm0, %xmm1
	cvttsd2sil	%xmm1, %edx
	pxor	%xmm1, %xmm1
	addl	$1, %edx
	movl	%edx, %eax
	shrl	$31, %eax
	addl	%edx, %eax
	sarl	%eax
	cvtsi2ssl	%eax, %xmm1
	mulss	.LC7(%rip), %xmm1
	cvtss2sd	%xmm1, %xmm1
	subsd	%xmm1, %xmm0
	mulsd	.LC8(%rip), %xmm0
	cmpl	$2, %eax
	je	.L8
	movaps	%xmm4, 32(%rsp)
	movsd	%xmm2, 16(%rsp)
	cmpl	$3, %eax
	je	.L9
	cmpl	$1, %eax
	jne	.L62
	pxor	%xmm1, %xmm1
	call	__musl_cos
	movsd	16(%rsp), %xmm2
	movapd	32(%rsp), %xmm4
.L11:
	pxor	%xmm1, %xmm1
	comisd	%xmm1, %xmm0
	jp	.L17
	je	.L12
	ja	.L13
.L17:
	xorpd	%xmm4, %xmm0
.L18:
	mulsd	(%rsp), %xmm0
	movsd	.LC8(%rip), %xmm1
	divsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	call	log@PLT
	movsd	(%rsp), %xmm2
	movq	%xmm0, %r15
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L24:
	cmpl	$1075838975, %r12d
	jbe	.L21
	movapd	%xmm2, %xmm0
	movsd	%xmm2, (%rsp)
	call	log@PLT
	movsd	.LC1(%rip), %xmm3
	movsd	(%rsp), %xmm2
	cmpl	$1133510655, %r12d
	movapd	%xmm0, %xmm1
	subsd	%xmm3, %xmm1
	ja	.L38
	divsd	%xmm2, %xmm3
	subsd	.LC3(%rip), %xmm2
	mulsd	%xmm1, %xmm2
	movapd	%xmm3, %xmm0
	movapd	%xmm3, %xmm4
	mulsd	%xmm3, %xmm0
	movsd	.LC67(%rip), %xmm3
	mulsd	%xmm0, %xmm3
	addsd	.LC68(%rip), %xmm3
	mulsd	%xmm0, %xmm3
	subsd	.LC69(%rip), %xmm3
	mulsd	%xmm0, %xmm3
	addsd	.LC70(%rip), %xmm3
	mulsd	%xmm0, %xmm3
	subsd	.LC71(%rip), %xmm3
	mulsd	%xmm3, %xmm0
	addsd	.LC72(%rip), %xmm0
	mulsd	%xmm4, %xmm0
	addsd	.LC73(%rip), %xmm0
	movapd	%xmm0, %xmm1
	addsd	%xmm2, %xmm1
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L61:
	movsd	.LC1(%rip), %xmm3
	subsd	%xmm2, %xmm3
.L27:
	movapd	%xmm3, %xmm4
	movsd	.LC12(%rip), %xmm0
	movsd	.LC18(%rip), %xmm2
	mulsd	%xmm3, %xmm4
	mulsd	%xmm4, %xmm0
	mulsd	%xmm4, %xmm2
	addsd	.LC13(%rip), %xmm0
	addsd	.LC19(%rip), %xmm2
	mulsd	%xmm4, %xmm0
	mulsd	%xmm4, %xmm2
	addsd	.LC14(%rip), %xmm0
	addsd	.LC20(%rip), %xmm2
	mulsd	%xmm4, %xmm0
	mulsd	%xmm4, %xmm2
	addsd	.LC15(%rip), %xmm0
	addsd	.LC21(%rip), %xmm2
	mulsd	%xmm4, %xmm0
	mulsd	%xmm4, %xmm2
	addsd	.LC16(%rip), %xmm0
	addsd	.LC22(%rip), %xmm2
	mulsd	%xmm4, %xmm0
	mulsd	%xmm4, %xmm2
	addsd	.LC17(%rip), %xmm0
	addsd	.LC23(%rip), %xmm2
	mulsd	%xmm3, %xmm0
	mulsd	%xmm4, %xmm2
	mulsd	.LC3(%rip), %xmm3
	addsd	%xmm2, %xmm0
	subsd	%xmm3, %xmm0
	addsd	%xmm0, %xmm1
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L38:
	mulsd	%xmm2, %xmm1
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L62:
	xorl	%edi, %edi
	pxor	%xmm1, %xmm1
	call	__musl_sin
	movsd	16(%rsp), %xmm2
	movapd	32(%rsp), %xmm4
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L41:
	movapd	%xmm3, %xmm0
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L32:
	movsd	.LC64(%rip), %xmm0
	addsd	%xmm2, %xmm0
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L13:
	movl	$-1, 0(%rbp)
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L22:
	movsd	.LC10(%rip), %xmm3
	pxor	%xmm1, %xmm1
	subsd	%xmm2, %xmm3
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L9:
	pxor	%xmm1, %xmm1
	call	__musl_cos
	movapd	32(%rsp), %xmm4
	movsd	16(%rsp), %xmm2
	xorpd	%xmm4, %xmm0
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L8:
	xorpd	%xmm4, %xmm0
	xorl	%edi, %edi
	pxor	%xmm1, %xmm1
	movsd	%xmm2, 32(%rsp)
	movaps	%xmm4, 16(%rsp)
	call	__musl_sin
	movapd	16(%rsp), %xmm4
	movsd	32(%rsp), %xmm2
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L12:
	subsd	%xmm2, %xmm2
	movsd	.LC1(%rip), %xmm1
	divsd	%xmm2, %xmm1
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L25:
	cmpl	$1073460418, %r12d
	ja	.L22
	cmpl	$1072936131, %r12d
	jbe	.L23
	movapd	%xmm2, %xmm4
	pxor	%xmm1, %xmm1
	subsd	.LC11(%rip), %xmm4
	jmp	.L29
	.size	__musl_lgamma_r, .-__musl_lgamma_r
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC3:
	.long	0
	.long	1071644672
	.align 8
.LC4:
	.long	0
	.long	1127219200
	.align 8
.LC6:
	.long	0
	.long	1074790400
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC7:
	.long	1056964608
	.section	.rodata.cst8
	.align 8
.LC8:
	.long	1413754136
	.long	1074340347
	.align 8
.LC9:
	.long	-1923417860
	.long	1071483745
	.align 8
.LC10:
	.long	0
	.long	1073741824
	.align 8
.LC11:
	.long	1666629183
	.long	1073177304
	.align 8
.LC12:
	.long	1116535378
	.long	1056600180
	.align 8
.LC13:
	.long	-317659827
	.long	1059910380
	.align 8
.LC14:
	.long	292503389
	.long	1062439572
	.align 8
.LC15:
	.long	-1232080920
	.long	1065238607
	.align 8
.LC16:
	.long	441803431
	.long	1068580352
	.align 8
.LC17:
	.long	-478302008
	.long	1068745831
	.align 8
.LC18:
	.long	-1868277705
	.long	1057457550
	.align 8
.LC19:
	.long	-1736574201
	.long	1058820232
	.align 8
.LC20:
	.long	-1984324608
	.long	1061205702
	.align 8
.LC21:
	.long	-860384661
	.long	1063759320
	.align 8
.LC22:
	.long	-1399696261
	.long	1066734370
	.align 8
.LC23:
	.long	-995749971
	.long	1070900044
	.align 8
.LC24:
	.long	1812904951
	.long	1060417389
	.align 8
.LC25:
	.long	-1087563023
	.long	1062665870
	.align 8
.LC26:
	.long	-479141052
	.long	1064893664
	.align 8
.LC27:
	.long	-550127853
	.long	1067501992
	.align 8
.LC28:
	.long	-923912030
	.long	1071576875
	.align 8
.LC29:
	.long	-389884940
	.long	1060502846
	.align 8
.LC30:
	.long	-1670127380
	.long	1061266960
	.align 8
.LC31:
	.long	773179669
	.long	1063420627
	.align 8
.LC32:
	.long	-1164841878
	.long	1065688991
	.align 8
.LC33:
	.long	-1797963365
	.long	1068534594
	.align 8
.LC34:
	.long	-322728904
	.long	-1087078620
	.align 8
.LC35:
	.long	-278812439
	.long	1062002444
	.align 8
.LC36:
	.long	-1276570409
	.long	1064185599
	.align 8
.LC37:
	.long	-1760888340
	.long	1066559207
	.align 8
.LC38:
	.long	-1916353271
	.long	1069736999
	.align 8
.LC39:
	.long	-1534421217
	.long	-1135556662
	.align 8
.LC40:
	.long	-1128035774
	.long	1069488569
	.align 8
.LC41:
	.long	-1087657207
	.long	1066100619
	.align 8
.LC42:
	.long	-167704284
	.long	1070419630
	.align 8
.LC43:
	.long	1156219984
	.long	1072646518
	.align 8
.LC44:
	.long	-786842257
	.long	1073170268
	.align 8
.LC45:
	.long	-1962910209
	.long	1071923230
	.align 8
.LC46:
	.long	1473302369
	.long	1063934651
	.align 8
.LC47:
	.long	-699171704
	.long	1069198933
	.align 8
.LC48:
	.long	-464498513
	.long	1072209403
	.align 8
.LC49:
	.long	-1540679435
	.long	1073809189
	.align 8
.LC50:
	.long	-1027776100
	.long	1073980887
	.align 8
.LC51:
	.long	0
	.long	-1075838976
	.align 8
.LC52:
	.long	-585635515
	.long	1057013740
	.align 8
.LC53:
	.long	1936257593
	.long	1063134902
	.align 8
.LC54:
	.long	2123602273
	.long	1067141148
	.align 8
.LC55:
	.long	-1092226313
	.long	1069726620
	.align 8
.LC56:
	.long	1326686041
	.long	1070913935
	.align 8
.LC57:
	.long	920782968
	.long	1070302347
	.align 8
.LC58:
	.long	-1514962624
	.long	1054784247
	.align 8
.LC59:
	.long	-901666469
	.long	1061780954
	.align 8
.LC60:
	.long	1949226101
	.long	1066604522
	.align 8
.LC61:
	.long	-855908569
	.long	1069941229
	.align 8
.LC62:
	.long	-1814831908
	.long	1072110104
	.align 8
.LC63:
	.long	1657056116
	.long	1073104295
	.align 8
.LC64:
	.long	0
	.long	1075314688
	.align 8
.LC65:
	.long	0
	.long	1075052544
	.align 8
.LC66:
	.long	0
	.long	1074266112
	.align 8
.LC67:
	.long	194921444
	.long	-1084573539
	.align 8
.LC68:
	.long	1289410001
	.long	1061906362
	.align 8
.LC69:
	.long	-1945114815
	.long	1061388491
	.align 8
.LC70:
	.long	-1731249994
	.long	1061814687
	.align 8
.LC71:
	.long	380644956
	.long	1063698796
	.align 8
.LC72:
	.long	1431655739
	.long	1068848469
	.align 8
.LC73:
	.long	-1865843351
	.long	1071304675
	.align 8
.LC74:
	.long	-1
	.long	2147483647
	.hidden	__musl_sin
	.hidden	__musl_cos
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"tgamma.c"
	.text
	.p2align 4
	.globl	tgamma
	.type	tgamma, @function
tgamma:
	movq	%xmm0, %rdx
	movapd	%xmm0, %xmm4
	movq	%rdx, %rax
	shrq	$32, %rax
	andl	$2147483647, %eax
	cmpl	$2146435071, %eax
	ja	.L54
	cmpl	$1016070143, %eax
	jbe	.L55
	pushq	%rbx
	movapd	%xmm0, %xmm2
	shrq	$63, %rdx
	subq	$96, %rsp
	movq	.LC5(%rip), %xmm6
	movsd	.LC4(%rip), %xmm7
	andpd	%xmm6, %xmm0
	movapd	%xmm6, %xmm1
	ucomisd	%xmm0, %xmm7
	jbe	.L5
	cvttsd2siq	%xmm4, %rcx
	pxor	%xmm0, %xmm0
	movsd	.LC3(%rip), %xmm3
	andnpd	%xmm4, %xmm1
	cvtsi2sdq	%rcx, %xmm0
	movapd	%xmm0, %xmm2
	cmpnlesd	%xmm4, %xmm2
	andpd	%xmm3, %xmm2
	subsd	%xmm2, %xmm0
	movapd	%xmm0, %xmm2
	orpd	%xmm1, %xmm2
.L5:
	ucomisd	%xmm4, %xmm2
	jp	.L6
	jne	.L6
	testq	%rdx, %rdx
	jne	.L56
	movsd	.LC6(%rip), %xmm0
	comisd	%xmm4, %xmm0
	jnb	.L57
	cmpl	$1080492031, %eax
	jbe	.L58
.L11:
	mulsd	.LC9(%rip), %xmm4
	movapd	%xmm4, %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L55:
	movsd	.LC3(%rip), %xmm0
	divsd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	addsd	.LC2(%rip), %xmm4
	movapd	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	cmpl	$1080492031, %eax
	jbe	.L13
	testq	%rdx, %rdx
	je	.L11
	movsd	.LC7(%rip), %xmm0
	movsd	.LC8(%rip), %xmm7
	movsd	.LC4(%rip), %xmm1
	divsd	%xmm4, %xmm0
	mulsd	%xmm7, %xmm4
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, 92(%rsp)
	movapd	%xmm4, %xmm0
	andpd	%xmm6, %xmm0
	ucomisd	%xmm0, %xmm1
	jbe	.L14
	cvttsd2siq	%xmm4, %rax
	pxor	%xmm0, %xmm0
	movsd	.LC3(%rip), %xmm3
	andnpd	%xmm4, %xmm6
	cvtsi2sdq	%rax, %xmm0
	movapd	%xmm0, %xmm1
	cmpnlesd	%xmm4, %xmm1
	andpd	%xmm3, %xmm1
	subsd	%xmm1, %xmm0
	movapd	%xmm0, %xmm4
	orpd	%xmm6, %xmm4
.L14:
	mulsd	%xmm7, %xmm2
	ucomisd	%xmm4, %xmm2
	jp	.L32
	pxor	%xmm0, %xmm0
	je	.L1
.L32:
	movsd	.LC1(%rip), %xmm0
.L1:
	addq	$96, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	testq	%rdx, %rdx
	je	.L33
	movq	.LC11(%rip), %xmm7
	movaps	%xmm7, 16(%rsp)
	xorpd	%xmm4, %xmm7
	movapd	%xmm7, %xmm5
.L17:
	movsd	.LC10(%rip), %xmm0
	movapd	%xmm5, %xmm8
	addsd	%xmm0, %xmm8
	comisd	%xmm0, %xmm5
	movapd	%xmm8, %xmm1
	jbe	.L47
	subsd	%xmm5, %xmm1
	subsd	%xmm0, %xmm1
	movq	%xmm1, %rbx
.L20:
	movsd	.LC8(%rip), %xmm7
	movsd	.LC12(%rip), %xmm0
	movapd	%xmm5, %xmm1
	subsd	%xmm7, %xmm1
	comisd	%xmm5, %xmm0
	movsd	%xmm1, 8(%rsp)
	jbe	.L16
	pxor	%xmm3, %xmm3
	movl	$96, %eax
	leaq	Snum(%rip), %rcx
	movapd	%xmm3, %xmm2
	leaq	Sden(%rip), %rdx
	.p2align 4,,10
	.p2align 3
.L22:
	mulsd	%xmm5, %xmm2
	mulsd	%xmm5, %xmm3
	addsd	(%rcx,%rax), %xmm2
	addsd	(%rdx,%rax), %xmm3
	subq	$8, %rax
	cmpq	$-8, %rax
	jne	.L22
.L23:
	movapd	16(%rsp), %xmm6
	movsd	%xmm7, 72(%rsp)
	movsd	%xmm4, 64(%rsp)
	xorpd	%xmm8, %xmm6
	movsd	%xmm3, 56(%rsp)
	movapd	%xmm6, %xmm0
	movsd	%xmm2, 48(%rsp)
	movsd	%xmm5, 40(%rsp)
	movsd	%xmm8, 32(%rsp)
	call	exp@PLT
	movsd	48(%rsp), %xmm2
	movsd	56(%rsp), %xmm3
	movsd	64(%rsp), %xmm4
	movsd	32(%rsp), %xmm8
	divsd	%xmm3, %xmm2
	movsd	40(%rsp), %xmm5
	movq	.LC5(%rip), %xmm6
	movsd	72(%rsp), %xmm7
	mulsd	%xmm0, %xmm2
	pxor	%xmm0, %xmm0
	comisd	%xmm4, %xmm0
	ja	.L59
.L25:
	movq	%rbx, %xmm0
	movsd	8(%rsp), %xmm1
	movsd	%xmm2, 32(%rsp)
	mulsd	.LC16(%rip), %xmm0
	mulsd	%xmm7, %xmm1
	mulsd	%xmm2, %xmm0
	divsd	%xmm8, %xmm0
	movsd	%xmm0, 16(%rsp)
	movapd	%xmm8, %xmm0
	call	pow@PLT
	movsd	32(%rsp), %xmm2
	addsd	16(%rsp), %xmm2
	addq	$96, %rsp
	popq	%rbx
	mulsd	%xmm0, %xmm2
	mulsd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L56:
	pxor	%xmm0, %xmm0
	divsd	%xmm0, %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L58:
	movsd	.LC10(%rip), %xmm0
	movapd	%xmm4, %xmm8
	movsd	.LC8(%rip), %xmm7
	movapd	%xmm4, %xmm5
	addsd	%xmm0, %xmm8
	subsd	%xmm7, %xmm5
	movapd	%xmm8, %xmm1
	movsd	%xmm5, 8(%rsp)
	movapd	%xmm4, %xmm5
	subsd	%xmm4, %xmm1
	subsd	%xmm0, %xmm1
	movq	%xmm1, %rbx
	movq	.LC11(%rip), %xmm1
	movaps	%xmm1, 16(%rsp)
.L16:
	pxor	%xmm3, %xmm3
	xorl	%eax, %eax
	leaq	Snum(%rip), %rcx
	movapd	%xmm3, %xmm2
	leaq	Sden(%rip), %rdx
	.p2align 4,,10
	.p2align 3
.L24:
	divsd	%xmm5, %xmm2
	divsd	%xmm5, %xmm3
	addsd	(%rcx,%rax), %xmm2
	addsd	(%rdx,%rax), %xmm3
	addq	$8, %rax
	cmpq	$104, %rax
	jne	.L24
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L47:
	subsd	%xmm0, %xmm1
	subsd	%xmm5, %xmm1
	movq	%xmm1, %rbx
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L33:
	movq	.LC11(%rip), %xmm7
	movapd	%xmm4, %xmm5
	movaps	%xmm7, 16(%rsp)
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L57:
	cvttsd2sil	%xmm4, %eax
	leaq	fact(%rip), %rdx
	subl	$1, %eax
	cltq
	movsd	(%rdx,%rax,8), %xmm0
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L59:
	movapd	%xmm5, %xmm0
	movsd	.LC4(%rip), %xmm4
	mulsd	%xmm7, %xmm0
	movapd	%xmm0, %xmm1
	movapd	%xmm0, %xmm3
	andpd	%xmm6, %xmm1
	ucomisd	%xmm1, %xmm4
	jbe	.L27
	cvttsd2siq	%xmm0, %rax
	pxor	%xmm1, %xmm1
	movsd	.LC3(%rip), %xmm4
	andnpd	%xmm0, %xmm6
	cvtsi2sdq	%rax, %xmm1
	movapd	%xmm1, %xmm3
	cmpnlesd	%xmm0, %xmm3
	andpd	%xmm4, %xmm3
	subsd	%xmm3, %xmm1
	orpd	%xmm6, %xmm1
	movapd	%xmm1, %xmm3
.L27:
	subsd	%xmm3, %xmm0
	movsd	.LC13(%rip), %xmm1
	movsd	%xmm7, 56(%rsp)
	movsd	%xmm8, 48(%rsp)
	movsd	%xmm5, 40(%rsp)
	addsd	%xmm0, %xmm0
	movsd	%xmm2, 32(%rsp)
	mulsd	%xmm0, %xmm1
	cvttsd2sil	%xmm1, %edx
	pxor	%xmm1, %xmm1
	addl	$1, %edx
	movl	%edx, %eax
	shrl	$31, %eax
	addl	%edx, %eax
	sarl	%eax
	cvtsi2sdl	%eax, %xmm1
	mulsd	%xmm7, %xmm1
	subsd	%xmm1, %xmm0
	mulsd	.LC14(%rip), %xmm0
	cmpl	$2, %eax
	je	.L28
	cmpl	$3, %eax
	je	.L29
	cmpl	$1, %eax
	jne	.L52
	pxor	%xmm1, %xmm1
	call	__musl_cos
.L51:
	movsd	32(%rsp), %xmm2
	movsd	40(%rsp), %xmm5
	movapd	%xmm0, %xmm1
	movsd	48(%rsp), %xmm8
	movsd	56(%rsp), %xmm7
.L31:
	mulsd	%xmm5, %xmm1
	movq	%rbx, %xmm6
	mulsd	%xmm2, %xmm1
	movsd	.LC15(%rip), %xmm2
	divsd	%xmm1, %xmm2
	movapd	16(%rsp), %xmm1
	xorpd	%xmm1, %xmm6
	movq	%xmm6, %rbx
	movsd	8(%rsp), %xmm6
	xorpd	%xmm1, %xmm6
	movsd	%xmm6, 8(%rsp)
	jmp	.L25
.L28:
	xorpd	16(%rsp), %xmm0
.L52:
	xorl	%edi, %edi
	pxor	%xmm1, %xmm1
	call	__musl_sin
	jmp	.L51
.L29:
	pxor	%xmm1, %xmm1
	call	__musl_cos
	movsd	56(%rsp), %xmm7
	movsd	48(%rsp), %xmm8
	movapd	%xmm0, %xmm1
	movsd	40(%rsp), %xmm5
	xorpd	16(%rsp), %xmm1
	movsd	32(%rsp), %xmm2
	jmp	.L31
	.size	tgamma, .-tgamma
	.section	.rodata
	.align 32
	.type	fact, @object
	.size	fact, 184
fact:
	.long	0
	.long	1072693248
	.long	0
	.long	1072693248
	.long	0
	.long	1073741824
	.long	0
	.long	1075314688
	.long	0
	.long	1077411840
	.long	0
	.long	1079902208
	.long	0
	.long	1082556416
	.long	0
	.long	1085517824
	.long	0
	.long	1088663552
	.long	0
	.long	1091970560
	.long	0
	.long	1095479168
	.long	0
	.long	1099106472
	.long	0
	.long	1102875900
	.long	-1073741824
	.long	1106719372
	.long	671088640
	.long	1110723643
	.long	1971322880
	.long	1114834807
	.long	1971322880
	.long	1119029111
	.long	-321388544
	.long	1123301358
	.long	-898433024
	.long	1127661292
	.long	812158976
	.long	1132135097
	.long	-1103013376
	.long	1136714163
	.long	-373963232
	.long	1141254203
	.long	1633284204
	.long	1145993042
	.align 32
	.type	Sden, @object
	.size	Sden, 104
Sden:
	.long	0
	.long	0
	.long	0
	.long	1099106472
	.long	-2147483648
	.long	1100791145
	.long	-1342177280
	.long	1101135270
	.long	1879048192
	.long	1100552305
	.long	-1879048192
	.long	1099296438
	.long	-536870912
	.long	1097429361
	.long	0
	.long	1094983547
	.long	0
	.long	1091948732
	.long	0
	.long	1088415616
	.long	0
	.long	1084101632
	.long	0
	.long	1079017472
	.long	0
	.long	1072693248
	.align 32
	.type	Snum, @object
	.size	Snum, 104
Snum:
	.long	1136764062
	.long	1108732497
	.long	1979010135
	.long	1109654640
	.long	-2121615846
	.long	1109434674
	.long	585639450
	.long	1108390069
	.long	-1280990744
	.long	1106673601
	.long	-170659009
	.long	1104507928
	.long	2075746090
	.long	1101900556
	.long	-111293288
	.long	1098774646
	.long	1350628428
	.long	1095102953
	.long	528975851
	.long	1090958914
	.long	140040196
	.long	1086293932
	.long	2075933522
	.long	1080711776
	.long	536225541
	.long	1074007443
	.set	.LC1,.LC11
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	2146435072
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC4:
	.long	0
	.long	1127219200
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC5:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC6:
	.long	0
	.long	1077346304
	.align 8
.LC7:
	.long	0
	.long	940572672
	.align 8
.LC8:
	.long	0
	.long	1071644672
	.align 8
.LC9:
	.long	0
	.long	2145386496
	.align 8
.LC10:
	.long	-1182793728
	.long	1075190085
	.section	.rodata.cst16
	.align 16
.LC11:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC12:
	.long	0
	.long	1075838976
	.align 8
.LC13:
	.long	0
	.long	1074790400
	.align 8
.LC14:
	.long	1413754136
	.long	1074340347
	.align 8
.LC15:
	.long	1413754136
	.long	-1073143301
	.align 8
.LC16:
	.long	-1182793728
	.long	1075321157
	.hidden	__musl_sin
	.hidden	__musl_cos
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

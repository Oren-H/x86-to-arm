	.file	"mathlib.c"
	.text
	.section	.rodata
.LC0:
	.string	"sin"
.LC1:
	.string	"cos"
.LC2:
	.string	"tan"
.LC3:
	.string	"asin"
.LC4:
	.string	"acos"
.LC5:
	.string	"atan"
.LC6:
	.string	"sinh"
.LC7:
	.string	"cosh"
.LC8:
	.string	"tanh"
.LC9:
	.string	"asinh"
.LC10:
	.string	"acosh"
.LC11:
	.string	"atanh"
.LC12:
	.string	"exp"
.LC13:
	.string	"exp2"
.LC14:
	.string	"expm1"
.LC15:
	.string	"log"
.LC16:
	.string	"log2"
.LC17:
	.string	"log10"
.LC18:
	.string	"log1p"
.LC19:
	.string	"cbrt"
.LC20:
	.string	"erf"
.LC21:
	.string	"erfc"
.LC22:
	.string	"tgamma"
.LC23:
	.string	"lgamma"
.LC24:
	.string	"j0"
.LC25:
	.string	"j1"
.LC26:
	.string	"y0"
.LC27:
	.string	"y1"
	.section	.data.rel.ro,"aw"
	.align 32
	.type	ones, @object
	.size	ones, 448
ones:
	.quad	.LC0
	.quad	sin
	.quad	.LC1
	.quad	cos
	.quad	.LC2
	.quad	tan
	.quad	.LC3
	.quad	asin
	.quad	.LC4
	.quad	acos
	.quad	.LC5
	.quad	atan
	.quad	.LC6
	.quad	sinh
	.quad	.LC7
	.quad	cosh
	.quad	.LC8
	.quad	tanh
	.quad	.LC9
	.quad	asinh
	.quad	.LC10
	.quad	acosh
	.quad	.LC11
	.quad	atanh
	.quad	.LC12
	.quad	exp
	.quad	.LC13
	.quad	exp2
	.quad	.LC14
	.quad	expm1
	.quad	.LC15
	.quad	log
	.quad	.LC16
	.quad	log2
	.quad	.LC17
	.quad	log10
	.quad	.LC18
	.quad	log1p
	.quad	.LC19
	.quad	cbrt
	.quad	.LC20
	.quad	erf
	.quad	.LC21
	.quad	erfc
	.quad	.LC22
	.quad	tgamma
	.quad	.LC23
	.quad	lgamma
	.quad	.LC24
	.quad	j0
	.quad	.LC25
	.quad	j1
	.quad	.LC26
	.quad	y0
	.quad	.LC27
	.quad	y1
	.section	.rodata
.LC28:
	.string	"atan2"
.LC29:
	.string	"pow"
.LC30:
	.string	"hypot"
	.section	.data.rel.ro
	.align 32
	.type	twos, @object
	.size	twos, 48
twos:
	.quad	.LC28
	.quad	atan2
	.quad	.LC29
	.quad	pow
	.quad	.LC30
	.quad	hypot
	.section	.rodata
.LC31:
	.string	"sinf"
.LC32:
	.string	"cosf"
.LC33:
	.string	"tanf"
.LC34:
	.string	"asinf"
.LC35:
	.string	"acosf"
.LC36:
	.string	"atanf"
.LC37:
	.string	"sinhf"
.LC38:
	.string	"coshf"
.LC39:
	.string	"tanhf"
.LC40:
	.string	"asinhf"
.LC41:
	.string	"acoshf"
.LC42:
	.string	"atanhf"
.LC43:
	.string	"expf"
.LC44:
	.string	"exp2f"
.LC45:
	.string	"expm1f"
.LC46:
	.string	"logf"
.LC47:
	.string	"log2f"
.LC48:
	.string	"log10f"
.LC49:
	.string	"log1pf"
.LC50:
	.string	"cbrtf"
.LC51:
	.string	"erff"
.LC52:
	.string	"erfcf"
.LC53:
	.string	"tgammaf"
.LC54:
	.string	"lgammaf"
.LC55:
	.string	"j0f"
.LC56:
	.string	"j1f"
.LC57:
	.string	"y0f"
.LC58:
	.string	"y1f"
	.section	.data.rel.ro
	.align 32
	.type	onesf, @object
	.size	onesf, 448
onesf:
	.quad	.LC31
	.quad	sinf
	.quad	.LC32
	.quad	cosf
	.quad	.LC33
	.quad	tanf
	.quad	.LC34
	.quad	asinf
	.quad	.LC35
	.quad	acosf
	.quad	.LC36
	.quad	atanf
	.quad	.LC37
	.quad	sinhf
	.quad	.LC38
	.quad	coshf
	.quad	.LC39
	.quad	tanhf
	.quad	.LC40
	.quad	asinhf
	.quad	.LC41
	.quad	acoshf
	.quad	.LC42
	.quad	atanhf
	.quad	.LC43
	.quad	expf
	.quad	.LC44
	.quad	exp2f
	.quad	.LC45
	.quad	expm1f
	.quad	.LC46
	.quad	logf
	.quad	.LC47
	.quad	log2f
	.quad	.LC48
	.quad	log10f
	.quad	.LC49
	.quad	log1pf
	.quad	.LC50
	.quad	cbrtf
	.quad	.LC51
	.quad	erff
	.quad	.LC52
	.quad	erfcf
	.quad	.LC53
	.quad	tgammaf
	.quad	.LC54
	.quad	lgammaf
	.quad	.LC55
	.quad	j0f
	.quad	.LC56
	.quad	j1f
	.quad	.LC57
	.quad	y0f
	.quad	.LC58
	.quad	y1f
	.section	.rodata
.LC59:
	.string	"atan2f"
.LC60:
	.string	"powf"
.LC61:
	.string	"hypotf"
	.section	.data.rel.ro
	.align 32
	.type	twosf, @object
	.size	twosf, 48
twosf:
	.quad	.LC59
	.quad	atan2f
	.quad	.LC60
	.quad	powf
	.quad	.LC61
	.quad	hypotf
	.section	.rodata
.LC62:
	.string	"jn"
.LC63:
	.string	"yn"
	.section	.data.rel.ro
	.align 32
	.type	ints, @object
	.size	ints, 32
ints:
	.quad	.LC62
	.quad	jn
	.quad	.LC63
	.quad	yn
	.section	.rodata
.LC64:
	.string	"jnf"
.LC65:
	.string	"ynf"
	.section	.data.rel.ro
	.align 32
	.type	intsf, @object
	.size	intsf, 32
intsf:
	.quad	.LC64
	.quad	jnf
	.quad	.LC65
	.quad	ynf
	.section	.rodata
	.align 32
	.type	orders, @object
	.size	orders, 44
orders:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	5
	.long	10
	.long	25
	.long	100
	.long	-1
	.long	-2
	.long	-7
	.align 32
	.type	edges, @object
	.size	edges, 472
edges:
	.long	0
	.long	0
	.long	0
	.long	-2147483648
	.long	0
	.long	1072693248
	.long	0
	.long	-1074790400
	.long	0
	.long	1071644672
	.long	0
	.long	-1075838976
	.long	0
	.long	1073741824
	.long	0
	.long	-1073741824
	.long	0
	.long	1074266112
	.long	0
	.long	1076101120
	.long	-1717986918
	.long	1069128089
	.long	858993459
	.long	1070805811
	.long	1717986918
	.long	1072064102
	.long	-900720
	.long	1072693247
	.long	450360
	.long	1072693248
	.long	-1998362383
	.long	1055193269
	.long	-640172613
	.long	1037794527
	.long	210911779
	.long	1002937505
	.long	-1023872167
	.long	27618847
	.long	0
	.long	1048576
	.long	1
	.long	0
	.long	1
	.long	-2147483648
	.long	-1
	.long	2146435071
	.long	-1
	.long	-1048577
	.long	-2013235812
	.long	2117592124
	.long	105764242
	.long	1149300943
	.long	937459712
	.long	1128383353
	.long	640942080
	.long	1124887541
	.long	0
	.long	1093567616
	.long	0
	.long	1079574528
	.long	0
	.long	-1067909120
	.long	0
	.long	1082533888
	.long	1889785610
	.long	1082535485
	.long	0
	.long	1082535936
	.long	0
	.long	-1064951808
	.long	0
	.long	-1064876032
	.long	0
	.long	-1064873984
	.long	-858993459
	.long	1079389388
	.long	-1717986918
	.long	-1067845223
	.long	0
	.long	1083176960
	.long	0
	.long	1083179008
	.long	0
	.long	-1064252416
	.long	1413754136
	.long	1072243195
	.long	1413754136
	.long	1073291771
	.long	1413754136
	.long	-1074191877
	.long	1413754136
	.long	1074340347
	.long	1413754136
	.long	1075388923
	.long	1413754136
	.long	1074340347
	.long	1069465393
	.long	1150983230
	.long	-1961601175
	.long	1074118410
	.long	-17155601
	.long	1072049730
	.long	0
	.long	1127219200
	.long	0
	.long	1128267776
	.long	0
	.long	1138753536
	.long	0
	.long	-1008730112
	.long	0
	.long	2146435072
	.long	0
	.long	-1048576
	.long	0
	.long	2146959360
	.long	0
	.long	-524288
	.align 32
	.type	edgesf, @object
	.size	edgesf, 44
edgesf:
	.long	2139095039
	.long	-8388609
	.long	8388608
	.long	1
	.long	-2147483647
	.long	1118922342
	.long	1118961664
	.long	-1026569011
	.long	-1026555904
	.long	1
	.long	2123789977
	.data
	.align 8
	.type	state, @object
	.size	state, 8
state:
	.quad	-7046029254386353131
	.text
	.type	next, @function
next:
	pushq	%rbp
	movq	%rsp, %rbp
	movq	state(%rip), %rax
	movabsq	$6364136223846793005, %rdx
	imulq	%rdx, %rax
	movabsq	$1442695040888963407, %rdx
	addq	%rdx, %rax
	movq	%rax, state(%rip)
	movq	state(%rip), %rax
	shrq	$29, %rax
	movq	%rax, %rdx
	movq	state(%rip), %rax
	xorq	%rdx, %rax
	popq	%rbp
	ret
	.size	next, .-next
	.type	any, @function
any:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$56, %rsp
	movl	%edi, -52(%rbp)
	call	next
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	shrq	$52, %rax
	movl	-52(%rbp), %edx
	addl	%edx, %edx
	addl	$1, %edx
	movslq	%edx, %rsi
	movl	$0, %edx
	divq	%rsi
	movq	%rdx, %rcx
	movq	%rcx, %rax
	subl	-52(%rbp), %eax
	movl	%eax, -28(%rbp)
	movl	-28(%rbp), %eax
	addl	$1023, %eax
	cltq
	salq	$52, %rax
	movq	%rax, %rdx
	movabsq	$4503599627370495, %rax
	andq	-24(%rbp), %rax
	movq	%rdx, %rbx
	orq	%rax, %rbx
	call	next
	salq	$63, %rax
	orq	%rbx, %rax
	movq	%rax, -40(%rbp)
	leaq	-40(%rbp), %rcx
	leaq	-48(%rbp), %rax
	movl	$8, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcpy@PLT
	movsd	-48(%rbp), %xmm0
	movq	-8(%rbp), %rbx
	leave
	ret
	.size	any, .-any
	.section	.rodata
.LC66:
	.string	"%s(%a) = %a\n"
.LC67:
	.string	"%s(%a, %a) = %a\n"
.LC68:
	.string	"%s(%d, %a) = %a\n"
	.align 8
.LC69:
	.string	"lgamma_r(%a) = %a with sign %d; lgamma gives %a and signgam %d\n"
	.align 8
.LC70:
	.string	"sincos(%a) = %a %a, sincosf %a %a\n"
.LC74:
	.string	"by name %a\n"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$352, %rsp
	movq	$0, -8(%rbp)
	jmp	.L6
.L13:
	movq	$0, -16(%rbp)
	jmp	.L7
.L8:
	movq	-8(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+ones(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-16(%rbp), %rax
	leaq	0(,%rax,8), %rcx
	leaq	edges(%rip), %rax
	movq	(%rcx,%rax), %rax
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rcx
	movq	-16(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-8(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rsi
	leaq	ones(%rip), %rax
	movq	(%rsi,%rax), %rax
	movq	%rcx, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC66(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addq	$1, -16(%rbp)
.L7:
	cmpq	$58, -16(%rbp)
	jbe	.L8
	movl	$0, -20(%rbp)
	jmp	.L9
.L12:
	cmpl	$29, -20(%rbp)
	jg	.L10
	movl	$4, %eax
	jmp	.L11
.L10:
	movl	$40, %eax
.L11:
	movl	%eax, %edi
	call	any
	movq	%xmm0, %rax
	movq	%rax, -296(%rbp)
	movq	-8(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+ones(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-296(%rbp), %rax
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rcx
	movq	-8(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	ones(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	-296(%rbp), %rdx
	movq	%rcx, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC66(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addl	$1, -20(%rbp)
.L9:
	cmpl	$59, -20(%rbp)
	jle	.L12
	addq	$1, -8(%rbp)
.L6:
	cmpq	$27, -8(%rbp)
	jbe	.L13
	movq	$0, -32(%rbp)
	jmp	.L14
.L25:
	movq	$0, -40(%rbp)
	jmp	.L15
.L18:
	movq	$0, -48(%rbp)
	jmp	.L16
.L17:
	movq	-32(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+twos(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-48(%rbp), %rax
	leaq	0(,%rax,8), %rcx
	leaq	edges(%rip), %rax
	movsd	(%rcx,%rax), %xmm0
	movq	-40(%rbp), %rax
	leaq	0(,%rax,8), %rcx
	leaq	edges(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rcx
	movq	-48(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	movq	-40(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-32(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rsi
	leaq	twos(%rip), %rax
	movq	(%rsi,%rax), %rax
	movq	%rcx, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC67(%rip), %rax
	movq	%rax, %rdi
	movl	$3, %eax
	call	printf@PLT
	addq	$3, -48(%rbp)
.L16:
	cmpq	$58, -48(%rbp)
	jbe	.L17
	addq	$3, -40(%rbp)
.L15:
	cmpq	$58, -40(%rbp)
	jbe	.L18
	movl	$0, -52(%rbp)
	jmp	.L19
.L24:
	cmpl	$49, -52(%rbp)
	jg	.L20
	movl	$4, %eax
	jmp	.L21
.L20:
	movl	$40, %eax
.L21:
	movl	%eax, %edi
	call	any
	movq	%xmm0, %rax
	movq	%rax, -280(%rbp)
	cmpl	$49, -52(%rbp)
	jg	.L22
	movl	$4, %eax
	jmp	.L23
.L22:
	movl	$10, %eax
.L23:
	movl	%eax, %edi
	call	any
	movq	%xmm0, %rax
	movq	%rax, -288(%rbp)
	movq	-32(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+twos(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movsd	-288(%rbp), %xmm0
	movq	-280(%rbp), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rcx
	movq	-32(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	twos(%rip), %rax
	movq	(%rdx,%rax), %rax
	movsd	-288(%rbp), %xmm0
	movq	-280(%rbp), %rdx
	movq	%rcx, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC67(%rip), %rax
	movq	%rax, %rdi
	movl	$3, %eax
	call	printf@PLT
	addl	$1, -52(%rbp)
.L19:
	cmpl	$99, -52(%rbp)
	jle	.L24
	addq	$1, -32(%rbp)
.L14:
	cmpq	$2, -32(%rbp)
	jbe	.L25
	movq	$0, -64(%rbp)
	jmp	.L26
.L35:
	movq	$0, -72(%rbp)
	jmp	.L27
.L28:
	movq	-72(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -272(%rbp)
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+onesf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-272(%rbp), %eax
	movd	%eax, %xmm0
	call	*%rdx
	cvtss2sd	%xmm0, %xmm0
	pxor	%xmm6, %xmm6
	cvtss2sd	-272(%rbp), %xmm6
	movq	%xmm6, %rdx
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	onesf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC66(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addq	$1, -72(%rbp)
.L27:
	cmpq	$58, -72(%rbp)
	jbe	.L28
	movq	$0, -80(%rbp)
	jmp	.L29
.L30:
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+onesf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-80(%rbp), %rax
	leaq	0(,%rax,4), %rcx
	leaq	edgesf(%rip), %rax
	movl	(%rcx,%rax), %eax
	movd	%eax, %xmm0
	call	*%rdx
	cvtss2sd	%xmm0, %xmm0
	movq	-80(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	edgesf(%rip), %rax
	movss	(%rdx,%rax), %xmm1
	pxor	%xmm4, %xmm4
	cvtss2sd	%xmm1, %xmm4
	movq	%xmm4, %rdx
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	onesf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC66(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addq	$1, -80(%rbp)
.L29:
	cmpq	$10, -80(%rbp)
	jbe	.L30
	movl	$0, -84(%rbp)
	jmp	.L31
.L34:
	cmpl	$29, -84(%rbp)
	jg	.L32
	movl	$4, %eax
	jmp	.L33
.L32:
	movl	$40, %eax
.L33:
	movl	%eax, %edi
	call	any
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -268(%rbp)
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+onesf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-268(%rbp), %eax
	movd	%eax, %xmm0
	call	*%rdx
	cvtss2sd	%xmm0, %xmm0
	pxor	%xmm3, %xmm3
	cvtss2sd	-268(%rbp), %xmm3
	movq	%xmm3, %rdx
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	onesf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC66(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addl	$1, -84(%rbp)
.L31:
	cmpl	$59, -84(%rbp)
	jle	.L34
	addq	$1, -64(%rbp)
.L26:
	cmpq	$27, -64(%rbp)
	jbe	.L35
	movq	$0, -96(%rbp)
	jmp	.L36
.L47:
	movq	$0, -104(%rbp)
	jmp	.L37
.L40:
	movq	$0, -112(%rbp)
	jmp	.L38
.L39:
	movq	-104(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -260(%rbp)
	movq	-112(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -264(%rbp)
	movq	-96(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+twosf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movss	-264(%rbp), %xmm0
	movl	-260(%rbp), %eax
	movaps	%xmm0, %xmm1
	movd	%eax, %xmm0
	call	*%rdx
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	-264(%rbp), %xmm0
	pxor	%xmm6, %xmm6
	cvtss2sd	-260(%rbp), %xmm6
	movq	%xmm6, %rdx
	movq	-96(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	twosf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm1, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC67(%rip), %rax
	movq	%rax, %rdi
	movl	$3, %eax
	call	printf@PLT
	addq	$3, -112(%rbp)
.L38:
	cmpq	$58, -112(%rbp)
	jbe	.L39
	addq	$3, -104(%rbp)
.L37:
	cmpq	$58, -104(%rbp)
	jbe	.L40
	movl	$0, -116(%rbp)
	jmp	.L41
.L46:
	cmpl	$49, -116(%rbp)
	jg	.L42
	movl	$4, %eax
	jmp	.L43
.L42:
	movl	$40, %eax
.L43:
	movl	%eax, %edi
	call	any
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -252(%rbp)
	cmpl	$49, -116(%rbp)
	jg	.L44
	movl	$4, %eax
	jmp	.L45
.L44:
	movl	$10, %eax
.L45:
	movl	%eax, %edi
	call	any
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -256(%rbp)
	movq	-96(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+twosf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movss	-256(%rbp), %xmm0
	movl	-252(%rbp), %eax
	movaps	%xmm0, %xmm1
	movd	%eax, %xmm0
	call	*%rdx
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	-256(%rbp), %xmm0
	pxor	%xmm2, %xmm2
	cvtss2sd	-252(%rbp), %xmm2
	movq	%xmm2, %rdx
	movq	-96(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	twosf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm1, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC67(%rip), %rax
	movq	%rax, %rdi
	movl	$3, %eax
	call	printf@PLT
	addl	$1, -116(%rbp)
.L41:
	cmpl	$99, -116(%rbp)
	jle	.L46
	addq	$1, -96(%rbp)
.L36:
	cmpq	$2, -96(%rbp)
	jbe	.L47
	movq	$0, -128(%rbp)
	jmp	.L48
.L57:
	movq	$0, -136(%rbp)
	jmp	.L49
.L56:
	movq	$0, -144(%rbp)
	jmp	.L50
.L51:
	movq	-128(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+ints(%rip), %rax
	movq	(%rdx,%rax), %rcx
	movq	-144(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-136(%rbp), %rax
	leaq	0(,%rax,4), %rsi
	leaq	orders(%rip), %rax
	movl	(%rsi,%rax), %eax
	movq	%rdx, %xmm0
	movl	%eax, %edi
	call	*%rcx
	movq	%xmm0, %rsi
	movq	-144(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rcx
	movq	-136(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	orders(%rip), %rax
	movl	(%rdx,%rax), %edx
	movq	-128(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdi
	leaq	ints(%rip), %rax
	movq	(%rdi,%rax), %rax
	movq	%rsi, %xmm1
	movq	%rcx, %xmm0
	movq	%rax, %rsi
	leaq	.LC68(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addq	$1, -144(%rbp)
.L50:
	cmpq	$58, -144(%rbp)
	jbe	.L51
	movl	$0, -148(%rbp)
	jmp	.L52
.L55:
	cmpl	$9, -148(%rbp)
	jg	.L53
	movl	$4, %eax
	jmp	.L54
.L53:
	movl	$8, %eax
.L54:
	movl	%eax, %edi
	call	any
	movq	%xmm0, %rax
	movq	%rax, -248(%rbp)
	movq	-128(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+ints(%rip), %rax
	movq	(%rdx,%rax), %rcx
	movq	-136(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	orders(%rip), %rax
	movl	(%rdx,%rax), %eax
	movq	-248(%rbp), %rdx
	movq	%rdx, %xmm0
	movl	%eax, %edi
	call	*%rcx
	movq	%xmm0, %rsi
	movq	-136(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	orders(%rip), %rax
	movl	(%rdx,%rax), %edx
	movq	-128(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	ints(%rip), %rax
	movq	(%rcx,%rax), %rax
	movq	-248(%rbp), %rcx
	movq	%rsi, %xmm1
	movq	%rcx, %xmm0
	movq	%rax, %rsi
	leaq	.LC68(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addl	$1, -148(%rbp)
.L52:
	cmpl	$19, -148(%rbp)
	jle	.L55
	addq	$1, -136(%rbp)
.L49:
	cmpq	$10, -136(%rbp)
	jbe	.L56
	addq	$1, -128(%rbp)
.L48:
	cmpq	$1, -128(%rbp)
	jbe	.L57
	movq	$0, -160(%rbp)
	jmp	.L58
.L67:
	movq	$0, -168(%rbp)
	jmp	.L59
.L66:
	movq	$0, -176(%rbp)
	jmp	.L60
.L61:
	movq	-176(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -240(%rbp)
	movq	-160(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+intsf(%rip), %rax
	movq	(%rdx,%rax), %rcx
	movq	-168(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	orders(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	-240(%rbp), %edx
	movd	%edx, %xmm0
	movl	%eax, %edi
	call	*%rcx
	cvtss2sd	%xmm0, %xmm0
	pxor	%xmm4, %xmm4
	cvtss2sd	-240(%rbp), %xmm4
	movq	%xmm4, %rcx
	movq	-168(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	orders(%rip), %rax
	movl	(%rdx,%rax), %edx
	movq	-160(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rsi
	leaq	intsf(%rip), %rax
	movq	(%rsi,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rcx, %xmm0
	movq	%rax, %rsi
	leaq	.LC68(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addq	$1, -176(%rbp)
.L60:
	cmpq	$58, -176(%rbp)
	jbe	.L61
	movl	$0, -180(%rbp)
	jmp	.L62
.L65:
	cmpl	$9, -180(%rbp)
	jg	.L63
	movl	$4, %eax
	jmp	.L64
.L63:
	movl	$8, %eax
.L64:
	movl	%eax, %edi
	call	any
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -236(%rbp)
	movq	-160(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+intsf(%rip), %rax
	movq	(%rdx,%rax), %rcx
	movq	-168(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	orders(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	-236(%rbp), %edx
	movd	%edx, %xmm0
	movl	%eax, %edi
	call	*%rcx
	cvtss2sd	%xmm0, %xmm0
	pxor	%xmm7, %xmm7
	cvtss2sd	-236(%rbp), %xmm7
	movq	%xmm7, %rcx
	movq	-168(%rbp), %rax
	leaq	0(,%rax,4), %rdx
	leaq	orders(%rip), %rax
	movl	(%rdx,%rax), %edx
	movq	-160(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rsi
	leaq	intsf(%rip), %rax
	movq	(%rsi,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rcx, %xmm0
	movq	%rax, %rsi
	leaq	.LC68(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addl	$1, -180(%rbp)
.L62:
	cmpl	$19, -180(%rbp)
	jle	.L65
	addq	$1, -168(%rbp)
.L59:
	cmpq	$10, -168(%rbp)
	jbe	.L66
	addq	$1, -160(%rbp)
.L58:
	cmpq	$1, -160(%rbp)
	jbe	.L67
	movq	$0, -192(%rbp)
	jmp	.L68
.L69:
	movl	$7, -300(%rbp)
	movq	-192(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rax
	leaq	-300(%rbp), %rdx
	movq	%rdx, %rdi
	movq	%rax, %xmm0
	call	lgamma_r@PLT
	movq	%xmm0, %rax
	movq	%rax, -224(%rbp)
	movl	$7, signgam(%rip)
	movq	-192(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	%rax, %xmm0
	call	lgamma@PLT
	movq	%xmm0, %rax
	movq	%rax, -232(%rbp)
	movl	signgam(%rip), %edx
	movl	-300(%rbp), %ecx
	movq	-192(%rbp), %rax
	leaq	0(,%rax,8), %rsi
	leaq	edges(%rip), %rax
	movq	(%rsi,%rax), %rax
	movsd	-232(%rbp), %xmm1
	movsd	-224(%rbp), %xmm0
	movapd	%xmm1, %xmm2
	movl	%ecx, %esi
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	leaq	.LC69(%rip), %rax
	movq	%rax, %rdi
	movl	$3, %eax
	call	printf@PLT
	movq	-192(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rax
	leaq	-320(%rbp), %rcx
	leaq	-312(%rbp), %rdx
	movq	%rcx, %rsi
	movq	%rdx, %rdi
	movq	%rax, %xmm0
	call	sincos@PLT
	movq	-192(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	pxor	%xmm3, %xmm3
	cvtsd2ss	%xmm0, %xmm3
	movd	%xmm3, %eax
	leaq	-328(%rbp), %rcx
	leaq	-324(%rbp), %rdx
	movq	%rcx, %rsi
	movq	%rdx, %rdi
	movd	%eax, %xmm0
	call	sincosf@PLT
	movss	-328(%rbp), %xmm0
	pxor	%xmm3, %xmm3
	cvtss2sd	%xmm0, %xmm3
	movss	-324(%rbp), %xmm0
	pxor	%xmm2, %xmm2
	cvtss2sd	%xmm0, %xmm2
	movsd	-320(%rbp), %xmm1
	movsd	-312(%rbp), %xmm0
	movq	-192(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movq	(%rdx,%rax), %rax
	movapd	%xmm3, %xmm4
	movapd	%xmm2, %xmm3
	movapd	%xmm1, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	leaq	.LC70(%rip), %rax
	movq	%rax, %rdi
	movl	$5, %eax
	call	printf@PLT
	addq	$1, -192(%rbp)
.L68:
	cmpq	$58, -192(%rbp)
	jbe	.L69
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -200(%rbp)
	movl	$0, -204(%rbp)
	jmp	.L70
.L71:
	movl	$3, %edi
	call	any
	movq	%xmm0, %rax
	movq	%rax, -216(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	sin@PLT
	movsd	%xmm0, -344(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	cos@PLT
	movapd	%xmm0, %xmm6
	mulsd	-344(%rbp), %xmm6
	movsd	%xmm6, -344(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	exp@PLT
	movsd	%xmm0, -352(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	fabs@PLT
	movsd	.LC72(%rip), %xmm1
	movapd	%xmm0, %xmm7
	addsd	%xmm1, %xmm7
	movq	%xmm7, %rax
	movq	%rax, %xmm0
	call	log@PLT
	mulsd	-352(%rbp), %xmm0
	addsd	-344(%rbp), %xmm0
	movsd	%xmm0, -344(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	fabs@PLT
	movq	%xmm0, %rax
	movsd	.LC73(%rip), %xmm0
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	pow@PLT
	addsd	-344(%rbp), %xmm0
	movsd	%xmm0, -344(%rbp)
	movsd	.LC72(%rip), %xmm0
	movq	-216(%rbp), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	atan2@PLT
	movsd	-344(%rbp), %xmm5
	subsd	%xmm0, %xmm5
	movsd	%xmm5, -344(%rbp)
	pxor	%xmm6, %xmm6
	cvtsd2ss	-216(%rbp), %xmm6
	movd	%xmm6, %eax
	movd	%eax, %xmm0
	call	sinf@PLT
	cvtss2sd	%xmm0, %xmm0
	addsd	-344(%rbp), %xmm0
	movsd	%xmm0, -344(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	erf@PLT
	movsd	%xmm0, -352(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	fabs@PLT
	movsd	.LC72(%rip), %xmm1
	movapd	%xmm0, %xmm4
	addsd	%xmm1, %xmm4
	movq	%xmm4, %rax
	movq	%rax, %xmm0
	call	tgamma@PLT
	mulsd	-352(%rbp), %xmm0
	movapd	%xmm0, %xmm7
	addsd	-344(%rbp), %xmm7
	movsd	%xmm7, -344(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	j0@PLT
	addsd	-344(%rbp), %xmm0
	movsd	%xmm0, -344(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	movl	$3, %edi
	call	jn@PLT
	movapd	%xmm0, %xmm5
	addsd	-344(%rbp), %xmm5
	movsd	%xmm5, -344(%rbp)
	movq	-216(%rbp), %rax
	movq	%rax, %xmm0
	call	lgamma@PLT
	addsd	-344(%rbp), %xmm0
	movsd	-200(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -200(%rbp)
	addl	$1, -204(%rbp)
.L70:
	cmpl	$39, -204(%rbp)
	jle	.L71
	movq	-200(%rbp), %rax
	movq	%rax, %xmm0
	leaq	.LC74(%rip), %rax
	movq	%rax, %rdi
	movl	$1, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	ret
	.size	main, .-main
	.section	.rodata
	.align 8
.LC72:
	.long	0
	.long	1072693248
	.align 8
.LC73:
	.long	0
	.long	1071644672
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

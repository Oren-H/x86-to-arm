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
	.section	.data.rel.ro,"aw"
	.align 32
	.type	ones, @object
	.size	ones, 320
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
	.section	.rodata
.LC20:
	.string	"atan2"
.LC21:
	.string	"pow"
.LC22:
	.string	"hypot"
	.section	.data.rel.ro
	.align 32
	.type	twos, @object
	.size	twos, 48
twos:
	.quad	.LC20
	.quad	atan2
	.quad	.LC21
	.quad	pow
	.quad	.LC22
	.quad	hypot
	.section	.rodata
.LC23:
	.string	"sinf"
.LC24:
	.string	"cosf"
.LC25:
	.string	"tanf"
.LC26:
	.string	"asinf"
.LC27:
	.string	"acosf"
.LC28:
	.string	"atanf"
.LC29:
	.string	"sinhf"
.LC30:
	.string	"coshf"
.LC31:
	.string	"tanhf"
.LC32:
	.string	"asinhf"
.LC33:
	.string	"acoshf"
.LC34:
	.string	"atanhf"
.LC35:
	.string	"expf"
.LC36:
	.string	"exp2f"
.LC37:
	.string	"expm1f"
.LC38:
	.string	"logf"
.LC39:
	.string	"log2f"
.LC40:
	.string	"log10f"
.LC41:
	.string	"log1pf"
.LC42:
	.string	"cbrtf"
	.section	.data.rel.ro
	.align 32
	.type	onesf, @object
	.size	onesf, 320
onesf:
	.quad	.LC23
	.quad	sinf
	.quad	.LC24
	.quad	cosf
	.quad	.LC25
	.quad	tanf
	.quad	.LC26
	.quad	asinf
	.quad	.LC27
	.quad	acosf
	.quad	.LC28
	.quad	atanf
	.quad	.LC29
	.quad	sinhf
	.quad	.LC30
	.quad	coshf
	.quad	.LC31
	.quad	tanhf
	.quad	.LC32
	.quad	asinhf
	.quad	.LC33
	.quad	acoshf
	.quad	.LC34
	.quad	atanhf
	.quad	.LC35
	.quad	expf
	.quad	.LC36
	.quad	exp2f
	.quad	.LC37
	.quad	expm1f
	.quad	.LC38
	.quad	logf
	.quad	.LC39
	.quad	log2f
	.quad	.LC40
	.quad	log10f
	.quad	.LC41
	.quad	log1pf
	.quad	.LC42
	.quad	cbrtf
	.section	.rodata
.LC43:
	.string	"atan2f"
.LC44:
	.string	"powf"
.LC45:
	.string	"hypotf"
	.section	.data.rel.ro
	.align 32
	.type	twosf, @object
	.size	twosf, 48
twosf:
	.quad	.LC43
	.quad	atan2f
	.quad	.LC44
	.quad	powf
	.quad	.LC45
	.quad	hypotf
	.section	.rodata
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
.LC46:
	.string	"%s(%a) = %a\n"
.LC47:
	.string	"%s(%a, %a) = %a\n"
.LC51:
	.string	"by name %a\n"
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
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
	leaq	.LC46(%rip), %rax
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
	movq	%rax, -192(%rbp)
	movq	-8(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+ones(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	-192(%rbp), %rax
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rcx
	movq	-8(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	ones(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	-192(%rbp), %rdx
	movq	%rcx, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC46(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addl	$1, -20(%rbp)
.L9:
	cmpl	$59, -20(%rbp)
	jle	.L12
	addq	$1, -8(%rbp)
.L6:
	cmpq	$19, -8(%rbp)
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
	leaq	.LC47(%rip), %rax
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
	movq	%rax, -176(%rbp)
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
	movq	%rax, -184(%rbp)
	movq	-32(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+twos(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movsd	-184(%rbp), %xmm0
	movq	-176(%rbp), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	*%rdx
	movq	%xmm0, %rcx
	movq	-32(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	twos(%rip), %rax
	movq	(%rdx,%rax), %rax
	movsd	-184(%rbp), %xmm0
	movq	-176(%rbp), %rdx
	movq	%rcx, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC47(%rip), %rax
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
	movss	%xmm0, -168(%rbp)
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+onesf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-168(%rbp), %eax
	movd	%eax, %xmm0
	call	*%rdx
	cvtss2sd	%xmm0, %xmm0
	pxor	%xmm7, %xmm7
	cvtss2sd	-168(%rbp), %xmm7
	movq	%xmm7, %rdx
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	onesf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC46(%rip), %rax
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
	pxor	%xmm6, %xmm6
	cvtss2sd	%xmm1, %xmm6
	movq	%xmm6, %rdx
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	onesf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC46(%rip), %rax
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
	movss	%xmm0, -164(%rbp)
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+onesf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-164(%rbp), %eax
	movd	%eax, %xmm0
	call	*%rdx
	cvtss2sd	%xmm0, %xmm0
	pxor	%xmm7, %xmm7
	cvtss2sd	-164(%rbp), %xmm7
	movq	%xmm7, %rdx
	movq	-64(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	onesf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC46(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addl	$1, -84(%rbp)
.L31:
	cmpl	$59, -84(%rbp)
	jle	.L34
	addq	$1, -64(%rbp)
.L26:
	cmpq	$19, -64(%rbp)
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
	movss	%xmm0, -156(%rbp)
	movq	-112(%rbp), %rax
	leaq	0(,%rax,8), %rdx
	leaq	edges(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, -160(%rbp)
	movq	-96(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+twosf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movss	-160(%rbp), %xmm0
	movl	-156(%rbp), %eax
	movaps	%xmm0, %xmm1
	movd	%eax, %xmm0
	call	*%rdx
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	-160(%rbp), %xmm0
	pxor	%xmm5, %xmm5
	cvtss2sd	-156(%rbp), %xmm5
	movq	%xmm5, %rdx
	movq	-96(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rcx
	leaq	twosf(%rip), %rax
	movq	(%rcx,%rax), %rax
	movapd	%xmm1, %xmm2
	movapd	%xmm0, %xmm1
	movq	%rdx, %xmm0
	movq	%rax, %rsi
	leaq	.LC47(%rip), %rax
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
	movss	%xmm0, -148(%rbp)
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
	movss	%xmm0, -152(%rbp)
	movq	-96(%rbp), %rax
	salq	$4, %rax
	movq	%rax, %rdx
	leaq	8+twosf(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movss	-152(%rbp), %xmm0
	movl	-148(%rbp), %eax
	movaps	%xmm0, %xmm1
	movd	%eax, %xmm0
	call	*%rdx
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm0, %xmm1
	pxor	%xmm0, %xmm0
	cvtss2sd	-152(%rbp), %xmm0
	pxor	%xmm2, %xmm2
	cvtss2sd	-148(%rbp), %xmm2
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
	leaq	.LC47(%rip), %rax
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
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -128(%rbp)
	movl	$0, -132(%rbp)
	jmp	.L48
.L49:
	movl	$3, %edi
	call	any
	movq	%xmm0, %rax
	movq	%rax, -144(%rbp)
	movq	-144(%rbp), %rax
	movq	%rax, %xmm0
	call	sin@PLT
	movsd	%xmm0, -200(%rbp)
	movq	-144(%rbp), %rax
	movq	%rax, %xmm0
	call	cos@PLT
	movapd	%xmm0, %xmm4
	mulsd	-200(%rbp), %xmm4
	movsd	%xmm4, -200(%rbp)
	movq	-144(%rbp), %rax
	movq	%rax, %xmm0
	call	exp@PLT
	movsd	%xmm0, -208(%rbp)
	movq	-144(%rbp), %rax
	movq	%rax, %xmm0
	call	fabs@PLT
	movsd	.LC49(%rip), %xmm1
	movapd	%xmm0, %xmm5
	addsd	%xmm1, %xmm5
	movq	%xmm5, %rax
	movq	%rax, %xmm0
	call	log@PLT
	mulsd	-208(%rbp), %xmm0
	addsd	-200(%rbp), %xmm0
	movsd	%xmm0, -200(%rbp)
	movq	-144(%rbp), %rax
	movq	%rax, %xmm0
	call	fabs@PLT
	movq	%xmm0, %rax
	movsd	.LC50(%rip), %xmm0
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	pow@PLT
	addsd	-200(%rbp), %xmm0
	movsd	%xmm0, -200(%rbp)
	movsd	.LC49(%rip), %xmm0
	movq	-144(%rbp), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	atan2@PLT
	movsd	-200(%rbp), %xmm3
	subsd	%xmm0, %xmm3
	movsd	%xmm3, -200(%rbp)
	pxor	%xmm4, %xmm4
	cvtsd2ss	-144(%rbp), %xmm4
	movd	%xmm4, %eax
	movd	%eax, %xmm0
	call	sinf@PLT
	cvtss2sd	%xmm0, %xmm0
	addsd	-200(%rbp), %xmm0
	movsd	-128(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -128(%rbp)
	addl	$1, -132(%rbp)
.L48:
	cmpl	$39, -132(%rbp)
	jle	.L49
	movq	-128(%rbp), %rax
	movq	%rax, %xmm0
	leaq	.LC51(%rip), %rax
	movq	%rax, %rdi
	movl	$1, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	ret
	.size	main, .-main
	.section	.rodata
	.align 8
.LC49:
	.long	0
	.long	1072693248
	.align 8
.LC50:
	.long	0
	.long	1071644672
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

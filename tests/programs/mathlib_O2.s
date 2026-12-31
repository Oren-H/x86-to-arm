	.file	"mathlib.c"
	.text
	.p2align 4
	.type	any, @function
any:
	movq	state(%rip), %rcx
	leal	1(%rdi,%rdi), %r8d
	movabsq	$6364136223846793005, %rdx
	movabsq	$1442695040888963407, %rax
	movslq	%r8d, %r8
	imulq	%rdx, %rcx
	addq	%rax, %rcx
	movq	%rcx, %rsi
	shrq	$29, %rsi
	xorq	%rcx, %rsi
	imulq	%rdx, %rcx
	xorl	%edx, %edx
	addq	%rax, %rcx
	movq	%rsi, %rax
	shrq	$52, %rax
	movq	%rcx, state(%rip)
	divq	%r8
	movq	%rcx, %rax
	shrq	$29, %rax
	xorq	%rcx, %rax
	movabsq	$4503599627370495, %rcx
	salq	$63, %rax
	andq	%rcx, %rsi
	orq	%rsi, %rax
	subl	%edi, %edx
	addl	$1023, %edx
	salq	$52, %rdx
	orq	%rax, %rdx
	movq	%rdx, %xmm0
	ret
	.size	any, .-any
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"%s(%a) = %a\n"
.LC2:
	.string	"%s(%a, %a) = %a\n"
.LC5:
	.string	"by name %a\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	leaq	ones(%rip), %r13
	pushq	%r12
	leaq	320(%r13), %r15
	pushq	%rbp
	pushq	%rbx
	leaq	.LC1(%rip), %rbx
	subq	$40, %rsp
	.p2align 4,,10
	.p2align 3
.L4:
	leaq	edges(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L5:
	movsd	(%r14), %xmm2
	movq	8(%r13), %rbp
	addq	$8, %r14
	movapd	%xmm2, %xmm0
	movsd	%xmm2, (%rsp)
	call	*%rbp
	movq	0(%r13), %r12
	movsd	(%rsp), %xmm2
	movq	%rbx, %rsi
	movapd	%xmm0, %xmm1
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	movq	%r12, %rdx
	call	__printf_chk@PLT
	leaq	472+edges(%rip), %rax
	cmpq	%rax, %r14
	jne	.L5
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L8:
	cmpl	$29, %r14d
	jle	.L6
	movl	$40, %edi
	addl	$1, %r14d
	call	any
	movsd	%xmm0, (%rsp)
	call	*%rbp
	movsd	(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movapd	%xmm0, %xmm1
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	call	__printf_chk@PLT
	cmpl	$60, %r14d
	jne	.L8
	addq	$16, %r13
	cmpq	%r15, %r13
	jne	.L4
	leaq	edges(%rip), %rax
	leaq	twos(%rip), %r15
	leaq	480(%rax), %r13
.L9:
	leaq	edges(%rip), %rax
	movq	%rax, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L16:
	leaq	edges(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L10:
	movq	16(%rsp), %rax
	movsd	(%r14), %xmm1
	addq	$24, %r14
	movq	8(%r15), %rbp
	movsd	(%rax), %xmm3
	movsd	%xmm1, 8(%rsp)
	movapd	%xmm3, %xmm0
	movsd	%xmm3, (%rsp)
	call	*%rbp
	movq	(%r15), %r12
	movsd	(%rsp), %xmm3
	movl	$2, %edi
	movsd	8(%rsp), %xmm1
	movapd	%xmm0, %xmm2
	movl	$3, %eax
	leaq	.LC2(%rip), %rsi
	movapd	%xmm3, %xmm0
	movq	%r12, %rdx
	call	__printf_chk@PLT
	cmpq	%r13, %r14
	jne	.L10
	addq	$24, 16(%rsp)
	movq	16(%rsp), %rax
	cmpq	%r13, %rax
	jne	.L16
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L11:
	cmpl	$49, %r14d
	jg	.L12
.L48:
	movl	$4, %edi
	addl	$1, %r14d
	call	any
	movsd	%xmm0, (%rsp)
	call	any
	movapd	%xmm0, %xmm1
	movsd	%xmm0, 8(%rsp)
	movsd	(%rsp), %xmm0
	call	*%rbp
	movsd	8(%rsp), %xmm1
	movq	%r12, %rdx
	movl	$2, %edi
	movapd	%xmm0, %xmm2
	movsd	(%rsp), %xmm0
	leaq	.LC2(%rip), %rsi
	movl	$3, %eax
	call	__printf_chk@PLT
	cmpl	$49, %r14d
	jle	.L48
.L12:
	movl	$40, %edi
	addl	$1, %r14d
	call	any
	movl	$10, %edi
	movsd	%xmm0, (%rsp)
	call	any
	movapd	%xmm0, %xmm1
	movsd	%xmm0, 8(%rsp)
	movsd	(%rsp), %xmm0
	call	*%rbp
	movsd	8(%rsp), %xmm1
	movq	%r12, %rdx
	movl	$2, %edi
	movapd	%xmm0, %xmm2
	movsd	(%rsp), %xmm0
	leaq	.LC2(%rip), %rsi
	movl	$3, %eax
	call	__printf_chk@PLT
	cmpl	$100, %r14d
	jne	.L11
	addq	$16, %r15
	leaq	48+twos(%rip), %rax
	cmpq	%rax, %r15
	jne	.L9
	leaq	onesf(%rip), %r15
	.p2align 4,,10
	.p2align 3
.L22:
	leaq	edges(%rip), %rcx
	.p2align 4,,10
	.p2align 3
.L17:
	pxor	%xmm2, %xmm2
	movq	%rcx, 8(%rsp)
	movq	8(%r15), %rbp
	cvtsd2ss	(%rcx), %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, (%rsp)
	call	*%rbp
	movq	(%r15), %r12
	movss	(%rsp), %xmm2
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	movq	%r12, %rdx
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	movq	8(%rsp), %rcx
	leaq	472+edges(%rip), %rax
	addq	$8, %rcx
	cmpq	%rax, %rcx
	jne	.L17
	leaq	edgesf(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L18:
	movss	(%r14), %xmm2
	addq	$4, %r14
	movaps	%xmm2, %xmm0
	movss	%xmm2, (%rsp)
	call	*%rbp
	movss	(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	leaq	44+edgesf(%rip), %rax
	cmpq	%r14, %rax
	jne	.L18
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L21:
	cmpl	$29, %r14d
	jle	.L19
	movl	$40, %edi
	pxor	%xmm2, %xmm2
	addl	$1, %r14d
	call	any
	cvtsd2ss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, (%rsp)
	call	*%rbp
	movss	(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpl	$60, %r14d
	jne	.L21
	addq	$16, %r15
	leaq	320+onesf(%rip), %rax
	cmpq	%rax, %r15
	jne	.L22
	leaq	twosf(%rip), %r12
.L23:
	leaq	24+edges(%rip), %r14
	pxor	%xmm0, %xmm0
	.p2align 4,,10
	.p2align 3
.L30:
	pxor	%xmm4, %xmm4
	pxor	%xmm5, %xmm5
	leaq	edges(%rip), %r15
	cvtsd2ss	%xmm0, %xmm4
	cvtss2sd	%xmm4, %xmm5
	movss	%xmm4, 8(%rsp)
	movsd	%xmm5, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L24:
	pxor	%xmm1, %xmm1
	movq	8(%r12), %rbx
	movss	8(%rsp), %xmm0
	addq	$24, %r15
	cvtsd2ss	-24(%r15), %xmm1
	movss	%xmm1, (%rsp)
	call	*%rbx
	movq	(%r12), %rbp
	pxor	%xmm2, %xmm2
	movss	(%rsp), %xmm1
	cvtss2sd	%xmm0, %xmm2
	movsd	16(%rsp), %xmm0
	movl	$2, %edi
	leaq	.LC2(%rip), %rsi
	movq	%rbp, %rdx
	movl	$3, %eax
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpq	%r13, %r15
	jne	.L24
	cmpq	%r13, %r14
	je	.L34
	movsd	(%r14), %xmm0
	addq	$24, %r14
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L19:
	movl	$4, %edi
	pxor	%xmm2, %xmm2
	addl	$1, %r14d
	call	any
	cvtsd2ss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	movss	%xmm2, (%rsp)
	call	*%rbp
	movss	(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movaps	%xmm0, %xmm1
	movl	$2, %edi
	pxor	%xmm0, %xmm0
	movl	$2, %eax
	cvtss2sd	%xmm2, %xmm0
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L6:
	movl	$4, %edi
	addl	$1, %r14d
	call	any
	movsd	%xmm0, (%rsp)
	call	*%rbp
	movsd	(%rsp), %xmm2
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movapd	%xmm0, %xmm1
	movl	$2, %edi
	movl	$2, %eax
	movapd	%xmm2, %xmm0
	call	__printf_chk@PLT
	jmp	.L8
.L34:
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L25:
	cmpl	$49, %r14d
	jle	.L26
	movl	$40, %edi
	pxor	%xmm4, %xmm4
	pxor	%xmm1, %xmm1
	addl	$1, %r14d
	call	any
	movl	$10, %edi
	cvtsd2ss	%xmm0, %xmm4
	call	any
	movd	%xmm4, %r15d
	cvtsd2ss	%xmm0, %xmm1
	movaps	%xmm4, %xmm0
	movss	%xmm1, (%rsp)
	call	*%rbx
	movss	(%rsp), %xmm1
	movd	%r15d, %xmm5
	movq	%rbp, %rdx
	movaps	%xmm0, %xmm2
	leaq	.LC2(%rip), %rsi
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movl	$3, %eax
	cvtss2sd	%xmm5, %xmm0
	cvtss2sd	%xmm2, %xmm2
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	cmpl	$100, %r14d
	jne	.L25
	addq	$16, %r12
	leaq	48+twosf(%rip), %rax
	cmpq	%rax, %r12
	jne	.L23
	movq	$0x000000000, (%rsp)
	movl	$40, %r12d
	.p2align 4,,10
	.p2align 3
.L29:
	movl	$3, %edi
	call	any
	movq	%xmm0, %rbx
	call	sin@PLT
	movsd	%xmm0, 8(%rsp)
	movq	%rbx, %xmm0
	call	cos@PLT
	movsd	8(%rsp), %xmm6
	mulsd	%xmm0, %xmm6
	movq	%rbx, %xmm0
	movsd	%xmm6, 8(%rsp)
	call	exp@PLT
	movsd	%xmm0, 16(%rsp)
	movq	%rbx, %xmm0
	call	fabs@PLT
	movsd	.LC3(%rip), %xmm7
	movsd	%xmm0, 24(%rsp)
	addsd	%xmm0, %xmm7
	movapd	%xmm7, %xmm0
	call	log@PLT
	mulsd	16(%rsp), %xmm0
	movsd	24(%rsp), %xmm2
	addsd	8(%rsp), %xmm0
	movsd	.LC4(%rip), %xmm1
	movsd	%xmm0, 8(%rsp)
	movapd	%xmm2, %xmm0
	call	pow@PLT
	movsd	8(%rsp), %xmm5
	movsd	.LC3(%rip), %xmm1
	addsd	%xmm0, %xmm5
	movq	%rbx, %xmm0
	movq	%xmm5, %rbp
	call	atan2@PLT
	movq	%rbp, %xmm6
	movq	%rbx, %xmm7
	subsd	%xmm0, %xmm6
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm7, %xmm0
	movsd	%xmm6, 8(%rsp)
	call	sinf@PLT
	cvtss2sd	%xmm0, %xmm0
	addsd	8(%rsp), %xmm0
	addsd	(%rsp), %xmm0
	movsd	%xmm0, (%rsp)
	subl	$1, %r12d
	jne	.L29
	movsd	(%rsp), %xmm0
	movl	$2, %edi
	movl	$1, %eax
	leaq	.LC5(%rip), %rsi
	call	__printf_chk@PLT
	addq	$40, %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L26:
	movl	$4, %edi
	pxor	%xmm6, %xmm6
	pxor	%xmm1, %xmm1
	addl	$1, %r14d
	call	any
	cvtsd2ss	%xmm0, %xmm6
	call	any
	movd	%xmm6, %r15d
	cvtsd2ss	%xmm0, %xmm1
	movaps	%xmm6, %xmm0
	movss	%xmm1, (%rsp)
	call	*%rbx
	movss	(%rsp), %xmm1
	movd	%r15d, %xmm7
	movq	%rbp, %rdx
	movaps	%xmm0, %xmm2
	leaq	.LC2(%rip), %rsi
	pxor	%xmm0, %xmm0
	movl	$2, %edi
	movl	$3, %eax
	cvtss2sd	%xmm7, %xmm0
	cvtss2sd	%xmm2, %xmm2
	cvtss2sd	%xmm1, %xmm1
	call	__printf_chk@PLT
	jmp	.L25
	.size	main, .-main
	.data
	.align 8
	.type	state, @object
	.size	state, 8
state:
	.quad	-7046029254386353131
	.section	.rodata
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
	.section	.rodata.str1.1
.LC6:
	.string	"atan2f"
.LC7:
	.string	"powf"
.LC8:
	.string	"hypotf"
	.section	.data.rel.ro,"aw"
	.align 32
	.type	twosf, @object
	.size	twosf, 48
twosf:
	.quad	.LC6
	.quad	atan2f
	.quad	.LC7
	.quad	powf
	.quad	.LC8
	.quad	hypotf
	.section	.rodata.str1.1
.LC9:
	.string	"sinf"
.LC10:
	.string	"cosf"
.LC11:
	.string	"tanf"
.LC12:
	.string	"asinf"
.LC13:
	.string	"acosf"
.LC14:
	.string	"atanf"
.LC15:
	.string	"sinhf"
.LC16:
	.string	"coshf"
.LC17:
	.string	"tanhf"
.LC18:
	.string	"asinhf"
.LC19:
	.string	"acoshf"
.LC20:
	.string	"atanhf"
.LC21:
	.string	"expf"
.LC22:
	.string	"exp2f"
.LC23:
	.string	"expm1f"
.LC24:
	.string	"logf"
.LC25:
	.string	"log2f"
.LC26:
	.string	"log10f"
.LC27:
	.string	"log1pf"
.LC28:
	.string	"cbrtf"
	.section	.data.rel.ro
	.align 32
	.type	onesf, @object
	.size	onesf, 320
onesf:
	.quad	.LC9
	.quad	sinf
	.quad	.LC10
	.quad	cosf
	.quad	.LC11
	.quad	tanf
	.quad	.LC12
	.quad	asinf
	.quad	.LC13
	.quad	acosf
	.quad	.LC14
	.quad	atanf
	.quad	.LC15
	.quad	sinhf
	.quad	.LC16
	.quad	coshf
	.quad	.LC17
	.quad	tanhf
	.quad	.LC18
	.quad	asinhf
	.quad	.LC19
	.quad	acoshf
	.quad	.LC20
	.quad	atanhf
	.quad	.LC21
	.quad	expf
	.quad	.LC22
	.quad	exp2f
	.quad	.LC23
	.quad	expm1f
	.quad	.LC24
	.quad	logf
	.quad	.LC25
	.quad	log2f
	.quad	.LC26
	.quad	log10f
	.quad	.LC27
	.quad	log1pf
	.quad	.LC28
	.quad	cbrtf
	.section	.rodata.str1.1
.LC29:
	.string	"atan2"
.LC30:
	.string	"pow"
.LC31:
	.string	"hypot"
	.section	.data.rel.ro
	.align 32
	.type	twos, @object
	.size	twos, 48
twos:
	.quad	.LC29
	.quad	atan2
	.quad	.LC30
	.quad	pow
	.quad	.LC31
	.quad	hypot
	.section	.rodata.str1.1
.LC32:
	.string	"sin"
.LC33:
	.string	"cos"
.LC34:
	.string	"tan"
.LC35:
	.string	"asin"
.LC36:
	.string	"acos"
.LC37:
	.string	"atan"
.LC38:
	.string	"sinh"
.LC39:
	.string	"cosh"
.LC40:
	.string	"tanh"
.LC41:
	.string	"asinh"
.LC42:
	.string	"acosh"
.LC43:
	.string	"atanh"
.LC44:
	.string	"exp"
.LC45:
	.string	"exp2"
.LC46:
	.string	"expm1"
.LC47:
	.string	"log"
.LC48:
	.string	"log2"
.LC49:
	.string	"log10"
.LC50:
	.string	"log1p"
.LC51:
	.string	"cbrt"
	.section	.data.rel.ro
	.align 32
	.type	ones, @object
	.size	ones, 320
ones:
	.quad	.LC32
	.quad	sin
	.quad	.LC33
	.quad	cos
	.quad	.LC34
	.quad	tan
	.quad	.LC35
	.quad	asin
	.quad	.LC36
	.quad	acos
	.quad	.LC37
	.quad	atan
	.quad	.LC38
	.quad	sinh
	.quad	.LC39
	.quad	cosh
	.quad	.LC40
	.quad	tanh
	.quad	.LC41
	.quad	asinh
	.quad	.LC42
	.quad	acosh
	.quad	.LC43
	.quad	atanh
	.quad	.LC44
	.quad	exp
	.quad	.LC45
	.quad	exp2
	.quad	.LC46
	.quad	expm1
	.quad	.LC47
	.quad	log
	.quad	.LC48
	.quad	log2
	.quad	.LC49
	.quad	log10
	.quad	.LC50
	.quad	log1p
	.quad	.LC51
	.quad	cbrt
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC4:
	.long	0
	.long	1071644672
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

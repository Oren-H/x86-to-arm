	.file	"j1f.c"
	.text
	.p2align 4
	.type	common, @function
common:
	pushq	%r12
	movl	%esi, %r12d
	pushq	%rbp
	movl	%edi, %ebp
	pushq	%rbx
	movl	%edx, %ebx
	subq	$48, %rsp
	leaq	44(%rsp), %rdi
	leaq	40(%rsp), %rsi
	movss	%xmm0, 8(%rsp)
	call	sincosf@PLT
	pxor	%xmm6, %xmm6
	testl	%r12d, %r12d
	movss	40(%rsp), %xmm3
	movss	8(%rsp), %xmm1
	cvtss2sd	44(%rsp), %xmm6
	je	.L2
	xorpd	.LC91(%rip), %xmm6
.L2:
	movapd	%xmm6, %xmm2
	cvtss2sd	%xmm3, %xmm3
	movsd	%xmm6, 16(%rsp)
	subsd	%xmm3, %xmm2
	movsd	%xmm3, 8(%rsp)
	cmpl	$2130706431, %ebp
	ja	.L3
	movaps	%xmm1, %xmm0
	movsd	%xmm2, 32(%rsp)
	addss	%xmm1, %xmm0
	movss	%xmm1, 28(%rsp)
	call	cosf@PLT
	movsd	16(%rsp), %xmm6
	pxor	%xmm4, %xmm4
	movsd	8(%rsp), %xmm3
	movss	28(%rsp), %xmm1
	movsd	32(%rsp), %xmm2
	cvtss2sd	%xmm0, %xmm0
	movapd	%xmm6, %xmm5
	mulsd	%xmm3, %xmm5
	comisd	%xmm4, %xmm5
	jbe	.L27
	xorpd	.LC91(%rip), %xmm6
	movapd	%xmm0, %xmm2
	subsd	%xmm3, %xmm6
	divsd	%xmm6, %xmm2
.L6:
	cmpl	$1484783615, %ebp
	ja	.L3
	testl	%r12d, %r12d
	je	.L7
	xorpd	.LC91(%rip), %xmm6
.L7:
	movd	%xmm1, %edx
	andl	$2147483647, %edx
	cmpl	$1090519039, %edx
	jbe	.L30
	movss	.LC9(%rip), %xmm7
	pxor	%xmm14, %xmm14
	movss	.LC0(%rip), %xmm10
	movss	.LC1(%rip), %xmm13
	movss	.LC2(%rip), %xmm12
	movss	.LC3(%rip), %xmm11
	movss	.LC5(%rip), %xmm4
	movss	%xmm7, 8(%rsp)
	movss	.LC6(%rip), %xmm3
	movss	.LC4(%rip), %xmm9
	movss	.LC7(%rip), %xmm0
	movss	.LC8(%rip), %xmm15
.L8:
	movss	.LC93(%rip), %xmm8
	movaps	%xmm1, %xmm5
	mulss	%xmm1, %xmm5
	movaps	%xmm8, %xmm7
	divss	%xmm5, %xmm7
	mulss	%xmm7, %xmm9
	movaps	%xmm9, %xmm5
	addss	%xmm4, %xmm5
	mulss	%xmm7, %xmm5
	movaps	%xmm5, %xmm4
	addss	%xmm3, %xmm4
	mulss	%xmm7, %xmm4
	addss	%xmm0, %xmm4
	movaps	%xmm4, %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm15, %xmm3
	movaps	%xmm3, %xmm0
	movaps	%xmm10, %xmm3
	mulss	%xmm7, %xmm3
	mulss	%xmm7, %xmm0
	addss	%xmm13, %xmm3
	addss	%xmm14, %xmm0
	mulss	%xmm7, %xmm3
	addss	%xmm12, %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm11, %xmm3
	mulss	%xmm7, %xmm3
	addss	8(%rsp), %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm8, %xmm3
	divss	%xmm3, %xmm0
	addss	%xmm8, %xmm0
	cvtss2sd	%xmm0, %xmm0
	mulsd	%xmm2, %xmm0
	movapd	%xmm0, %xmm9
	cmpl	$1090519039, %edx
	ja	.L14
	cmpl	$1083274218, %edx
	ja	.L15
	cmpl	$1077336342, %edx
	jbe	.L31
	movss	.LC71(%rip), %xmm5
	movss	.LC77(%rip), %xmm4
	movss	.LC67(%rip), %xmm10
	movss	.LC68(%rip), %xmm13
	movss	%xmm5, 16(%rsp)
	movss	.LC73(%rip), %xmm3
	movss	.LC69(%rip), %xmm12
	movss	.LC70(%rip), %xmm11
	movss	.LC72(%rip), %xmm5
	movss	%xmm4, 8(%rsp)
	movss	.LC74(%rip), %xmm2
	movss	.LC75(%rip), %xmm0
	movss	.LC76(%rip), %xmm15
	movss	.LC78(%rip), %xmm14
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L14:
	movss	.LC48(%rip), %xmm5
	pxor	%xmm14, %xmm14
	movss	.LC54(%rip), %xmm4
	movss	.LC44(%rip), %xmm10
	movss	.LC45(%rip), %xmm13
	movss	%xmm5, 16(%rsp)
	movss	.LC50(%rip), %xmm3
	movss	.LC46(%rip), %xmm12
	movss	.LC47(%rip), %xmm11
	movss	.LC49(%rip), %xmm5
	movss	%xmm4, 8(%rsp)
	movss	.LC51(%rip), %xmm2
	movss	.LC52(%rip), %xmm0
	movss	.LC53(%rip), %xmm15
.L9:
	mulss	%xmm7, %xmm5
	movaps	%xmm5, %xmm4
	addss	%xmm3, %xmm4
	mulss	%xmm7, %xmm4
	addss	%xmm2, %xmm4
	movaps	%xmm4, %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm0, %xmm3
	movaps	%xmm3, %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm15, %xmm2
	movaps	%xmm2, %xmm0
	movaps	%xmm10, %xmm2
	mulss	%xmm7, %xmm2
	mulss	%xmm7, %xmm0
	addss	%xmm13, %xmm2
	addss	%xmm14, %xmm0
	mulss	%xmm7, %xmm2
	addss	%xmm12, %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm11, %xmm2
	mulss	%xmm7, %xmm2
	addss	16(%rsp), %xmm2
	mulss	%xmm7, %xmm2
	addss	8(%rsp), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm8, %xmm2
	divss	%xmm2, %xmm0
	movapd	%xmm9, %xmm2
	addss	.LC94(%rip), %xmm0
	divss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	mulsd	%xmm6, %xmm0
	subsd	%xmm0, %xmm2
.L3:
	testl	%ebx, %ebx
	je	.L10
	xorpd	.LC91(%rip), %xmm2
.L10:
	mulsd	.LC95(%rip), %xmm2
	sqrtss	%xmm1, %xmm1
	addq	$48, %rsp
	pxor	%xmm0, %xmm0
	popq	%rbx
	popq	%rbp
	popq	%r12
	cvtss2sd	%xmm1, %xmm1
	divsd	%xmm1, %xmm2
	cvtsd2ss	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L27:
	movapd	%xmm0, %xmm6
	divsd	%xmm2, %xmm6
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L30:
	cmpl	$1083274218, %edx
	ja	.L12
	cmpl	$1077336342, %edx
	jbe	.L32
	movss	.LC31(%rip), %xmm7
	movss	.LC22(%rip), %xmm10
	movss	.LC23(%rip), %xmm13
	movss	.LC24(%rip), %xmm12
	movss	.LC25(%rip), %xmm11
	movss	.LC27(%rip), %xmm4
	movss	%xmm7, 8(%rsp)
	movss	.LC28(%rip), %xmm3
	movss	.LC26(%rip), %xmm9
	movss	.LC29(%rip), %xmm0
	movss	.LC30(%rip), %xmm15
	movss	.LC32(%rip), %xmm14
	jmp	.L8
	.p2align 4,,10
	.p2align 3
.L12:
	movss	.LC20(%rip), %xmm7
	movss	.LC11(%rip), %xmm10
	movss	.LC12(%rip), %xmm13
	movss	.LC13(%rip), %xmm12
	movss	.LC14(%rip), %xmm11
	movss	.LC16(%rip), %xmm4
	movss	%xmm7, 8(%rsp)
	movss	.LC17(%rip), %xmm3
	movss	.LC15(%rip), %xmm9
	movss	.LC18(%rip), %xmm0
	movss	.LC19(%rip), %xmm15
	movss	.LC21(%rip), %xmm14
	jmp	.L8
	.p2align 4,,10
	.p2align 3
.L15:
	movss	.LC59(%rip), %xmm5
	movss	.LC65(%rip), %xmm4
	movss	.LC55(%rip), %xmm10
	movss	.LC56(%rip), %xmm13
	movss	%xmm5, 16(%rsp)
	movss	.LC61(%rip), %xmm3
	movss	.LC57(%rip), %xmm12
	movss	.LC58(%rip), %xmm11
	movss	.LC60(%rip), %xmm5
	movss	%xmm4, 8(%rsp)
	movss	.LC62(%rip), %xmm2
	movss	.LC63(%rip), %xmm0
	movss	.LC64(%rip), %xmm15
	movss	.LC66(%rip), %xmm14
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L31:
	movss	.LC83(%rip), %xmm5
	movss	.LC89(%rip), %xmm4
	movss	.LC79(%rip), %xmm10
	movss	.LC80(%rip), %xmm13
	movss	%xmm5, 16(%rsp)
	movss	.LC85(%rip), %xmm3
	movss	.LC81(%rip), %xmm12
	movss	.LC82(%rip), %xmm11
	movss	.LC84(%rip), %xmm5
	movss	%xmm4, 8(%rsp)
	movss	.LC86(%rip), %xmm2
	movss	.LC87(%rip), %xmm0
	movss	.LC88(%rip), %xmm15
	movss	.LC90(%rip), %xmm14
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L32:
	movss	.LC42(%rip), %xmm7
	movss	.LC33(%rip), %xmm10
	movss	.LC34(%rip), %xmm13
	movss	.LC35(%rip), %xmm12
	movss	.LC36(%rip), %xmm11
	movss	.LC38(%rip), %xmm4
	movss	%xmm7, 8(%rsp)
	movss	.LC39(%rip), %xmm3
	movss	.LC37(%rip), %xmm9
	movss	.LC40(%rip), %xmm0
	movss	.LC41(%rip), %xmm15
	movss	.LC43(%rip), %xmm14
	jmp	.L8
	.size	common, .-common
	.p2align 4
	.globl	j1f
	.type	j1f, @function
j1f:
	movd	%xmm0, %edx
	movl	%edx, %edi
	andl	$2147483647, %edi
	cmpl	$2139095039, %edi
	ja	.L39
	testl	$1073741824, %edx
	jne	.L40
	movss	.LC96(%rip), %xmm2
	cmpl	$956301311, %edi
	jbe	.L37
	movaps	%xmm0, %xmm4
	movss	.LC102(%rip), %xmm1
	movss	.LC98(%rip), %xmm3
	mulss	%xmm0, %xmm4
	mulss	%xmm4, %xmm1
	addss	.LC103(%rip), %xmm1
	mulss	%xmm4, %xmm3
	subss	.LC99(%rip), %xmm3
	mulss	%xmm4, %xmm1
	addss	.LC104(%rip), %xmm1
	mulss	%xmm4, %xmm3
	addss	.LC100(%rip), %xmm3
	mulss	%xmm4, %xmm1
	addss	.LC105(%rip), %xmm1
	mulss	%xmm4, %xmm3
	subss	.LC101(%rip), %xmm3
	mulss	%xmm4, %xmm1
	addss	.LC106(%rip), %xmm1
	mulss	%xmm4, %xmm3
	mulss	%xmm4, %xmm1
	addss	.LC93(%rip), %xmm1
	divss	%xmm1, %xmm3
	addss	%xmm3, %xmm2
.L37:
	mulss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	andps	.LC97(%rip), %xmm0
	shrl	$31, %edx
	xorl	%esi, %esi
	jmp	common
	.p2align 4,,10
	.p2align 3
.L39:
	mulss	%xmm0, %xmm0
	movss	.LC93(%rip), %xmm1
	movaps	%xmm1, %xmm2
	divss	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	ret
	.size	j1f, .-j1f
	.p2align 4
	.globl	y1f
	.type	y1f, @function
y1f:
	movd	%xmm0, %edi
	testl	$2147483647, %edi
	je	.L51
	testl	%edi, %edi
	js	.L52
	movaps	%xmm0, %xmm1
	cmpl	$2139095039, %edi
	ja	.L53
	cmpl	$1073741823, %edi
	ja	.L54
	cmpl	$855638015, %edi
	jbe	.L55
	movaps	%xmm0, %xmm4
	subq	$24, %rsp
	mulss	%xmm0, %xmm4
	movss	%xmm0, 8(%rsp)
	movss	%xmm4, 12(%rsp)
	call	j1f
	movss	8(%rsp), %xmm1
	movss	%xmm0, 4(%rsp)
	movaps	%xmm1, %xmm0
	call	logf@PLT
	movss	12(%rsp), %xmm4
	movss	.LC114(%rip), %xmm2
	movss	.LC109(%rip), %xmm5
	movaps	%xmm0, %xmm3
	movss	8(%rsp), %xmm1
	mulss	%xmm4, %xmm2
	movss	.LC110(%rip), %xmm0
	addss	.LC115(%rip), %xmm2
	mulss	%xmm4, %xmm5
	mulss	4(%rsp), %xmm3
	mulss	%xmm4, %xmm2
	addss	.LC116(%rip), %xmm2
	addss	%xmm5, %xmm0
	mulss	%xmm4, %xmm2
	addss	.LC117(%rip), %xmm2
	mulss	%xmm4, %xmm0
	subss	.LC111(%rip), %xmm0
	mulss	%xmm4, %xmm2
	addss	.LC118(%rip), %xmm2
	mulss	%xmm4, %xmm0
	addss	.LC112(%rip), %xmm0
	mulss	%xmm4, %xmm2
	mulss	%xmm4, %xmm0
	movss	.LC93(%rip), %xmm4
	subss	.LC113(%rip), %xmm0
	addss	%xmm4, %xmm2
	divss	%xmm1, %xmm4
	divss	%xmm2, %xmm0
	subss	%xmm4, %xmm3
	mulss	%xmm1, %xmm0
	movss	.LC119(%rip), %xmm1
	addq	$24, %rsp
	mulss	%xmm3, %xmm1
	addss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L51:
	movss	.LC107(%rip), %xmm0
	pxor	%xmm1, %xmm1
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L52:
	pxor	%xmm0, %xmm0
	divss	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L55:
	movss	.LC108(%rip), %xmm0
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L53:
	movss	.LC93(%rip), %xmm0
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	xorl	%edx, %edx
	movl	$1, %esi
	jmp	common
	.size	y1f, .-y1f
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1190176907
	.align 4
.LC1:
	.long	1203675494
	.align 4
.LC2:
	.long	1192254517
	.align 4
.LC3:
	.long	1164193509
	.align 4
.LC4:
	.long	1173836758
	.align 4
.LC5:
	.long	1165110253
	.align 4
.LC6:
	.long	1137575587
	.align 4
.LC7:
	.long	1096013034
	.align 4
.LC8:
	.long	1039138816
	.align 4
.LC9:
	.long	1122265644
	.align 4
.LC11:
	.long	1153171840
	.align 4
.LC12:
	.long	1173693830
	.align 4
.LC13:
	.long	1168591395
	.align 4
.LC14:
	.long	1148705201
	.align 4
.LC15:
	.long	1141124550
	.align 4
.LC16:
	.long	1140943031
	.align 4
.LC17:
	.long	1121492426
	.align 4
.LC18:
	.long	1088008227
	.align 4
.LC19:
	.long	1039138815
	.align 4
.LC20:
	.long	1114447701
	.align 4
.LC21:
	.long	761803583
	.align 4
.LC22:
	.long	1120899948
	.align 4
.LC23:
	.long	1147057133
	.align 4
.LC24:
	.long	1149426659
	.align 4
.LC25:
	.long	1135108504
	.align 4
.LC26:
	.long	1111637116
	.align 4
.LC27:
	.long	1119231018
	.align 4
.LC28:
	.long	1108113989
	.align 4
.LC29:
	.long	1081849319
	.align 4
.LC30:
	.long	1039138731
	.align 4
.LC31:
	.long	1108027981
	.align 4
.LC32:
	.long	827318541
	.align 4
.LC33:
	.long	1090901392
	.align 4
.LC34:
	.long	1122720727
	.align 4
.LC35:
	.long	1130907335
	.align 4
.LC36:
	.long	1123718297
	.align 4
.LC37:
	.long	1084381773
	.align 4
.LC38:
	.long	1099795777
	.align 4
.LC39:
	.long	1094967740
	.align 4
.LC40:
	.long	1075287488
	.align 4
.LC41:
	.long	1039137302
	.align 4
.LC42:
	.long	1101757932
	.align 4
.LC43:
	.long	870796968
	.align 4
.LC44:
	.long	-930100408
	.align 4
.LC45:
	.long	1227013780
	.align 4
.LC46:
	.long	1227862684
	.align 4
.LC47:
	.long	1208138966
	.align 4
.LC48:
	.long	1173654295
	.align 4
.LC49:
	.long	-952289661
	.align 4
.LC50:
	.long	-969332934
	.align 4
.LC51:
	.long	-1002576253
	.align 4
.LC52:
	.long	-1048433523
	.align 4
.LC53:
	.long	-1110310912
	.align 4
.LC54:
	.long	1126262071
	.align 4
.LC55:
	.long	-980190856
	.align 4
.LC56:
	.long	1188714534
	.align 4
.LC57:
	.long	1195555693
	.align 4
.LC58:
	.long	1183348984
	.align 4
.LC59:
	.long	1157167503
	.align 4
.LC60:
	.long	-987543780
	.align 4
.LC61:
	.long	-995383757
	.align 4
.LC62:
	.long	-1019761813
	.align 4
.LC63:
	.long	-1056905418
	.align 4
.LC64:
	.long	-1110310914
	.align 4
.LC65:
	.long	1117949336
	.align 4
.LC66:
	.long	-1380462055
	.align 4
.LC67:
	.long	-1022938239
	.align 4
.LC68:
	.long	1156441040
	.align 4
.LC69:
	.long	1168989653
	.align 4
.LC70:
	.long	1163084402
	.align 4
.LC71:
	.long	1143502686
	.align 4
.LC72:
	.long	-1017432629
	.align 4
.LC73:
	.long	-1016840550
	.align 4
.LC74:
	.long	-1033411698
	.align 4
.LC75:
	.long	-1064073710
	.align 4
.LC76:
	.long	-1110311077
	.align 4
.LC77:
	.long	1111402782
	.align 4
.LC78:
	.long	-1313964721
	.align 4
.LC79:
	.long	-1063341001
	.align 4
.LC80:
	.long	1125905138
	.align 4
.LC81:
	.long	1144576298
	.align 4
.LC82:
	.long	1144873006
	.align 4
.LC83:
	.long	1132264263
	.align 4
.LC84:
	.long	-1045759566
	.align 4
.LC85:
	.long	-1037480673
	.align 4
.LC86:
	.long	-1046655210
	.align 4
.LC87:
	.long	-1070586845
	.align 4
.LC88:
	.long	-1110313867
	.align 4
.LC89:
	.long	1106003028
	.align 4
.LC90:
	.long	-1270904526
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC91:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC93:
	.long	1065353216
	.align 4
.LC94:
	.long	1052770304
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC95:
	.long	1610612736
	.long	1071779287
	.section	.rodata.cst4
	.align 4
.LC96:
	.long	1056964608
	.section	.rodata.cst16
	.align 16
.LC97:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC98:
	.long	861231058
	.align 4
.LC99:
	.long	931540534
	.align 4
.LC100:
	.long	985165053
	.align 4
.LC101:
	.long	1031798784
	.align 4
.LC102:
	.long	760829566
	.align 4
.LC103:
	.long	833446982
	.align 4
.LC104:
	.long	899547074
	.align 4
.LC105:
	.long	960690870
	.align 4
.LC106:
	.long	1016916057
	.align 4
.LC107:
	.long	-1082130432
	.align 4
.LC108:
	.long	-1088226941
	.align 4
.LC109:
	.long	-1278910461
	.align 4
.LC110:
	.long	935680028
	.align 4
.LC111:
	.long	989507370
	.align 4
.LC112:
	.long	1028562492
	.align 4
.LC113:
	.long	1044955953
	.align 4
.LC114:
	.long	764576207
	.align 4
.LC115:
	.long	836106475
	.align 4
.LC116:
	.long	901120724
	.align 4
.LC117:
	.long	961832011
	.align 4
.LC118:
	.long	1017325674
	.align 4
.LC119:
	.long	1059256707
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"j0f.c"
	.text
	.p2align 4
	.type	common, @function
common:
	pushq	%rbp
	movl	%esi, %ebp
	pushq	%rbx
	movl	%edi, %ebx
	subq	$40, %rsp
	leaq	28(%rsp), %rdi
	leaq	24(%rsp), %rsi
	movss	%xmm0, 8(%rsp)
	call	sincosf@PLT
	testl	%ebp, %ebp
	movss	28(%rsp), %xmm8
	movss	24(%rsp), %xmm2
	movss	8(%rsp), %xmm1
	je	.L2
	xorps	.LC91(%rip), %xmm2
.L2:
	movaps	%xmm2, %xmm3
	movss	%xmm2, 12(%rsp)
	addss	%xmm8, %xmm3
	movss	%xmm8, 8(%rsp)
	cmpl	$2130706431, %ebx
	ja	.L3
	movaps	%xmm1, %xmm0
	movss	%xmm3, 20(%rsp)
	addss	%xmm1, %xmm0
	movss	%xmm1, 16(%rsp)
	call	cosf@PLT
	movss	12(%rsp), %xmm2
	movss	8(%rsp), %xmm8
	pxor	%xmm6, %xmm6
	movss	.LC91(%rip), %xmm4
	movss	16(%rsp), %xmm1
	movss	20(%rsp), %xmm3
	movaps	%xmm2, %xmm5
	xorps	%xmm4, %xmm0
	mulss	%xmm8, %xmm5
	comiss	%xmm5, %xmm6
	ja	.L26
	divss	%xmm3, %xmm0
	movaps	%xmm0, %xmm8
.L6:
	cmpl	$1484783615, %ebx
	ja	.L3
	testl	%ebp, %ebp
	je	.L7
	xorps	%xmm4, %xmm8
.L7:
	movd	%xmm1, %edx
	andl	$2147483647, %edx
	cmpl	$1090519039, %edx
	jbe	.L27
	movss	.LC9(%rip), %xmm5
	pxor	%xmm14, %xmm14
	movss	.LC0(%rip), %xmm10
	movss	.LC4(%rip), %xmm6
	movss	.LC5(%rip), %xmm4
	movss	.LC1(%rip), %xmm13
	movss	.LC6(%rip), %xmm2
	movss	%xmm5, 8(%rsp)
	movss	.LC2(%rip), %xmm12
	movss	.LC3(%rip), %xmm11
	movss	.LC7(%rip), %xmm0
	movss	.LC8(%rip), %xmm15
.L8:
	movss	.LC92(%rip), %xmm9
	movaps	%xmm1, %xmm5
	mulss	%xmm1, %xmm5
	movaps	%xmm9, %xmm7
	divss	%xmm5, %xmm7
	mulss	%xmm7, %xmm6
	addss	%xmm4, %xmm6
	movaps	%xmm6, %xmm5
	mulss	%xmm7, %xmm5
	movaps	%xmm5, %xmm4
	addss	%xmm2, %xmm4
	mulss	%xmm7, %xmm4
	addss	%xmm0, %xmm4
	movaps	%xmm4, %xmm2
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
	addss	8(%rsp), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm9, %xmm2
	divss	%xmm2, %xmm0
	addss	%xmm9, %xmm0
	mulss	%xmm3, %xmm0
	cmpl	$1090519039, %edx
	ja	.L13
	cmpl	$1083274218, %edx
	ja	.L14
	cmpl	$1077336342, %edx
	jbe	.L28
	movss	.LC77(%rip), %xmm15
	movss	.LC67(%rip), %xmm10
	movss	.LC68(%rip), %xmm14
	movss	.LC69(%rip), %xmm13
	movss	%xmm15, 8(%rsp)
	movss	.LC72(%rip), %xmm6
	movss	.LC70(%rip), %xmm12
	movss	.LC73(%rip), %xmm5
	movss	.LC74(%rip), %xmm4
	movss	.LC75(%rip), %xmm3
	movss	.LC71(%rip), %xmm11
	movss	.LC76(%rip), %xmm2
	movss	.LC78(%rip), %xmm15
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L13:
	movss	.LC54(%rip), %xmm15
	movss	.LC44(%rip), %xmm10
	movss	.LC45(%rip), %xmm14
	movss	.LC46(%rip), %xmm13
	movss	.LC47(%rip), %xmm12
	movss	.LC49(%rip), %xmm6
	movss	%xmm15, 8(%rsp)
	pxor	%xmm15, %xmm15
	movss	.LC50(%rip), %xmm5
	movss	.LC51(%rip), %xmm4
	movss	.LC52(%rip), %xmm3
	movss	.LC53(%rip), %xmm2
	movss	.LC48(%rip), %xmm11
.L9:
	mulss	%xmm7, %xmm6
	addss	%xmm6, %xmm5
	mulss	%xmm7, %xmm5
	addss	%xmm5, %xmm4
	mulss	%xmm7, %xmm4
	addss	%xmm4, %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm3, %xmm2
	movaps	%xmm10, %xmm3
	mulss	%xmm7, %xmm3
	mulss	%xmm7, %xmm2
	addss	%xmm14, %xmm3
	addss	%xmm15, %xmm2
	mulss	%xmm7, %xmm3
	addss	%xmm13, %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm12, %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm11, %xmm3
	mulss	%xmm7, %xmm3
	addss	8(%rsp), %xmm3
	mulss	%xmm7, %xmm3
	addss	%xmm9, %xmm3
	divss	%xmm3, %xmm2
	movaps	%xmm0, %xmm3
	subss	.LC93(%rip), %xmm2
	divss	%xmm1, %xmm2
	mulss	%xmm8, %xmm2
	subss	%xmm2, %xmm3
.L3:
	mulss	.LC94(%rip), %xmm3
	sqrtss	%xmm1, %xmm1
	addq	$40, %rsp
	popq	%rbx
	popq	%rbp
	movaps	%xmm3, %xmm0
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L26:
	subss	%xmm2, %xmm8
	movaps	%xmm0, %xmm3
	divss	%xmm8, %xmm3
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L27:
	cmpl	$1083274218, %edx
	ja	.L11
	cmpl	$1077336342, %edx
	jbe	.L29
	movss	.LC31(%rip), %xmm7
	movss	.LC22(%rip), %xmm10
	movss	.LC26(%rip), %xmm6
	movss	.LC27(%rip), %xmm4
	movss	.LC23(%rip), %xmm13
	movss	.LC28(%rip), %xmm2
	movss	%xmm7, 8(%rsp)
	movss	.LC24(%rip), %xmm12
	movss	.LC25(%rip), %xmm11
	movss	.LC29(%rip), %xmm0
	movss	.LC30(%rip), %xmm15
	movss	.LC32(%rip), %xmm14
	jmp	.L8
	.p2align 4,,10
	.p2align 3
.L11:
	movss	.LC20(%rip), %xmm7
	movss	.LC11(%rip), %xmm10
	movss	.LC15(%rip), %xmm6
	movss	.LC16(%rip), %xmm4
	movss	.LC12(%rip), %xmm13
	movss	.LC17(%rip), %xmm2
	movss	%xmm7, 8(%rsp)
	movss	.LC13(%rip), %xmm12
	movss	.LC14(%rip), %xmm11
	movss	.LC18(%rip), %xmm0
	movss	.LC19(%rip), %xmm15
	movss	.LC21(%rip), %xmm14
	jmp	.L8
	.p2align 4,,10
	.p2align 3
.L14:
	movss	.LC65(%rip), %xmm15
	movss	.LC55(%rip), %xmm10
	movss	.LC56(%rip), %xmm14
	movss	.LC57(%rip), %xmm13
	movss	%xmm15, 8(%rsp)
	movss	.LC60(%rip), %xmm6
	movss	.LC58(%rip), %xmm12
	movss	.LC61(%rip), %xmm5
	movss	.LC62(%rip), %xmm4
	movss	.LC63(%rip), %xmm3
	movss	.LC59(%rip), %xmm11
	movss	.LC64(%rip), %xmm2
	movss	.LC66(%rip), %xmm15
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L28:
	movss	.LC89(%rip), %xmm15
	movss	.LC79(%rip), %xmm10
	movss	.LC80(%rip), %xmm14
	movss	.LC81(%rip), %xmm13
	movss	%xmm15, 8(%rsp)
	movss	.LC84(%rip), %xmm6
	movss	.LC82(%rip), %xmm12
	movss	.LC85(%rip), %xmm5
	movss	.LC86(%rip), %xmm4
	movss	.LC87(%rip), %xmm3
	movss	.LC83(%rip), %xmm11
	movss	.LC88(%rip), %xmm2
	movss	.LC90(%rip), %xmm15
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L29:
	movss	.LC42(%rip), %xmm7
	movss	.LC33(%rip), %xmm10
	movss	.LC37(%rip), %xmm6
	movss	.LC38(%rip), %xmm4
	movss	.LC34(%rip), %xmm13
	movss	.LC39(%rip), %xmm2
	movss	%xmm7, 8(%rsp)
	movss	.LC35(%rip), %xmm12
	movss	.LC36(%rip), %xmm11
	movss	.LC40(%rip), %xmm0
	movss	.LC41(%rip), %xmm15
	movss	.LC43(%rip), %xmm14
	jmp	.L8
	.size	common, .-common
	.p2align 4
	.globl	j0f
	.type	j0f, @function
j0f:
	movd	%xmm0, %eax
	movl	%eax, %edi
	andl	$2147483647, %edi
	cmpl	$2139095039, %edi
	ja	.L36
	movaps	%xmm0, %xmm3
	andps	.LC95(%rip), %xmm3
	testl	$1073741824, %eax
	jne	.L37
	cmpl	$973078527, %edi
	ja	.L38
	cmpl	$562036735, %edi
	ja	.L39
.L35:
	movss	.LC92(%rip), %xmm1
	subss	%xmm3, %xmm1
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L37:
	xorl	%esi, %esi
	movaps	%xmm3, %xmm0
	jmp	common
	.p2align 4,,10
	.p2align 3
.L36:
	mulss	%xmm0, %xmm0
	movss	.LC92(%rip), %xmm1
	divss	%xmm0, %xmm1
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L39:
	movss	.LC105(%rip), %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm0, %xmm3
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L38:
	mulss	%xmm0, %xmm0
	movss	.LC101(%rip), %xmm2
	movss	.LC97(%rip), %xmm1
	movss	.LC92(%rip), %xmm4
	mulss	.LC96(%rip), %xmm3
	mulss	%xmm0, %xmm2
	addss	.LC102(%rip), %xmm2
	mulss	%xmm0, %xmm1
	addss	.LC98(%rip), %xmm1
	mulss	%xmm0, %xmm2
	addss	.LC103(%rip), %xmm2
	mulss	%xmm0, %xmm1
	subss	.LC99(%rip), %xmm1
	mulss	%xmm0, %xmm2
	addss	.LC104(%rip), %xmm2
	mulss	%xmm0, %xmm1
	addss	.LC100(%rip), %xmm1
	mulss	%xmm0, %xmm2
	mulss	%xmm0, %xmm1
	addss	%xmm4, %xmm2
	divss	%xmm2, %xmm1
	mulss	%xmm0, %xmm1
	movaps	%xmm3, %xmm0
	addss	%xmm4, %xmm0
	subss	%xmm3, %xmm4
	mulss	%xmm4, %xmm0
	addss	%xmm0, %xmm1
	movaps	%xmm1, %xmm0
	ret
	.size	j0f, .-j0f
	.p2align 4
	.globl	y0f
	.type	y0f, @function
y0f:
	pushq	%rbx
	movd	%xmm0, %ebx
	subq	$16, %rsp
	testl	$2147483647, %ebx
	je	.L48
	testl	%ebx, %ebx
	js	.L49
	movaps	%xmm0, %xmm1
	cmpl	$2139095039, %ebx
	ja	.L50
	cmpl	$1073741823, %ebx
	ja	.L51
	movss	%xmm0, 8(%rsp)
	call	logf@PLT
	cmpl	$956301311, %ebx
	movss	8(%rsp), %xmm1
	movaps	%xmm0, %xmm2
	ja	.L52
	mulss	.LC118(%rip), %xmm2
	movaps	%xmm2, %xmm0
	subss	.LC113(%rip), %xmm0
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L48:
	movss	.LC106(%rip), %xmm0
	pxor	%xmm1, %xmm1
	divss	%xmm1, %xmm0
.L40:
	addq	$16, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L49:
	pxor	%xmm0, %xmm0
	addq	$16, %rsp
	divss	%xmm0, %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L52:
	movaps	%xmm1, %xmm3
	movss	%xmm0, 12(%rsp)
	movaps	%xmm1, %xmm0
	mulss	%xmm1, %xmm3
	movss	%xmm3, 8(%rsp)
	call	j0f
	movss	8(%rsp), %xmm3
	movss	.LC114(%rip), %xmm4
	movaps	%xmm0, %xmm1
	movss	.LC107(%rip), %xmm0
	movss	12(%rsp), %xmm2
	mulss	%xmm3, %xmm4
	mulss	%xmm3, %xmm0
	addss	.LC115(%rip), %xmm4
	addss	.LC108(%rip), %xmm0
	mulss	%xmm2, %xmm1
	mulss	.LC118(%rip), %xmm1
	mulss	%xmm3, %xmm4
	mulss	%xmm3, %xmm0
	addss	.LC116(%rip), %xmm4
	subss	.LC109(%rip), %xmm0
	mulss	%xmm3, %xmm4
	mulss	%xmm3, %xmm0
	addss	.LC117(%rip), %xmm4
	addss	.LC110(%rip), %xmm0
	mulss	%xmm3, %xmm0
	subss	.LC111(%rip), %xmm0
	mulss	%xmm3, %xmm0
	addss	.LC112(%rip), %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm4, %xmm3
	subss	.LC113(%rip), %xmm0
	addss	.LC92(%rip), %xmm3
	divss	%xmm3, %xmm0
	addss	%xmm1, %xmm0
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L50:
	movss	.LC92(%rip), %xmm0
	addq	$16, %rsp
	popq	%rbx
	divss	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L51:
	addq	$16, %rsp
	movl	%ebx, %edi
	movl	$1, %esi
	popq	%rbx
	jmp	common
	.size	y0f, .-y0f
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1194986426
	.align 4
.LC1:
	.long	1206126716
	.align 4
.LC2:
	.long	1193186779
	.align 4
.LC3:
	.long	1164942315
	.align 4
.LC4:
	.long	-979097510
	.align 4
.LC5:
	.long	-988064906
	.align 4
.LC6:
	.long	-1014986732
	.align 4
.LC7:
	.long	-1056878970
	.align 4
.LC8:
	.long	-1114636288
	.align 4
.LC9:
	.long	1122570648
	.align 4
.LC11:
	.long	1159094510
	.align 4
.LC12:
	.long	1175872968
	.align 4
.LC13:
	.long	1169872836
	.align 4
.LC14:
	.long	1149462547
	.align 4
.LC15:
	.long	-1012058247
	.align 4
.LC16:
	.long	-1012556389
	.align 4
.LC17:
	.long	-1031317125
	.align 4
.LC18:
	.long	-1065018488
	.align 4
.LC19:
	.long	-1114636289
	.align 4
.LC20:
	.long	1114833928
	.align 4
.LC21:
	.long	-1387739766
	.align 4
.LC22:
	.long	1127060664
	.align 4
.LC23:
	.long	1150091238
	.align 4
.LC24:
	.long	1150628723
	.align 4
.LC25:
	.long	1135919562
	.align 4
.LC26:
	.long	-1040476827
	.align 4
.LC27:
	.long	-1033350894
	.align 4
.LC28:
	.long	-1045448110
	.align 4
.LC29:
	.long	-1072026219
	.align 4
.LC30:
	.long	-1114636360
	.align 4
.LC31:
	.long	1108307092
	.align 4
.LC32:
	.long	-1322317797
	.align 4
.LC33:
	.long	1097500058
	.align 4
.LC34:
	.long	1125769242
	.align 4
.LC35:
	.long	1132936242
	.align 4
.LC36:
	.long	1124611312
	.align 4
.LC37:
	.long	-1068567539
	.align 4
.LC38:
	.long	-1053616330
	.align 4
.LC39:
	.long	-1057728609
	.align 4
.LC40:
	.long	-1078349364
	.align 4
.LC41:
	.long	-1114637550
	.align 4
.LC42:
	.long	1102168877
	.align 4
.LC43:
	.long	-1279354697
	.align 4
.LC44:
	.long	-928519319
	.align 4
.LC45:
	.long	1229796185
	.align 4
.LC46:
	.long	1229201108
	.align 4
.LC47:
	.long	1208693395
	.align 4
.LC48:
	.long	1174213314
	.align 4
.LC49:
	.long	1192269472
	.align 4
.LC50:
	.long	1175088330
	.align 4
.LC51:
	.long	1141599001
	.align 4
.LC52:
	.long	1094470291
	.align 4
.LC53:
	.long	1033240576
	.align 4
.LC54:
	.long	1126418090
	.align 4
.LC55:
	.long	-978890050
	.align 4
.LC56:
	.long	1192003777
	.align 4
.LC57:
	.long	1197322013
	.align 4
.LC58:
	.long	1184054932
	.align 4
.LC59:
	.long	1157750023
	.align 4
.LC60:
	.long	1157152587
	.align 4
.LC61:
	.long	1149265869
	.align 4
.LC62:
	.long	1124539536
	.align 4
.LC63:
	.long	1085980038
	.align 4
.LC64:
	.long	1033240575
	.align 4
.LC65:
	.long	1118145952
	.align 4
.LC66:
	.long	765586553
	.align 4
.LC67:
	.long	-1022017703
	.align 4
.LC68:
	.long	1159546199
	.align 4
.LC69:
	.long	1170858855
	.align 4
.LC70:
	.long	1164411487
	.align 4
.LC71:
	.long	1144089628
	.align 4
.LC72:
	.long	1126611940
	.align 4
.LC73:
	.long	1126878943
	.align 4
.LC74:
	.long	1110080709
	.align 4
.LC75:
	.long	1079379939
	.align 4
.LC76:
	.long	1033240432
	.align 4
.LC77:
	.long	1111689494
	.align 4
.LC78:
	.long	831940635
	.align 4
.LC79:
	.long	-1062603944
	.align 4
.LC80:
	.long	1129622168
	.align 4
.LC81:
	.long	1146928101
	.align 4
.LC82:
	.long	1146303017
	.align 4
.LC83:
	.long	1132899471
	.align 4
.LC84:
	.long	1099040140
	.align 4
.LC85:
	.long	1107121265
	.align 4
.LC86:
	.long	1097330173
	.align 4
.LC87:
	.long	1073726655
	.align 4
.LC88:
	.long	1033238058
	.align 4
.LC89:
	.long	1106439352
	.align 4
.LC90:
	.long	874613211
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC91:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC92:
	.long	1065353216
	.align 4
.LC93:
	.long	1040187392
	.align 4
.LC94:
	.long	1058041531
	.section	.rodata.cst16
	.align 16
.LC95:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC96:
	.long	1056964608
	.align 4
.LC97:
	.long	-1315000516
	.align 4
.LC98:
	.long	905285256
	.align 4
.LC99:
	.long	960967982
	.align 4
.LC100:
	.long	1015021568
	.align 4
.LC101:
	.long	815810024
	.align 4
.LC102:
	.long	889838246
	.align 4
.LC103:
	.long	955594391
	.align 4
.LC104:
	.long	1015015236
	.align 4
.LC105:
	.long	1048576000
	.align 4
.LC106:
	.long	-1082130432
	.align 4
.LC107:
	.long	-1372642837
	.align 4
.LC108:
	.long	849871546
	.align 4
.LC109:
	.long	914355516
	.align 4
.LC110:
	.long	968239721
	.align 4
.LC111:
	.long	1013081926
	.align 4
.LC112:
	.long	1043654669
	.align 4
.LC113:
	.long	1033316021
	.align 4
.LC114:
	.long	804421826
	.align 4
.LC115:
	.long	881533292
	.align 4
.LC116:
	.long	949970400
	.align 4
.LC117:
	.long	1011913605
	.align 4
.LC118:
	.long	1059256707
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

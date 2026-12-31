	.file	"j1.c"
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
	leaq	40(%rsp), %rdi
	leaq	32(%rsp), %rsi
	movsd	%xmm0, (%rsp)
	call	sincos@PLT
	testl	%r12d, %r12d
	movsd	32(%rsp), %xmm3
	movsd	40(%rsp), %xmm6
	movsd	(%rsp), %xmm1
	je	.L2
	xorpd	.LC91(%rip), %xmm6
.L2:
	movapd	%xmm6, %xmm2
	movsd	%xmm6, 8(%rsp)
	subsd	%xmm3, %xmm2
	movsd	%xmm3, (%rsp)
	cmpl	$2145386495, %ebp
	ja	.L3
	movapd	%xmm1, %xmm0
	movsd	%xmm2, 24(%rsp)
	addsd	%xmm1, %xmm0
	movsd	%xmm1, 16(%rsp)
	call	cos@PLT
	movsd	8(%rsp), %xmm6
	movsd	(%rsp), %xmm3
	pxor	%xmm4, %xmm4
	movsd	16(%rsp), %xmm1
	movsd	24(%rsp), %xmm2
	movapd	%xmm6, %xmm5
	mulsd	%xmm3, %xmm5
	comisd	%xmm4, %xmm5
	jbe	.L27
	xorpd	.LC91(%rip), %xmm6
	movapd	%xmm0, %xmm2
	subsd	%xmm3, %xmm6
	divsd	%xmm6, %xmm2
.L6:
	cmpl	$1207959551, %ebp
	ja	.L3
	testl	%r12d, %r12d
	je	.L7
	xorpd	.LC91(%rip), %xmm6
.L7:
	movq	%xmm1, %rax
	shrq	$32, %rax
	andl	$2147483647, %eax
	cmpl	$1075838975, %eax
	jbe	.L30
	movsd	.LC9(%rip), %xmm7
	pxor	%xmm14, %xmm14
	movsd	.LC0(%rip), %xmm10
	movsd	.LC1(%rip), %xmm13
	movsd	.LC2(%rip), %xmm12
	movsd	.LC3(%rip), %xmm11
	movsd	.LC5(%rip), %xmm4
	movsd	%xmm7, (%rsp)
	movsd	.LC6(%rip), %xmm3
	movsd	.LC4(%rip), %xmm9
	movsd	.LC7(%rip), %xmm0
	movsd	.LC8(%rip), %xmm15
.L8:
	movsd	.LC92(%rip), %xmm8
	movapd	%xmm1, %xmm5
	mulsd	%xmm1, %xmm5
	movapd	%xmm8, %xmm7
	divsd	%xmm5, %xmm7
	mulsd	%xmm7, %xmm9
	movapd	%xmm9, %xmm5
	addsd	%xmm4, %xmm5
	mulsd	%xmm7, %xmm5
	movapd	%xmm5, %xmm4
	addsd	%xmm3, %xmm4
	mulsd	%xmm7, %xmm4
	addsd	%xmm0, %xmm4
	movapd	%xmm4, %xmm3
	mulsd	%xmm7, %xmm3
	addsd	%xmm15, %xmm3
	movapd	%xmm3, %xmm0
	movapd	%xmm10, %xmm3
	mulsd	%xmm7, %xmm3
	mulsd	%xmm7, %xmm0
	addsd	%xmm13, %xmm3
	addsd	%xmm14, %xmm0
	mulsd	%xmm7, %xmm3
	addsd	%xmm12, %xmm3
	mulsd	%xmm7, %xmm3
	addsd	%xmm11, %xmm3
	mulsd	%xmm7, %xmm3
	addsd	(%rsp), %xmm3
	mulsd	%xmm7, %xmm3
	addsd	%xmm8, %xmm3
	divsd	%xmm3, %xmm0
	addsd	%xmm8, %xmm0
	mulsd	%xmm2, %xmm0
	movapd	%xmm0, %xmm9
	cmpl	$1075838975, %eax
	ja	.L14
	cmpl	$1074933386, %eax
	ja	.L15
	cmpl	$1074191212, %eax
	jbe	.L31
	movsd	.LC71(%rip), %xmm5
	movsd	.LC77(%rip), %xmm4
	movsd	.LC67(%rip), %xmm10
	movsd	.LC68(%rip), %xmm13
	movsd	%xmm5, 8(%rsp)
	movsd	.LC73(%rip), %xmm2
	movsd	.LC69(%rip), %xmm12
	movsd	.LC70(%rip), %xmm11
	movsd	.LC72(%rip), %xmm5
	movsd	%xmm4, (%rsp)
	movsd	.LC74(%rip), %xmm3
	movsd	.LC75(%rip), %xmm0
	movsd	.LC76(%rip), %xmm15
	movsd	.LC78(%rip), %xmm14
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L14:
	movsd	.LC48(%rip), %xmm4
	pxor	%xmm14, %xmm14
	movsd	.LC44(%rip), %xmm10
	movsd	.LC49(%rip), %xmm5
	movsd	.LC50(%rip), %xmm2
	movsd	%xmm4, 8(%rsp)
	movsd	.LC54(%rip), %xmm4
	movsd	.LC45(%rip), %xmm13
	movsd	.LC51(%rip), %xmm3
	movsd	.LC52(%rip), %xmm0
	movsd	.LC46(%rip), %xmm12
	movsd	%xmm4, (%rsp)
	movsd	.LC47(%rip), %xmm11
	movsd	.LC53(%rip), %xmm15
.L9:
	mulsd	%xmm7, %xmm5
	movapd	%xmm5, %xmm4
	addsd	%xmm2, %xmm4
	mulsd	%xmm7, %xmm4
	addsd	%xmm4, %xmm3
	mulsd	%xmm7, %xmm3
	addsd	%xmm0, %xmm3
	movapd	%xmm3, %xmm2
	mulsd	%xmm7, %xmm2
	addsd	%xmm15, %xmm2
	movapd	%xmm2, %xmm0
	movapd	%xmm10, %xmm2
	mulsd	%xmm7, %xmm2
	mulsd	%xmm7, %xmm0
	addsd	%xmm13, %xmm2
	addsd	%xmm14, %xmm0
	mulsd	%xmm7, %xmm2
	addsd	%xmm12, %xmm2
	mulsd	%xmm7, %xmm2
	addsd	%xmm11, %xmm2
	mulsd	%xmm7, %xmm2
	addsd	8(%rsp), %xmm2
	mulsd	%xmm7, %xmm2
	addsd	(%rsp), %xmm2
	mulsd	%xmm7, %xmm2
	addsd	%xmm8, %xmm2
	divsd	%xmm2, %xmm0
	movapd	%xmm9, %xmm2
	addsd	.LC93(%rip), %xmm0
	divsd	%xmm1, %xmm0
	mulsd	%xmm6, %xmm0
	subsd	%xmm0, %xmm2
.L3:
	testl	%ebx, %ebx
	je	.L10
	xorpd	.LC91(%rip), %xmm2
.L10:
	mulsd	.LC94(%rip), %xmm2
	sqrtsd	%xmm1, %xmm1
	addq	$48, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	divsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm0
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
	cmpl	$1074933386, %eax
	ja	.L12
	cmpl	$1074191212, %eax
	jbe	.L32
	movsd	.LC31(%rip), %xmm7
	movsd	.LC22(%rip), %xmm10
	movsd	.LC23(%rip), %xmm13
	movsd	.LC24(%rip), %xmm12
	movsd	.LC25(%rip), %xmm11
	movsd	.LC27(%rip), %xmm4
	movsd	%xmm7, (%rsp)
	movsd	.LC28(%rip), %xmm3
	movsd	.LC26(%rip), %xmm9
	movsd	.LC29(%rip), %xmm0
	movsd	.LC30(%rip), %xmm15
	movsd	.LC32(%rip), %xmm14
	jmp	.L8
	.p2align 4,,10
	.p2align 3
.L12:
	movsd	.LC20(%rip), %xmm7
	movsd	.LC11(%rip), %xmm10
	movsd	.LC12(%rip), %xmm13
	movsd	.LC13(%rip), %xmm12
	movsd	.LC14(%rip), %xmm11
	movsd	.LC16(%rip), %xmm4
	movsd	%xmm7, (%rsp)
	movsd	.LC17(%rip), %xmm3
	movsd	.LC15(%rip), %xmm9
	movsd	.LC18(%rip), %xmm0
	movsd	.LC19(%rip), %xmm15
	movsd	.LC21(%rip), %xmm14
	jmp	.L8
	.p2align 4,,10
	.p2align 3
.L15:
	movsd	.LC59(%rip), %xmm5
	movsd	.LC65(%rip), %xmm4
	movsd	.LC55(%rip), %xmm10
	movsd	.LC56(%rip), %xmm13
	movsd	%xmm5, 8(%rsp)
	movsd	.LC61(%rip), %xmm2
	movsd	.LC57(%rip), %xmm12
	movsd	.LC58(%rip), %xmm11
	movsd	.LC60(%rip), %xmm5
	movsd	%xmm4, (%rsp)
	movsd	.LC62(%rip), %xmm3
	movsd	.LC63(%rip), %xmm0
	movsd	.LC64(%rip), %xmm15
	movsd	.LC66(%rip), %xmm14
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L31:
	movsd	.LC83(%rip), %xmm5
	movsd	.LC89(%rip), %xmm4
	movsd	.LC79(%rip), %xmm10
	movsd	.LC80(%rip), %xmm13
	movsd	%xmm5, 8(%rsp)
	movsd	.LC85(%rip), %xmm2
	movsd	.LC81(%rip), %xmm12
	movsd	.LC82(%rip), %xmm11
	movsd	.LC84(%rip), %xmm5
	movsd	%xmm4, (%rsp)
	movsd	.LC86(%rip), %xmm3
	movsd	.LC87(%rip), %xmm0
	movsd	.LC88(%rip), %xmm15
	movsd	.LC90(%rip), %xmm14
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L32:
	movsd	.LC42(%rip), %xmm7
	movsd	.LC33(%rip), %xmm10
	movsd	.LC34(%rip), %xmm13
	movsd	.LC35(%rip), %xmm12
	movsd	.LC36(%rip), %xmm11
	movsd	.LC38(%rip), %xmm4
	movsd	%xmm7, (%rsp)
	movsd	.LC39(%rip), %xmm3
	movsd	.LC37(%rip), %xmm9
	movsd	.LC40(%rip), %xmm0
	movsd	.LC41(%rip), %xmm15
	movsd	.LC43(%rip), %xmm14
	jmp	.L8
	.size	common, .-common
	.p2align 4
	.globl	j1
	.type	j1, @function
j1:
	movq	%xmm0, %rdx
	shrq	$32, %rdx
	movl	%edx, %edi
	andl	$2147483647, %edi
	cmpl	$2146435071, %edi
	ja	.L39
	testl	$1073741824, %edx
	jne	.L40
	movapd	%xmm0, %xmm1
	cmpl	$939524095, %edi
	jbe	.L37
	movapd	%xmm0, %xmm3
	movsd	.LC100(%rip), %xmm2
	movsd	.LC96(%rip), %xmm1
	mulsd	%xmm0, %xmm3
	mulsd	%xmm3, %xmm2
	addsd	.LC101(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	subsd	.LC97(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC102(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	addsd	.LC98(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC103(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	subsd	.LC99(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC104(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC92(%rip), %xmm2
	divsd	%xmm2, %xmm1
.L37:
	addsd	.LC105(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	andpd	.LC95(%rip), %xmm0
	shrl	$31, %edx
	xorl	%esi, %esi
	jmp	common
	.p2align 4,,10
	.p2align 3
.L39:
	mulsd	%xmm0, %xmm0
	movsd	.LC92(%rip), %xmm1
	divsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	ret
	.size	j1, .-j1
	.p2align 4
	.globl	y1
	.type	y1, @function
y1:
	movq	%xmm0, %rdx
	movq	%rdx, %rax
	shrq	$32, %rax
	leal	(%rax,%rax), %ecx
	orl	%edx, %ecx
	je	.L51
	testl	%eax, %eax
	js	.L52
	movapd	%xmm0, %xmm1
	cmpq	$2146435071, %rax
	ja	.L53
	cmpq	$1073741823, %rax
	ja	.L54
	cmpq	$1016070143, %rax
	jbe	.L55
	movapd	%xmm0, %xmm4
	subq	$40, %rsp
	mulsd	%xmm0, %xmm4
	movsd	%xmm0, 16(%rsp)
	movsd	%xmm4, 24(%rsp)
	call	j1
	movsd	16(%rsp), %xmm1
	movsd	%xmm0, 8(%rsp)
	movapd	%xmm1, %xmm0
	call	log@PLT
	movsd	24(%rsp), %xmm4
	movsd	.LC113(%rip), %xmm2
	movsd	.LC108(%rip), %xmm5
	movapd	%xmm0, %xmm3
	movsd	16(%rsp), %xmm1
	mulsd	%xmm4, %xmm2
	movsd	.LC109(%rip), %xmm0
	addsd	.LC114(%rip), %xmm2
	mulsd	%xmm4, %xmm5
	mulsd	8(%rsp), %xmm3
	mulsd	%xmm4, %xmm2
	addsd	.LC115(%rip), %xmm2
	addsd	%xmm5, %xmm0
	mulsd	%xmm4, %xmm2
	addsd	.LC116(%rip), %xmm2
	mulsd	%xmm4, %xmm0
	subsd	.LC110(%rip), %xmm0
	mulsd	%xmm4, %xmm2
	addsd	.LC117(%rip), %xmm2
	mulsd	%xmm4, %xmm0
	addsd	.LC111(%rip), %xmm0
	mulsd	%xmm4, %xmm2
	mulsd	%xmm4, %xmm0
	movsd	.LC92(%rip), %xmm4
	subsd	.LC112(%rip), %xmm0
	addsd	%xmm4, %xmm2
	divsd	%xmm1, %xmm4
	divsd	%xmm2, %xmm0
	subsd	%xmm4, %xmm3
	mulsd	%xmm1, %xmm0
	movsd	.LC118(%rip), %xmm1
	addq	$40, %rsp
	mulsd	%xmm3, %xmm1
	addsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L51:
	movsd	.LC106(%rip), %xmm0
	pxor	%xmm1, %xmm1
	divsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L52:
	pxor	%xmm0, %xmm0
	divsd	%xmm0, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L55:
	movsd	.LC107(%rip), %xmm0
	divsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L53:
	movsd	.LC92(%rip), %xmm0
	divsd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	movl	%eax, %edi
	xorl	%edx, %edx
	movl	$1, %esi
	jmp	common
	.size	y1, .-y1
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	1769605933
	.long	1088296209
	.align 8
.LC1:
	.long	-1299245125
	.long	1089983532
	.align 8
.LC2:
	.long	-1748649089
	.long	1088555910
	.align 8
.LC3:
	.long	-1773328561
	.long	1085048284
	.align 8
.LC4:
	.long	-1020820771
	.long	1086253690
	.align 8
.LC5:
	.long	-1549454644
	.long	1085162877
	.align 8
.LC6:
	.long	1697555856
	.long	1081721044
	.align 8
.LC7:
	.long	897548238
	.long	1076525725
	.align 8
.LC8:
	.long	-818
	.long	1069416447
	.align 8
.LC9:
	.long	-1905955668
	.long	1079807301
	.align 8
.LC11:
	.long	57630289
	.long	1083670576
	.align 8
.LC12:
	.long	-1197098219
	.long	1086235824
	.align 8
.LC13:
	.long	1460057851
	.long	1085598020
	.align 8
.LC14:
	.long	453404417
	.long	1083112246
	.align 8
.LC15:
	.long	-1149367113
	.long	1082164664
	.align 8
.LC16:
	.long	-799877559
	.long	1082141974
	.align 8
.LC17:
	.long	1160119021
	.long	1079710649
	.align 8
.LC18:
	.long	1851987427
	.long	1075525124
	.align 8
.LC19:
	.long	-490667965
	.long	1069416447
	.align 8
.LC20:
	.long	-1464900803
	.long	1078830058
	.align 8
.LC21:
	.long	-622736771
	.long	1034749543
	.align 8
.LC22:
	.long	2083450195
	.long	1079636589
	.align 8
.LC23:
	.long	-1557253655
	.long	1082906237
	.align 8
.LC24:
	.long	1345836323
	.long	1083202428
	.align 8
.LC25:
	.long	133277535
	.long	1081412659
	.align 8
.LC26:
	.long	-1901576475
	.long	1078478735
	.align 8
.LC27:
	.long	1294735415
	.long	1079427973
	.align 8
.LC28:
	.long	-1650011863
	.long	1078038344
	.align 8
.LC29:
	.long	-396448374
	.long	1074755260
	.align 8
.LC30:
	.long	1528942971
	.long	1069416437
	.align 8
.LC31:
	.long	-1590425956
	.long	1078027593
	.align 8
.LC32:
	.long	-1481793827
	.long	1042938913
	.align 8
.LC33:
	.long	-196193902
	.long	1075886769
	.align 8
.LC34:
	.long	-635927383
	.long	1079864186
	.align 8
.LC35:
	.long	-710747175
	.long	1080887512
	.align 8
.LC36:
	.long	351874261
	.long	1079988883
	.align 8
.LC37:
	.long	-1519074818
	.long	1075071817
	.align 8
.LC38:
	.long	394235618
	.long	1076998568
	.align 8
.LC39:
	.long	2138155364
	.long	1076395063
	.align 8
.LC40:
	.long	-108024128
	.long	1073935031
	.align 8
.LC41:
	.long	-1099559549
	.long	1069416258
	.align 8
.LC42:
	.long	-1965691684
	.long	1077243837
	.align 8
.LC43:
	.long	-162183948
	.long	1048373716
	.align 8
.LC44:
	.long	245738008
	.long	-1055786647
	.align 8
.LC45:
	.long	1998171484
	.long	1092900818
	.align 8
.LC46:
	.long	1921424409
	.long	1093006931
	.align 8
.LC47:
	.long	-1330159976
	.long	1090541466
	.align 8
.LC48:
	.long	-791116775
	.long	1086230882
	.align 8
.LC49:
	.long	1708170346
	.long	-1058560304
	.align 8
.LC50:
	.long	1090024469
	.long	-1060690713
	.align 8
.LC51:
	.long	1407497590
	.long	-1064846128
	.align 8
.LC52:
	.long	-1570276873
	.long	-1070578287
	.align 8
.LC53:
	.long	-525
	.long	-1078312961
	.align 8
.LC54:
	.long	-564408859
	.long	1080306854
	.align 8
.LC55:
	.long	-50356220
	.long	-1062047954
	.align 8
.LC56:
	.long	-813943221
	.long	1088113412
	.align 8
.LC57:
	.long	-1430597225
	.long	1088968557
	.align 8
.LC58:
	.long	224710185
	.long	1087442719
	.align 8
.LC59:
	.long	-411305927
	.long	1084170033
	.align 8
.LC60:
	.long	-1996642403
	.long	-1062967069
	.align 8
.LC61:
	.long	1764848463
	.long	-1063947066
	.align 8
.LC62:
	.long	1822931376
	.long	-1066994323
	.align 8
.LC63:
	.long	-905728693
	.long	-1071637274
	.align 8
.LC64:
	.long	-883326993
	.long	-1078312961
	.align 8
.LC65:
	.long	-10874446
	.long	1079267762
	.align 8
.LC66:
	.long	446800024
	.long	-1112081853
	.align 8
.LC67:
	.long	688533791
	.long	-1067391376
	.align 8
.LC68:
	.long	232054603
	.long	1084079226
	.align 8
.LC69:
	.long	-1508027226
	.long	1085647802
	.align 8
.LC70:
	.long	1150188698
	.long	1084909646
	.align 8
.LC71:
	.long	-1070469570
	.long	1082461931
	.align 8
.LC72:
	.long	1599871990
	.long	-1066703175
	.align 8
.LC73:
	.long	1192809823
	.long	-1066629165
	.align 8
.LC74:
	.long	-1034086694
	.long	-1068700559
	.align 8
.LC75:
	.long	855824895
	.long	-1072533310
	.align 8
.LC76:
	.long	1370418516
	.long	-1078312981
	.align 8
.LC77:
	.long	-858560540
	.long	1078449443
	.align 8
.LC78:
	.long	-745551793
	.long	-1103769687
	.align 8
.LC79:
	.long	-417601429
	.long	-1072441722
	.align 8
.LC80:
	.long	1010751700
	.long	1080262238
	.align 8
.LC81:
	.long	1221902377
	.long	1082596133
	.align 8
.LC82:
	.long	-834035465
	.long	1082633221
	.align 8
.LC83:
	.long	-612229958
	.long	1081057128
	.align 8
.LC84:
	.long	969895506
	.long	-1070244042
	.align 8
.LC85:
	.long	-569357654
	.long	-1069209181
	.align 8
.LC86:
	.long	-1050111873
	.long	-1070355998
	.align 8
.LC87:
	.long	1773883098
	.long	-1073347452
	.align 8
.LC88:
	.long	-1857507312
	.long	-1078313330
	.align 8
.LC89:
	.long	2024695039
	.long	1077774474
	.align 8
.LC90:
	.long	1153836754
	.long	-1098387162
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC91:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC92:
	.long	0
	.long	1072693248
	.align 8
.LC93:
	.long	0
	.long	1071120384
	.align 8
.LC94:
	.long	1346542445
	.long	1071779287
	.section	.rodata.cst16
	.align 16
.LC95:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC96:
	.long	1187646425
	.long	1047177978
	.align 8
.LC97:
	.long	-1172924824
	.long	1055966662
	.align 8
.LC98:
	.long	-1740166047
	.long	1062669727
	.align 8
.LC99:
	.long	0
	.long	1068498944
	.align 8
.LC100:
	.long	-809926952
	.long	1034627791
	.align 8
.LC101:
	.long	-914489556
	.long	1043704968
	.align 8
.LC102:
	.long	859800728
	.long	1051967480
	.align 8
.LC103:
	.long	-1177684380
	.long	1059610454
	.align 8
.LC104:
	.long	308510291
	.long	1066638603
	.align 8
.LC105:
	.long	0
	.long	1071644672
	.align 8
.LC106:
	.long	0
	.long	-1074790400
	.align 8
.LC107:
	.long	1841940611
	.long	-1075552464
	.align 8
.LC108:
	.long	1452344760
	.long	-1099387904
	.align 8
.LC109:
	.long	-1884899186
	.long	1056484099
	.align 8
.LC110:
	.long	1212478735
	.long	1063212517
	.align 8
.LC111:
	.long	1982409937
	.long	1068094407
	.align 8
.LC112:
	.long	339524746
	.long	1070143590
	.align 8
.LC113:
	.long	-624265430
	.long	1035096121
	.align 8
.LC114:
	.long	1537645190
	.long	1044037405
	.align 8
.LC115:
	.long	-1991340890
	.long	1052164186
	.align 8
.LC116:
	.long	1814394724
	.long	1059753097
	.align 8
.LC117:
	.long	1062054384
	.long	1066689805
	.align 8
.LC118:
	.long	1841940611
	.long	1071931184
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

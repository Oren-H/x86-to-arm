	.file	"erf.c"
	.text
	.p2align 4
	.type	erfc2, @function
erfc2:
	subq	$56, %rsp
	movapd	%xmm0, %xmm5
	andpd	.LC0(%rip), %xmm5
	movsd	%xmm5, 8(%rsp)
	cmpl	$1072955391, %edi
	jbe	.L8
	mulsd	%xmm0, %xmm0
	movsd	.LC1(%rip), %xmm3
	movapd	%xmm3, %xmm2
	divsd	%xmm0, %xmm2
	movapd	%xmm2, %xmm1
	cmpl	$1074191212, %edi
	jbe	.L9
	movsd	.LC39(%rip), %xmm0
	mulsd	.LC32(%rip), %xmm1
	subsd	.LC33(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC40(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC34(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC41(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC35(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC42(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC36(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC43(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC37(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC44(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC38(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC45(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm3, %xmm0
	movsd	%xmm0, 16(%rsp)
.L5:
	movq	8(%rsp), %rdx
	movsd	%xmm1, 40(%rsp)
	movabsq	$-4294967296, %rax
	andq	%rdx, %rax
	movq	%rax, %xmm2
	movq	%rax, 32(%rsp)
	movapd	%xmm2, %xmm0
	xorpd	.LC46(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	subsd	.LC47(%rip), %xmm0
	call	exp@PLT
	movsd	32(%rsp), %xmm2
	movsd	8(%rsp), %xmm4
	movsd	%xmm0, 24(%rsp)
	movsd	40(%rsp), %xmm1
	divsd	16(%rsp), %xmm1
	movapd	%xmm2, %xmm6
	addsd	%xmm4, %xmm2
	subsd	%xmm4, %xmm6
	movapd	%xmm6, %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	call	exp@PLT
	mulsd	24(%rsp), %xmm0
	divsd	8(%rsp), %xmm0
	addq	$56, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	movsd	.LC24(%rip), %xmm0
	mulsd	.LC16(%rip), %xmm1
	subsd	.LC17(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC25(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC18(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC26(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC19(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC27(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC20(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC28(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC21(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC29(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC22(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC30(%rip), %xmm0
	mulsd	%xmm2, %xmm1
	subsd	.LC23(%rip), %xmm1
	mulsd	%xmm2, %xmm0
	addsd	.LC31(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm3, %xmm0
	movsd	%xmm0, 16(%rsp)
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L8:
	movsd	.LC1(%rip), %xmm3
	movapd	%xmm5, %xmm0
	movsd	.LC2(%rip), %xmm1
	movsd	.LC9(%rip), %xmm2
	subsd	%xmm3, %xmm0
	mulsd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm2
	addsd	.LC3(%rip), %xmm1
	addsd	.LC10(%rip), %xmm2
	mulsd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm2
	subsd	.LC4(%rip), %xmm1
	addsd	.LC11(%rip), %xmm2
	mulsd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm2
	addsd	.LC5(%rip), %xmm1
	addsd	.LC12(%rip), %xmm2
	mulsd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm2
	subsd	.LC6(%rip), %xmm1
	addsd	.LC13(%rip), %xmm2
	mulsd	%xmm0, %xmm1
	mulsd	%xmm0, %xmm2
	addsd	.LC7(%rip), %xmm1
	addsd	.LC14(%rip), %xmm2
	mulsd	%xmm0, %xmm1
	mulsd	%xmm2, %xmm0
	subsd	.LC8(%rip), %xmm1
	addsd	%xmm3, %xmm0
	divsd	%xmm0, %xmm1
	movsd	.LC15(%rip), %xmm0
	addq	$56, %rsp
	subsd	%xmm1, %xmm0
	ret
	.size	erfc2, .-erfc2
	.p2align 4
	.globl	erf
	.type	erf, @function
erf:
	pushq	%rbx
	movq	%xmm0, %rdi
	shrq	$32, %rdi
	movl	%edi, %ebx
	andl	$2147483647, %edi
	subq	$16, %rsp
	shrl	$31, %ebx
	cmpl	$2146435071, %edi
	ja	.L21
	cmpl	$1072365567, %edi
	ja	.L13
	cmpl	$1043333119, %edi
	ja	.L14
	movsd	.LC48(%rip), %xmm1
	mulsd	%xmm0, %xmm1
	mulsd	.LC49(%rip), %xmm0
	addsd	%xmm0, %xmm1
	mulsd	.LC50(%rip), %xmm1
.L10:
	addq	$16, %rsp
	movapd	%xmm1, %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	movsd	.LC1(%rip), %xmm1
	cmpl	$1075314687, %edi
	ja	.L15
	movsd	%xmm1, 8(%rsp)
	call	erfc2
	movsd	8(%rsp), %xmm1
	subsd	%xmm0, %xmm1
.L15:
	testl	%ebx, %ebx
	je	.L10
	xorpd	.LC46(%rip), %xmm1
	addq	$16, %rsp
	popq	%rbx
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	movsd	.LC1(%rip), %xmm2
	addl	%ebx, %ebx
	movl	$1, %eax
	pxor	%xmm1, %xmm1
	subl	%ebx, %eax
	addq	$16, %rsp
	divsd	%xmm0, %xmm2
	cvtsi2sdl	%eax, %xmm1
	popq	%rbx
	addsd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	movapd	%xmm0, %xmm3
	movsd	.LC56(%rip), %xmm2
	movsd	.LC51(%rip), %xmm1
	mulsd	%xmm0, %xmm3
	mulsd	%xmm3, %xmm2
	addsd	.LC57(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	subsd	.LC52(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC58(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	subsd	.LC53(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC59(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	subsd	.LC54(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC60(%rip), %xmm2
	mulsd	%xmm3, %xmm1
	addsd	.LC55(%rip), %xmm1
	mulsd	%xmm3, %xmm2
	addsd	.LC1(%rip), %xmm2
	addq	$16, %rsp
	popq	%rbx
	divsd	%xmm2, %xmm1
	mulsd	%xmm0, %xmm1
	addsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	ret
	.size	erf, .-erf
	.p2align 4
	.globl	erfc
	.type	erfc, @function
erfc:
	movq	%xmm0, %rdi
	pushq	%rbx
	movapd	%xmm0, %xmm1
	shrq	$32, %rdi
	movl	%edi, %ebx
	andl	$2147483647, %edi
	shrl	$31, %ebx
	cmpl	$2146435071, %edi
	ja	.L37
	cmpl	$1072365567, %edi
	ja	.L25
	cmpl	$1013972991, %edi
	jbe	.L38
	mulsd	%xmm0, %xmm0
	movsd	.LC56(%rip), %xmm3
	movsd	.LC51(%rip), %xmm2
	mulsd	%xmm0, %xmm3
	addsd	.LC57(%rip), %xmm3
	mulsd	%xmm0, %xmm2
	subsd	.LC52(%rip), %xmm2
	mulsd	%xmm0, %xmm3
	addsd	.LC58(%rip), %xmm3
	mulsd	%xmm0, %xmm2
	subsd	.LC53(%rip), %xmm2
	mulsd	%xmm0, %xmm3
	addsd	.LC59(%rip), %xmm3
	mulsd	%xmm0, %xmm2
	subsd	.LC54(%rip), %xmm2
	mulsd	%xmm0, %xmm3
	addsd	.LC60(%rip), %xmm3
	mulsd	%xmm0, %xmm2
	addsd	.LC55(%rip), %xmm2
	mulsd	%xmm0, %xmm3
	movsd	.LC1(%rip), %xmm0
	addsd	%xmm0, %xmm3
	divsd	%xmm3, %xmm2
	mulsd	%xmm1, %xmm2
	cmpl	$1070596095, %edi
	jbe	.L31
	testl	%ebx, %ebx
	jne	.L31
	movsd	.LC63(%rip), %xmm0
	subsd	%xmm0, %xmm1
	addsd	%xmm2, %xmm1
	subsd	%xmm1, %xmm0
.L22:
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L25:
	cmpl	$1077673983, %edi
	jbe	.L39
	pxor	%xmm0, %xmm0
	testl	%ebx, %ebx
	je	.L22
	movsd	.LC62(%rip), %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L37:
	movsd	.LC1(%rip), %xmm2
	addl	%ebx, %ebx
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%ebx, %xmm0
	popq	%rbx
	divsd	%xmm1, %xmm2
	addsd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L31:
	addsd	%xmm1, %xmm2
	popq	%rbx
	subsd	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L39:
	call	erfc2
	testl	%ebx, %ebx
	je	.L22
	movsd	.LC62(%rip), %xmm1
	popq	%rbx
	subsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L38:
	movsd	.LC1(%rip), %xmm0
	popq	%rbx
	subsd	%xmm1, %xmm0
	ret
	.size	erfc, .-erfc
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 8
.LC2:
	.long	177604415
	.long	-1084113096
	.align 8
.LC3:
	.long	1503106539
	.long	1067592246
	.align 8
.LC4:
	.long	1027483884
	.long	1069310872
	.align 8
.LC5:
	.long	-2142166812
	.long	1070882762
	.align 8
.LC6:
	.long	-71777295
	.long	1071108672
	.align 8
.LC7:
	.long	-1382894771
	.long	1071287552
	.align 8
.LC8:
	.long	-1091078856
	.long	1063475640
	.align 8
.LC9:
	.long	1463096605
	.long	1065913172
	.align 8
.LC10:
	.long	1800527132
	.long	1066134978
	.align 8
.LC11:
	.long	-412928737
	.long	1069557344
	.align 8
.LC12:
	.long	-643831385
	.long	1068655452
	.align 8
.LC13:
	.long	-1830064333
	.long	1071729392
	.align 8
.LC14:
	.long	418308899
	.long	1069235814
	.align 8
.LC15:
	.long	-2147483648
	.long	1069798650
	.align 8
.LC16:
	.long	-962936228
	.long	-1071406865
	.align 8
.LC17:
	.long	1474614002
	.long	1079267941
	.align 8
.LC18:
	.long	-338908238
	.long	1080496988
	.align 8
.LC19:
	.long	-2077744538
	.long	1080315057
	.align 8
.LC20:
	.long	-456416371
	.long	1078931466
	.align 8
.LC21:
	.long	1102112550
	.long	1076174340
	.align 8
.LC22:
	.long	-457542816
	.long	1072051222
	.align 8
.LC23:
	.long	1611490357
	.long	1065628690
	.align 8
.LC24:
	.long	-294348190
	.long	-1079054350
	.align 8
.LC25:
	.long	-1907864941
	.long	1075464175
	.align 8
.LC26:
	.long	-297226708
	.long	1079716003
	.align 8
.LC27:
	.long	1466958612
	.long	1081790497
	.align 8
.LC28:
	.long	569124968
	.long	1082403609
	.align 8
.LC29:
	.long	-712369551
	.long	1081813261
	.align 8
.LC30:
	.long	1382737697
	.long	1080112396
	.align 8
.LC31:
	.long	-1116703097
	.long	1077126841
	.align 8
.LC32:
	.long	-1680066497
	.long	-1065469874
	.align 8
.LC33:
	.long	1781422482
	.long	1083180129
	.align 8
.LC34:
	.long	326496808
	.long	1082387592
	.align 8
.LC35:
	.long	1137044888
	.long	1080300637
	.align 8
.LC36:
	.long	1432328538
	.long	1077002761
	.align 8
.LC37:
	.long	1891796446
	.long	1072272314
	.align 8
.LC38:
	.long	971534154
	.long	1065628690
	.align 8
.LC39:
	.long	1114713442
	.long	-1070173982
	.align 8
.LC40:
	.long	-408950941
	.long	1081976948
	.align 8
.LC41:
	.long	-824230938
	.long	1084486169
	.align 8
.LC42:
	.long	1754014826
	.long	1084817335
	.align 8
.LC43:
	.long	412963096
	.long	1083704043
	.align 8
.LC44:
	.long	572235530
	.long	1081367726
	.align 8
.LC45:
	.long	639455632
	.long	1077827211
	.section	.rodata.cst16
	.align 16
.LC46:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC47:
	.long	0
	.long	1071775744
	.align 8
.LC48:
	.long	0
	.long	1075838976
	.align 8
.LC49:
	.long	-2112562327
	.long	1072721594
	.align 8
.LC50:
	.long	0
	.long	1069547520
	.align 8
.LC51:
	.long	301995692
	.long	-1090983210
	.align 8
.LC52:
	.long	593914084
	.long	1064805009
	.align 8
.LC53:
	.long	-606660273
	.long	1067264593
	.align 8
.LC54:
	.long	1763490067
	.long	1070910845
	.align 8
.LC55:
	.long	-2112562328
	.long	1069575866
	.align 8
.LC56:
	.long	1117937952
	.long	-1093624765
	.align 8
.LC57:
	.long	572267024
	.long	1059151305
	.align 8
.LC58:
	.long	-992777457
	.long	1064620066
	.align 8
.LC59:
	.long	1429655226
	.long	1068541260
	.align 8
.LC60:
	.long	-841294839
	.long	1071216505
	.align 8
.LC62:
	.long	0
	.long	1073741824
	.align 8
.LC63:
	.long	0
	.long	1071644672
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

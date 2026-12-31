	.file	"erff.c"
	.text
	.p2align 4
	.type	erfc2, @function
erfc2:
	movaps	%xmm0, %xmm4
	andps	.LC0(%rip), %xmm4
	cmpl	$1067450367, %edi
	jbe	.L10
	mulss	%xmm0, %xmm0
	subq	$40, %rsp
	movss	.LC1(%rip), %xmm3
	movaps	%xmm3, %xmm2
	divss	%xmm0, %xmm2
	movaps	%xmm2, %xmm1
	cmpl	$1077336940, %edi
	jbe	.L11
	movss	.LC39(%rip), %xmm0
	mulss	.LC32(%rip), %xmm1
	subss	.LC33(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC40(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC34(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC41(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC35(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC42(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC36(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC43(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC37(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC44(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC38(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC45(%rip), %xmm0
	mulss	%xmm2, %xmm0
	addss	%xmm3, %xmm0
	movss	%xmm0, 12(%rsp)
.L5:
	movd	%xmm4, %eax
	movss	%xmm1, 28(%rsp)
	andl	$-8192, %eax
	movss	%xmm4, 24(%rsp)
	movd	%eax, %xmm2
	movl	%eax, 20(%rsp)
	movaps	%xmm2, %xmm0
	xorps	.LC46(%rip), %xmm0
	mulss	%xmm2, %xmm0
	subss	.LC47(%rip), %xmm0
	call	expf@PLT
	movss	20(%rsp), %xmm2
	movss	24(%rsp), %xmm4
	movss	%xmm0, 16(%rsp)
	movss	28(%rsp), %xmm1
	divss	12(%rsp), %xmm1
	movaps	%xmm2, %xmm5
	addss	%xmm4, %xmm2
	movss	%xmm4, 20(%rsp)
	subss	%xmm4, %xmm5
	movaps	%xmm5, %xmm0
	mulss	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	call	expf@PLT
	mulss	16(%rsp), %xmm0
	movss	20(%rsp), %xmm4
	addq	$40, %rsp
	divss	%xmm4, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movss	.LC24(%rip), %xmm0
	mulss	.LC16(%rip), %xmm1
	subss	.LC17(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC25(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC18(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC26(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC19(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC27(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC20(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC28(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC21(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC29(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC22(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC30(%rip), %xmm0
	mulss	%xmm2, %xmm1
	subss	.LC23(%rip), %xmm1
	mulss	%xmm2, %xmm0
	addss	.LC31(%rip), %xmm0
	mulss	%xmm2, %xmm0
	addss	%xmm3, %xmm0
	movss	%xmm0, 12(%rsp)
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L10:
	movss	.LC1(%rip), %xmm0
	movss	.LC2(%rip), %xmm1
	subss	%xmm0, %xmm4
	mulss	%xmm4, %xmm1
	movaps	%xmm4, %xmm2
	addss	.LC3(%rip), %xmm1
	mulss	%xmm4, %xmm1
	subss	.LC4(%rip), %xmm1
	mulss	%xmm4, %xmm1
	addss	.LC5(%rip), %xmm1
	mulss	%xmm4, %xmm1
	subss	.LC6(%rip), %xmm1
	mulss	%xmm4, %xmm1
	addss	.LC7(%rip), %xmm1
	mulss	%xmm4, %xmm1
	mulss	.LC9(%rip), %xmm4
	subss	.LC8(%rip), %xmm1
	addss	.LC10(%rip), %xmm4
	mulss	%xmm2, %xmm4
	addss	.LC11(%rip), %xmm4
	mulss	%xmm2, %xmm4
	addss	.LC12(%rip), %xmm4
	mulss	%xmm2, %xmm4
	addss	.LC13(%rip), %xmm4
	mulss	%xmm2, %xmm4
	addss	.LC14(%rip), %xmm4
	mulss	%xmm2, %xmm4
	addss	%xmm0, %xmm4
	movss	.LC15(%rip), %xmm0
	divss	%xmm4, %xmm1
	subss	%xmm1, %xmm0
	ret
	.size	erfc2, .-erfc2
	.p2align 4
	.globl	erff
	.type	erff, @function
erff:
	pushq	%rbx
	movd	%xmm0, %edi
	movl	%edi, %ebx
	andl	$2147483647, %edi
	shrl	$31, %ebx
	subq	$16, %rsp
	cmpl	$2139095039, %edi
	ja	.L23
	cmpl	$1062731775, %edi
	ja	.L15
	cmpl	$830472191, %edi
	ja	.L16
	movss	.LC48(%rip), %xmm1
	mulss	%xmm0, %xmm1
	mulss	.LC49(%rip), %xmm0
	addss	%xmm0, %xmm1
	mulss	.LC50(%rip), %xmm1
.L12:
	addq	$16, %rsp
	movaps	%xmm1, %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	movss	.LC1(%rip), %xmm1
	cmpl	$1086324735, %edi
	ja	.L17
	movss	%xmm1, 12(%rsp)
	call	erfc2
	movss	12(%rsp), %xmm1
	subss	%xmm0, %xmm1
.L17:
	testl	%ebx, %ebx
	je	.L12
	xorps	.LC46(%rip), %xmm1
	addq	$16, %rsp
	popq	%rbx
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L23:
	movss	.LC1(%rip), %xmm2
	addl	%ebx, %ebx
	movl	$1, %eax
	pxor	%xmm1, %xmm1
	subl	%ebx, %eax
	addq	$16, %rsp
	divss	%xmm0, %xmm2
	cvtsi2ssl	%eax, %xmm1
	popq	%rbx
	addss	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	movaps	%xmm0, %xmm3
	movss	.LC56(%rip), %xmm2
	movss	.LC51(%rip), %xmm1
	mulss	%xmm0, %xmm3
	mulss	%xmm3, %xmm2
	addss	.LC57(%rip), %xmm2
	mulss	%xmm3, %xmm1
	subss	.LC52(%rip), %xmm1
	mulss	%xmm3, %xmm2
	addss	.LC58(%rip), %xmm2
	mulss	%xmm3, %xmm1
	subss	.LC53(%rip), %xmm1
	mulss	%xmm3, %xmm2
	addss	.LC59(%rip), %xmm2
	mulss	%xmm3, %xmm1
	subss	.LC54(%rip), %xmm1
	mulss	%xmm3, %xmm2
	addss	.LC60(%rip), %xmm2
	mulss	%xmm3, %xmm1
	addss	.LC55(%rip), %xmm1
	mulss	%xmm3, %xmm2
	addss	.LC1(%rip), %xmm2
	addq	$16, %rsp
	popq	%rbx
	divss	%xmm2, %xmm1
	mulss	%xmm0, %xmm1
	addss	%xmm0, %xmm1
	movaps	%xmm1, %xmm0
	ret
	.size	erff, .-erff
	.p2align 4
	.globl	erfcf
	.type	erfcf, @function
erfcf:
	movd	%xmm0, %edi
	pushq	%rbx
	movaps	%xmm0, %xmm1
	movl	%edi, %ebx
	andl	$2147483647, %edi
	shrl	$31, %ebx
	cmpl	$2139095039, %edi
	ja	.L39
	cmpl	$1062731775, %edi
	ja	.L27
	cmpl	$595591167, %edi
	jbe	.L40
	mulss	%xmm0, %xmm0
	movss	.LC56(%rip), %xmm3
	movss	.LC51(%rip), %xmm2
	mulss	%xmm0, %xmm3
	addss	.LC57(%rip), %xmm3
	mulss	%xmm0, %xmm2
	subss	.LC52(%rip), %xmm2
	mulss	%xmm0, %xmm3
	addss	.LC58(%rip), %xmm3
	mulss	%xmm0, %xmm2
	subss	.LC53(%rip), %xmm2
	mulss	%xmm0, %xmm3
	addss	.LC59(%rip), %xmm3
	mulss	%xmm0, %xmm2
	subss	.LC54(%rip), %xmm2
	mulss	%xmm0, %xmm3
	addss	.LC60(%rip), %xmm3
	mulss	%xmm0, %xmm2
	addss	.LC55(%rip), %xmm2
	mulss	%xmm0, %xmm3
	movss	.LC1(%rip), %xmm0
	addss	%xmm0, %xmm3
	divss	%xmm3, %xmm2
	mulss	%xmm1, %xmm2
	cmpl	$1048575999, %edi
	jbe	.L33
	testl	%ebx, %ebx
	jne	.L33
	movss	.LC63(%rip), %xmm0
	subss	%xmm0, %xmm1
	addss	%xmm2, %xmm1
	subss	%xmm1, %xmm0
.L24:
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L27:
	cmpl	$1105199103, %edi
	jbe	.L41
	pxor	%xmm0, %xmm0
	testl	%ebx, %ebx
	je	.L24
	movss	.LC62(%rip), %xmm0
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L39:
	movss	.LC1(%rip), %xmm2
	addl	%ebx, %ebx
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%ebx, %xmm0
	popq	%rbx
	divss	%xmm1, %xmm2
	addss	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L33:
	addss	%xmm1, %xmm2
	popq	%rbx
	subss	%xmm2, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L41:
	call	erfc2
	testl	%ebx, %ebx
	je	.L24
	movss	.LC62(%rip), %xmm1
	popq	%rbx
	subss	%xmm0, %xmm1
	movaps	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	movss	.LC1(%rip), %xmm0
	popq	%rbx
	subss	%xmm1, %xmm0
	ret
	.size	erfcf, .-erfcf
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1065353216
	.align 4
.LC2:
	.long	-1156712000
	.align 4
.LC3:
	.long	1024545203
	.align 4
.LC4:
	.long	1038294210
	.align 4
.LC5:
	.long	1050869332
	.align 4
.LC6:
	.long	1052676616
	.align 4
.LC7:
	.long	1054107653
	.align 4
.LC8:
	.long	991612358
	.align 4
.LC9:
	.long	1011112611
	.align 4
.LC10:
	.long	1012887059
	.align 4
.LC11:
	.long	1040265991
	.align 4
.LC12:
	.long	1033050855
	.align 4
.LC13:
	.long	1057642373
	.align 4
.LC14:
	.long	1037693745
	.align 4
.LC15:
	.long	1042196436
	.align 4
.LC16:
	.long	-1055062146
	.align 4
.LC17:
	.long	1117950763
	.align 4
.LC18:
	.long	1127783143
	.align 4
.LC19:
	.long	1126327692
	.align 4
.LC20:
	.long	1115258967
	.align 4
.LC21:
	.long	1093201954
	.align 4
.LC22:
	.long	1060217015
	.align 4
.LC23:
	.long	1008836755
	.align 4
.LC24:
	.long	-1116242025
	.align 4
.LC25:
	.long	1087520636
	.align 4
.LC26:
	.long	1121535263
	.align 4
.LC27:
	.long	1138131211
	.align 4
.LC28:
	.long	1143036105
	.align 4
.LC29:
	.long	1138313327
	.align 4
.LC30:
	.long	1124706403
	.align 4
.LC31:
	.long	1100821966
	.align 4
.LC32:
	.long	-1007566219
	.align 4
.LC33:
	.long	1149248267
	.align 4
.LC34:
	.long	1142907969
	.align 4
.LC35:
	.long	1126212330
	.align 4
.LC36:
	.long	1099829323
	.align 4
.LC37:
	.long	1061985748
	.align 4
.LC38:
	.long	1008836754
	.align 4
.LC39:
	.long	-1045199086
	.align 4
.LC40:
	.long	1139622823
	.align 4
.LC41:
	.long	1159696590
	.align 4
.LC42:
	.long	1162345915
	.align 4
.LC43:
	.long	1153439577
	.align 4
.LC44:
	.long	1134749041
	.align 4
.LC45:
	.long	1106424921
	.section	.rodata.cst16
	.align 16
.LC46:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC47:
	.long	1058013184
	.align 4
.LC48:
	.long	1090519040
	.align 4
.LC49:
	.long	1065579988
	.align 4
.LC50:
	.long	1040187392
	.align 4
.LC51:
	.long	-1211672911
	.align 4
.LC52:
	.long	1002247305
	.align 4
.LC53:
	.long	1021923983
	.align 4
.LC54:
	.long	1051093995
	.align 4
.LC55:
	.long	1040414164
	.align 4
.LC56:
	.long	-1232805350
	.align 4
.LC57:
	.long	957017673
	.align 4
.LC58:
	.long	1000767766
	.align 4
.LC59:
	.long	1032137315
	.align 4
.LC60:
	.long	1053539278
	.align 4
.LC62:
	.long	1073741824
	.align 4
.LC63:
	.long	1056964608
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

	.file	"kernels_c.cpp"
	.intel_syntax noprefix
	.text
	.section	.text._ZSt4sqrtf,"axG",@progbits,std::sqrt(float),comdat
	.weak	std::sqrt(float)
	.type	std::sqrt(float), @function
std::sqrt(float):
.LFB85:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	movss	DWORD PTR -4[rbp], xmm0
	mov	eax, DWORD PTR -4[rbp]
	movd	xmm0, eax
	call	sqrtf@PLT
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE85:
	.size	std::sqrt(float), .-std::sqrt(float)
	.text
	.globl	c_O0::euclideanDistanceC(float const*, float const*, unsigned long)
	.type	c_O0::euclideanDistanceC(float const*, float const*, unsigned long), @function
c_O0::euclideanDistanceC(float const*, float const*, unsigned long):
.LFB952:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	pxor	xmm0, xmm0
	movss	DWORD PTR -16[rbp], xmm0
	mov	QWORD PTR -8[rbp], 0
	jmp	.L4
.L5:
	mov	rax, QWORD PTR -8[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	movss	xmm0, DWORD PTR [rax]
	mov	rax, QWORD PTR -8[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -32[rbp]
	add	rax, rdx
	movss	xmm1, DWORD PTR [rax]
	subss	xmm0, xmm1
	movss	DWORD PTR -12[rbp], xmm0
	movss	xmm0, DWORD PTR -12[rbp]
	mulss	xmm0, xmm0
	movss	xmm1, DWORD PTR -16[rbp]
	addss	xmm0, xmm1
	movss	DWORD PTR -16[rbp], xmm0
	add	QWORD PTR -8[rbp], 1
.L4:
	mov	rax, QWORD PTR -8[rbp]
	cmp	rax, QWORD PTR -40[rbp]
	jb	.L5
	mov	eax, DWORD PTR -16[rbp]
	movd	xmm0, eax
	call	std::sqrt(float)
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE952:
	.size	c_O0::euclideanDistanceC(float const*, float const*, unsigned long), .-c_O0::euclideanDistanceC(float const*, float const*, unsigned long)
	.globl	c_O0::centerVectorC(float const*, float const*, unsigned long)
	.type	c_O0::centerVectorC(float const*, float const*, unsigned long), @function
c_O0::centerVectorC(float const*, float const*, unsigned long):
.LFB953:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	rax, QWORD PTR -40[rbp]
	sal	rax, 2
	mov	rdi, rax
	call	malloc@PLT
	mov	QWORD PTR -8[rbp], rax
	mov	QWORD PTR -16[rbp], 0
	jmp	.L8
.L9:
	mov	rax, QWORD PTR -16[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	movss	xmm0, DWORD PTR [rax]
	mov	rax, QWORD PTR -16[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -32[rbp]
	add	rax, rdx
	movss	xmm1, DWORD PTR [rax]
	mov	rax, QWORD PTR -16[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	subss	xmm0, xmm1
	movss	DWORD PTR [rax], xmm0
	add	QWORD PTR -16[rbp], 1
.L8:
	mov	rax, QWORD PTR -16[rbp]
	cmp	rax, QWORD PTR -40[rbp]
	jb	.L9
	mov	rax, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE953:
	.size	c_O0::centerVectorC(float const*, float const*, unsigned long), .-c_O0::centerVectorC(float const*, float const*, unsigned long)
	.globl	c_O0::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.type	c_O0::calculateMeanVectorC(float**, unsigned long, unsigned long), @function
c_O0::calculateMeanVectorC(float**, unsigned long, unsigned long):
.LFB954:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 80
	mov	QWORD PTR -56[rbp], rdi
	mov	QWORD PTR -64[rbp], rsi
	mov	QWORD PTR -72[rbp], rdx
	mov	rax, QWORD PTR -72[rbp]
	sal	rax, 2
	mov	rdi, rax
	call	malloc@PLT
	mov	QWORD PTR -8[rbp], rax
	mov	QWORD PTR -40[rbp], 0
	jmp	.L12
.L13:
	mov	rax, QWORD PTR -40[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	pxor	xmm0, xmm0
	movss	DWORD PTR [rax], xmm0
	add	QWORD PTR -40[rbp], 1
.L12:
	mov	rax, QWORD PTR -40[rbp]
	cmp	rax, QWORD PTR -72[rbp]
	jb	.L13
	mov	QWORD PTR -32[rbp], 0
	jmp	.L14
.L17:
	mov	QWORD PTR -24[rbp], 0
	jmp	.L15
.L16:
	mov	rax, QWORD PTR -24[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	movss	xmm1, DWORD PTR [rax]
	mov	rax, QWORD PTR -32[rbp]
	lea	rdx, 0[0+rax*8]
	mov	rax, QWORD PTR -56[rbp]
	add	rax, rdx
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR -24[rbp]
	sal	rax, 2
	add	rax, rdx
	movss	xmm0, DWORD PTR [rax]
	mov	rax, QWORD PTR -24[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	addss	xmm0, xmm1
	movss	DWORD PTR [rax], xmm0
	add	QWORD PTR -24[rbp], 1
.L15:
	mov	rax, QWORD PTR -24[rbp]
	cmp	rax, QWORD PTR -72[rbp]
	jb	.L16
	add	QWORD PTR -32[rbp], 1
.L14:
	mov	rax, QWORD PTR -32[rbp]
	cmp	rax, QWORD PTR -64[rbp]
	jb	.L17
	mov	rax, QWORD PTR -64[rbp]
	test	rax, rax
	js	.L18
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	jmp	.L19
.L18:
	mov	rdx, rax
	shr	rdx
	and	eax, 1
	or	rdx, rax
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rdx
	addss	xmm0, xmm0
.L19:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	movss	DWORD PTR -44[rbp], xmm1
	mov	QWORD PTR -16[rbp], 0
	jmp	.L20
.L21:
	mov	rax, QWORD PTR -16[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	movss	xmm0, DWORD PTR [rax]
	mov	rax, QWORD PTR -16[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	mulss	xmm0, DWORD PTR -44[rbp]
	movss	DWORD PTR [rax], xmm0
	add	QWORD PTR -16[rbp], 1
.L20:
	mov	rax, QWORD PTR -16[rbp]
	cmp	rax, QWORD PTR -72[rbp]
	jb	.L21
	mov	rax, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE954:
	.size	c_O0::calculateMeanVectorC(float**, unsigned long, unsigned long), .-c_O0::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.globl	c_O0::dotProductC(float const*, float const*, unsigned long)
	.type	c_O0::dotProductC(float const*, float const*, unsigned long), @function
c_O0::dotProductC(float const*, float const*, unsigned long):
.LFB955:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	pxor	xmm0, xmm0
	movss	DWORD PTR -12[rbp], xmm0
	mov	QWORD PTR -8[rbp], 0
	jmp	.L24
.L25:
	mov	rax, QWORD PTR -8[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	movss	xmm1, DWORD PTR [rax]
	mov	rax, QWORD PTR -8[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -32[rbp]
	add	rax, rdx
	movss	xmm0, DWORD PTR [rax]
	mulss	xmm0, xmm1
	movss	xmm1, DWORD PTR -12[rbp]
	addss	xmm0, xmm1
	movss	DWORD PTR -12[rbp], xmm0
	add	QWORD PTR -8[rbp], 1
.L24:
	mov	rax, QWORD PTR -8[rbp]
	cmp	rax, QWORD PTR -40[rbp]
	jb	.L25
	movss	xmm0, DWORD PTR -12[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE955:
	.size	c_O0::dotProductC(float const*, float const*, unsigned long), .-c_O0::dotProductC(float const*, float const*, unsigned long)
	.globl	c_O0::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.type	c_O0::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), @function
c_O0::projectIntoPCAC(float const*, float**, unsigned long, unsigned long):
.LFB956:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 56
	.cfi_offset 3, -24
	mov	QWORD PTR -40[rbp], rdi
	mov	QWORD PTR -48[rbp], rsi
	mov	QWORD PTR -56[rbp], rdx
	mov	QWORD PTR -64[rbp], rcx
	mov	rax, QWORD PTR -56[rbp]
	sal	rax, 2
	mov	rdi, rax
	call	malloc@PLT
	mov	QWORD PTR -24[rbp], rax
	mov	QWORD PTR -32[rbp], 0
	jmp	.L28
.L29:
	mov	rax, QWORD PTR -32[rbp]
	lea	rdx, 0[0+rax*8]
	mov	rax, QWORD PTR -48[rbp]
	add	rax, rdx
	mov	rax, QWORD PTR [rax]
	mov	rdx, QWORD PTR -32[rbp]
	lea	rcx, 0[0+rdx*4]
	mov	rdx, QWORD PTR -24[rbp]
	lea	rbx, [rcx+rdx]
	mov	rdx, QWORD PTR -64[rbp]
	mov	rcx, QWORD PTR -40[rbp]
	mov	rsi, rcx
	mov	rdi, rax
	call	c_O0::dotProductC(float const*, float const*, unsigned long)
	movd	eax, xmm0
	mov	DWORD PTR [rbx], eax
	add	QWORD PTR -32[rbp], 1
.L28:
	mov	rax, QWORD PTR -32[rbp]
	cmp	rax, QWORD PTR -56[rbp]
	jb	.L29
	mov	rax, QWORD PTR -24[rbp]
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE956:
	.size	c_O0::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), .-c_O0::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.globl	c_O0::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.type	c_O0::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), @function
c_O0::calculateCovarianceMatrixC(float**, unsigned long, unsigned long):
.LFB957:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 96
	mov	QWORD PTR -72[rbp], rdi
	mov	QWORD PTR -80[rbp], rsi
	mov	QWORD PTR -88[rbp], rdx
	mov	rax, QWORD PTR -88[rbp]
	imul	rax, rax
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -16[rbp]
	sal	rax, 2
	mov	rdi, rax
	call	malloc@PLT
	mov	QWORD PTR -8[rbp], rax
	mov	QWORD PTR -56[rbp], 0
	jmp	.L32
.L33:
	mov	rax, QWORD PTR -56[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	pxor	xmm0, xmm0
	movss	DWORD PTR [rax], xmm0
	add	QWORD PTR -56[rbp], 1
.L32:
	mov	rax, QWORD PTR -56[rbp]
	cmp	rax, QWORD PTR -16[rbp]
	jb	.L33
	mov	QWORD PTR -48[rbp], 0
	jmp	.L34
.L39:
	mov	QWORD PTR -40[rbp], 0
	jmp	.L35
.L38:
	mov	QWORD PTR -32[rbp], 0
	jmp	.L36
.L37:
	mov	rax, QWORD PTR -40[rbp]
	imul	rax, QWORD PTR -88[rbp]
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	add	rax, rdx
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	movss	xmm1, DWORD PTR [rax]
	mov	rax, QWORD PTR -48[rbp]
	lea	rdx, 0[0+rax*8]
	mov	rax, QWORD PTR -72[rbp]
	add	rax, rdx
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR -40[rbp]
	sal	rax, 2
	add	rax, rdx
	movss	xmm2, DWORD PTR [rax]
	mov	rax, QWORD PTR -48[rbp]
	lea	rdx, 0[0+rax*8]
	mov	rax, QWORD PTR -72[rbp]
	add	rax, rdx
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR -32[rbp]
	sal	rax, 2
	add	rax, rdx
	movss	xmm0, DWORD PTR [rax]
	mulss	xmm0, xmm2
	mov	rax, QWORD PTR -40[rbp]
	imul	rax, QWORD PTR -88[rbp]
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	add	rax, rdx
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	addss	xmm0, xmm1
	movss	DWORD PTR [rax], xmm0
	add	QWORD PTR -32[rbp], 1
.L36:
	mov	rax, QWORD PTR -32[rbp]
	cmp	rax, QWORD PTR -88[rbp]
	jb	.L37
	add	QWORD PTR -40[rbp], 1
.L35:
	mov	rax, QWORD PTR -40[rbp]
	cmp	rax, QWORD PTR -88[rbp]
	jb	.L38
	add	QWORD PTR -48[rbp], 1
.L34:
	mov	rax, QWORD PTR -48[rbp]
	cmp	rax, QWORD PTR -80[rbp]
	jb	.L39
	mov	rax, QWORD PTR -80[rbp]
	test	rax, rax
	js	.L40
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	jmp	.L41
.L40:
	mov	rdx, rax
	shr	rdx
	and	eax, 1
	or	rdx, rax
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rdx
	addss	xmm0, xmm0
.L41:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	movss	DWORD PTR -60[rbp], xmm1
	mov	QWORD PTR -24[rbp], 0
	jmp	.L42
.L43:
	mov	rax, QWORD PTR -24[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	movss	xmm0, DWORD PTR [rax]
	mov	rax, QWORD PTR -24[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -8[rbp]
	add	rax, rdx
	mulss	xmm0, DWORD PTR -60[rbp]
	movss	DWORD PTR [rax], xmm0
	add	QWORD PTR -24[rbp], 1
.L42:
	mov	rax, QWORD PTR -24[rbp]
	cmp	rax, QWORD PTR -16[rbp]
	jb	.L43
	mov	rax, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE957:
	.size	c_O0::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), .-c_O0::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.section	.rodata
	.align 4
.LC1:
	.long	1065353216
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.2) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:

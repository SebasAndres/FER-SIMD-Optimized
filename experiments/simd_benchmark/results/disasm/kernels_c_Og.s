	.file	"kernels_c.cpp"
	.intel_syntax noprefix
	.text
	.globl	c_Og::euclideanDistanceC(float const*, float const*, unsigned long)
	.type	c_Og::euclideanDistanceC(float const*, float const*, unsigned long), @function
c_Og::euclideanDistanceC(float const*, float const*, unsigned long):
.LFB962:
	.cfi_startproc
	endbr64
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	mov	eax, 0
	pxor	xmm1, xmm1
	jmp	.L2
.L3:
	movss	xmm0, DWORD PTR [rdi+rax*4]
	subss	xmm0, DWORD PTR [rsi+rax*4]
	mulss	xmm0, xmm0
	addss	xmm1, xmm0
	add	rax, 1
.L2:
	cmp	rax, rdx
	jb	.L3
	movaps	xmm0, xmm1
	call	sqrtf@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE962:
	.size	c_Og::euclideanDistanceC(float const*, float const*, unsigned long), .-c_Og::euclideanDistanceC(float const*, float const*, unsigned long)
	.globl	c_Og::centerVectorC(float const*, float const*, unsigned long)
	.type	c_Og::centerVectorC(float const*, float const*, unsigned long), @function
c_Og::centerVectorC(float const*, float const*, unsigned long):
.LFB963:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	r12, rdi
	mov	rbp, rsi
	mov	rbx, rdx
	lea	rdi, 0[0+rdx*4]
	call	malloc@PLT
	mov	edx, 0
	jmp	.L6
.L7:
	movss	xmm0, DWORD PTR [r12+rdx*4]
	subss	xmm0, DWORD PTR 0[rbp+rdx*4]
	movss	DWORD PTR [rax+rdx*4], xmm0
	add	rdx, 1
.L6:
	cmp	rdx, rbx
	jb	.L7
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE963:
	.size	c_Og::centerVectorC(float const*, float const*, unsigned long), .-c_Og::centerVectorC(float const*, float const*, unsigned long)
	.globl	c_Og::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.type	c_Og::calculateMeanVectorC(float**, unsigned long, unsigned long), @function
c_Og::calculateMeanVectorC(float**, unsigned long, unsigned long):
.LFB964:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbp, rdi
	mov	r12, rsi
	mov	rbx, rdx
	lea	rdi, 0[0+rdx*4]
	call	malloc@PLT
	mov	rdi, rax
	mov	eax, 0
	jmp	.L10
.L11:
	mov	DWORD PTR [rdi+rax*4], 0x00000000
	add	rax, 1
.L10:
	cmp	rax, rbx
	jb	.L11
	mov	esi, 0
	jmp	.L12
.L13:
	lea	rdx, [rdi+rax*4]
	mov	rcx, QWORD PTR 0[rbp+rsi*8]
	movss	xmm0, DWORD PTR [rdx]
	addss	xmm0, DWORD PTR [rcx+rax*4]
	movss	DWORD PTR [rdx], xmm0
	add	rax, 1
.L14:
	cmp	rax, rbx
	jb	.L13
	add	rsi, 1
.L12:
	cmp	rsi, r12
	jnb	.L21
	mov	eax, 0
	jmp	.L14
.L21:
	test	r12, r12
	js	.L15
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, r12
.L16:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	mov	eax, 0
	jmp	.L17
.L15:
	mov	rax, r12
	shr	rax
	and	r12d, 1
	or	rax, r12
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	addss	xmm0, xmm0
	jmp	.L16
.L18:
	lea	rdx, [rdi+rax*4]
	movaps	xmm0, xmm1
	mulss	xmm0, DWORD PTR [rdx]
	movss	DWORD PTR [rdx], xmm0
	add	rax, 1
.L17:
	cmp	rax, rbx
	jb	.L18
	mov	rax, rdi
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE964:
	.size	c_Og::calculateMeanVectorC(float**, unsigned long, unsigned long), .-c_Og::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.globl	c_Og::dotProductC(float const*, float const*, unsigned long)
	.type	c_Og::dotProductC(float const*, float const*, unsigned long), @function
c_Og::dotProductC(float const*, float const*, unsigned long):
.LFB965:
	.cfi_startproc
	endbr64
	mov	eax, 0
	pxor	xmm1, xmm1
	jmp	.L23
.L24:
	movss	xmm0, DWORD PTR [rsi+rax*4]
	mulss	xmm0, DWORD PTR [rdi+rax*4]
	addss	xmm1, xmm0
	add	rax, 1
.L23:
	cmp	rax, rdx
	jb	.L24
	movaps	xmm0, xmm1
	ret
	.cfi_endproc
.LFE965:
	.size	c_Og::dotProductC(float const*, float const*, unsigned long), .-c_Og::dotProductC(float const*, float const*, unsigned long)
	.globl	c_Og::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.type	c_Og::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), @function
c_Og::projectIntoPCAC(float const*, float**, unsigned long, unsigned long):
.LFB966:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	r15, rdi
	mov	r14, rsi
	mov	r12, rdx
	mov	QWORD PTR 8[rsp], rcx
	lea	rdi, 0[0+rdx*4]
	call	malloc@PLT
	mov	r13, rax
	mov	ebx, 0
	jmp	.L26
.L27:
	lea	rbp, 0[r13+rbx*4]
	mov	rdx, QWORD PTR 8[rsp]
	mov	rsi, r15
	mov	rdi, QWORD PTR [r14+rbx*8]
	call	c_Og::dotProductC(float const*, float const*, unsigned long)
	movss	DWORD PTR 0[rbp], xmm0
	add	rbx, 1
.L26:
	cmp	rbx, r12
	jb	.L27
	mov	rax, r13
	add	rsp, 24
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE966:
	.size	c_Og::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), .-c_Og::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.globl	c_Og::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.type	c_Og::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), @function
c_Og::calculateCovarianceMatrixC(float**, unsigned long, unsigned long):
.LFB967:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	mov	rbp, rdi
	mov	r13, rsi
	mov	rbx, rdx
	mov	r12, rdx
	imul	r12, rdx
	lea	rdi, 0[0+r12*4]
	call	malloc@PLT
	mov	r8, rax
	mov	eax, 0
	jmp	.L30
.L31:
	mov	DWORD PTR [r8+rax*4], 0x00000000
	add	rax, 1
.L30:
	cmp	rax, r12
	jb	.L31
	mov	edi, 0
	jmp	.L32
.L33:
	mov	rdx, rsi
	imul	rdx, rbx
	add	rdx, rax
	lea	rdx, [r8+rdx*4]
	mov	rcx, QWORD PTR 0[rbp+rdi*8]
	movss	xmm0, DWORD PTR [rcx+rax*4]
	mulss	xmm0, DWORD PTR [rcx+rsi*4]
	addss	xmm0, DWORD PTR [rdx]
	movss	DWORD PTR [rdx], xmm0
	add	rax, 1
.L34:
	cmp	rax, rbx
	jb	.L33
	add	rsi, 1
.L35:
	cmp	rsi, rbx
	jnb	.L43
	mov	eax, 0
	jmp	.L34
.L43:
	add	rdi, 1
.L32:
	cmp	rdi, r13
	jnb	.L44
	mov	esi, 0
	jmp	.L35
.L44:
	test	r13, r13
	js	.L36
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, r13
.L37:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	mov	eax, 0
	jmp	.L38
.L36:
	mov	rax, r13
	shr	rax
	and	r13d, 1
	or	rax, r13
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	addss	xmm0, xmm0
	jmp	.L37
.L39:
	lea	rdx, [r8+rax*4]
	movaps	xmm0, xmm1
	mulss	xmm0, DWORD PTR [rdx]
	movss	DWORD PTR [rdx], xmm0
	add	rax, 1
.L38:
	cmp	rax, r12
	jb	.L39
	mov	rax, r8
	add	rsp, 8
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE967:
	.size	c_Og::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), .-c_Og::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.section	.rodata.cst4,"aM",@progbits,4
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

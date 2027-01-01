	.file	"kernels_c.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	c_O2::euclideanDistanceC(float const*, float const*, unsigned long)
	.type	c_O2::euclideanDistanceC(float const*, float const*, unsigned long), @function
c_O2::euclideanDistanceC(float const*, float const*, unsigned long):
.LFB962:
	.cfi_startproc
	endbr64
	test	rdx, rdx
	je	.L7
	pxor	xmm2, xmm2
	xor	eax, eax
	movaps	xmm0, xmm2
	.p2align 4,,10
	.p2align 3
.L3:
	movss	xmm1, DWORD PTR [rdi+rax*4]
	subss	xmm1, DWORD PTR [rsi+rax*4]
	add	rax, 1
	mulss	xmm1, xmm1
	addss	xmm0, xmm1
	cmp	rdx, rax
	jne	.L3
	ucomiss	xmm2, xmm0
	ja	.L12
	sqrtss	xmm0, xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	pxor	xmm0, xmm0
	sqrtss	xmm0, xmm0
	ret
.L12:
	jmp	sqrtf@PLT
	.cfi_endproc
.LFE962:
	.size	c_O2::euclideanDistanceC(float const*, float const*, unsigned long), .-c_O2::euclideanDistanceC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O2::centerVectorC(float const*, float const*, unsigned long)
	.type	c_O2::centerVectorC(float const*, float const*, unsigned long), @function
c_O2::centerVectorC(float const*, float const*, unsigned long):
.LFB963:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	r12, rsi
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	lea	rdi, 0[0+rdx*4]
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdx
	call	malloc@PLT
	test	rbx, rbx
	je	.L13
	xor	ecx, ecx
	.p2align 4,,10
	.p2align 3
.L15:
	movss	xmm0, DWORD PTR 0[rbp+rcx*4]
	subss	xmm0, DWORD PTR [r12+rcx*4]
	movss	DWORD PTR [rax+rcx*4], xmm0
	add	rcx, 1
	cmp	rbx, rcx
	jne	.L15
.L13:
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE963:
	.size	c_O2::centerVectorC(float const*, float const*, unsigned long), .-c_O2::centerVectorC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O2::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.type	c_O2::calculateMeanVectorC(float**, unsigned long, unsigned long), @function
c_O2::calculateMeanVectorC(float**, unsigned long, unsigned long):
.LFB964:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rsi
	mov	esi, 1
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	lea	rbp, 0[0+rdx*4]
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rdi, rbp
	mov	rbx, rdx
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	call	calloc@PLT
	xor	esi, esi
	test	rbx, rbx
	je	.L22
	test	r12, r12
	je	.L46
	.p2align 4,,10
	.p2align 3
.L26:
	test	rbx, rbx
	je	.L29
	mov	rcx, QWORD PTR 0[r13+rsi*8]
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L25:
	movss	xmm0, DWORD PTR [rax+rdx*4]
	addss	xmm0, DWORD PTR [rcx+rdx*4]
	movss	DWORD PTR [rax+rdx*4], xmm0
	add	rdx, 1
	cmp	rbx, rdx
	jne	.L25
.L29:
	add	rsi, 1
	cmp	r12, rsi
	ja	.L26
	test	r12, r12
	js	.L30
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, r12
.L31:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	test	rbx, rbx
	je	.L21
.L34:
	mov	rdx, rax
	lea	rcx, 0[rbp+rax]
	.p2align 4,,10
	.p2align 3
.L33:
	movss	xmm0, DWORD PTR [rdx]
	add	rdx, 4
	mulss	xmm0, xmm1
	movss	DWORD PTR -4[rdx], xmm0
	cmp	rdx, rcx
	jne	.L33
.L21:
	add	rsp, 8
	.cfi_remember_state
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
.L30:
	.cfi_restore_state
	mov	rdx, r12
	and	r12d, 1
	pxor	xmm0, xmm0
	shr	rdx
	or	rdx, r12
	cvtsi2ss	xmm0, rdx
	addss	xmm0, xmm0
	jmp	.L31
.L22:
	test	r12, r12
	jne	.L26
	jmp	.L21
.L46:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, DWORD PTR .LC0[rip]
	jmp	.L34
	.cfi_endproc
.LFE964:
	.size	c_O2::calculateMeanVectorC(float**, unsigned long, unsigned long), .-c_O2::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O2::dotProductC(float const*, float const*, unsigned long)
	.type	c_O2::dotProductC(float const*, float const*, unsigned long), @function
c_O2::dotProductC(float const*, float const*, unsigned long):
.LFB965:
	.cfi_startproc
	endbr64
	test	rdx, rdx
	je	.L50
	xor	eax, eax
	pxor	xmm1, xmm1
	.p2align 4,,10
	.p2align 3
.L49:
	movss	xmm0, DWORD PTR [rdi+rax*4]
	mulss	xmm0, DWORD PTR [rsi+rax*4]
	add	rax, 1
	addss	xmm1, xmm0
	cmp	rdx, rax
	jne	.L49
	movaps	xmm0, xmm1
	ret
	.p2align 4,,10
	.p2align 3
.L50:
	pxor	xmm1, xmm1
	movaps	xmm0, xmm1
	ret
	.cfi_endproc
.LFE965:
	.size	c_O2::dotProductC(float const*, float const*, unsigned long), .-c_O2::dotProductC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O2::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.type	c_O2::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), @function
c_O2::projectIntoPCAC(float const*, float**, unsigned long, unsigned long):
.LFB966:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rsi
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdi
	lea	rdi, 0[0+rdx*4]
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rcx
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	call	malloc@PLT
	test	r12, r12
	je	.L52
	xor	edi, edi
	pxor	xmm2, xmm2
	.p2align 4,,10
	.p2align 3
.L56:
	mov	rcx, QWORD PTR 0[r13+rdi*8]
	movaps	xmm1, xmm2
	test	rbx, rbx
	je	.L54
	xor	esi, esi
	.p2align 4,,10
	.p2align 3
.L55:
	movss	xmm0, DWORD PTR [rcx+rsi*4]
	mulss	xmm0, DWORD PTR 0[rbp+rsi*4]
	add	rsi, 1
	addss	xmm1, xmm0
	cmp	rbx, rsi
	jne	.L55
.L54:
	movss	DWORD PTR [rax+rdi*4], xmm1
	add	rdi, 1
	cmp	r12, rdi
	jne	.L56
.L52:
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
.LFE966:
	.size	c_O2::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), .-c_O2::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O2::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.type	c_O2::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), @function
c_O2::calculateCovarianceMatrixC(float**, unsigned long, unsigned long):
.LFB967:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rdx
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	imul	r13, rdx
	mov	r12, rdi
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rsi
	mov	esi, 1
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rdx
	lea	rdi, 0[0+r13*4]
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	call	calloc@PLT
	mov	r10, rax
	test	r13, r13
	je	.L65
	test	rbp, rbp
	je	.L66
.L77:
	lea	rdi, 0[0+rbx*4]
	xor	r9d, r9d
	.p2align 4,,10
	.p2align 3
.L67:
	test	rbx, rbx
	je	.L69
	mov	rsi, QWORD PTR [r12+r9*8]
	mov	rdx, r10
	mov	rcx, rsi
	lea	r8, [rsi+rdi]
	.p2align 4,,10
	.p2align 3
.L71:
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L68:
	movss	xmm0, DWORD PTR [rcx]
	mulss	xmm0, DWORD PTR [rsi+rax*4]
	addss	xmm0, DWORD PTR [rdx+rax*4]
	movss	DWORD PTR [rdx+rax*4], xmm0
	add	rax, 1
	cmp	rbx, rax
	jne	.L68
	add	rcx, 4
	add	rdx, rdi
	cmp	r8, rcx
	jne	.L71
.L69:
	add	r9, 1
	cmp	rbp, r9
	ja	.L67
	test	rbp, rbp
	js	.L72
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rbp
.L73:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	test	r13, r13
	je	.L64
.L74:
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L75:
	movss	xmm0, DWORD PTR [r10+rax*4]
	mulss	xmm0, xmm1
	movss	DWORD PTR [r10+rax*4], xmm0
	add	rax, 1
	cmp	r13, rax
	ja	.L75
.L64:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	rax, r10
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
.L72:
	.cfi_restore_state
	mov	rax, rbp
	and	ebp, 1
	pxor	xmm0, xmm0
	shr	rax
	or	rax, rbp
	cvtsi2ss	xmm0, rax
	addss	xmm0, xmm0
	jmp	.L73
.L66:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, DWORD PTR .LC0[rip]
	jmp	.L74
.L65:
	test	rbp, rbp
	jne	.L77
	jmp	.L64
	.cfi_endproc
.LFE967:
	.size	c_O2::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), .-c_O2::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	0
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

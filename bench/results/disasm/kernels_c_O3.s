	.file	"kernels_c.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	c_O3::euclideanDistanceC(float const*, float const*, unsigned long)
	.type	c_O3::euclideanDistanceC(float const*, float const*, unsigned long), @function
c_O3::euclideanDistanceC(float const*, float const*, unsigned long):
.LFB962:
	.cfi_startproc
	endbr64
	mov	rcx, rdi
	test	rdx, rdx
	je	.L11
	lea	rax, -1[rdx]
	cmp	rax, 2
	jbe	.L12
	mov	rdi, rdx
	pxor	xmm3, xmm3
	xor	eax, eax
	shr	rdi, 2
	movaps	xmm0, xmm3
	sal	rdi, 4
	.p2align 4,,10
	.p2align 3
.L4:
	movups	xmm1, XMMWORD PTR [rcx+rax]
	movups	xmm4, XMMWORD PTR [rsi+rax]
	add	rax, 16
	subps	xmm1, xmm4
	mulps	xmm1, xmm1
	addss	xmm0, xmm1
	movaps	xmm2, xmm1
	shufps	xmm2, xmm1, 85
	addss	xmm0, xmm2
	movaps	xmm2, xmm1
	unpckhps	xmm2, xmm1
	shufps	xmm1, xmm1, 255
	addss	xmm0, xmm2
	addss	xmm0, xmm1
	cmp	rax, rdi
	jne	.L4
	mov	rax, rdx
	and	rax, -4
	test	dl, 3
	je	.L5
.L3:
	sub	rdx, rax
	cmp	rdx, 1
	je	.L6
	movq	xmm1, QWORD PTR [rcx+rax*4]
	movq	xmm2, QWORD PTR [rsi+rax*4]
	mov	rdi, rdx
	and	rdi, -2
	subps	xmm1, xmm2
	add	rax, rdi
	mulps	xmm1, xmm1
	addss	xmm0, xmm1
	shufps	xmm1, xmm1, 0xe5
	addss	xmm0, xmm1
	cmp	rdx, rdi
	je	.L5
.L6:
	movss	xmm1, DWORD PTR [rcx+rax*4]
	subss	xmm1, DWORD PTR [rsi+rax*4]
	mulss	xmm1, xmm1
	addss	xmm0, xmm1
.L5:
	ucomiss	xmm3, xmm0
	ja	.L20
	sqrtss	xmm0, xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	pxor	xmm0, xmm0
	sqrtss	xmm0, xmm0
	ret
.L12:
	pxor	xmm3, xmm3
	xor	eax, eax
	movaps	xmm0, xmm3
	jmp	.L3
.L20:
	jmp	sqrtf@PLT
	.cfi_endproc
.LFE962:
	.size	c_O3::euclideanDistanceC(float const*, float const*, unsigned long), .-c_O3::euclideanDistanceC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3::centerVectorC(float const*, float const*, unsigned long)
	.type	c_O3::centerVectorC(float const*, float const*, unsigned long), @function
c_O3::centerVectorC(float const*, float const*, unsigned long):
.LFB963:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	lea	rdi, 0[0+rdx*4]
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rsi
	call	malloc@PLT
	test	r12, r12
	je	.L21
	lea	rdx, -1[r12]
	cmp	rdx, 2
	jbe	.L28
	mov	rdx, r12
	xor	ecx, ecx
	shr	rdx, 2
	sal	rdx, 4
	.p2align 4,,10
	.p2align 3
.L24:
	movups	xmm0, XMMWORD PTR 0[rbp+rcx]
	movups	xmm2, XMMWORD PTR [rbx+rcx]
	subps	xmm0, xmm2
	movups	XMMWORD PTR [rax+rcx], xmm0
	add	rcx, 16
	cmp	rcx, rdx
	jne	.L24
	mov	rcx, r12
	and	rcx, -4
	test	r12b, 3
	je	.L21
.L23:
	sub	r12, rcx
	cmp	r12, 1
	je	.L26
	movq	xmm0, QWORD PTR 0[rbp+rcx*4]
	movq	xmm1, QWORD PTR [rbx+rcx*4]
	mov	rdx, r12
	and	rdx, -2
	subps	xmm0, xmm1
	movlps	QWORD PTR [rax+rcx*4], xmm0
	add	rcx, rdx
	cmp	r12, rdx
	je	.L21
.L26:
	movss	xmm0, DWORD PTR 0[rbp+rcx*4]
	subss	xmm0, DWORD PTR [rbx+rcx*4]
	movss	DWORD PTR [rax+rcx*4], xmm0
.L21:
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
.L28:
	.cfi_restore_state
	xor	ecx, ecx
	jmp	.L23
	.cfi_endproc
.LFE963:
	.size	c_O3::centerVectorC(float const*, float const*, unsigned long), .-c_O3::centerVectorC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.type	c_O3::calculateMeanVectorC(float**, unsigned long, unsigned long), @function
c_O3::calculateMeanVectorC(float**, unsigned long, unsigned long):
.LFB964:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rdi
	lea	rdi, 0[0+rdx*4]
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rsi
	mov	esi, 1
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rdx
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	call	calloc@PLT
	mov	r8, rax
	test	rbx, rbx
	je	.L37
	lea	r11, -1[rbx]
	test	rbp, rbp
	je	.L75
	mov	rsi, rbx
	mov	r9, rbx
	mov	r10, rbx
	xor	edi, edi
	shr	rsi, 2
	and	r9, -4
	and	r10d, 3
	sal	rsi, 4
	.p2align 4,,10
	.p2align 3
.L58:
	mov	rdx, QWORD PTR [r12+rdi*8]
	mov	rax, r8
	lea	rcx, 4[rdx]
	sub	rax, rcx
	cmp	rax, 8
	jbe	.L62
	cmp	rbx, 1
	je	.L62
	cmp	r11, 2
	jbe	.L59
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L42:
	movups	xmm0, XMMWORD PTR [r8+rax]
	movups	xmm3, XMMWORD PTR [rdx+rax]
	addps	xmm0, xmm3
	movups	XMMWORD PTR [r8+rax], xmm0
	add	rax, 16
	cmp	rsi, rax
	jne	.L42
	cmp	rbx, r9
	je	.L47
	mov	r13, r10
	mov	rax, r9
	cmp	r10, 1
	je	.L44
.L41:
	lea	rcx, [r8+rax*4]
	movq	xmm1, QWORD PTR [rdx+rax*4]
	movq	xmm0, QWORD PTR [rcx]
	addps	xmm0, xmm1
	movlps	QWORD PTR [rcx], xmm0
	mov	rcx, r13
	and	rcx, -2
	add	rax, rcx
	cmp	r13, rcx
	je	.L47
.L44:
	lea	rcx, [r8+rax*4]
	movss	xmm0, DWORD PTR [rcx]
	addss	xmm0, DWORD PTR [rdx+rax*4]
	movss	DWORD PTR [rcx], xmm0
.L47:
	add	rdi, 1
	cmp	rbp, rdi
	ja	.L58
	test	rbp, rbp
	js	.L54
.L75:
	pxor	xmm2, xmm2
	cvtsi2ss	xmm2, rbp
.L55:
	movss	xmm0, DWORD PTR .LC1[rip]
	movaps	xmm1, xmm0
	divss	xmm1, xmm2
	cmp	r11, 2
	jbe	.L78
	mov	rdx, rbx
	movaps	xmm2, xmm1
	mov	rax, r8
	shr	rdx, 2
	shufps	xmm2, xmm2, 0
	sal	rdx, 4
	add	rdx, r8
	.p2align 4,,10
	.p2align 3
.L50:
	movups	xmm0, XMMWORD PTR [rax]
	add	rax, 16
	mulps	xmm0, xmm2
	movups	XMMWORD PTR -16[rax], xmm0
	cmp	rax, rdx
	jne	.L50
	mov	rax, rbx
	and	rax, -4
	test	bl, 3
	je	.L37
.L56:
	sub	rbx, rax
	cmp	rbx, 1
	je	.L52
	lea	rdx, [r8+rax*4]
	movaps	xmm2, xmm1
	movq	xmm0, QWORD PTR [rdx]
	shufps	xmm2, xmm2, 0xe0
	mulps	xmm0, xmm2
	movlps	QWORD PTR [rdx], xmm0
	mov	rdx, rbx
	and	rdx, -2
	add	rax, rdx
	cmp	rbx, rdx
	je	.L37
.L52:
	lea	rax, [r8+rax*4]
	mulss	xmm1, DWORD PTR [rax]
	movss	DWORD PTR [rax], xmm1
.L37:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	rax, r8
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L62:
	.cfi_restore_state
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L46:
	movss	xmm0, DWORD PTR [r8+rax*4]
	addss	xmm0, DWORD PTR [rdx+rax*4]
	movss	DWORD PTR [r8+rax*4], xmm0
	add	rax, 1
	cmp	rbx, rax
	jne	.L46
	jmp	.L47
.L59:
	mov	r13, rbx
	xor	eax, eax
	jmp	.L41
.L54:
	mov	rax, rbp
	and	ebp, 1
	pxor	xmm2, xmm2
	shr	rax
	or	rax, rbp
	cvtsi2ss	xmm2, rax
	addss	xmm2, xmm2
	jmp	.L55
.L78:
	xor	eax, eax
	jmp	.L56
	.cfi_endproc
.LFE964:
	.size	c_O3::calculateMeanVectorC(float**, unsigned long, unsigned long), .-c_O3::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O3::dotProductC(float const*, float const*, unsigned long)
	.type	c_O3::dotProductC(float const*, float const*, unsigned long), @function
c_O3::dotProductC(float const*, float const*, unsigned long):
.LFB965:
	.cfi_startproc
	endbr64
	mov	rcx, rdi
	test	rdx, rdx
	je	.L85
	lea	rax, -1[rdx]
	cmp	rax, 2
	jbe	.L86
	mov	rdi, rdx
	xor	eax, eax
	pxor	xmm0, xmm0
	shr	rdi, 2
	sal	rdi, 4
	.p2align 4,,10
	.p2align 3
.L82:
	movups	xmm1, XMMWORD PTR [rcx+rax]
	movups	xmm3, XMMWORD PTR [rsi+rax]
	add	rax, 16
	mulps	xmm1, xmm3
	addss	xmm0, xmm1
	movaps	xmm2, xmm1
	shufps	xmm2, xmm1, 85
	addss	xmm0, xmm2
	movaps	xmm2, xmm1
	unpckhps	xmm2, xmm1
	shufps	xmm1, xmm1, 255
	addss	xmm0, xmm2
	addss	xmm0, xmm1
	cmp	rdi, rax
	jne	.L82
	mov	rax, rdx
	and	rax, -4
	test	dl, 3
	je	.L88
.L81:
	movss	xmm1, DWORD PTR [rcx+rax*4]
	mulss	xmm1, DWORD PTR [rsi+rax*4]
	lea	r8, 1[rax]
	lea	rdi, 0[0+rax*4]
	addss	xmm0, xmm1
	cmp	rdx, r8
	jbe	.L79
	movss	xmm1, DWORD PTR 4[rcx+rdi]
	mulss	xmm1, DWORD PTR 4[rsi+rdi]
	add	rax, 2
	addss	xmm0, xmm1
	cmp	rdx, rax
	jbe	.L79
	movss	xmm1, DWORD PTR 8[rsi+rdi]
	mulss	xmm1, DWORD PTR 8[rcx+rdi]
	addss	xmm0, xmm1
	ret
	.p2align 4,,10
	.p2align 3
.L85:
	pxor	xmm0, xmm0
.L79:
	ret
	.p2align 4,,10
	.p2align 3
.L88:
	ret
.L86:
	xor	eax, eax
	pxor	xmm0, xmm0
	jmp	.L81
	.cfi_endproc
.LFE965:
	.size	c_O3::dotProductC(float const*, float const*, unsigned long), .-c_O3::dotProductC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.type	c_O3::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), @function
c_O3::projectIntoPCAC(float const*, float**, unsigned long, unsigned long):
.LFB966:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rdx
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rsi
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rcx
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rdi
	lea	rdi, 0[0+rdx*4]
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	call	malloc@PLT
	mov	r9, rax
	test	r13, r13
	je	.L89
	mov	rcx, rbp
	mov	r8, rbp
	lea	r10, -1[rbp]
	xor	esi, esi
	shr	rcx, 2
	and	r8, -4
	pxor	xmm3, xmm3
	sal	rcx, 4
	.p2align 4,,10
	.p2align 3
.L95:
	mov	rdx, QWORD PTR [r12+rsi*8]
	test	rbp, rbp
	je	.L96
	cmp	r10, 2
	jbe	.L97
	xor	eax, eax
	movaps	xmm1, xmm3
	.p2align 4,,10
	.p2align 3
.L93:
	movups	xmm0, XMMWORD PTR [rbx+rax]
	movups	xmm4, XMMWORD PTR [rdx+rax]
	add	rax, 16
	mulps	xmm0, xmm4
	addss	xmm1, xmm0
	movaps	xmm2, xmm0
	shufps	xmm2, xmm0, 85
	addss	xmm1, xmm2
	movaps	xmm2, xmm0
	unpckhps	xmm2, xmm0
	shufps	xmm0, xmm0, 255
	addss	xmm1, xmm2
	addss	xmm1, xmm0
	cmp	rax, rcx
	jne	.L93
	mov	rax, r8
	cmp	rbp, r8
	je	.L91
.L92:
	movss	xmm0, DWORD PTR [rdx+rax*4]
	mulss	xmm0, DWORD PTR [rbx+rax*4]
	lea	r11, 1[rax]
	lea	rdi, 0[0+rax*4]
	addss	xmm1, xmm0
	cmp	rbp, r11
	jbe	.L91
	movss	xmm0, DWORD PTR 4[rdx+rdi]
	mulss	xmm0, DWORD PTR 4[rbx+rdi]
	add	rax, 2
	addss	xmm1, xmm0
	cmp	rbp, rax
	jbe	.L91
	movss	xmm0, DWORD PTR 8[rbx+rdi]
	mulss	xmm0, DWORD PTR 8[rdx+rdi]
	addss	xmm1, xmm0
.L91:
	movss	DWORD PTR [r9+rsi*4], xmm1
	add	rsi, 1
	cmp	r13, rsi
	jne	.L95
.L89:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	rax, r9
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L96:
	.cfi_restore_state
	movaps	xmm1, xmm3
	jmp	.L91
.L97:
	movaps	xmm1, xmm3
	xor	eax, eax
	jmp	.L92
	.cfi_endproc
.LFE966:
	.size	c_O3::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), .-c_O3::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O3::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.type	c_O3::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), @function
c_O3::calculateCovarianceMatrixC(float**, unsigned long, unsigned long):
.LFB967:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r15, rsi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rdx
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	imul	r14, rdx
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdx
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	mov	QWORD PTR 32[rsp], rdi
	lea	rdi, 0[0+r14*4]
	mov	QWORD PTR 24[rsp], rsi
	mov	esi, 1
	mov	QWORD PTR 40[rsp], r14
	call	calloc@PLT
	mov	r8, rax
	test	r14, r14
	je	.L105
	test	r15, r15
	je	.L106
.L129:
	test	rbx, rbx
	je	.L104
	lea	rax, -1[rbx]
	mov	r9, rbx
	mov	rbp, rbx
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR [rsp], rax
	mov	rax, rbx
	shr	r9, 2
	and	rbp, -4
	and	eax, 3
	lea	r12, 0[0+rbx*4]
	sal	r9, 4
	mov	QWORD PTR 8[rsp], rax
	.p2align 4,,10
	.p2align 3
.L108:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rax, QWORD PTR 32[rsp]
	mov	r10, r8
	xor	esi, esi
	mov	rdx, QWORD PTR [rax+rdi*8]
	mov	rdi, rdx
	lea	r14, [rdx+r12]
	lea	r13, 4[rdx]
	.p2align 4,,10
	.p2align 3
.L121:
	mov	rax, r10
	mov	rcx, rdi
	add	rdi, 4
	add	r10, r12
	cmp	rax, rdi
	setnb	r11b
	cmp	rcx, r10
	setnb	r15b
	or	r11d, r15d
	mov	r15, rax
	sub	r15, r13
	cmp	r15, 8
	seta	r15b
	test	r11b, r15b
	je	.L133
	cmp	rbx, 1
	je	.L133
	cmp	QWORD PTR [rsp], 2
	jbe	.L131
	movss	xmm1, DWORD PTR [rcx]
	xor	r11d, r11d
	shufps	xmm1, xmm1, 0
	.p2align 4,,10
	.p2align 3
.L115:
	movups	xmm0, XMMWORD PTR [rdx+r11]
	movups	xmm3, XMMWORD PTR [rax+r11]
	mulps	xmm0, xmm1
	addps	xmm0, xmm3
	movups	XMMWORD PTR [rax+r11], xmm0
	add	r11, 16
	cmp	r11, r9
	jne	.L115
	cmp	rbx, rbp
	je	.L113
	mov	rax, QWORD PTR 8[rsp]
	cmp	rax, 1
	mov	r15, rax
	mov	rax, rbp
	je	.L110
.L114:
	movq	xmm0, QWORD PTR [rdx+rax*4]
	movss	xmm1, DWORD PTR [rcx]
	lea	r11, [rsi+rax]
	lea	r11, [r8+r11*4]
	shufps	xmm1, xmm1, 0xe0
	mulps	xmm0, xmm1
	movq	xmm1, QWORD PTR [r11]
	addps	xmm0, xmm1
	movlps	QWORD PTR [r11], xmm0
	mov	r11, r15
	and	r11, -2
	add	rax, r11
	cmp	r15, r11
	je	.L113
.L110:
	lea	r11, [rsi+rax]
	movss	xmm0, DWORD PTR [rdx+rax*4]
	mulss	xmm0, DWORD PTR [rcx]
	lea	r11, [r8+r11*4]
	addss	xmm0, DWORD PTR [r11]
	movss	DWORD PTR [r11], xmm0
.L113:
	add	rsi, rbx
	cmp	rdi, r14
	jne	.L121
	add	QWORD PTR 16[rsp], 1
	mov	rax, QWORD PTR 16[rsp]
	cmp	QWORD PTR 24[rsp], rax
	ja	.L108
	pxor	xmm2, xmm2
	movss	xmm0, DWORD PTR .LC1[rip]
	cmp	QWORD PTR 40[rsp], 0
	cvtsi2ss	xmm2, QWORD PTR 24[rsp]
	movaps	xmm1, xmm0
	divss	xmm1, xmm2
	je	.L104
.L122:
	mov	rax, QWORD PTR 40[rsp]
	mov	edx, 1
	test	rax, rax
	cmovne	rdx, rax
	cmp	rax, 3
	jbe	.L132
	mov	rcx, rdx
	movaps	xmm2, xmm1
	mov	rax, r8
	shr	rcx, 2
	shufps	xmm2, xmm2, 0
	sal	rcx, 4
	add	rcx, r8
.L124:
	movups	xmm0, XMMWORD PTR [rax]
	add	rax, 16
	mulps	xmm0, xmm2
	movups	XMMWORD PTR -16[rax], xmm0
	cmp	rax, rcx
	jne	.L124
	mov	rax, rdx
	and	rax, -4
	test	dl, 3
	je	.L104
.L123:
	sub	rdx, rax
	cmp	rdx, 1
	je	.L127
	lea	rcx, [r8+rax*4]
	movaps	xmm2, xmm1
	movq	xmm0, QWORD PTR [rcx]
	shufps	xmm2, xmm2, 0xe0
	mulps	xmm0, xmm2
	movlps	QWORD PTR [rcx], xmm0
	mov	rcx, rdx
	and	rcx, -2
	add	rax, rcx
	cmp	rcx, rdx
	je	.L104
.L127:
	lea	rax, [r8+rax*4]
	mulss	xmm1, DWORD PTR [rax]
	movss	DWORD PTR [rax], xmm1
.L104:
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r8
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
	.p2align 4,,10
	.p2align 3
.L133:
	.cfi_restore_state
	xor	r11d, r11d
	.p2align 4,,10
	.p2align 3
.L112:
	movss	xmm0, DWORD PTR [rcx]
	mulss	xmm0, DWORD PTR [rdx+r11*4]
	addss	xmm0, DWORD PTR [rax+r11*4]
	movss	DWORD PTR [rax+r11*4], xmm0
	add	r11, 1
	cmp	rbx, r11
	jne	.L112
	jmp	.L113
.L131:
	mov	r15, rbx
	xor	eax, eax
	jmp	.L114
.L105:
	cmp	QWORD PTR 24[rsp], 0
	jne	.L129
	jmp	.L104
.L106:
	movss	xmm0, DWORD PTR .LC1[rip]
	movaps	xmm1, xmm0
	divss	xmm1, DWORD PTR .LC0[rip]
	jmp	.L122
.L132:
	xor	eax, eax
	jmp	.L123
	.cfi_endproc
.LFE967:
	.size	c_O3::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), .-c_O3::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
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

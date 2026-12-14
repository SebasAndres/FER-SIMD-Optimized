	.file	"kernels_c.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	c_O3_native_fastmath::euclideanDistanceC(float const*, float const*, unsigned long)
	.type	c_O3_native_fastmath::euclideanDistanceC(float const*, float const*, unsigned long), @function
c_O3_native_fastmath::euclideanDistanceC(float const*, float const*, unsigned long):
.LFB962:
	.cfi_startproc
	endbr64
	mov	rcx, rsi
	test	rdx, rdx
	je	.L8
	lea	rax, -1[rdx]
	cmp	rax, 6
	jbe	.L9
	mov	rsi, rdx
	shr	rsi, 3
	sal	rsi, 5
	xor	eax, eax
	vxorps	xmm1, xmm1, xmm1
	.p2align 4,,10
	.p2align 3
.L4:
	vmovups	ymm3, YMMWORD PTR [rdi+rax]
	vsubps	ymm0, ymm3, YMMWORD PTR [rcx+rax]
	add	rax, 32
	vfmadd231ps	ymm1, ymm0, ymm0
	cmp	rax, rsi
	jne	.L4
	vextractf128	xmm0, ymm1, 0x1
	vaddps	xmm0, xmm0, xmm1
	mov	rax, rdx
	and	rax, -8
	vmovhlps	xmm1, xmm0, xmm0
	vaddps	xmm1, xmm1, xmm0
	vshufps	xmm0, xmm1, xmm1, 85
	vaddps	xmm0, xmm0, xmm1
	test	dl, 7
	je	.L13
	vzeroupper
.L3:
	mov	rsi, rdx
	sub	rsi, rax
	lea	r8, -1[rsi]
	cmp	r8, 2
	jbe	.L6
	vmovups	xmm4, XMMWORD PTR [rdi+rax*4]
	mov	r8, rsi
	vsubps	xmm1, xmm4, XMMWORD PTR [rcx+rax*4]
	and	r8, -4
	add	rax, r8
	vmulps	xmm1, xmm1, xmm1
	vmovhlps	xmm2, xmm1, xmm1
	vaddps	xmm2, xmm2, xmm1
	vshufps	xmm1, xmm2, xmm2, 85
	vaddps	xmm1, xmm1, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	rsi, r8
	je	.L5
.L6:
	vmovss	xmm1, DWORD PTR [rdi+rax*4]
	lea	r8, 1[rax]
	vsubss	xmm1, xmm1, DWORD PTR [rcx+rax*4]
	lea	rsi, 0[0+rax*4]
	vfmadd231ss	xmm0, xmm1, xmm1
	cmp	rdx, r8
	jbe	.L5
	vmovss	xmm1, DWORD PTR 4[rdi+rsi]
	add	rax, 2
	vsubss	xmm1, xmm1, DWORD PTR 4[rcx+rsi]
	vfmadd231ss	xmm0, xmm1, xmm1
	cmp	rdx, rax
	jbe	.L5
	vmovss	xmm1, DWORD PTR 8[rdi+rsi]
	vsubss	xmm1, xmm1, DWORD PTR 8[rcx+rsi]
	vfmadd231ss	xmm0, xmm1, xmm1
.L5:
	vsqrtss	xmm0, xmm0, xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	vxorps	xmm0, xmm0, xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	vzeroupper
	vsqrtss	xmm0, xmm0, xmm0
	ret
.L9:
	xor	eax, eax
	vxorps	xmm0, xmm0, xmm0
	jmp	.L3
	.cfi_endproc
.LFE962:
	.size	c_O3_native_fastmath::euclideanDistanceC(float const*, float const*, unsigned long), .-c_O3_native_fastmath::euclideanDistanceC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3_native_fastmath::centerVectorC(float const*, float const*, unsigned long)
	.type	c_O3_native_fastmath::centerVectorC(float const*, float const*, unsigned long), @function
c_O3_native_fastmath::centerVectorC(float const*, float const*, unsigned long):
.LFB963:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r13
	.cfi_offset 13, -24
	mov	r13, rdx
	push	r12
	.cfi_offset 12, -32
	mov	r12, rdi
	lea	rdi, 0[0+rdx*4]
	push	rbx
	.cfi_offset 3, -40
	mov	rbx, rsi
	and	rsp, -32
	call	malloc@PLT
	mov	r8, rax
	test	r13, r13
	je	.L14
	lea	rax, -1[r13]
	cmp	rax, 6
	jbe	.L21
	mov	rdx, r13
	shr	rdx, 3
	sal	rdx, 5
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L17:
	vmovups	ymm1, YMMWORD PTR [r12+rax]
	vsubps	ymm0, ymm1, YMMWORD PTR [rbx+rax]
	vmovups	YMMWORD PTR [r8+rax], ymm0
	add	rax, 32
	cmp	rax, rdx
	jne	.L17
	mov	rax, r13
	and	rax, -8
	test	r13b, 7
	je	.L28
	vzeroupper
.L16:
	mov	rdx, r13
	sub	rdx, rax
	lea	rcx, -1[rdx]
	cmp	rcx, 2
	jbe	.L19
	vmovups	xmm2, XMMWORD PTR [r12+rax*4]
	mov	rcx, rdx
	vsubps	xmm0, xmm2, XMMWORD PTR [rbx+rax*4]
	and	rcx, -4
	vmovups	XMMWORD PTR [r8+rax*4], xmm0
	add	rax, rcx
	cmp	rdx, rcx
	je	.L14
.L19:
	vmovss	xmm0, DWORD PTR [r12+rax*4]
	lea	rcx, 1[rax]
	vsubss	xmm0, xmm0, DWORD PTR [rbx+rax*4]
	lea	rdx, 0[0+rax*4]
	vmovss	DWORD PTR [r8+rax*4], xmm0
	cmp	r13, rcx
	jbe	.L14
	vmovss	xmm0, DWORD PTR 4[r12+rdx]
	add	rax, 2
	vsubss	xmm0, xmm0, DWORD PTR 4[rbx+rdx]
	vmovss	DWORD PTR 4[r8+rdx], xmm0
	cmp	r13, rax
	jbe	.L14
	vmovss	xmm0, DWORD PTR 8[r12+rdx]
	vsubss	xmm0, xmm0, DWORD PTR 8[rbx+rdx]
	vmovss	DWORD PTR 8[r8+rdx], xmm0
.L14:
	lea	rsp, -24[rbp]
	pop	rbx
	pop	r12
	pop	r13
	mov	rax, r8
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L28:
	.cfi_restore_state
	vzeroupper
	lea	rsp, -24[rbp]
	pop	rbx
	pop	r12
	pop	r13
	mov	rax, r8
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L21:
	.cfi_restore_state
	xor	eax, eax
	jmp	.L16
	.cfi_endproc
.LFE963:
	.size	c_O3_native_fastmath::centerVectorC(float const*, float const*, unsigned long), .-c_O3_native_fastmath::centerVectorC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3_native_fastmath::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.type	c_O3_native_fastmath::calculateMeanVectorC(float**, unsigned long, unsigned long), @function
c_O3_native_fastmath::calculateMeanVectorC(float**, unsigned long, unsigned long):
.LFB964:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	mov	r13, rdi
	lea	rdi, 0[0+rdx*4]
	push	r12
	.cfi_offset 12, -48
	mov	r12, rsi
	mov	esi, 1
	push	rbx
	.cfi_offset 3, -56
	mov	rbx, rdx
	and	rsp, -32
	call	calloc@PLT
	mov	r8, rax
	test	rbx, rbx
	je	.L29
	vxorps	xmm1, xmm1, xmm1
	lea	rdi, -1[rbx]
	test	r12, r12
	je	.L64
	mov	rcx, rbx
	mov	r10, rbx
	shr	rcx, 3
	mov	r9, rbx
	and	r10d, 7
	sal	rcx, 5
	and	r9, -8
	xor	esi, esi
	lea	r11, -1[r10]
	.p2align 4,,10
	.p2align 3
.L50:
	mov	rdx, QWORD PTR 0[r13+rsi*8]
	mov	rax, r8
	lea	r14, 4[rdx]
	sub	rax, r14
	cmp	rax, 24
	jbe	.L54
	cmp	rdi, 2
	jbe	.L54
	cmp	rdi, 6
	jbe	.L51
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L34:
	vmovups	ymm3, YMMWORD PTR [r8+rax]
	vaddps	ymm0, ymm3, YMMWORD PTR [rdx+rax]
	vmovups	YMMWORD PTR [r8+rax], ymm0
	add	rax, 32
	cmp	rcx, rax
	jne	.L34
	cmp	rbx, r9
	je	.L39
	mov	r15, r10
	mov	rax, r9
	cmp	r11, 2
	jbe	.L36
.L33:
	vmovups	xmm4, XMMWORD PTR [rdx+rax*4]
	lea	r14, [r8+rax*4]
	vaddps	xmm0, xmm4, XMMWORD PTR [r14]
	vmovups	XMMWORD PTR [r14], xmm0
	mov	r14, r15
	and	r14, -4
	add	rax, r14
	cmp	r15, r14
	je	.L39
.L36:
	lea	r14, 0[0+rax*4]
	lea	r15, [r8+r14]
	vmovss	xmm0, DWORD PTR [r15]
	vaddss	xmm0, xmm0, DWORD PTR [rdx+rax*4]
	vmovss	DWORD PTR [r15], xmm0
	lea	r15, 1[rax]
	cmp	rbx, r15
	jbe	.L39
	lea	r15, 4[r8+r14]
	vmovss	xmm0, DWORD PTR [r15]
	add	rax, 2
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx+r14]
	vmovss	DWORD PTR [r15], xmm0
	cmp	rbx, rax
	jbe	.L39
	lea	rax, 8[r8+r14]
	vmovss	xmm0, DWORD PTR [rax]
	vaddss	xmm0, xmm0, DWORD PTR 8[rdx+r14]
	vmovss	DWORD PTR [rax], xmm0
.L39:
	inc	rsi
	cmp	r12, rsi
	ja	.L50
	test	r12, r12
	js	.L46
.L64:
	vcvtsi2ss	xmm0, xmm1, r12
.L47:
	vmovss	xmm1, DWORD PTR .LC1[rip]
	vdivss	xmm1, xmm1, xmm0
	cmp	rdi, 6
	jbe	.L70
	mov	rdx, rbx
	shr	rdx, 3
	sal	rdx, 5
	vbroadcastss	ymm2, xmm1
	mov	rax, r8
	add	rdx, r8
	.p2align 4,,10
	.p2align 3
.L42:
	vmulps	ymm0, ymm2, YMMWORD PTR [rax]
	add	rax, 32
	vmovups	YMMWORD PTR -32[rax], ymm0
	cmp	rax, rdx
	jne	.L42
	mov	rax, rbx
	and	rax, -8
	test	bl, 7
	je	.L68
.L48:
	mov	rdx, rbx
	sub	rdx, rax
	lea	rcx, -1[rdx]
	cmp	rcx, 2
	jbe	.L44
	lea	rcx, [r8+rax*4]
	vshufps	xmm0, xmm1, xmm1, 0
	vmulps	xmm0, xmm0, XMMWORD PTR [rcx]
	vmovups	XMMWORD PTR [rcx], xmm0
	mov	rcx, rdx
	and	rcx, -4
	add	rax, rcx
	cmp	rdx, rcx
	je	.L68
.L44:
	lea	rdx, 0[0+rax*4]
	lea	rcx, [r8+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	vmovss	DWORD PTR [rcx], xmm0
	lea	rcx, 1[rax]
	cmp	rcx, rbx
	jnb	.L68
	lea	rcx, 4[r8+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	add	rax, 2
	vmovss	DWORD PTR [rcx], xmm0
	cmp	rax, rbx
	jnb	.L68
	lea	rax, 8[r8+rdx]
	vmulss	xmm1, xmm1, DWORD PTR [rax]
	vmovss	DWORD PTR [rax], xmm1
	vzeroupper
	jmp	.L29
.L68:
	vzeroupper
.L29:
	lea	rsp, -40[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	mov	rax, r8
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	.cfi_restore_state
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L38:
	vmovss	xmm0, DWORD PTR [r8+rax*4]
	vaddss	xmm0, xmm0, DWORD PTR [rdx+rax*4]
	vmovss	DWORD PTR [r8+rax*4], xmm0
	inc	rax
	cmp	rbx, rax
	jne	.L38
	jmp	.L39
.L51:
	mov	r15, rbx
	xor	eax, eax
	jmp	.L33
.L46:
	mov	rax, r12
	shr	rax
	and	r12d, 1
	or	rax, r12
	vcvtsi2ss	xmm0, xmm1, rax
	vaddss	xmm0, xmm0, xmm0
	jmp	.L47
.L70:
	xor	eax, eax
	jmp	.L48
	.cfi_endproc
.LFE964:
	.size	c_O3_native_fastmath::calculateMeanVectorC(float**, unsigned long, unsigned long), .-c_O3_native_fastmath::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O3_native_fastmath::dotProductC(float const*, float const*, unsigned long)
	.type	c_O3_native_fastmath::dotProductC(float const*, float const*, unsigned long), @function
c_O3_native_fastmath::dotProductC(float const*, float const*, unsigned long):
.LFB965:
	.cfi_startproc
	endbr64
	mov	rcx, rsi
	test	rdx, rdx
	je	.L79
	lea	rax, -1[rdx]
	cmp	rax, 6
	jbe	.L80
	mov	rsi, rdx
	shr	rsi, 3
	sal	rsi, 5
	xor	eax, eax
	vxorps	xmm0, xmm0, xmm0
	.p2align 4,,10
	.p2align 3
.L74:
	vmovups	ymm3, YMMWORD PTR [rdi+rax]
	vfmadd231ps	ymm0, ymm3, YMMWORD PTR [rcx+rax]
	add	rax, 32
	cmp	rax, rsi
	jne	.L74
	vextractf128	xmm1, ymm0, 0x1
	vaddps	xmm0, xmm1, xmm0
	mov	rax, rdx
	and	rax, -8
	vmovhlps	xmm1, xmm0, xmm0
	vaddps	xmm1, xmm1, xmm0
	vshufps	xmm0, xmm1, xmm1, 85
	vaddps	xmm0, xmm0, xmm1
	test	dl, 7
	je	.L83
	vzeroupper
.L73:
	mov	rsi, rdx
	sub	rsi, rax
	lea	r8, -1[rsi]
	cmp	r8, 2
	jbe	.L77
	vmovups	xmm4, XMMWORD PTR [rdi+rax*4]
	mov	r8, rsi
	vmulps	xmm1, xmm4, XMMWORD PTR [rcx+rax*4]
	and	r8, -4
	add	rax, r8
	vmovhlps	xmm2, xmm1, xmm1
	vaddps	xmm2, xmm2, xmm1
	vshufps	xmm1, xmm2, xmm2, 85
	vaddps	xmm1, xmm1, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	rsi, r8
	je	.L71
.L77:
	vmovss	xmm5, DWORD PTR [rdi+rax*4]
	lea	r8, 1[rax]
	vfmadd231ss	xmm0, xmm5, DWORD PTR [rcx+rax*4]
	lea	rsi, 0[0+rax*4]
	cmp	rdx, r8
	jbe	.L71
	vmovss	xmm6, DWORD PTR 4[rcx+rsi]
	add	rax, 2
	vfmadd231ss	xmm0, xmm6, DWORD PTR 4[rdi+rsi]
	cmp	rdx, rax
	jbe	.L71
	vmovss	xmm7, DWORD PTR 8[rdi+rsi]
	vfmadd231ss	xmm0, xmm7, DWORD PTR 8[rcx+rsi]
	ret
	.p2align 4,,10
	.p2align 3
.L79:
	vxorps	xmm0, xmm0, xmm0
.L71:
	ret
	.p2align 4,,10
	.p2align 3
.L83:
	vzeroupper
	ret
.L80:
	xor	eax, eax
	vxorps	xmm0, xmm0, xmm0
	jmp	.L73
	.cfi_endproc
.LFE965:
	.size	c_O3_native_fastmath::dotProductC(float const*, float const*, unsigned long), .-c_O3_native_fastmath::dotProductC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3_native_fastmath::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.type	c_O3_native_fastmath::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), @function
c_O3_native_fastmath::projectIntoPCAC(float const*, float**, unsigned long, unsigned long):
.LFB966:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r14
	.cfi_offset 14, -24
	mov	r14, rdx
	push	r13
	.cfi_offset 13, -32
	mov	r13, rsi
	push	r12
	.cfi_offset 12, -40
	mov	r12, rcx
	push	rbx
	.cfi_offset 3, -48
	mov	rbx, rdi
	lea	rdi, 0[0+rdx*4]
	and	rsp, -32
	call	malloc@PLT
	mov	r8, rax
	test	r14, r14
	je	.L84
	mov	rcx, r12
	shr	rcx, 3
	mov	rdi, r12
	lea	r9, -1[r12]
	sal	rcx, 5
	and	rdi, -8
	xor	esi, esi
	.p2align 4,,10
	.p2align 3
.L92:
	mov	rdx, QWORD PTR 0[r13+rsi*8]
	test	r12, r12
	je	.L93
	cmp	r9, 6
	jbe	.L94
	xor	eax, eax
	vxorps	xmm0, xmm0, xmm0
	.p2align 4,,10
	.p2align 3
.L88:
	vmovups	ymm3, YMMWORD PTR [rdx+rax]
	vfmadd231ps	ymm0, ymm3, YMMWORD PTR [rbx+rax]
	add	rax, 32
	cmp	rax, rcx
	jne	.L88
	vextractf128	xmm1, ymm0, 0x1
	vaddps	xmm0, xmm1, xmm0
	vmovhlps	xmm1, xmm0, xmm0
	vaddps	xmm1, xmm1, xmm0
	vshufps	xmm0, xmm1, xmm1, 85
	vaddps	xmm0, xmm0, xmm1
	cmp	r12, rdi
	je	.L86
	mov	rax, rdi
.L87:
	mov	r10, r12
	sub	r10, rax
	lea	r11, -1[r10]
	cmp	r11, 2
	jbe	.L90
	vmovups	xmm4, XMMWORD PTR [rdx+rax*4]
	mov	r11, r10
	vmulps	xmm1, xmm4, XMMWORD PTR [rbx+rax*4]
	and	r11, -4
	add	rax, r11
	vmovhlps	xmm2, xmm1, xmm1
	vaddps	xmm2, xmm2, xmm1
	vshufps	xmm1, xmm2, xmm2, 85
	vaddps	xmm1, xmm1, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	r10, r11
	je	.L86
.L90:
	vmovss	xmm5, DWORD PTR [rdx+rax*4]
	lea	r11, 1[rax]
	vfmadd231ss	xmm0, xmm5, DWORD PTR [rbx+rax*4]
	lea	r10, 0[0+rax*4]
	cmp	r12, r11
	jbe	.L86
	vmovss	xmm6, DWORD PTR 4[rbx+r10]
	add	rax, 2
	vfmadd231ss	xmm0, xmm6, DWORD PTR 4[rdx+r10]
	cmp	r12, rax
	jbe	.L86
	vmovss	xmm7, DWORD PTR 8[rdx+r10]
	vfmadd231ss	xmm0, xmm7, DWORD PTR 8[rbx+r10]
.L86:
	vmovss	DWORD PTR [r8+rsi*4], xmm0
	inc	rsi
	cmp	r14, rsi
	jne	.L92
	vzeroupper
.L84:
	lea	rsp, -32[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	mov	rax, r8
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L93:
	.cfi_restore_state
	vxorps	xmm0, xmm0, xmm0
	jmp	.L86
.L94:
	vxorps	xmm0, xmm0, xmm0
	xor	eax, eax
	jmp	.L87
	.cfi_endproc
.LFE966:
	.size	c_O3_native_fastmath::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), .-c_O3_native_fastmath::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O3_native_fastmath::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.type	c_O3_native_fastmath::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), @function
c_O3_native_fastmath::calculateCovarianceMatrixC(float**, unsigned long, unsigned long):
.LFB967:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	.cfi_offset 15, -24
	mov	r15, rsi
	push	r14
	.cfi_offset 14, -32
	mov	r14, rdx
	imul	r14, rdx
	push	r13
	push	r12
	push	rbx
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	rbx, rdx
	and	rsp, -32
	sub	rsp, 64
	mov	QWORD PTR 8[rsp], rdi
	mov	QWORD PTR 16[rsp], rsi
	lea	rdi, 0[0+r14*4]
	mov	esi, 1
	mov	QWORD PTR [rsp], r14
	call	calloc@PLT
	mov	r11, rax
	test	r14, r14
	je	.L102
	test	r15, r15
	je	.L126
.L125:
	test	rbx, rbx
	je	.L101
	mov	rax, rbx
	and	rax, -8
	mov	QWORD PTR 48[rsp], rax
	mov	rax, rbx
	and	eax, 7
	mov	QWORD PTR 40[rsp], rax
	dec	rax
	mov	r8, rbx
	mov	QWORD PTR 24[rsp], 0
	mov	QWORD PTR 32[rsp], rax
	shr	r8, 3
	lea	r14, 0[0+rbx*4]
	lea	r12, -1[rbx]
	sal	r8, 5
	.p2align 4,,10
	.p2align 3
.L105:
	mov	rax, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR 24[rsp]
	mov	r9, r11
	mov	rdx, QWORD PTR [rax+rdi*8]
	xor	edi, edi
	lea	rax, [r14+rdx]
	mov	QWORD PTR 56[rsp], rax
	mov	rsi, rdx
	lea	r13, 4[rdx]
	.p2align 4,,10
	.p2align 3
.L118:
	mov	rax, r9
	mov	rcx, rsi
	add	rsi, 4
	add	r9, r14
	cmp	rax, rsi
	setnb	r10b
	cmp	rcx, r9
	setnb	r15b
	or	r10d, r15d
	mov	r15, rax
	sub	r15, r13
	cmp	r15, 24
	seta	r15b
	test	r10b, r15b
	je	.L130
	cmp	r12, 2
	jbe	.L130
	cmp	r12, 6
	jbe	.L128
	vbroadcastss	ymm1, DWORD PTR [rcx]
	xor	r10d, r10d
	.p2align 4,,10
	.p2align 3
.L112:
	vmovups	ymm0, YMMWORD PTR [rdx+r10]
	vfmadd213ps	ymm0, ymm1, YMMWORD PTR [rax+r10]
	vmovups	YMMWORD PTR [rax+r10], ymm0
	add	r10, 32
	cmp	r10, r8
	jne	.L112
	mov	rax, QWORD PTR 48[rsp]
	cmp	rbx, rax
	je	.L110
	cmp	QWORD PTR 32[rsp], 2
	mov	r15, QWORD PTR 40[rsp]
	jbe	.L107
.L111:
	lea	r10, [rdi+rax]
	lea	r10, [r11+r10*4]
	vmovups	xmm4, XMMWORD PTR [r10]
	vbroadcastss	xmm0, DWORD PTR [rcx]
	vfmadd132ps	xmm0, xmm4, XMMWORD PTR [rdx+rax*4]
	vmovups	XMMWORD PTR [r10], xmm0
	mov	r10, r15
	and	r10, -4
	add	rax, r10
	cmp	r10, r15
	je	.L110
.L107:
	lea	r10, [rdi+rax]
	lea	r10, [r11+r10*4]
	vmovss	xmm5, DWORD PTR [r10]
	vmovss	xmm0, DWORD PTR [rcx]
	lea	r15, 0[0+rax*4]
	vfmadd132ss	xmm0, xmm5, DWORD PTR [rdx+rax*4]
	vmovss	DWORD PTR [r10], xmm0
	lea	r10, 1[rax]
	cmp	rbx, r10
	jbe	.L110
	add	r10, rdi
	lea	r10, [r11+r10*4]
	vmovss	xmm0, DWORD PTR [rcx]
	vmovss	xmm6, DWORD PTR [r10]
	add	rax, 2
	vfmadd132ss	xmm0, xmm6, DWORD PTR 4[rdx+r15]
	vmovss	DWORD PTR [r10], xmm0
	cmp	rbx, rax
	jbe	.L110
	add	rax, rdi
	lea	rax, [r11+rax*4]
	vmovss	xmm0, DWORD PTR [rcx]
	vmovss	xmm7, DWORD PTR [rax]
	vfmadd132ss	xmm0, xmm7, DWORD PTR 8[rdx+r15]
	vmovss	DWORD PTR [rax], xmm0
.L110:
	add	rdi, rbx
	cmp	rsi, QWORD PTR 56[rsp]
	jne	.L118
	inc	QWORD PTR 24[rsp]
	mov	rax, QWORD PTR 24[rsp]
	cmp	QWORD PTR 16[rsp], rax
	ja	.L105
	vxorps	xmm0, xmm0, xmm0
	vcvtsi2ss	xmm0, xmm0, QWORD PTR 16[rsp]
	vmovss	xmm1, DWORD PTR .LC1[rip]
	cmp	QWORD PTR [rsp], 0
	vdivss	xmm1, xmm1, xmm0
	je	.L143
.L103:
	mov	rax, QWORD PTR [rsp]
	mov	edx, 1
	test	rax, rax
	cmovne	rdx, rax
	cmp	rax, 7
	jbe	.L129
	mov	rcx, rdx
	shr	rcx, 3
	sal	rcx, 5
	vbroadcastss	ymm2, xmm1
	mov	rax, r11
	add	rcx, r11
.L120:
	vmulps	ymm0, ymm2, YMMWORD PTR [rax]
	add	rax, 32
	vmovups	YMMWORD PTR -32[rax], ymm0
	cmp	rax, rcx
	jne	.L120
	mov	rax, rdx
	and	rax, -8
	test	dl, 7
	je	.L143
.L119:
	sub	rdx, rax
	lea	rcx, -1[rdx]
	cmp	rcx, 2
	jbe	.L123
	lea	rcx, [r11+rax*4]
	vshufps	xmm0, xmm1, xmm1, 0
	vmulps	xmm0, xmm0, XMMWORD PTR [rcx]
	vmovups	XMMWORD PTR [rcx], xmm0
	mov	rcx, rdx
	and	rcx, -4
	add	rax, rcx
	cmp	rcx, rdx
	je	.L143
.L123:
	lea	rdx, 0[0+rax*4]
	lea	rcx, [r11+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	mov	rsi, QWORD PTR [rsp]
	vmovss	DWORD PTR [rcx], xmm0
	lea	rcx, 1[rax]
	cmp	rsi, rcx
	jbe	.L143
	lea	rcx, 4[r11+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	add	rax, 2
	vmovss	DWORD PTR [rcx], xmm0
	cmp	rax, rsi
	jnb	.L143
	lea	rax, 8[r11+rdx]
	vmulss	xmm1, xmm1, DWORD PTR [rax]
	vmovss	DWORD PTR [rax], xmm1
	vzeroupper
	jmp	.L101
.L143:
	vzeroupper
.L101:
	lea	rsp, -40[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	mov	rax, r11
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L130:
	.cfi_restore_state
	xor	r10d, r10d
	.p2align 4,,10
	.p2align 3
.L109:
	vmovss	xmm3, DWORD PTR [rax+r10*4]
	vmovss	xmm0, DWORD PTR [rcx]
	vfmadd132ss	xmm0, xmm3, DWORD PTR [rdx+r10*4]
	vmovss	DWORD PTR [rax+r10*4], xmm0
	inc	r10
	cmp	rbx, r10
	jne	.L109
	jmp	.L110
.L128:
	mov	r15, rbx
	xor	eax, eax
	jmp	.L111
.L126:
	vmovss	xmm1, DWORD PTR .LC2[rip]
	jmp	.L103
.L102:
	cmp	QWORD PTR 16[rsp], 0
	jne	.L125
	jmp	.L101
.L129:
	xor	eax, eax
	jmp	.L119
	.cfi_endproc
.LFE967:
	.size	c_O3_native_fastmath::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), .-c_O3_native_fastmath::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1065353216
	.align 4
.LC2:
	.long	2139095040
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

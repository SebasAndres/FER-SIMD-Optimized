	.file	"kernels_c.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	c_O3_native::euclideanDistanceC(float const*, float const*, unsigned long)
	.type	c_O3_native::euclideanDistanceC(float const*, float const*, unsigned long), @function
c_O3_native::euclideanDistanceC(float const*, float const*, unsigned long):
.LFB962:
	.cfi_startproc
	endbr64
	mov	rax, rdi
	mov	rcx, rsi
	test	rdx, rdx
	je	.L11
	lea	rsi, -1[rdx]
	cmp	rsi, 6
	jbe	.L12
	mov	rdi, rdx
	shr	rdi, 3
	vxorps	xmm3, xmm3, xmm3
	sal	rdi, 5
	xor	esi, esi
	vmovaps	xmm0, xmm3
	.p2align 4,,10
	.p2align 3
.L4:
	vmovups	ymm5, YMMWORD PTR [rax+rsi]
	vsubps	ymm1, ymm5, YMMWORD PTR [rcx+rsi]
	add	rsi, 32
	vmulps	ymm1, ymm1, ymm1
	vaddss	xmm0, xmm0, xmm1
	vshufps	xmm4, xmm1, xmm1, 85
	vshufps	xmm2, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm4
	vunpckhps	xmm4, xmm1, xmm1
	vextractf128	xmm1, ymm1, 0x1
	vaddss	xmm0, xmm0, xmm4
	vaddss	xmm0, xmm0, xmm2
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	rsi, rdi
	jne	.L4
	mov	rsi, rdx
	and	rsi, -8
	test	dl, 7
	je	.L18
	vzeroupper
.L3:
	mov	rdi, rdx
	sub	rdi, rsi
	lea	r8, -1[rdi]
	cmp	r8, 2
	jbe	.L6
	vmovups	xmm6, XMMWORD PTR [rax+rsi*4]
	mov	r8, rdi
	vsubps	xmm1, xmm6, XMMWORD PTR [rcx+rsi*4]
	and	r8, -4
	add	rsi, r8
	vmulps	xmm1, xmm1, xmm1
	vaddss	xmm0, xmm0, xmm1
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	rdi, r8
	je	.L5
.L6:
	vmovss	xmm1, DWORD PTR [rax+rsi*4]
	lea	r8, 1[rsi]
	vsubss	xmm1, xmm1, DWORD PTR [rcx+rsi*4]
	lea	rdi, 0[0+rsi*4]
	vfmadd231ss	xmm0, xmm1, xmm1
	cmp	rdx, r8
	jbe	.L5
	vmovss	xmm1, DWORD PTR 4[rax+rdi]
	add	rsi, 2
	vsubss	xmm1, xmm1, DWORD PTR 4[rcx+rdi]
	vfmadd231ss	xmm0, xmm1, xmm1
	cmp	rdx, rsi
	jbe	.L5
	vmovss	xmm1, DWORD PTR 8[rax+rdi]
	vsubss	xmm1, xmm1, DWORD PTR 8[rcx+rdi]
	vfmadd231ss	xmm0, xmm1, xmm1
.L5:
	vucomiss	xmm3, xmm0
	ja	.L19
	vsqrtss	xmm0, xmm0, xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	vxorps	xmm0, xmm0, xmm0
	vsqrtss	xmm0, xmm0, xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L18:
	vzeroupper
	jmp	.L5
.L12:
	vxorps	xmm3, xmm3, xmm3
	xor	esi, esi
	vmovaps	xmm0, xmm3
	jmp	.L3
.L19:
	jmp	sqrtf@PLT
	.cfi_endproc
.LFE962:
	.size	c_O3_native::euclideanDistanceC(float const*, float const*, unsigned long), .-c_O3_native::euclideanDistanceC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3_native::centerVectorC(float const*, float const*, unsigned long)
	.type	c_O3_native::centerVectorC(float const*, float const*, unsigned long), @function
c_O3_native::centerVectorC(float const*, float const*, unsigned long):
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
	je	.L20
	lea	rax, -1[r13]
	cmp	rax, 6
	jbe	.L27
	mov	rdx, r13
	shr	rdx, 3
	sal	rdx, 5
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L23:
	vmovups	ymm1, YMMWORD PTR [r12+rax]
	vsubps	ymm0, ymm1, YMMWORD PTR [rbx+rax]
	vmovups	YMMWORD PTR [r8+rax], ymm0
	add	rax, 32
	cmp	rax, rdx
	jne	.L23
	mov	rax, r13
	and	rax, -8
	test	r13b, 7
	je	.L34
	vzeroupper
.L22:
	mov	rdx, r13
	sub	rdx, rax
	lea	rcx, -1[rdx]
	cmp	rcx, 2
	jbe	.L25
	vmovups	xmm2, XMMWORD PTR [r12+rax*4]
	mov	rcx, rdx
	vsubps	xmm0, xmm2, XMMWORD PTR [rbx+rax*4]
	and	rcx, -4
	vmovups	XMMWORD PTR [r8+rax*4], xmm0
	add	rax, rcx
	cmp	rdx, rcx
	je	.L20
.L25:
	vmovss	xmm0, DWORD PTR [r12+rax*4]
	lea	rcx, 1[rax]
	vsubss	xmm0, xmm0, DWORD PTR [rbx+rax*4]
	lea	rdx, 0[0+rax*4]
	vmovss	DWORD PTR [r8+rax*4], xmm0
	cmp	r13, rcx
	jbe	.L20
	vmovss	xmm0, DWORD PTR 4[r12+rdx]
	add	rax, 2
	vsubss	xmm0, xmm0, DWORD PTR 4[rbx+rdx]
	vmovss	DWORD PTR 4[r8+rdx], xmm0
	cmp	r13, rax
	jbe	.L20
	vmovss	xmm0, DWORD PTR 8[r12+rdx]
	vsubss	xmm0, xmm0, DWORD PTR 8[rbx+rdx]
	vmovss	DWORD PTR 8[r8+rdx], xmm0
.L20:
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
.L34:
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
.L27:
	.cfi_restore_state
	xor	eax, eax
	jmp	.L22
	.cfi_endproc
.LFE963:
	.size	c_O3_native::centerVectorC(float const*, float const*, unsigned long), .-c_O3_native::centerVectorC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3_native::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.type	c_O3_native::calculateMeanVectorC(float**, unsigned long, unsigned long), @function
c_O3_native::calculateMeanVectorC(float**, unsigned long, unsigned long):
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
	je	.L35
	vxorps	xmm1, xmm1, xmm1
	lea	rdi, -1[rbx]
	test	r12, r12
	je	.L70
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
.L56:
	mov	rdx, QWORD PTR 0[r13+rsi*8]
	mov	rax, r8
	lea	r14, 4[rdx]
	sub	rax, r14
	cmp	rax, 24
	jbe	.L60
	cmp	rdi, 2
	jbe	.L60
	cmp	rdi, 6
	jbe	.L57
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L40:
	vmovups	ymm3, YMMWORD PTR [r8+rax]
	vaddps	ymm0, ymm3, YMMWORD PTR [rdx+rax]
	vmovups	YMMWORD PTR [r8+rax], ymm0
	add	rax, 32
	cmp	rcx, rax
	jne	.L40
	cmp	rbx, r9
	je	.L45
	mov	r15, r10
	mov	rax, r9
	cmp	r11, 2
	jbe	.L42
.L39:
	vmovups	xmm4, XMMWORD PTR [rdx+rax*4]
	lea	r14, [r8+rax*4]
	vaddps	xmm0, xmm4, XMMWORD PTR [r14]
	vmovups	XMMWORD PTR [r14], xmm0
	mov	r14, r15
	and	r14, -4
	add	rax, r14
	cmp	r15, r14
	je	.L45
.L42:
	lea	r14, 0[0+rax*4]
	lea	r15, [r8+r14]
	vmovss	xmm0, DWORD PTR [r15]
	vaddss	xmm0, xmm0, DWORD PTR [rdx+rax*4]
	vmovss	DWORD PTR [r15], xmm0
	lea	r15, 1[rax]
	cmp	rbx, r15
	jbe	.L45
	lea	r15, 4[r8+r14]
	vmovss	xmm0, DWORD PTR [r15]
	add	rax, 2
	vaddss	xmm0, xmm0, DWORD PTR 4[rdx+r14]
	vmovss	DWORD PTR [r15], xmm0
	cmp	rbx, rax
	jbe	.L45
	lea	rax, 8[r8+r14]
	vmovss	xmm0, DWORD PTR [rax]
	vaddss	xmm0, xmm0, DWORD PTR 8[rdx+r14]
	vmovss	DWORD PTR [rax], xmm0
.L45:
	inc	rsi
	cmp	r12, rsi
	ja	.L56
	test	r12, r12
	js	.L52
.L70:
	vcvtsi2ss	xmm0, xmm1, r12
.L53:
	vmovss	xmm1, DWORD PTR .LC1[rip]
	vdivss	xmm1, xmm1, xmm0
	cmp	rdi, 6
	jbe	.L76
	mov	rdx, rbx
	shr	rdx, 3
	sal	rdx, 5
	vbroadcastss	ymm2, xmm1
	mov	rax, r8
	add	rdx, r8
	.p2align 4,,10
	.p2align 3
.L48:
	vmulps	ymm0, ymm2, YMMWORD PTR [rax]
	add	rax, 32
	vmovups	YMMWORD PTR -32[rax], ymm0
	cmp	rax, rdx
	jne	.L48
	mov	rax, rbx
	and	rax, -8
	test	bl, 7
	je	.L74
.L54:
	mov	rdx, rbx
	sub	rdx, rax
	lea	rcx, -1[rdx]
	cmp	rcx, 2
	jbe	.L50
	lea	rcx, [r8+rax*4]
	vshufps	xmm0, xmm1, xmm1, 0
	vmulps	xmm0, xmm0, XMMWORD PTR [rcx]
	vmovups	XMMWORD PTR [rcx], xmm0
	mov	rcx, rdx
	and	rcx, -4
	add	rax, rcx
	cmp	rdx, rcx
	je	.L74
.L50:
	lea	rdx, 0[0+rax*4]
	lea	rcx, [r8+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	vmovss	DWORD PTR [rcx], xmm0
	lea	rcx, 1[rax]
	cmp	rcx, rbx
	jnb	.L74
	lea	rcx, 4[r8+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	add	rax, 2
	vmovss	DWORD PTR [rcx], xmm0
	cmp	rax, rbx
	jnb	.L74
	lea	rax, 8[r8+rdx]
	vmulss	xmm1, xmm1, DWORD PTR [rax]
	vmovss	DWORD PTR [rax], xmm1
	vzeroupper
	jmp	.L35
.L74:
	vzeroupper
.L35:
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
.L60:
	.cfi_restore_state
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L44:
	vmovss	xmm0, DWORD PTR [r8+rax*4]
	vaddss	xmm0, xmm0, DWORD PTR [rdx+rax*4]
	vmovss	DWORD PTR [r8+rax*4], xmm0
	inc	rax
	cmp	rbx, rax
	jne	.L44
	jmp	.L45
.L57:
	mov	r15, rbx
	xor	eax, eax
	jmp	.L39
.L52:
	mov	rax, r12
	shr	rax
	and	r12d, 1
	or	rax, r12
	vcvtsi2ss	xmm0, xmm1, rax
	vaddss	xmm0, xmm0, xmm0
	jmp	.L53
.L76:
	xor	eax, eax
	jmp	.L54
	.cfi_endproc
.LFE964:
	.size	c_O3_native::calculateMeanVectorC(float**, unsigned long, unsigned long), .-c_O3_native::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O3_native::dotProductC(float const*, float const*, unsigned long)
	.type	c_O3_native::dotProductC(float const*, float const*, unsigned long), @function
c_O3_native::dotProductC(float const*, float const*, unsigned long):
.LFB965:
	.cfi_startproc
	endbr64
	mov	rax, rdi
	mov	rcx, rsi
	test	rdx, rdx
	je	.L85
	lea	rsi, -1[rdx]
	cmp	rsi, 6
	jbe	.L86
	mov	rdi, rdx
	shr	rdi, 3
	sal	rdi, 5
	xor	esi, esi
	vxorps	xmm0, xmm0, xmm0
	.p2align 4,,10
	.p2align 3
.L80:
	vmovups	ymm4, YMMWORD PTR [rax+rsi]
	vmulps	ymm1, ymm4, YMMWORD PTR [rcx+rsi]
	add	rsi, 32
	vaddss	xmm0, xmm0, xmm1
	vshufps	xmm3, xmm1, xmm1, 85
	vshufps	xmm2, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm3
	vunpckhps	xmm3, xmm1, xmm1
	vextractf128	xmm1, ymm1, 0x1
	vaddss	xmm0, xmm0, xmm3
	vaddss	xmm0, xmm0, xmm2
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	rsi, rdi
	jne	.L80
	mov	rsi, rdx
	and	rsi, -8
	test	dl, 7
	je	.L89
	vzeroupper
.L79:
	mov	rdi, rdx
	sub	rdi, rsi
	lea	r8, -1[rdi]
	cmp	r8, 2
	jbe	.L83
	vmovups	xmm5, XMMWORD PTR [rax+rsi*4]
	mov	r8, rdi
	vmulps	xmm1, xmm5, XMMWORD PTR [rcx+rsi*4]
	and	r8, -4
	add	rsi, r8
	vaddss	xmm0, xmm0, xmm1
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	rdi, r8
	je	.L77
.L83:
	vmovss	xmm6, DWORD PTR [rax+rsi*4]
	lea	r8, 1[rsi]
	vfmadd231ss	xmm0, xmm6, DWORD PTR [rcx+rsi*4]
	lea	rdi, 0[0+rsi*4]
	cmp	rdx, r8
	jbe	.L77
	vmovss	xmm7, DWORD PTR 4[rax+rdi]
	add	rsi, 2
	vfmadd231ss	xmm0, xmm7, DWORD PTR 4[rcx+rdi]
	cmp	rdx, rsi
	jbe	.L77
	vmovss	xmm7, DWORD PTR 8[rax+rdi]
	vfmadd231ss	xmm0, xmm7, DWORD PTR 8[rcx+rdi]
	ret
	.p2align 4,,10
	.p2align 3
.L85:
	vxorps	xmm0, xmm0, xmm0
.L77:
	ret
	.p2align 4,,10
	.p2align 3
.L89:
	vzeroupper
	ret
.L86:
	xor	esi, esi
	vxorps	xmm0, xmm0, xmm0
	jmp	.L79
	.cfi_endproc
.LFE965:
	.size	c_O3_native::dotProductC(float const*, float const*, unsigned long), .-c_O3_native::dotProductC(float const*, float const*, unsigned long)
	.p2align 4
	.globl	c_O3_native::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.type	c_O3_native::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), @function
c_O3_native::projectIntoPCAC(float const*, float**, unsigned long, unsigned long):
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
	je	.L90
	mov	rcx, r12
	shr	rcx, 3
	mov	rdi, r12
	lea	r9, -1[r12]
	sal	rcx, 5
	and	rdi, -8
	xor	esi, esi
	vxorps	xmm3, xmm3, xmm3
	.p2align 4,,10
	.p2align 3
.L98:
	mov	rdx, QWORD PTR 0[r13+rsi*8]
	test	r12, r12
	je	.L99
	cmp	r9, 6
	jbe	.L100
	xor	eax, eax
	vmovaps	xmm0, xmm3
	.p2align 4,,10
	.p2align 3
.L94:
	vmovups	ymm5, YMMWORD PTR [rdx+rax]
	vmulps	ymm1, ymm5, YMMWORD PTR [rbx+rax]
	add	rax, 32
	vaddss	xmm0, xmm0, xmm1
	vshufps	xmm4, xmm1, xmm1, 85
	vshufps	xmm2, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm4
	vunpckhps	xmm4, xmm1, xmm1
	vextractf128	xmm1, ymm1, 0x1
	vaddss	xmm0, xmm0, xmm4
	vaddss	xmm0, xmm0, xmm2
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	rax, rcx
	jne	.L94
	cmp	r12, rdi
	je	.L92
	mov	rax, rdi
.L93:
	mov	r10, r12
	sub	r10, rax
	lea	r11, -1[r10]
	cmp	r11, 2
	jbe	.L96
	vmovups	xmm6, XMMWORD PTR [rdx+rax*4]
	mov	r11, r10
	vmulps	xmm1, xmm6, XMMWORD PTR [rbx+rax*4]
	and	r11, -4
	add	rax, r11
	vaddss	xmm0, xmm0, xmm1
	vshufps	xmm2, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm2
	vunpckhps	xmm2, xmm1, xmm1
	vshufps	xmm1, xmm1, xmm1, 255
	vaddss	xmm0, xmm0, xmm2
	vaddss	xmm0, xmm0, xmm1
	cmp	r10, r11
	je	.L92
.L96:
	vmovss	xmm7, DWORD PTR [rdx+rax*4]
	lea	r11, 1[rax]
	vfmadd231ss	xmm0, xmm7, DWORD PTR [rbx+rax*4]
	lea	r10, 0[0+rax*4]
	cmp	r12, r11
	jbe	.L92
	vmovss	xmm7, DWORD PTR 4[rdx+r10]
	add	rax, 2
	vfmadd231ss	xmm0, xmm7, DWORD PTR 4[rbx+r10]
	cmp	r12, rax
	jbe	.L92
	vmovss	xmm7, DWORD PTR 8[rdx+r10]
	vfmadd231ss	xmm0, xmm7, DWORD PTR 8[rbx+r10]
.L92:
	vmovss	DWORD PTR [r8+rsi*4], xmm0
	inc	rsi
	cmp	r14, rsi
	jne	.L98
	vzeroupper
.L90:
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
.L99:
	.cfi_restore_state
	vmovaps	xmm0, xmm3
	jmp	.L92
.L100:
	vmovaps	xmm0, xmm3
	xor	eax, eax
	jmp	.L93
	.cfi_endproc
.LFE966:
	.size	c_O3_native::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), .-c_O3_native::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.p2align 4
	.globl	c_O3_native::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.type	c_O3_native::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), @function
c_O3_native::calculateCovarianceMatrixC(float**, unsigned long, unsigned long):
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
	je	.L108
	test	r15, r15
	je	.L109
.L132:
	test	rbx, rbx
	je	.L107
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
.L111:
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
.L124:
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
	je	.L136
	cmp	r12, 2
	jbe	.L136
	cmp	r12, 6
	jbe	.L134
	vbroadcastss	ymm1, DWORD PTR [rcx]
	xor	r10d, r10d
	.p2align 4,,10
	.p2align 3
.L118:
	vmovups	ymm0, YMMWORD PTR [rdx+r10]
	vfmadd213ps	ymm0, ymm1, YMMWORD PTR [rax+r10]
	vmovups	YMMWORD PTR [rax+r10], ymm0
	add	r10, 32
	cmp	r10, r8
	jne	.L118
	mov	rax, QWORD PTR 48[rsp]
	cmp	rbx, rax
	je	.L116
	cmp	QWORD PTR 32[rsp], 2
	mov	r15, QWORD PTR 40[rsp]
	jbe	.L113
.L117:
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
	je	.L116
.L113:
	lea	r10, [rdi+rax]
	lea	r10, [r11+r10*4]
	vmovss	xmm5, DWORD PTR [r10]
	vmovss	xmm0, DWORD PTR [rcx]
	lea	r15, 0[0+rax*4]
	vfmadd132ss	xmm0, xmm5, DWORD PTR [rdx+rax*4]
	vmovss	DWORD PTR [r10], xmm0
	lea	r10, 1[rax]
	cmp	rbx, r10
	jbe	.L116
	add	r10, rdi
	lea	r10, [r11+r10*4]
	vmovss	xmm0, DWORD PTR [rcx]
	vmovss	xmm6, DWORD PTR [r10]
	add	rax, 2
	vfmadd132ss	xmm0, xmm6, DWORD PTR 4[rdx+r15]
	vmovss	DWORD PTR [r10], xmm0
	cmp	rbx, rax
	jbe	.L116
	add	rax, rdi
	lea	rax, [r11+rax*4]
	vmovss	xmm0, DWORD PTR [rcx]
	vmovss	xmm7, DWORD PTR [rax]
	vfmadd132ss	xmm0, xmm7, DWORD PTR 8[rdx+r15]
	vmovss	DWORD PTR [rax], xmm0
.L116:
	add	rdi, rbx
	cmp	rsi, QWORD PTR 56[rsp]
	jne	.L124
	inc	QWORD PTR 24[rsp]
	mov	rax, QWORD PTR 24[rsp]
	cmp	QWORD PTR 16[rsp], rax
	ja	.L111
	vxorps	xmm0, xmm0, xmm0
	vcvtsi2ss	xmm0, xmm0, QWORD PTR 16[rsp]
	vmovss	xmm1, DWORD PTR .LC1[rip]
	cmp	QWORD PTR [rsp], 0
	vdivss	xmm1, xmm1, xmm0
	je	.L150
.L125:
	mov	rax, QWORD PTR [rsp]
	mov	edx, 1
	test	rax, rax
	cmovne	rdx, rax
	cmp	rax, 7
	jbe	.L135
	mov	rcx, rdx
	shr	rcx, 3
	sal	rcx, 5
	vbroadcastss	ymm2, xmm1
	mov	rax, r11
	add	rcx, r11
.L127:
	vmulps	ymm0, ymm2, YMMWORD PTR [rax]
	add	rax, 32
	vmovups	YMMWORD PTR -32[rax], ymm0
	cmp	rax, rcx
	jne	.L127
	mov	rax, rdx
	and	rax, -8
	test	dl, 7
	je	.L150
.L126:
	sub	rdx, rax
	lea	rcx, -1[rdx]
	cmp	rcx, 2
	jbe	.L130
	lea	rcx, [r11+rax*4]
	vshufps	xmm0, xmm1, xmm1, 0
	vmulps	xmm0, xmm0, XMMWORD PTR [rcx]
	vmovups	XMMWORD PTR [rcx], xmm0
	mov	rcx, rdx
	and	rcx, -4
	add	rax, rcx
	cmp	rcx, rdx
	je	.L150
.L130:
	lea	rdx, 0[0+rax*4]
	lea	rcx, [r11+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	mov	rsi, QWORD PTR [rsp]
	vmovss	DWORD PTR [rcx], xmm0
	lea	rcx, 1[rax]
	cmp	rsi, rcx
	jbe	.L150
	lea	rcx, 4[r11+rdx]
	vmulss	xmm0, xmm1, DWORD PTR [rcx]
	add	rax, 2
	vmovss	DWORD PTR [rcx], xmm0
	cmp	rax, rsi
	jnb	.L150
	lea	rax, 8[r11+rdx]
	vmulss	xmm1, xmm1, DWORD PTR [rax]
	vmovss	DWORD PTR [rax], xmm1
	vzeroupper
	jmp	.L107
.L150:
	vzeroupper
.L107:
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
.L136:
	.cfi_restore_state
	xor	r10d, r10d
	.p2align 4,,10
	.p2align 3
.L115:
	vmovss	xmm3, DWORD PTR [rax+r10*4]
	vmovss	xmm0, DWORD PTR [rcx]
	vfmadd132ss	xmm0, xmm3, DWORD PTR [rdx+r10*4]
	vmovss	DWORD PTR [rax+r10*4], xmm0
	inc	r10
	cmp	rbx, r10
	jne	.L115
	jmp	.L116
.L134:
	mov	r15, rbx
	xor	eax, eax
	jmp	.L117
.L109:
	vmovss	xmm1, DWORD PTR .LC1[rip]
	vdivss	xmm1, xmm1, DWORD PTR .LC0[rip]
	jmp	.L125
.L108:
	cmp	QWORD PTR 16[rsp], 0
	jne	.L132
	jmp	.L107
.L135:
	xor	eax, eax
	jmp	.L126
	.cfi_endproc
.LFE967:
	.size	c_O3_native::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), .-c_O3_native::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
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

	.file	"kernels_c.cpp"
	.intel_syntax noprefix
	.text
	.globl	c_O1::euclideanDistanceC(float const*, float const*, unsigned long)
	.type	c_O1::euclideanDistanceC(float const*, float const*, unsigned long), @function
c_O1::euclideanDistanceC(float const*, float const*, unsigned long):
.LFB962:
	.cfi_startproc
	endbr64
	test	rdx, rdx
	je	.L7
	mov	eax, 0
	pxor	xmm0, xmm0
.L3:
	movss	xmm1, DWORD PTR [rdi+rax*4]
	subss	xmm1, DWORD PTR [rsi+rax*4]
	mulss	xmm1, xmm1
	addss	xmm0, xmm1
	add	rax, 1
	cmp	rdx, rax
	jne	.L3
	pxor	xmm1, xmm1
	ucomiss	xmm1, xmm0
	ja	.L14
.L2:
	sqrtss	xmm0, xmm0
	ret
.L7:
	pxor	xmm0, xmm0
	jmp	.L2
.L14:
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	sqrtf@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE962:
	.size	c_O1::euclideanDistanceC(float const*, float const*, unsigned long), .-c_O1::euclideanDistanceC(float const*, float const*, unsigned long)
	.globl	c_O1::centerVectorC(float const*, float const*, unsigned long)
	.type	c_O1::centerVectorC(float const*, float const*, unsigned long), @function
c_O1::centerVectorC(float const*, float const*, unsigned long):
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
	mov	rbp, rdi
	mov	r12, rsi
	mov	rbx, rdx
	lea	rdi, 0[0+rdx*4]
	call	malloc@PLT
	test	rbx, rbx
	je	.L15
	mov	edx, 0
.L17:
	movss	xmm0, DWORD PTR 0[rbp+rdx*4]
	subss	xmm0, DWORD PTR [r12+rdx*4]
	movss	DWORD PTR [rax+rdx*4], xmm0
	add	rdx, 1
	cmp	rbx, rdx
	jne	.L17
.L15:
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE963:
	.size	c_O1::centerVectorC(float const*, float const*, unsigned long), .-c_O1::centerVectorC(float const*, float const*, unsigned long)
	.globl	c_O1::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.type	c_O1::calculateMeanVectorC(float**, unsigned long, unsigned long), @function
c_O1::calculateMeanVectorC(float**, unsigned long, unsigned long):
.LFB964:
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
	mov	r13, rdi
	mov	rbp, rsi
	mov	rbx, rdx
	lea	r12, 0[0+rdx*4]
	mov	rdi, r12
	call	malloc@PLT
	mov	rdx, rax
	test	rbx, rbx
	je	.L21
	lea	rcx, [r12+rax]
.L22:
	mov	DWORD PTR [rax], 0x00000000
	add	rax, 4
	cmp	rax, rcx
	jne	.L22
	test	rbp, rbp
	je	.L23
.L33:
	mov	esi, 0
	jmp	.L24
.L27:
	mov	rcx, QWORD PTR 0[r13+rsi*8]
	mov	eax, 0
.L25:
	movss	xmm0, DWORD PTR [rdx+rax*4]
	addss	xmm0, DWORD PTR [rcx+rax*4]
	movss	DWORD PTR [rdx+rax*4], xmm0
	add	rax, 1
	cmp	rbx, rax
	jne	.L25
.L28:
	add	rsi, 1
	cmp	rbp, rsi
	jbe	.L26
.L24:
	test	rbx, rbx
	jne	.L27
	jmp	.L28
.L26:
	test	rbp, rbp
	js	.L29
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rbp
.L30:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	test	rbx, rbx
	je	.L20
.L36:
	mov	rax, rdx
	add	r12, rdx
.L32:
	movaps	xmm0, xmm1
	mulss	xmm0, DWORD PTR [rax]
	movss	DWORD PTR [rax], xmm0
	add	rax, 4
	cmp	r12, rax
	jne	.L32
.L20:
	mov	rax, rdx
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
.L29:
	.cfi_restore_state
	mov	rax, rbp
	shr	rax
	and	ebp, 1
	or	rax, rbp
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	addss	xmm0, xmm0
	jmp	.L30
.L21:
	test	rbp, rbp
	jne	.L33
	jmp	.L20
.L23:
	js	.L34
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rbp
.L35:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	jmp	.L36
.L34:
	mov	rax, rbp
	shr	rax
	and	ebp, 1
	or	rax, rbp
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	addss	xmm0, xmm0
	jmp	.L35
	.cfi_endproc
.LFE964:
	.size	c_O1::calculateMeanVectorC(float**, unsigned long, unsigned long), .-c_O1::calculateMeanVectorC(float**, unsigned long, unsigned long)
	.globl	c_O1::dotProductC(float const*, float const*, unsigned long)
	.type	c_O1::dotProductC(float const*, float const*, unsigned long), @function
c_O1::dotProductC(float const*, float const*, unsigned long):
.LFB965:
	.cfi_startproc
	endbr64
	test	rdx, rdx
	je	.L44
	mov	eax, 0
	pxor	xmm1, xmm1
.L43:
	movss	xmm0, DWORD PTR [rdi+rax*4]
	mulss	xmm0, DWORD PTR [rsi+rax*4]
	addss	xmm1, xmm0
	add	rax, 1
	cmp	rdx, rax
	jne	.L43
.L41:
	movaps	xmm0, xmm1
	ret
.L44:
	pxor	xmm1, xmm1
	jmp	.L41
	.cfi_endproc
.LFE965:
	.size	c_O1::dotProductC(float const*, float const*, unsigned long), .-c_O1::dotProductC(float const*, float const*, unsigned long)
	.globl	c_O1::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.type	c_O1::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), @function
c_O1::projectIntoPCAC(float const*, float**, unsigned long, unsigned long):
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
	sub	rsp, 8
	.cfi_def_cfa_offset 64
	mov	r13, rdi
	mov	r14, rsi
	mov	rbp, rdx
	mov	r15, rcx
	lea	rdi, 0[0+rdx*4]
	call	malloc@PLT
	mov	r12, rax
	test	rbp, rbp
	je	.L46
	mov	ebx, 0
.L48:
	mov	rdi, QWORD PTR [r14+rbx*8]
	mov	rdx, r15
	mov	rsi, r13
	call	c_O1::dotProductC(float const*, float const*, unsigned long)
	movss	DWORD PTR [r12+rbx*4], xmm0
	add	rbx, 1
	cmp	rbp, rbx
	jne	.L48
.L46:
	mov	rax, r12
	add	rsp, 8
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
	.size	c_O1::projectIntoPCAC(float const*, float**, unsigned long, unsigned long), .-c_O1::projectIntoPCAC(float const*, float**, unsigned long, unsigned long)
	.globl	c_O1::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
	.type	c_O1::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), @function
c_O1::calculateCovarianceMatrixC(float**, unsigned long, unsigned long):
.LFB967:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	r13, rdi
	mov	rbp, rsi
	mov	rbx, rdx
	mov	r12, rdx
	imul	r12, rdx
	lea	r14, 0[0+r12*4]
	mov	rdi, r14
	call	malloc@PLT
	mov	r9, rax
	test	r12, r12
	je	.L52
	add	r14, rax
.L53:
	mov	DWORD PTR [rax], 0x00000000
	add	rax, 4
	cmp	rax, r14
	jne	.L53
	test	rbp, rbp
	je	.L73
.L65:
	lea	rdi, 0[0+rbx*4]
	mov	r10d, 0
	jmp	.L55
.L59:
	mov	eax, 0
.L56:
	movss	xmm0, DWORD PTR [rcx]
	mulss	xmm0, DWORD PTR [rsi+rax*4]
	addss	xmm0, DWORD PTR [rdx+rax*4]
	movss	DWORD PTR [rdx+rax*4], xmm0
	add	rax, 1
	cmp	rbx, rax
	jne	.L56
	add	rdx, rdi
	add	rcx, 4
	cmp	rcx, r8
	jne	.L59
.L57:
	add	r10, 1
	cmp	rbp, r10
	jbe	.L58
.L55:
	test	rbx, rbx
	je	.L57
	mov	rsi, QWORD PTR 0[r13+r10*8]
	mov	rdx, r9
	mov	rcx, rsi
	lea	r8, [rsi+rdi]
	jmp	.L59
.L58:
	test	rbp, rbp
	js	.L60
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rbp
.L61:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, xmm0
	test	r12, r12
	je	.L51
.L64:
	mov	eax, 0
.L63:
	movaps	xmm0, xmm1
	mulss	xmm0, DWORD PTR [r9+rax*4]
	movss	DWORD PTR [r9+rax*4], xmm0
	add	rax, 1
	cmp	r12, rax
	ja	.L63
.L51:
	mov	rax, r9
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
.L60:
	.cfi_restore_state
	mov	rax, rbp
	shr	rax
	and	ebp, 1
	or	rax, rbp
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	addss	xmm0, xmm0
	jmp	.L61
.L73:
	movss	xmm1, DWORD PTR .LC1[rip]
	divss	xmm1, DWORD PTR .LC0[rip]
	jmp	.L64
.L52:
	test	rbp, rbp
	jne	.L65
	jmp	.L51
	.cfi_endproc
.LFE967:
	.size	c_O1::calculateCovarianceMatrixC(float**, unsigned long, unsigned long), .-c_O1::calculateCovarianceMatrixC(float**, unsigned long, unsigned long)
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

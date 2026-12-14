; Versiones de referencia para el benchmark (NO las usa la app).
;
; Misma interfaz y misma semántica que los kernels de src/linalg_asm.asm y
; src/linalg.cpp, pero corrigiendo lo que limita a la versión original:
;   - movups (dominio float) en lugar de movdqu
;   - varios acumuladores independientes (rompe la cadena de dependencias
;     de la suma) y la reducción horizontal una sola vez, fuera del loop
;   - cola escalar: funciona con cualquier length (incluido 0)
;   - loops con la condición al final (guarda + do-while): un solo salto por
;     iteración (con el test arriba + jmp, centerVector era ~40% más lento)
;
; SSE v2:    xmm, 4 acumuladores x 4 floats  = 16 floats por iteración
; AVX2+FMA:  ymm, 4 acumuladores x 8 floats  = 32 floats por iteración
;
; System V AMD64: args en rdi, rsi, rdx; retorno float en xmm0, puntero en rax.

default rel

extern malloc
extern calloc

global euclideanDistanceSSE
global dotProductSSE
global centerVectorSSE
global calculateMeanVectorSSE
global calculateCovarianceMatrixSSE

global euclideanDistanceAVX2
global euclideanDistanceSqAVX2
global dotProductAVX2
global centerVectorAVX2
global calculateMeanVectorAVX2
global calculateCovarianceMatrixAVX2

section .rodata
one_f: dd 1.0

section .text

; ---------------------------------------------------------------------------
; Reducción horizontal de 4 acumuladores xmm0..xmm3 -> xmm0[0]  (SSE)
%macro HSUM4_SSE 0
    addps   xmm0, xmm1
    addps   xmm2, xmm3
    addps   xmm0, xmm2
    movhlps xmm1, xmm0          ; xmm1[0:1] = xmm0[2:3]
    addps   xmm0, xmm1
    movaps  xmm1, xmm0
    shufps  xmm1, xmm1, 0x55    ; xmm1[0] = xmm0[1]
    addss   xmm0, xmm1
%endmacro

; Reducción horizontal de 4 acumuladores ymm0..ymm3 -> xmm0[0]  (AVX)
%macro HSUM4_AVX 0
    vaddps       ymm0, ymm0, ymm1
    vaddps       ymm2, ymm2, ymm3
    vaddps       ymm0, ymm0, ymm2
    vextractf128 xmm1, ymm0, 1
    vaddps       xmm0, xmm0, xmm1
    vmovhlps     xmm1, xmm1, xmm0
    vaddps       xmm0, xmm0, xmm1
    vmovshdup    xmm1, xmm0
    vaddss       xmm0, xmm0, xmm1
%endmacro

; ===========================================================================
;                                   SSE v2
; ===========================================================================

; float euclideanDistanceSSE(const float* a, const float* b, size_t n)
euclideanDistanceSSE:
    xorps   xmm0, xmm0
    xorps   xmm1, xmm1
    xorps   xmm2, xmm2
    xorps   xmm3, xmm3
    xor     eax, eax
    mov     rcx, rdx
    and     rcx, -16
    cmp     rax, rcx
    jae     .t4
.l16:
    movups  xmm4, [rdi + rax*4]
    movups  xmm5, [rdi + rax*4 + 16]
    movups  xmm6, [rdi + rax*4 + 32]
    movups  xmm7, [rdi + rax*4 + 48]
    movups  xmm8, [rsi + rax*4]
    movups  xmm9, [rsi + rax*4 + 16]
    movups  xmm10, [rsi + rax*4 + 32]
    movups  xmm11, [rsi + rax*4 + 48]
    subps   xmm4, xmm8
    subps   xmm5, xmm9
    subps   xmm6, xmm10
    subps   xmm7, xmm11
    mulps   xmm4, xmm4
    mulps   xmm5, xmm5
    mulps   xmm6, xmm6
    mulps   xmm7, xmm7
    addps   xmm0, xmm4
    addps   xmm1, xmm5
    addps   xmm2, xmm6
    addps   xmm3, xmm7
    add     rax, 16
    cmp     rax, rcx
    jb      .l16
.t4:
    mov     rcx, rdx
    and     rcx, -4
    cmp     rax, rcx
    jae     .red
.l4:
    movups  xmm4, [rdi + rax*4]
    movups  xmm8, [rsi + rax*4]
    subps   xmm4, xmm8
    mulps   xmm4, xmm4
    addps   xmm0, xmm4
    add     rax, 4
    cmp     rax, rcx
    jb      .l4
.red:
    HSUM4_SSE
    cmp     rax, rdx
    jae     .done
.l1:
    movss   xmm4, [rdi + rax*4]
    subss   xmm4, [rsi + rax*4]
    mulss   xmm4, xmm4
    addss   xmm0, xmm4
    inc     rax
    cmp     rax, rdx
    jb      .l1
.done:
    sqrtss  xmm0, xmm0
    ret

; float dotProductSSE(const float* a, const float* b, size_t n)
dotProductSSE:
    xorps   xmm0, xmm0
    xorps   xmm1, xmm1
    xorps   xmm2, xmm2
    xorps   xmm3, xmm3
    xor     eax, eax
    mov     rcx, rdx
    and     rcx, -16
    cmp     rax, rcx
    jae     .t4
.l16:
    movups  xmm4, [rdi + rax*4]
    movups  xmm5, [rdi + rax*4 + 16]
    movups  xmm6, [rdi + rax*4 + 32]
    movups  xmm7, [rdi + rax*4 + 48]
    movups  xmm8, [rsi + rax*4]
    movups  xmm9, [rsi + rax*4 + 16]
    movups  xmm10, [rsi + rax*4 + 32]
    movups  xmm11, [rsi + rax*4 + 48]
    mulps   xmm4, xmm8
    mulps   xmm5, xmm9
    mulps   xmm6, xmm10
    mulps   xmm7, xmm11
    addps   xmm0, xmm4
    addps   xmm1, xmm5
    addps   xmm2, xmm6
    addps   xmm3, xmm7
    add     rax, 16
    cmp     rax, rcx
    jb      .l16
.t4:
    mov     rcx, rdx
    and     rcx, -4
    cmp     rax, rcx
    jae     .red
.l4:
    movups  xmm4, [rdi + rax*4]
    movups  xmm8, [rsi + rax*4]
    mulps   xmm4, xmm8
    addps   xmm0, xmm4
    add     rax, 4
    cmp     rax, rcx
    jb      .l4
.red:
    HSUM4_SSE
    cmp     rax, rdx
    jae     .done
.l1:
    movss   xmm4, [rdi + rax*4]
    mulss   xmm4, [rsi + rax*4]
    addss   xmm0, xmm4
    inc     rax
    cmp     rax, rdx
    jb      .l1
.done:
    ret

; float* centerVectorSSE(const float* v, const float* mean, size_t n)
centerVectorSSE:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12, rsi
    mov     r13, rdx
    lea     rdi, [rdx*4]
    call    malloc wrt ..plt
    test    rax, rax
    jz      .ret
    xor     ecx, ecx
    mov     rdx, r13
    and     rdx, -4
    cmp     rcx, rdx
    jae     .l1
.l4:
    movups  xmm0, [rbx + rcx*4]
    movups  xmm1, [r12 + rcx*4]
    subps   xmm0, xmm1
    movups  [rax + rcx*4], xmm0
    add     rcx, 4
    cmp     rcx, rdx
    jb      .l4
    cmp     rcx, r13
    jae     .ret
.l1:
    movss   xmm0, [rbx + rcx*4]
    subss   xmm0, [r12 + rcx*4]
    movss   [rax + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r13
    jb      .l1
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

; float* calculateMeanVectorSSE(float** vectors, size_t nv, size_t dim)
calculateMeanVectorSSE:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     rdi, rdx
    mov     esi, 4
    call    calloc wrt ..plt
    mov     r15, rax
    test    rax, rax
    jz      .ret
    mov     rbx, r14
    and     rbx, -4
    xor     r8d, r8d
    cmp     r8, r13
    jae     .scale
.vec:
    mov     r9, [r12 + r8*8]
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .v1
.v4:
    movups  xmm0, [r15 + rcx*4]
    movups  xmm1, [r9 + rcx*4]
    addps   xmm0, xmm1
    movups  [r15 + rcx*4], xmm0
    add     rcx, 4
    cmp     rcx, rbx
    jb      .v4
    cmp     rcx, r14
    jae     .vnext
.v1:
    movss   xmm0, [r15 + rcx*4]
    addss   xmm0, [r9 + rcx*4]
    movss   [r15 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r14
    jb      .v1
.vnext:
    inc     r8
    cmp     r8, r13
    jb      .vec
.scale:
    cvtsi2ss xmm1, r13
    movss   xmm2, [one_f]
    divss   xmm2, xmm1
    shufps  xmm2, xmm2, 0
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .s1
.s4:
    movups  xmm0, [r15 + rcx*4]
    mulps   xmm0, xmm2
    movups  [r15 + rcx*4], xmm0
    add     rcx, 4
    cmp     rcx, rbx
    jb      .s4
    cmp     rcx, r14
    jae     .ret
.s1:
    movss   xmm0, [r15 + rcx*4]
    mulss   xmm0, xmm2
    movss   [r15 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r14
    jb      .s1
.ret:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; float* calculateCovarianceMatrixSSE(float** vectors, size_t nv, size_t dim)
; Mismo algoritmo que la versión en C: C += x x^T por cada vector, luego /n.
calculateCovarianceMatrixSSE:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     rdi, rdx
    imul    rdi, rdx
    mov     esi, 4
    call    calloc wrt ..plt
    mov     r15, rax
    test    rax, rax
    jz      .ret
    mov     rbx, r14
    and     rbx, -4
    xor     r8d, r8d                ; k
    cmp     r8, r13
    jae     .scale
.vk:
    mov     r9, [r12 + r8*8]        ; x = vectors[k]
    xor     r10d, r10d              ; i
    cmp     r10, r14
    jae     .vknext
.vi:
    movss   xmm1, [r9 + r10*4]
    shufps  xmm1, xmm1, 0           ; broadcast x[i]
    mov     r11, r10
    imul    r11, r14
    lea     r11, [r15 + r11*4]      ; fila i
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .j1
.j4:
    movups  xmm0, [r9 + rcx*4]
    mulps   xmm0, xmm1
    movups  xmm2, [r11 + rcx*4]
    addps   xmm2, xmm0
    movups  [r11 + rcx*4], xmm2
    add     rcx, 4
    cmp     rcx, rbx
    jb      .j4
    cmp     rcx, r14
    jae     .vinext
.j1:
    movss   xmm0, [r9 + rcx*4]
    mulss   xmm0, xmm1
    addss   xmm0, [r11 + rcx*4]
    movss   [r11 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r14
    jb      .j1
.vinext:
    inc     r10
    cmp     r10, r14
    jb      .vi
.vknext:
    inc     r8
    cmp     r8, r13
    jb      .vk
.scale:
    cvtsi2ss xmm1, r13
    movss   xmm2, [one_f]
    divss   xmm2, xmm1
    shufps  xmm2, xmm2, 0
    mov     rdx, r14
    imul    rdx, r14                ; dim*dim
    mov     rbx, rdx
    and     rbx, -4
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .s1
.s4:
    movups  xmm0, [r15 + rcx*4]
    mulps   xmm0, xmm2
    movups  [r15 + rcx*4], xmm0
    add     rcx, 4
    cmp     rcx, rbx
    jb      .s4
    cmp     rcx, rdx
    jae     .ret
.s1:
    movss   xmm0, [r15 + rcx*4]
    mulss   xmm0, xmm2
    movss   [r15 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, rdx
    jb      .s1
.ret:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ===========================================================================
;                                  AVX2 + FMA
; ===========================================================================

; Cuerpo común de la distancia euclídea al cuadrado (resultado en xmm0[0]).
%macro EUCLID_SQ_AVX2 0
    vxorps  ymm0, ymm0, ymm0
    vxorps  ymm1, ymm1, ymm1
    vxorps  ymm2, ymm2, ymm2
    vxorps  ymm3, ymm3, ymm3
    xor     eax, eax
    mov     rcx, rdx
    and     rcx, -32
    cmp     rax, rcx
    jae     %%t8
%%l32:
    vmovups ymm4, [rdi + rax*4]
    vmovups ymm5, [rdi + rax*4 + 32]
    vmovups ymm6, [rdi + rax*4 + 64]
    vmovups ymm7, [rdi + rax*4 + 96]
    vsubps  ymm4, ymm4, [rsi + rax*4]
    vsubps  ymm5, ymm5, [rsi + rax*4 + 32]
    vsubps  ymm6, ymm6, [rsi + rax*4 + 64]
    vsubps  ymm7, ymm7, [rsi + rax*4 + 96]
    vfmadd231ps ymm0, ymm4, ymm4
    vfmadd231ps ymm1, ymm5, ymm5
    vfmadd231ps ymm2, ymm6, ymm6
    vfmadd231ps ymm3, ymm7, ymm7
    add     rax, 32
    cmp     rax, rcx
    jb      %%l32
%%t8:
    mov     rcx, rdx
    and     rcx, -8
    cmp     rax, rcx
    jae     %%red
%%l8:
    vmovups ymm4, [rdi + rax*4]
    vsubps  ymm4, ymm4, [rsi + rax*4]
    vfmadd231ps ymm0, ymm4, ymm4
    add     rax, 8
    cmp     rax, rcx
    jb      %%l8
%%red:
    HSUM4_AVX
    cmp     rax, rdx
    jae     %%done
%%l1:
    vmovss  xmm4, [rdi + rax*4]
    vsubss  xmm4, xmm4, [rsi + rax*4]
    vfmadd231ss xmm0, xmm4, xmm4
    inc     rax
    cmp     rax, rdx
    jb      %%l1
%%done:
%endmacro

; float euclideanDistanceAVX2(const float* a, const float* b, size_t n)
euclideanDistanceAVX2:
    EUCLID_SQ_AVX2
    vsqrtss xmm0, xmm0, xmm0
    vzeroupper
    ret

; float euclideanDistanceSqAVX2(const float* a, const float* b, size_t n)
; Distancia AL CUADRADO: para ordenar vecinos alcanza (sqrt es monótona).
euclideanDistanceSqAVX2:
    EUCLID_SQ_AVX2
    vzeroupper
    ret

; float dotProductAVX2(const float* a, const float* b, size_t n)
dotProductAVX2:
    vxorps  ymm0, ymm0, ymm0
    vxorps  ymm1, ymm1, ymm1
    vxorps  ymm2, ymm2, ymm2
    vxorps  ymm3, ymm3, ymm3
    xor     eax, eax
    mov     rcx, rdx
    and     rcx, -32
    cmp     rax, rcx
    jae     .t8
.l32:
    vmovups ymm4, [rdi + rax*4]
    vmovups ymm5, [rdi + rax*4 + 32]
    vmovups ymm6, [rdi + rax*4 + 64]
    vmovups ymm7, [rdi + rax*4 + 96]
    vfmadd231ps ymm0, ymm4, [rsi + rax*4]
    vfmadd231ps ymm1, ymm5, [rsi + rax*4 + 32]
    vfmadd231ps ymm2, ymm6, [rsi + rax*4 + 64]
    vfmadd231ps ymm3, ymm7, [rsi + rax*4 + 96]
    add     rax, 32
    cmp     rax, rcx
    jb      .l32
.t8:
    mov     rcx, rdx
    and     rcx, -8
    cmp     rax, rcx
    jae     .red
.l8:
    vmovups ymm4, [rdi + rax*4]
    vfmadd231ps ymm0, ymm4, [rsi + rax*4]
    add     rax, 8
    cmp     rax, rcx
    jb      .l8
.red:
    HSUM4_AVX
    cmp     rax, rdx
    jae     .done
.l1:
    vmovss  xmm4, [rdi + rax*4]
    vfmadd231ss xmm0, xmm4, [rsi + rax*4]
    inc     rax
    cmp     rax, rdx
    jb      .l1
.done:
    vzeroupper
    ret

; float* centerVectorAVX2(const float* v, const float* mean, size_t n)
centerVectorAVX2:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12, rsi
    mov     r13, rdx
    lea     rdi, [rdx*4]
    call    malloc wrt ..plt
    test    rax, rax
    jz      .ret
    xor     ecx, ecx
    mov     rdx, r13
    and     rdx, -8
    cmp     rcx, rdx
    jae     .l1
.l8:
    vmovups ymm0, [rbx + rcx*4]
    vsubps  ymm0, ymm0, [r12 + rcx*4]
    vmovups [rax + rcx*4], ymm0
    add     rcx, 8
    cmp     rcx, rdx
    jb      .l8
    cmp     rcx, r13
    jae     .ret
.l1:
    vmovss  xmm0, [rbx + rcx*4]
    vsubss  xmm0, xmm0, [r12 + rcx*4]
    vmovss  [rax + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r13
    jb      .l1
.ret:
    vzeroupper
    pop     r13
    pop     r12
    pop     rbx
    ret

; float* calculateMeanVectorAVX2(float** vectors, size_t nv, size_t dim)
calculateMeanVectorAVX2:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     rdi, rdx
    mov     esi, 4
    call    calloc wrt ..plt
    mov     r15, rax
    test    rax, rax
    jz      .ret
    mov     rbx, r14
    and     rbx, -8
    xor     r8d, r8d
    cmp     r8, r13
    jae     .scale
.vec:
    mov     r9, [r12 + r8*8]
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .v1
.v8:
    vmovups ymm0, [r15 + rcx*4]
    vaddps  ymm0, ymm0, [r9 + rcx*4]
    vmovups [r15 + rcx*4], ymm0
    add     rcx, 8
    cmp     rcx, rbx
    jb      .v8
    cmp     rcx, r14
    jae     .vnext
.v1:
    vmovss  xmm0, [r15 + rcx*4]
    vaddss  xmm0, xmm0, [r9 + rcx*4]
    vmovss  [r15 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r14
    jb      .v1
.vnext:
    inc     r8
    cmp     r8, r13
    jb      .vec
.scale:
    vcvtsi2ss xmm1, xmm1, r13
    vmovss  xmm2, [one_f]
    vdivss  xmm2, xmm2, xmm1
    vbroadcastss ymm2, xmm2
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .s1
.s8:
    vmulps  ymm0, ymm2, [r15 + rcx*4]
    vmovups [r15 + rcx*4], ymm0
    add     rcx, 8
    cmp     rcx, rbx
    jb      .s8
    cmp     rcx, r14
    jae     .ret
.s1:
    vmulss  xmm0, xmm2, [r15 + rcx*4]
    vmovss  [r15 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r14
    jb      .s1
.ret:
    vzeroupper
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; float* calculateCovarianceMatrixAVX2(float** vectors, size_t nv, size_t dim)
calculateCovarianceMatrixAVX2:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     rdi, rdx
    imul    rdi, rdx
    mov     esi, 4
    call    calloc wrt ..plt
    mov     r15, rax
    test    rax, rax
    jz      .ret
    mov     rbx, r14
    and     rbx, -8
    xor     r8d, r8d                ; k
    cmp     r8, r13
    jae     .scale
.vk:
    mov     r9, [r12 + r8*8]        ; x = vectors[k]
    xor     r10d, r10d              ; i
    cmp     r10, r14
    jae     .vknext
.vi:
    vbroadcastss ymm1, [r9 + r10*4] ; x[i]
    mov     r11, r10
    imul    r11, r14
    lea     r11, [r15 + r11*4]      ; fila i
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .j1
.j8:
    vmovups ymm0, [r11 + rcx*4]
    vfmadd231ps ymm0, ymm1, [r9 + rcx*4]
    vmovups [r11 + rcx*4], ymm0
    add     rcx, 8
    cmp     rcx, rbx
    jb      .j8
    cmp     rcx, r14
    jae     .vinext
.j1:
    vmovss  xmm0, [r11 + rcx*4]
    vfmadd231ss xmm0, xmm1, [r9 + rcx*4]
    vmovss  [r11 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, r14
    jb      .j1
.vinext:
    inc     r10
    cmp     r10, r14
    jb      .vi
.vknext:
    inc     r8
    cmp     r8, r13
    jb      .vk
.scale:
    vcvtsi2ss xmm1, xmm1, r13
    vmovss  xmm2, [one_f]
    vdivss  xmm2, xmm2, xmm1
    vbroadcastss ymm2, xmm2
    mov     rdx, r14
    imul    rdx, r14                ; dim*dim
    mov     rbx, rdx
    and     rbx, -8
    xor     ecx, ecx
    cmp     rcx, rbx
    jae     .s1
.s8:
    vmulps  ymm0, ymm2, [r15 + rcx*4]
    vmovups [r15 + rcx*4], ymm0
    add     rcx, 8
    cmp     rcx, rbx
    jb      .s8
    cmp     rcx, rdx
    jae     .ret
.s1:
    vmulss  xmm0, xmm2, [r15 + rcx*4]
    vmovss  [r15 + rcx*4], xmm0
    inc     rcx
    cmp     rcx, rdx
    jb      .s1
.ret:
    vzeroupper
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

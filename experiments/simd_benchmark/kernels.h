// Declaraciones de todas las implementaciones que compara el benchmark.
//
//  - C: experiments/simd_benchmark/kernels_c.cpp (copia textual de src/linalg.cpp) compilado una
//    vez por nivel de optimización, cada uno en su namespace (c_O0, c_O3...).
//  - asm original: src/linalg_asm.asm, sin modificar.
//  - SSE v2 / AVX2+FMA: experiments/simd_benchmark/linalg_simd.asm, solo como referencia.
#pragma once

#include <cstddef>
#include <cstdlib>
#include <vector>

#define DECLARE_C_KERNELS(NS)                                                  \
    namespace NS {                                                             \
    float euclideanDistanceC(const float*, const float*, size_t);              \
    float* centerVectorC(const float*, const float*, size_t);                  \
    float* calculateMeanVectorC(float**, size_t, size_t);                      \
    float dotProductC(const float*, const float*, size_t);                     \
    float* projectIntoPCAC(const float*, float**, size_t, size_t);             \
    float* calculateCovarianceMatrixC(float**, size_t, size_t);                \
    }

DECLARE_C_KERNELS(c_O0)
DECLARE_C_KERNELS(c_Og)
DECLARE_C_KERNELS(c_O1)
DECLARE_C_KERNELS(c_O2)
DECLARE_C_KERNELS(c_O3)
DECLARE_C_KERNELS(c_O3_native)
DECLARE_C_KERNELS(c_O3_native_fastmath)

extern "C" {
// src/linalg_asm.asm (original)
float euclideanDistanceASM(const float*, const float*, size_t);
float* centerVectorASM(const float*, const float*, size_t);
float* calculateMeanVectorASM(float**, size_t, size_t);
float dotProductASM(const float*, const float*, size_t);

// experiments/simd_benchmark/linalg_simd.asm (referencia)
float euclideanDistanceSSE(const float*, const float*, size_t);
float dotProductSSE(const float*, const float*, size_t);
float* centerVectorSSE(const float*, const float*, size_t);
float* calculateMeanVectorSSE(float**, size_t, size_t);
float* calculateCovarianceMatrixSSE(float**, size_t, size_t);

float euclideanDistanceAVX2(const float*, const float*, size_t);
float euclideanDistanceSqAVX2(const float*, const float*, size_t);
float dotProductAVX2(const float*, const float*, size_t);
float* centerVectorAVX2(const float*, const float*, size_t);
float* calculateMeanVectorAVX2(float**, size_t, size_t);
float* calculateCovarianceMatrixAVX2(float**, size_t, size_t);
}

using DistFn = float (*)(const float*, const float*, size_t);
using CenterFn = float* (*)(const float*, const float*, size_t);
using MeanFn = float* (*)(float**, size_t, size_t);
using PcaFn = float* (*)(const float*, float**, size_t, size_t);
using CovFn = float* (*)(float**, size_t, size_t);

// Igual que projectIntoPCA() de src/linalg.cpp: un dotProduct por componente.
template <DistFn DOT>
float* projectWithDot(const float* v, float** basis, size_t nc, size_t dim) {
    float* r = (float*)malloc(nc * sizeof(float));
    for (size_t i = 0; i < nc; ++i) r[i] = DOT(basis[i], v, dim);
    return r;
}

struct Impl {
    const char* id;      // columna `impl` del CSV
    const char* label;   // nombre para tablas / gráficos
    bool mult4_only;     // solo acepta length múltiplo de 4 y > 0
    bool squared_dist;   // dist devuelve la distancia al cuadrado
    DistFn dist;
    DistFn dot;
    CenterFn center;
    MeanFn mean;
    PcaFn pca;
    CovFn cov;           // nullptr: no hay implementación
};

#define C_IMPL(NS, LABEL)                                                      \
    Impl{#NS, LABEL, false, false, NS::euclideanDistanceC, NS::dotProductC,    \
         NS::centerVectorC, NS::calculateMeanVectorC, NS::projectIntoPCAC,     \
         NS::calculateCovarianceMatrixC}

inline std::vector<Impl> allImpls() {
    return {
        C_IMPL(c_O0, "C -O0"),
        C_IMPL(c_Og, "C -Og (app)"),
        C_IMPL(c_O1, "C -O1"),
        C_IMPL(c_O2, "C -O2"),
        C_IMPL(c_O3, "C -O3"),
        C_IMPL(c_O3_native, "C -O3 -march=native"),
        C_IMPL(c_O3_native_fastmath, "C -O3 -march=native -ffast-math"),
        Impl{"asm_orig", "asm original (SSE)", true, false,
             euclideanDistanceASM, dotProductASM, centerVectorASM,
             calculateMeanVectorASM, projectWithDot<dotProductASM>, nullptr},
        Impl{"sse_v2", "SSE v2 (ref)", false, false,
             euclideanDistanceSSE, dotProductSSE, centerVectorSSE,
             calculateMeanVectorSSE, projectWithDot<dotProductSSE>,
             calculateCovarianceMatrixSSE},
        Impl{"avx2_fma", "AVX2+FMA (ref)", false, false,
             euclideanDistanceAVX2, dotProductAVX2, centerVectorAVX2,
             calculateMeanVectorAVX2, projectWithDot<dotProductAVX2>,
             calculateCovarianceMatrixAVX2},
        Impl{"avx2_fma_nosqrt", "AVX2+FMA sin sqrt (ref)", false, true,
             euclideanDistanceSqAVX2, nullptr, nullptr, nullptr, nullptr,
             nullptr},
    };
}

// Copia TEXTUAL de las funciones en C de src/linalg.cpp (rama main).
// No editar el bloque entre los marcadores: `make check-copy` verifica que
// sea idéntico a src/linalg.cpp. Solo se agregan los includes y un namespace
// para poder linkear la misma función compilada con distintos flags
// (KERNELS_NS lo define el Makefile, p. ej. -DKERNELS_NS=c_O3).
#include <cmath>
#include <cstdlib>
#include <cstddef>

#ifndef KERNELS_NS
#error "Definir KERNELS_NS (ver experiments/simd_benchmark/Makefile)"
#endif

namespace KERNELS_NS {

// ---- BEGIN copia src/linalg.cpp ----
float euclideanDistanceC(
    const float* vec1,
    const float* vec2,
    size_t length
){
    float distance = 0.0f;
    for (size_t i = 0; i < length; ++i) {
        float diff = vec1[i] - vec2[i];
        distance += diff * diff;
    }
    return std::sqrt(distance);
}

float* centerVectorC(
    const float* vector,
    const float* mean_vector,
    size_t dim
){
    float* result = (float*)malloc(dim * sizeof(float));
    for (size_t i = 0; i < dim; ++i)
        result[i] = vector[i] - mean_vector[i];
    return result;
}

float* calculateMeanVectorC(
    float** vectors,
    size_t num_vectors,
    size_t vector_dim
){
    float* mean_vector = (float*)malloc(vector_dim * sizeof(float));
    for (size_t j = 0; j < vector_dim; j++) {
        mean_vector[j] = 0.0f;
    }

    for (size_t i = 0; i < num_vectors; i++) {
        for (size_t j = 0; j < vector_dim; j++) {
            mean_vector[j] += vectors[i][j];
        }
    }

    float inv_n = 1.0f / (float)num_vectors;
    for (size_t j = 0; j < vector_dim; j++) {
        mean_vector[j] *= inv_n;
    }

    return mean_vector;
}

float dotProductC(
    const float* vec1,
    const float* vec2,
    size_t length
){
    float result = 0.0f;
    for (size_t i = 0; i < length; ++i) {
        result += vec1[i] * vec2[i];
    }
    return result;
}

float* projectIntoPCAC(
    const float* vector,
    float** pca_basis,
    size_t num_components,
    size_t vector_dim
){
    // Proyección PCA: result = pca_basis @ vector
    float* result = (float*)malloc(num_components * sizeof(float));
    for (size_t i = 0; i < num_components; ++i) {
        result[i] = dotProductC(pca_basis[i], vector, vector_dim);
    }
    return result;
}

float* calculateCovarianceMatrixC(
    float** vectors,
    size_t num_vectors,
    size_t vector_dim
){
    size_t matrix_size = vector_dim * vector_dim;
    float* cov_matrix = (float*)malloc(matrix_size * sizeof(float));

    for (size_t i = 0; i < matrix_size; ++i) {
        cov_matrix[i] = 0.0f;
    }

    // Acumulo productos externos
    for (size_t k = 0; k < num_vectors; ++k) {
        for (size_t i = 0; i < vector_dim; ++i) {
            for (size_t j = 0; j < vector_dim; ++j) {
                cov_matrix[i * vector_dim + j] += vectors[k][i] * vectors[k][j];
            }
        }
    }

    // Divido por n
    float inv_n = 1.0f / (float)num_vectors;
    for (size_t i = 0; i < matrix_size; ++i) {
        cov_matrix[i] *= inv_n;
    }

    return cov_matrix;
}

// ---- END copia src/linalg.cpp ----

} // namespace KERNELS_NS

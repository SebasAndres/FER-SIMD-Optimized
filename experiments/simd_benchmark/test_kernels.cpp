// Correctitud de cada kernel e implementación contra una referencia en double.
//
// Tolerancia: para una suma recursiva de n términos en float el error está
// acotado por gamma_n * sum|t_i| con gamma_n ~= n * eps (Higham, cap. 4).
// Usamos (n + 2) * FLT_EPSILON * sum|t_i|, que cubre también reordenamientos
// (acumuladores múltiples, -ffast-math) y FMA.
//
// El asm original (src/linalg_asm.asm) solo se prueba con largos múltiplo
// de 4 y > 0: con otros largos es incorrecto (ver experiments/simd_benchmark/README.md).
#include <cfloat>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>

#include "kernels.h"

static int g_fail = 0, g_checks = 0;

static void check(bool ok, const char* impl, const char* kernel, size_t n,
                  double got, double ref, double tol) {
    ++g_checks;
    if (!ok) {
        ++g_fail;
        std::printf("FAIL %-16s %-6s n=%-5zu got=%.9g ref=%.9g |err|=%.3g tol=%.3g\n",
                    impl, kernel, n, got, ref, std::fabs(got - ref), tol);
    }
}

static double gammaTol(size_t n) { return (double)(n + 2) * FLT_EPSILON; }

static std::vector<float> randVec(std::mt19937& rng, size_t n) {
    std::uniform_real_distribution<float> d(-1.0f, 1.0f);
    std::vector<float> v(n);
    for (auto& x : v) x = d(rng);
    return v;
}

int main() {
    std::mt19937 rng(12345);
    const std::vector<size_t> lens = {1, 2, 3, 4, 5, 7, 8, 9, 15, 16, 17, 31,
                                      32, 33, 63, 100, 257, 900, 1001};
    const std::vector<size_t> nvs = {1, 3, 8, 37};

    for (const Impl& im : allImpls()) {
        for (size_t n : lens) {
            if (im.mult4_only && n % 4 != 0) continue;
            auto a = randVec(rng, n), b = randVec(rng, n);

            // distancia euclídea (o su cuadrado)
            if (im.dist) {
                double s = 0;
                for (size_t i = 0; i < n; ++i) {
                    double d = (double)a[i] - b[i];
                    s += d * d;
                }
                double ref = im.squared_dist ? s : std::sqrt(s);
                double got = im.dist(a.data(), b.data(), n);
                double tol = gammaTol(n) * ref + 1e-30;
                check(std::fabs(got - ref) <= tol, im.id, "dist", n, got, ref, tol);
            }
            // producto interno
            if (im.dot) {
                double ref = 0, abs_sum = 0;
                for (size_t i = 0; i < n; ++i) {
                    ref += (double)a[i] * b[i];
                    abs_sum += std::fabs((double)a[i] * b[i]);
                }
                double got = im.dot(a.data(), b.data(), n);
                double tol = gammaTol(n) * abs_sum;
                check(std::fabs(got - ref) <= tol, im.id, "dot", n, got, ref, tol);
            }
            // centrado: una resta por elemento, tiene que ser exacta
            if (im.center) {
                float* r = im.center(a.data(), b.data(), n);
                for (size_t i = 0; i < n; ++i) {
                    float ref = (float)((double)a[i] - (double)b[i]);
                    check(r[i] == ref, im.id, "center", n, r[i], ref, 0);
                }
                free(r);
            }
        }

        for (size_t dim : {4ul, 9ul, 100ul, 900ul, 1001ul}) {
            if (im.mult4_only && dim % 4 != 0) continue;
            for (size_t nv : nvs) {
                std::vector<std::vector<float>> data;
                std::vector<float*> ptrs;
                for (size_t k = 0; k < nv; ++k) data.push_back(randVec(rng, dim));
                for (auto& v : data) ptrs.push_back(v.data());

                // vector medio
                if (im.mean) {
                    float* m = im.mean(ptrs.data(), nv, dim);
                    for (size_t j = 0; j < dim; ++j) {
                        double s = 0, abs_s = 0;
                        for (size_t k = 0; k < nv; ++k) {
                            s += data[k][j];
                            abs_s += std::fabs(data[k][j]);
                        }
                        double tol = gammaTol(nv) * abs_s / nv;
                        check(std::fabs(m[j] - s / nv) <= tol, im.id, "mean", dim,
                              m[j], s / nv, tol);
                    }
                    free(m);
                }
                // covarianza (solo dims chicas: es O(nv * dim^2))
                if (im.cov && dim <= 100) {
                    float* c = im.cov(ptrs.data(), nv, dim);
                    for (size_t i = 0; i < dim; ++i)
                        for (size_t j = 0; j < dim; ++j) {
                            double s = 0, abs_s = 0;
                            for (size_t k = 0; k < nv; ++k) {
                                double t = (double)data[k][i] * data[k][j];
                                s += t;
                                abs_s += std::fabs(t);
                            }
                            double tol = gammaTol(nv) * abs_s / nv;
                            check(std::fabs(c[i * dim + j] - s / nv) <= tol, im.id,
                                  "cov", dim, c[i * dim + j], s / nv, tol);
                        }
                    free(c);
                }
            }
        }

        // proyección PCA con las dimensiones del pipeline (100 x 900)
        if (im.pca) {
            const size_t nc = 100, dim = 900;
            auto v = randVec(rng, dim);
            std::vector<std::vector<float>> basis;
            std::vector<float*> bp;
            for (size_t i = 0; i < nc; ++i) basis.push_back(randVec(rng, dim));
            for (auto& r : basis) bp.push_back(r.data());
            float* p = im.pca(v.data(), bp.data(), nc, dim);
            for (size_t i = 0; i < nc; ++i) {
                double ref = 0, abs_s = 0;
                for (size_t j = 0; j < dim; ++j) {
                    ref += (double)basis[i][j] * v[j];
                    abs_s += std::fabs((double)basis[i][j] * v[j]);
                }
                double tol = gammaTol(dim) * abs_s;
                check(std::fabs(p[i] - ref) <= tol, im.id, "pca", dim, p[i], ref, tol);
            }
            free(p);
        }
        std::printf("  %-18s ok hasta ahora (%d fallas acumuladas)\n", im.id, g_fail);
    }

    std::printf("%d chequeos, %d fallas\n", g_checks, g_fail);
    return g_fail == 0 ? 0 : 1;
}

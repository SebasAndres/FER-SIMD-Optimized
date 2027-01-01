// Benchmark de los kernels de álgebra lineal con los tamaños del pipeline.
//
// Uso: harness [--runs N] [--csv out.csv] [--bw-csv bw.csv] [--only kernel]
//
// Por cada (kernel, implementación):
//   1. calibración: se elige `reps` para que cada muestra dure >= 2 ms
//   2. warm-up: 2 muestras sin medir (caches, TLB, frecuencia)
//   3. `runs` muestras (default 21); se reporta mediana, min, p25 y p75 del
//      tiempo por llamada.
// El pinning a un core lo hace el Makefile con `taskset`.
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <functional>
#include <random>
#include <string>
#include <vector>

#include "kernels.h"

using Clock = std::chrono::steady_clock;

// Dimensiones reales del pipeline (src/constants.h y data/processed/ivf)
static const size_t PCA_DIM = 100;     // dimensión después de PCA
static const size_t HOG_DIM = 900;     // dimensión del descriptor HOG
static const size_t N_IVF = 8192;      // vectores recorridos en la búsqueda IVF
static const size_t N_MEAN = 8192;     // vectores para el vector medio
static const size_t N_COV = 128;       // vectores para la covarianza (ver README)

static volatile double g_sink;

struct Kernel {
    std::string name;
    std::string shape;
    double bytes;  // bytes que el kernel tiene que mover por llamada
    std::function<bool(const Impl&)> available;
    std::function<double(const Impl&)> run;  // devuelve un checksum
};

struct Result {
    std::string kernel, shape, impl, label;
    size_t reps;
    double median, min, p25, p75, bytes;
};

static double nowNs() {
    return std::chrono::duration<double, std::nano>(Clock::now().time_since_epoch()).count();
}

static double quantile(std::vector<double> v, double q) {
    std::sort(v.begin(), v.end());
    double pos = q * (v.size() - 1);
    size_t lo = (size_t)pos;
    size_t hi = std::min(lo + 1, v.size() - 1);
    return v[lo] + (pos - lo) * (v[hi] - v[lo]);
}

static Result measure(const Kernel& k, const Impl& im, int runs) {
    double t0 = nowNs();
    g_sink = g_sink + k.run(im);
    double one = std::max(nowNs() - t0, 1.0);
    size_t reps = (size_t)std::max(1.0, std::ceil(2e6 / one));

    auto sample = [&] {
        double acc = 0;
        double s = nowNs();
        for (size_t r = 0; r < reps; ++r) acc += k.run(im);
        double e = nowNs();
        g_sink = g_sink + acc;
        return (e - s) / reps;
    };
    for (int w = 0; w < 2; ++w) sample();
    std::vector<double> t;
    for (int r = 0; r < runs; ++r) t.push_back(sample());

    return {k.name, k.shape, im.id, im.label, reps, quantile(t, 0.5),
            *std::min_element(t.begin(), t.end()), quantile(t, 0.25),
            quantile(t, 0.75), k.bytes};
}

static std::vector<float> randVec(std::mt19937& rng, size_t n) {
    std::uniform_real_distribution<float> d(-1.0f, 1.0f);
    std::vector<float> v(n);
    for (auto& x : v) x = d(rng);
    return v;
}

int main(int argc, char** argv) {
    int runs = 21;
    const char* csv_path = nullptr;
    const char* bw_path = nullptr;
    std::string only;
    for (int i = 1; i < argc; ++i) {
        if (!strcmp(argv[i], "--runs") && i + 1 < argc) runs = std::atoi(argv[++i]);
        else if (!strcmp(argv[i], "--csv") && i + 1 < argc) csv_path = argv[++i];
        else if (!strcmp(argv[i], "--bw-csv") && i + 1 < argc) bw_path = argv[++i];
        else if (!strcmp(argv[i], "--only") && i + 1 < argc) only = argv[++i];
        else { std::fprintf(stderr, "argumento desconocido: %s\n", argv[i]); return 2; }
    }
    if (runs < 15) std::fprintf(stderr, "aviso: --runs %d < 15\n", runs);

    std::mt19937 rng(42);

    // Búsqueda IVF: N_IVF vectores de PCA_DIM contiguos (como vectors.csv)
    auto ivf = randVec(rng, N_IVF * PCA_DIM);
    auto q100 = randVec(rng, PCA_DIM);
    // Proyección PCA: base PCA_DIM x HOG_DIM, una fila por componente
    auto basis = randVec(rng, PCA_DIM * HOG_DIM);
    std::vector<float*> basis_rows;
    for (size_t i = 0; i < PCA_DIM; ++i) basis_rows.push_back(basis.data() + i * HOG_DIM);
    auto a900 = randVec(rng, HOG_DIM), b900 = randVec(rng, HOG_DIM);
    // Vector medio / covarianza: N_MEAN descriptores HOG contiguos
    auto feats = randVec(rng, N_MEAN * HOG_DIM);
    std::vector<float*> feat_rows;
    for (size_t i = 0; i < N_MEAN; ++i) feat_rows.push_back(feats.data() + i * HOG_DIM);

    auto has = [](auto fn) { return [fn](const Impl& im) { return im.*fn != nullptr; }; };

    std::vector<Kernel> kernels = {
        {"ivf_search", "8192x100", 4.0 * N_IVF * PCA_DIM, has(&Impl::dist),
         [&](const Impl& im) {
             double s = 0;
             for (size_t i = 0; i < N_IVF; ++i)
                 s += im.dist(q100.data(), ivf.data() + i * PCA_DIM, PCA_DIM);
             return s;
         }},
        {"pca_project", "100x900", 4.0 * PCA_DIM * HOG_DIM, has(&Impl::pca),
         [&](const Impl& im) {
             float* r = im.pca(a900.data(), basis_rows.data(), PCA_DIM, HOG_DIM);
             double s = r[0];
             free(r);
             return s;
         }},
        {"dist_900", "900", 4.0 * 2 * HOG_DIM, has(&Impl::dist),
         [&](const Impl& im) { return (double)im.dist(a900.data(), b900.data(), HOG_DIM); }},
        {"center_900", "900", 4.0 * 3 * HOG_DIM, has(&Impl::center),
         [&](const Impl& im) {
             float* r = im.center(a900.data(), b900.data(), HOG_DIM);
             double s = r[HOG_DIM - 1];
             free(r);
             return s;
         }},
        {"mean_vector", "8192x900", 4.0 * N_MEAN * HOG_DIM, has(&Impl::mean),
         [&](const Impl& im) {
             float* r = im.mean(feat_rows.data(), N_MEAN, HOG_DIM);
             double s = r[0];
             free(r);
             return s;
         }},
        // cada vector hace un update de rango 1: lee y escribe la matriz entera
        {"covariance", "900x900 (n=128)", 4.0 * 2 * N_COV * HOG_DIM * HOG_DIM,
         has(&Impl::cov),
         [&](const Impl& im) {
             float* r = im.cov(feat_rows.data(), N_COV, HOG_DIM);
             double s = r[0];
             free(r);
             return s;
         }},
    };

    std::vector<Result> results;
    for (const Kernel& k : kernels) {
        if (!only.empty() && only != k.name) continue;
        std::printf("\n== %s (%s) ==\n", k.name.c_str(), k.shape.c_str());
        std::printf("%-34s %12s %12s %9s %9s\n", "impl", "mediana", "min", "GB/s", "x -O0");
        double base = 0;
        for (const Impl& im : allImpls()) {
            if (!k.available(im)) continue;
            Result r = measure(k, im, runs);
            if (!strcmp(im.id, "c_O0")) base = r.median;
            std::printf("%-34s %10.1fus %10.1fus %9.2f %9.2f\n", im.label, r.median / 1e3,
                        r.min / 1e3, r.bytes / r.median, base / r.median);
            std::fflush(stdout);
            results.push_back(r);
        }
    }

    if (csv_path) {
        FILE* f = std::fopen(csv_path, "w");
        if (!f) { std::perror(csv_path); return 1; }
        std::fprintf(f, "kernel,shape,impl,label,runs,reps,median_ns,min_ns,p25_ns,p75_ns,"
                        "bytes,gbps,speedup_vs_c_O0,speedup_vs_asm_orig\n");
        for (const Result& r : results) {
            double o0 = 0, asmo = 0;
            for (const Result& x : results)
                if (x.kernel == r.kernel) {
                    if (x.impl == "c_O0") o0 = x.median;
                    if (x.impl == "asm_orig") asmo = x.median;
                }
            std::fprintf(f, "%s,%s,%s,%s,%d,%zu,%.1f,%.1f,%.1f,%.1f,%.0f,%.3f,%.3f,%s\n",
                         r.kernel.c_str(), r.shape.c_str(), r.impl.c_str(), r.label.c_str(),
                         runs, r.reps, r.median, r.min, r.p25, r.p75, r.bytes,
                         r.bytes / r.median, o0 / r.median,
                         asmo > 0 ? std::to_string(asmo / r.median).c_str() : "");
        }
        std::fclose(f);
        std::printf("\nCSV: %s\n", csv_path);
    }

    // Ancho de banda de lectura de referencia: dotProductAVX2 sobre dos
    // mitades de un buffer, para working sets en L1 / L2 / L3 / RAM.
    if (bw_path) {
        std::printf("\n== ancho de banda de lectura (dotProductAVX2) ==\n");
        FILE* f = std::fopen(bw_path, "w");
        if (!f) { std::perror(bw_path); return 1; }
        std::fprintf(f, "working_set_bytes,median_ns,gbps\n");
        for (size_t bytes : {16ul << 10, 128ul << 10, 1ul << 20, 2ul << 20, 64ul << 20}) {
            size_t n = bytes / sizeof(float);
            auto buf = randVec(rng, n);
            Impl im{};
            im.id = "avx2_fma";
            im.label = "AVX2+FMA dot";
            im.dot = dotProductAVX2;
            Kernel k{"bw", "", (double)bytes, has(&Impl::dot), [&](const Impl& x) {
                         return (double)x.dot(buf.data(), buf.data() + n / 2, n / 2);
                     }};
            Result r = measure(k, im, runs);
            std::printf("%8zu KiB %10.1fus %8.2f GB/s\n", bytes >> 10, r.median / 1e3,
                        bytes / r.median);
            std::fprintf(f, "%zu,%.1f,%.3f\n", bytes, r.median, bytes / r.median);
        }
        std::fclose(f);
        std::printf("CSV: %s\n", bw_path);
    }
    return 0;
}

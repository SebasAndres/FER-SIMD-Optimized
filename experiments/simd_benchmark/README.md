# Benchmark: kernels SIMD en assembly vs C

Valida la implementación SIMD en assembly de la app (`src/linalg_asm.asm`)
contra las mismas funciones en C (`src/linalg.cpp`) compiladas con distintos
niveles de optimización. Como referencia agrega dos versiones escritas para
este benchmark: **SSE v2** (mismo set de instrucciones que el asm original,
con los problemas corregidos) y **AVX2+FMA**.

Nada de esto cambia la app: todo vive en `experiments/simd_benchmark/`, el C es una copia textual
y el asm original se linkea tal cual.

## Cómo correrlo

El host no necesita nada instalado más allá de Docker: se usa la imagen del
proyecto (`fer-simd-optimized`, ver `Dockerfile`), que trae gcc 11.4, nasm,
OpenCV y el `.venv` con matplotlib. Desde la raíz del repo:

```bash
D="docker run --rm --user $(id -u):$(id -g) -v $PWD:/repo -w /repo/experiments/simd_benchmark -e PYTHON=/app/.venv/bin/python fer-simd-optimized"
$D make test     # correctitud de todas las implementaciones
$D make run      # benchmark -> results/kernels.csv, results/bandwidth.csv, results/kernels_speedup.png
$D make repeat   # 5 corridas independientes -> results/kernels_repeat.csv
$D make disasm   # asm que genera gcc por variante -> results/disasm/kernels_c_<variante>.s
```

El repo se monta en `/repo` y no en `/app` para no tapar el `.venv` de la
imagen, que es el que tiene matplotlib.

Si nasm, g++ y python con matplotlib están en el host, `make -C experiments/simd_benchmark <target>`
funciona igual. Variables: `CORE` (default 1), `RUNS` (default 21), `REPEAT`
(default 5).

## Qué hay en esta carpeta

| Archivo | Qué es |
|---|---|
| `kernels_c.cpp` | Copia **textual** de las funciones `*C` de `src/linalg.cpp`, envuelta en un namespace. `make check-copy` (lo corre `make test`) verifica con `diff` que sea idéntica. |
| `linalg_simd.asm` | Referencias SSE v2 y AVX2+FMA (NO las usa la app). |
| `kernels.h` | Declaraciones y la tabla de implementaciones que comparten test y harness. |
| `test_kernels.cpp` | Correctitud contra una referencia en double. |
| `harness.cpp` | Benchmark. |
| `plot_results.py`, `summarize_repeat.py` | Gráfico y resumen de variabilidad. |
| `results/` | Resultados de la corrida documentada abajo. |

`kernels_c.cpp` se compila una vez por variante, cada una en su namespace
(`c_O0`, `c_O3_native_fastmath`, ...), y todas se linkean en el mismo binario
junto con el `src/linalg_asm.asm` original. Ese asm llama a `malloc`/`calloc`
sin `wrt ..plt`, lo que genera una relocación `R_X86_64_PC32` que el linker no
acepta en un ejecutable PIE: por eso los binarios se linkean con `-no-pie`
(igual que la app).

## Metodología

**Implementaciones.** C con `-O0`, `-Og`, `-O1`, `-O2`, `-O3`,
`-O3 -march=native` y `-O3 -march=native -ffast-math`. `-Og` no estaba en el
pedido original, pero es con lo que `src/Makefile` compila la app, así que es
la línea de base real. Más el asm original, SSE v2, AVX2+FMA y AVX2+FMA sin
`sqrt` (solo para distancias).

**Kernels**, con los tamaños del pipeline:

| Kernel | Qué mide | Tamaño | Working set |
|---|---|---|---|
| `ivf_search` | 8192 llamadas a `euclideanDistance` con D=100 | 8192×100 | 3.2 MB (L3) |
| `pca_project` | `projectIntoPCA`: 100 productos internos de 900 | 100×900 | 352 KB (> L2) |
| `dist_900` | una `euclideanDistance` con D=900 | 900 | 7 KB (L1) |
| `center_900` | `centerVector` (incluye su `malloc` + `free`) | 900 | 10.5 KB (L1) |
| `mean_vector` | `calculateMeanVector` | 8192×900 | 28 MB (RAM) |
| `covariance` | `calculateCovarianceMatrixC`, n=128 vectores | 900×900 | 3.1 MB matriz (L3) |

La covarianza escala linealmente con n. Se usan 128 vectores para que `-O0`
no tarde minutos; el costo por vector es el mismo. El asm original no tiene
covarianza. Para PCA en asm se usa un loop de `dotProductASM`, igual que
`projectIntoPCA()` en la app.

**Medición** (`harness.cpp`):
- datos aleatorios en [-1, 1] con semilla fija, contiguos como en la app;
- calibración: se elige `reps` para que cada muestra dure ≥ 2 ms;
- warm-up: 2 muestras descartadas;
- 21 muestras (≥ 15); se reporta **mediana**, min, p25 y p75 por llamada;
- `taskset -c 1` (un core; su hermano SMT es el 3, que queda libre);
- GB/s = bytes que el kernel tiene que mover / mediana. Para la covarianza se
  cuenta lectura + escritura de la matriz entera por cada vector.

**Ancho de banda de referencia.** `make run` también mide lectura pura con
`dotProductAVX2` sobre working sets de distintos tamaños
(`results/bandwidth.csv`), para saber qué techo tiene cada nivel de memoria.

**Máquina.** Intel Core i7-6500U (Skylake, 2 cores / 4 threads, 2.5 GHz
base, 3.1 GHz turbo). Por core: L1d 32 KiB, L2 256 KiB; L3 compartida 4 MiB.
Governor `powersave` (intel_pstate, que igual sube a turbo bajo carga), turbo
activado, enchufada. Es una notebook: no se fijó la frecuencia, por eso
importa `make repeat`.

## Correctitud (`make test`)

Cada implementación se compara contra una referencia calculada en `double`.
La tolerancia es la cota clásica del error de una suma recursiva en float,
`(n + 2) · FLT_EPSILON · Σ|términos|`, que también cubre reordenar la suma
(varios acumuladores, `-ffast-math`) y FMA. `centerVector` tiene que ser
exacto (es una sola resta por elemento).

Largos probados: 1, 2, 3, 4, 5, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 100, 257,
900 y 1001, con 1 a 37 vectores para media y covarianza. **El asm original
solo se prueba con largos múltiplo de 4** (ver abajo). Resultado:
`464981 chequeos, 0 fallas`.

## Resultados

![speedups](results/kernels_speedup.png)

Mediana por llamada y, entre paréntesis, el speedup respecto del asm original
(> 1 = más rápido que el asm):

| impl | ivf_search | pca_project | dist_900 | center_900 | mean_vector | covariance |
|---|---:|---:|---:|---:|---:|---:|
| C -O0 | 2717 µs (×0.16) | 295 µs (×0.09) | 2655 ns (×0.13) | 2641 ns (×0.08) | 24.4 ms (×0.10) | 459.2 ms |
| C -Og (app) | 953 µs (×0.46) | 120 µs (×0.23) | 1212 ns (×0.28) | 642 ns (×0.31) | 5211 µs (×0.46) | 98.8 ms |
| C -O1 | 906 µs (×0.49) | 120 µs (×0.23) | 1169 ns (×0.29) | 644 ns (×0.31) | 5656 µs (×0.43) | 71.9 ms |
| C -O2 | 960 µs (×0.46) | 116 µs (×0.24) | 1169 ns (×0.29) | 958 ns (×0.21) | 4818 µs (×0.50) | 72.2 ms |
| C -O3 | 859 µs (×0.51) | 117 µs (×0.24) | 1152 ns (×0.30) | 174 ns (×1.16) | 2365 µs (×1.02) | 19.6 ms |
| C -O3 -march=native | 874 µs (×0.51) | 113 µs (×0.24) | 1122 ns (×0.31) | 136 ns (×1.48) | 1950 µs (×1.23) | 14.7 ms |
| C -O3 -march=native -ffast-math | 192 µs (×2.30) | 13 µs (×2.18) | 133 ns (×2.59) | 134 ns (×1.51) | 2011 µs (×1.20) | 15.5 ms |
| **asm original (SSE)** | **442 µs** | **28 µs** | **344 ns** | **202 ns** | **2407 µs** | — |
| SSE v2 (ref) | 237 µs (×1.86) | 13 µs (×2.14) | 121 ns (×2.84) | 186 ns (×1.08) | 2380 µs (×1.01) | 20.7 ms |
| AVX2+FMA (ref) | 188 µs (×2.35) | 8.3 µs (×3.31) | 70 ns (×4.93) | 126 ns (×1.60) | 2625 µs (×0.92) | 14.7 ms |
| AVX2+FMA sin sqrt (ref) | 186 µs (×2.38) | — | 66 ns (×5.19) | — | — | — |

Ancho de banda efectivo (GB/s):

| impl | ivf_search | pca_project | dist_900 | center_900 | mean_vector | covariance |
|---|---:|---:|---:|---:|---:|---:|
| C -O0 | 1.2 | 1.2 | 2.7 | 4.1 | 1.2 | 1.8 |
| C -Og (app) | 3.4 | 3.0 | 5.9 | 16.8 | 5.7 | 8.4 |
| C -O3 | 3.8 | 3.1 | 6.2 | 62.1 | 12.5 | 42.4 |
| C -O3 -march=native -ffast-math | 17.0 | 28.4 | 54.3 | 80.9 | 14.7 | 53.6 |
| asm original (SSE) | 7.4 | 13.1 | 20.9 | 53.6 | 12.3 | — |
| SSE v2 (ref) | 13.8 | 27.9 | 59.3 | 58.0 | 12.4 | 40.1 |
| AVX2+FMA (ref) | 17.5 | 43.3 | 103.0 | 85.7 | 11.2 | 56.4 |

Techo de lectura medido en un core (`results/bandwidth.csv`):

| working set | nivel | GB/s |
|---|---|---:|
| 16 KiB | L1 | 93 |
| 128 KiB | L2 | 79 |
| 1–2 MiB | L3 | 55 |
| 64 MiB | RAM | 16 |

### Variabilidad entre corridas (`make repeat`)

En 5 procesos independientes, el coeficiente de variación de la mediana está
entre 1 % y 9 % para casi todo (`results/kernels_repeat.csv`). Las
excepciones son la covarianza AVX2 (CV 30 %) y `center_900` con el asm
original (CV 15 %). La matriz de covarianza (3.1 MB) más los vectores ocupa
casi toda la L3 de 4 MB, que es compartida, así que cualquier otra actividad
de la máquina la desaloja.

Entre sesiones distintas (otro momento, otra temperatura) la dispersión es
mayor. Una corrida posterior de `make run` dio tiempos absolutos entre −21 % y
+32 % respecto de la documentada: `ivf_search` se movió parejo (~−16 % en
todas las implementaciones, típico de un cambio de frecuencia), y lo que cae
en L3/RAM (`mean_vector`, `covariance`) fue lo más inestable. Los **cocientes**
dentro de una misma corrida sí se mantienen: SSE v2 vs asm original dio
1.86/2.14/2.84× (ivf/pca/dist) en una y 1.81/2.22/2.68× en la otra. En cambio,
`-O3 -march=native` vs asm en `mean_vector` pasó de 1.23× a 1.05×. Conclusión:
**diferencias menores a ~20–30 % no son significativas en esta máquina**,
sobre todo en los kernels limitados por memoria. Las de 2× o más son estables.

## Interpretación

### 1. Las reducciones: gcc no vectoriza sin `-ffast-math`

`dist`, `dot` (y por lo tanto `pca` e `ivf`) son reducciones:
`s += a[i]*b[i]`. Entre `-O1` y `-O3 -march=native` el tiempo casi no cambia
(~1.15 µs para D=900). Recién con `-ffast-math` baja 8.5×.

La razón es que **la suma de floats no es asociativa**:
`(a + b) + c ≠ a + (b + c)` en general, porque cada suma redondea. Vectorizar
una reducción implica sumar en otro orden (8 sumas parciales y al final
combinarlas), y eso puede cambiar el resultado. Sin permiso explícito
(`-ffast-math`, o específicamente `-fassociative-math`), gcc respeta el orden
del programa fuente. Se ve en el disasm (`make disasm`). En
`results/disasm/kernels_c_O3_native.s`, `euclideanDistanceC`:

```asm
.L4:
    vmovups  ymm5, YMMWORD PTR [rax+rsi]
    vsubps   ymm1, ymm5, YMMWORD PTR [rcx+rsi]   ; resta vectorizada (8 floats)
    add      rsi, 32
    vmulps   ymm1, ymm1, ymm1                    ; cuadrado vectorizado
    vaddss   xmm0, xmm0, xmm1                    ; ...pero la suma es escalar,
    vshufps  xmm4, xmm1, xmm1, 85                ;    un elemento a la vez y
    vaddss   xmm0, xmm0, xmm4                    ;    en el orden original:
    ...                                          ;    8 vaddss encadenados
    vaddss   xmm0, xmm0, xmm1
    cmp      rsi, rdi
    jne      .L4
```

gcc vectoriza la resta y el producto, pero tiene que sumar los 8 resultados
en orden en un único acumulador escalar. Cada `vaddss` depende del anterior
(latencia de 4 ciclos en Skylake), así que el loop queda limitado a
**1 elemento cada ~4 ciclos**, vectorizado o no. Por eso `-O1`, `-O2`, `-O3` y
`-O3 -march=native` dan lo mismo. A ~3 GHz, 900 elementos × 4 ciclos ≈ 1.2 µs,
justo lo medido. Con `-ffast-math`, en `kernels_c_O3_native_fastmath.s`:

```asm
.L4:
    vmovups      ymm3, YMMWORD PTR [rdi+rax]
    vsubps       ymm0, ymm3, YMMWORD PTR [rcx+rax]
    add          rax, 32
    vfmadd231ps  ymm1, ymm0, ymm0                ; 8 sumas parciales independientes
    cmp          rax, rsi
    jne          .L4
    vextractf128 xmm0, ymm1, 0x1                 ; reducción horizontal una vez, al final
```

En `-O2`, gcc 11 directamente no vectoriza nada (todo `movss`/`addss`). La
vectorización en `-O2` (con un modelo de costo conservador) recién entra en
gcc 12. **Los resultados dependen de la versión del compilador**: acá es gcc
11.4 de la imagen Docker.

Los kernels que no son reducciones (`center`, `mean`, `covariance`) se
vectorizan con `-O3` sin `-ffast-math`: no hay que reordenar ninguna suma,
porque cada elemento de salida es independiente. En la covarianza, `-O3` es
3.7× más rápido que `-O2`.

### 2. Qué limita al asm original

El asm original le gana a todo el C sin `-ffast-math` en las reducciones
(2–4×), y en `center`/`mean` queda parejo con `-O3` (o hasta ~20 % detrás de
`-O3 -march=native`). Pero queda 2–5× detrás de lo que da la
misma máquina, por cuatro cosas:

1. **`haddps` dentro del loop** (`euclideanDistanceASM`). Por cada 4 floats
   hace dos `haddps` (3 µops cada una, 2 de shuffle en el puerto 5) y un
   `addss` a un acumulador escalar. Es la misma estructura que el C sin
   fast-math: reduce horizontalmente en cada iteración en vez de una vez al
   final.
2. **Un solo acumulador.** Tanto en `euclideanDistanceASM` (`xmm15`, escalar)
   como en `dotProductASM` (`xmm0`, vectorial), cada iteración depende de la
   anterior a través del acumulador. Con latencia de 4 ciclos para
   `addss`/`addps`, el loop no puede ir más rápido que 1 iteración cada 4
   ciclos. Medido: `dist_900` = 344 ns ≈ 1030 ciclos / 225 iteraciones ≈
   **4.6 ciclos por iteración**. `dotProductASM` en `pca`: 276 ns por producto
   de 900 ≈ 830 ciclos / 225 ≈ **3.7 ciclos por iteración**, prácticamente la
   latencia de `addps`.
   La CPU puede hacer 2 loads y 2 sumas/FMA por ciclo, así que el loop usa
   ~1/4 del hardware. SSE v2 usa el **mismo set de instrucciones** con 4
   acumuladores y la reducción afuera, y es 2.1× (pca) a 2.8× (dist) más
   rápido. AVX2+FMA duplica el ancho y llega a 3.3× y 4.9×.
3. **`movdqu` para floats.** Es la carga del dominio entero; para floats
   corresponde `movups`. En Skylake la penalidad por cruzar de dominio
   (bypass delay) en una carga es nula o mínima, y no se pudo aislar en las
   mediciones: es más una cuestión de corrección semántica que de
   performance.
4. **`sqrt` innecesaria.** Para ordenar vecinos (IVF, kNN) alcanza la
   distancia al cuadrado, porque `sqrt` es monótona. Medido con AVX2: sacar la
   `sqrt` ahorra ~5 % en `dist_900` y ~1 % en `ivf_search`, dentro del ruido.
   Con D=100 hay un costo fijo por llamada (llamada, reducción horizontal,
   cola) que pesa más que la `sqrt`. Es un cambio gratis pero menor.

Además los prólogos guardan registros callee-saved que no se usan
(`dotProductASM` hace push/pop de `rbx` y `r12`–`r15`). Es despreciable con
D=900, pero suma en las 8192 llamadas con D=100 de `ivf_search`.

Un detalle de las referencias: la primera versión de SSE v2 tenía los loops
con la condición arriba y un `jmp` al final, y en `center_900` era ~40 % más
lenta que el asm original. Pasarlos a guarda + condición al final (un solo
salto por iteración, como hace el asm original) la dejó a la par. En kernels
tan cortos la forma del loop importa.

### 3. ¿Están limitados por el ancho de banda de memoria?

Depende del kernel. Comparando los GB/s con el techo medido para el nivel de
memoria donde cae su working set:

| kernel | working set | techo | mejor medido | ¿limitado por memoria? |
|---|---|---:|---:|---|
| `mean_vector` | 28 MB → RAM | 16 GB/s | 12–15 GB/s (todos los SIMD y C -O3) | **Sí.** Todo lo que vectoriza da lo mismo (±10 %, dentro del ruido). El asm original ya está en el techo. |
| `covariance` | 3.1 MB matriz → L3 | 55 GB/s | 56 GB/s (AVX2, C -O3 native) | **Sí, de L3.** Cada vector lee y escribe la matriz entera. Para ir más rápido hay que cambiar el algoritmo (aprovechar la simetría, bloquear como un GEMM), no las instrucciones. |
| `pca_project` | 352 KB → L3 | 55 GB/s | 43 GB/s (AVX2) | Cerca del techo con AVX2. El asm original (13 GB/s) está **limitado por latencia**, no por memoria. |
| `ivf_search` | 3.2 MB → L3 | 55 GB/s | 18 GB/s | **No.** Con D=100 cada llamada procesa solo 400 bytes; domina el costo fijo por llamada (~23 ns con AVX2). Ganaría más procesar varios vectores por llamada (o la query contra un bloque) que mejorar el loop interno. |
| `dist_900` | 7 KB → L1 | 93 GB/s | 103 GB/s (AVX2) | AVX2 llega al techo de L1. El asm original (21 GB/s) y todo el C sin fast-math (~6 GB/s) están **limitados por la cadena de dependencias**. |
| `center_900` | 10.5 KB → L1 | 93 GB/s | 86 GB/s | Casi en el techo. Incluye `malloc`+`free` en cada llamada, que pesa a este tamaño. |

En resumen: el asm original está **limitado por cómputo (latencia del
acumulador)** en todas las reducciones, que son justo los kernels que corren
en cada frame (`pca`, `ivf`, `dist`). Solo está limitado por memoria en
`mean_vector`, que corre una vez al ajustar el modelo.

### 4. Para la app

La app compila el C con `-Og` y usa el asm (`USE_ASM_IMP 1`). Contra esa línea
de base el asm es una mejora real: 2.2× en `ivf_search`, 4.3× en
`pca_project` y 3.5× en `dist_900`. Pero un C idéntico compilado con
`-O3 -march=native -ffast-math` le gana al asm 2.2–2.6× en todas las
reducciones.
El factor no es SSE vs AVX: SSE v2, con las mismas instrucciones que el asm,
ya es ~2× más rápido.

## Limitaciones y problemas conocidos

### Los kernels de `linalg_asm.asm` suponen `length % 4 == 0` y `length > 0`

No se modificó el asm. Con las dimensiones actuales (`PCA_DIM` = 100,
`HOG_DIM` = 900, ambas múltiplo de 4, como avisa `src/constants.h`) no se
dispara, pero:

- **`length` no múltiplo de 4** (p. ej. 6): `shr …, 2` descarta el resto, y
  los últimos `length % 4` elementos se ignoran **en silencio**.
  `euclideanDistanceASM` y `dotProductASM` devuelven un resultado incorrecto.
  `centerVectorASM` deja esos elementos del resultado sin inicializar (basura
  de `malloc`). `calculateMeanVectorASM` los deja en 0 (`calloc`).
- **`length` < 4** (incluido 0): el contador de iteraciones da 0, pero los
  loops son do-while (`inc; cmp; jne`), así que la primera comparación es
  `1 != 0` y el loop sigue hasta dar la vuelta a 2⁶⁴. En la práctica lee fuera
  de los buffers hasta que hay **segfault**. Lo mismo pasa con
  `num_vectors == 0` en `calculateMeanVectorASM`.
- Ninguno chequea si `malloc`/`calloc` devolvió `NULL`.

Por eso `make test` solo prueba el asm original con largos múltiplo de 4. Las
referencias SSE v2 / AVX2 manejan cualquier largo con una cola escalar.

### Data leakage en PCA e IVF

`initialize_vectorizer` ajusta el vector medio, la base PCA y el índice IVF
con todas las imágenes de `data/dataset/fer2013/<emoción>/`, y esas carpetas
mezclan imágenes de train con las de test (`test_PrivateTest_*.jpg`). Las
métricas de clasificación que se evalúen sobre esas imágenes de test son
optimistas, porque el modelo ya las vio. No se cambió el pipeline. Esto no
afecta al benchmark, que usa datos aleatorios con las mismas dimensiones.

### Del benchmark

- `ivf_search` recorre 8192 vectores: es la búsqueda exhaustiva (cota
  superior). La app con `nprobe = 20` de 100 clusters recorre una fracción
  (el índice actual tiene 5865 vectores), más 100 distancias a centroides.
- La covarianza usa n=128 (escala linealmente).
- Una sola máquina, una notebook sin frecuencia fija y un solo compilador
  (gcc 11.4). Con otra versión de gcc cambian sobre todo `-O2` y `-Og`.

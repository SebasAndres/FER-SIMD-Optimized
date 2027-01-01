# Experimentos

Nada de esta carpeta es necesario para correr la app.

| Carpeta | Pregunta que responde | Cómo correrlo |
|---|---|---|
| [`model_selection/`](model_selection/) | ¿Qué hiperparámetros de KNN, qué descriptor (píxeles, LBP o HOG) y qué submuestreo convienen? | Abrir `parameter_tuning.ipynb` (requiere `uv sync`, el dataset y `make init_vectorizer`) |
| [`simd_benchmark/`](simd_benchmark/README.md) | ¿Cuánto más rápido es el assembly SIMD que el mismo código en C, y qué lo limita? | `make -C experiments/simd_benchmark test` y `run` |

La CNN de comparación está en [`src/dl`](../src/dl), porque es un módulo de Python y no un experimento suelto.

## `model_selection/`

- `parameter_tuning.ipynb`: nested CV de KNN, comparación de descriptores y test de submuestreo.
- `lbp_extraction.py`: extracción de histogramas LBP a CSV.
- `hiperparametros_cpp.png`, `distancias.png`: gráficos que genera el notebook y usa el README principal.

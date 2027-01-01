# Experimentos

| Carpeta | Pregunta que responde | Cómo correrlo |
|---|---|---|
| [`model_selection/`](model_selection/) | ¿Qué hiperparámetros de KNN, qué descriptor (píxeles, LBP o HOG) y qué submuestreo convienen? | Abrir `parameter_tuning.ipynb` (requiere `uv sync`, el dataset y `make init_vectorizer`) |
| [`simd_benchmark/`](simd_benchmark/README.md) | ¿Cuánto más rápido es el assembly SIMD que el mismo código en C, y qué lo limita? | `make -C experiments/simd_benchmark test` y `run` |
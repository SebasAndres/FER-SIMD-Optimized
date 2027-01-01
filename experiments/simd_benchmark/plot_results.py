"""Gráfico de speedups del benchmark (uno por kernel).

Uso: python plot_results.py results/kernels.csv results/kernels_speedup.png

Speedup = mediana de C -O0 / mediana de la implementación (escala log).
La línea punteada marca el asm original para comparar rápido contra él.
"""
import csv
import sys
from collections import defaultdict

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

C_IDS = ["c_O0", "c_Og", "c_O1", "c_O2", "c_O3", "c_O3_native", "c_O3_native_fastmath"]
C_RAMP = ["#c6dbf5", "#a6c8f0", "#86b4ea", "#5f9be3", "#3a82db", "#2468bd", "#1a4f91"]
COLORS = dict(zip(C_IDS, C_RAMP))
COLORS.update({"asm_orig": "#f47230", "sse_v2": "#00a888", "avx2_fma": "#008a6e",
               "avx2_fma_nosqrt": "#006b56"})
TEXT, MUTED = "#191919", "#666666"


def fmt_time(ns):
    if ns < 1e4:
        return f"{ns:.0f} ns"
    if ns < 1e7:
        return f"{ns / 1e3:.0f} µs"
    return f"{ns / 1e6:.1f} ms"


def main(csv_path, out_path):
    rows = defaultdict(list)
    order = []
    with open(csv_path) as f:
        for r in csv.DictReader(f):
            if r["kernel"] not in rows:
                order.append(r["kernel"])
            rows[r["kernel"]].append(r)

    ncols = 2
    nrows = (len(order) + ncols - 1) // ncols
    fig, axes = plt.subplots(nrows, ncols, figsize=(15, 4.3 * nrows), squeeze=False)
    for ax in axes.flat[len(order):]:
        ax.axis("off")

    for ax, kernel in zip(axes.flat, order):
        rs = rows[kernel]
        labels = [r["label"] for r in rs]
        sp = [float(r["speedup_vs_c_O0"]) for r in rs]
        y = list(range(len(rs)))[::-1]
        ax.barh(y, sp, height=0.72, color=[COLORS.get(r["impl"], MUTED) for r in rs],
                edgecolor="white", linewidth=2)
        ax.set_xscale("log")
        ax.set_yticks(y, labels, fontsize=8.5, color=TEXT)
        xmax = max(sp) * 9
        ax.set_xlim(min(0.7, min(sp) * 0.8), xmax)
        for yi, s, r in zip(y, sp, rs):
            ax.text(s * 1.07, yi, f"×{s:.1f}  {fmt_time(float(r['median_ns']))} · "
                    f"{float(r['gbps']):.1f} GB/s", va="center", fontsize=7.5, color=TEXT)
        asm = [s for s, r in zip(sp, rs) if r["impl"] == "asm_orig"]
        if asm:
            ax.axvline(asm[0], color="#f47230", ls=":", lw=1.2)
        ax.axvline(1, color=MUTED, lw=0.8)
        note = "" if asm else "  · el asm original no tiene este kernel"
        ax.set_title(f"{kernel}  ({rs[0]['shape']}){note}", fontsize=11, color=TEXT, loc="left")
        ax.grid(axis="x", which="major", color="#e6e6e6", lw=0.6)
        ax.set_axisbelow(True)
        for s in ("top", "right"):
            ax.spines[s].set_visible(False)
        ax.tick_params(axis="x", labelsize=8, colors=MUTED)

    fig.suptitle("Speedup vs C -O0 (mediana, escala log). Azul: C por nivel de optimización · "
                 "naranja: asm original · verde: referencias SSE v2 / AVX2+FMA",
                 fontsize=11, color=TEXT, x=0.01, ha="left")
    fig.tight_layout(rect=(0, 0, 1, 0.97))
    fig.savefig(out_path, dpi=130)
    print(f"gráfico: {out_path}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])

"""Variabilidad entre corridas independientes del benchmark.

Uso: python summarize_repeat.py out.csv run_1.csv run_2.csv ...

Por cada (kernel, impl) toma la mediana de cada corrida y reporta media,
desvío, coeficiente de variación (CV), mínimo y máximo entre corridas.
"""
import csv
import statistics
import sys
from collections import defaultdict


def main(out_path, paths):
    meds = defaultdict(list)
    order = []
    for p in paths:
        with open(p) as f:
            for r in csv.DictReader(f):
                key = (r["kernel"], r["impl"], r["label"])
                if key not in meds:
                    order.append(key)
                meds[key].append(float(r["median_ns"]))

    with open(out_path, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["kernel", "impl", "label", "n_runs", "mean_ns", "std_ns", "cv_pct",
                    "min_ns", "max_ns"])
        print(f"{'kernel':<12} {'impl':<22} {'media':>11} {'CV %':>6} {'max/min':>8}")
        for key in order:
            v = meds[key]
            mean = statistics.fmean(v)
            std = statistics.stdev(v) if len(v) > 1 else 0.0
            w.writerow([*key, len(v), f"{mean:.1f}", f"{std:.1f}", f"{100 * std / mean:.2f}",
                        f"{min(v):.1f}", f"{max(v):.1f}"])
            print(f"{key[0]:<12} {key[1]:<22} {mean / 1e3:9.1f}us {100 * std / mean:6.2f} "
                  f"{max(v) / min(v):8.3f}")
    print(f"CSV: {out_path}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])

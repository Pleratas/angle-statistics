#!/usr/bin/env python3

import csv
import os
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def parse_float(value):
    if value in ("", "NA"):
        return None
    return float(value)


def read_rows(path):
    rows = []
    with open(path, newline="", encoding="utf-8") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        for row in reader:
            row["alpha"] = parse_float(row["alpha"])
            row["epsilon"] = parse_float(row["epsilon"])
            rows.append(row)
    return rows


def write_summary(rows, outdir):
    alpha = [r["alpha"] for r in rows if r["alpha"] is not None]
    epsilon = [r["epsilon"] for r in rows if r["epsilon"] is not None]
    both = [r for r in rows if r["alpha"] is not None and r["epsilon"] is not None]

    def mean(values):
        return sum(values) / len(values)

    lines = [
        f"rows_total: {len(rows)}",
        f"alpha_count: {len(alpha)}",
        f"epsilon_count: {len(epsilon)}",
        f"both_angles_count: {len(both)}",
        f"alpha_min: {min(alpha):.3f}",
        f"alpha_max: {max(alpha):.3f}",
        f"alpha_mean: {mean(alpha):.3f}",
        f"epsilon_min: {min(epsilon):.3f}",
        f"epsilon_max: {max(epsilon):.3f}",
        f"epsilon_mean: {mean(epsilon):.3f}",
    ]

    with open(os.path.join(outdir, "summary.txt"), "w", encoding="utf-8") as handle:
        handle.write("\n".join(lines) + "\n")


def plot_distributions(rows, outdir):
    alpha = [r["alpha"] for r in rows if r["alpha"] is not None]
    epsilon = [r["epsilon"] for r in rows if r["epsilon"] is not None]

    fig, axes = plt.subplots(1, 2, figsize=(8.2, 3.5))

    axes[0].hist(alpha, bins=12, edgecolor="black")
    axes[0].set_title("Alpha distribution")
    axes[0].set_xlabel("Alpha angle (degrees)")
    axes[0].set_ylabel("Count")

    axes[1].hist(epsilon, bins=12, edgecolor="black")
    axes[1].set_title("Epsilon distribution")
    axes[1].set_xlabel("Epsilon angle (degrees)")
    axes[1].set_ylabel("Count")

    fig.suptitle("Distribution of PNA alpha and epsilon dihedral angles")
    fig.tight_layout()
    fig.savefig(os.path.join(outdir, "dihedral_distributions.pdf"))
    plt.close(fig)


def plot_scatter(rows, outdir):
    both = [r for r in rows if r["alpha"] is not None and r["epsilon"] is not None]
    alpha = [r["alpha"] for r in both]
    epsilon = [r["epsilon"] for r in both]

    fig, ax = plt.subplots(figsize=(5.4, 4.2))
    ax.scatter(alpha, epsilon, edgecolor="black", alpha=0.8)
    ax.axvline(0, linestyle="--", linewidth=0.8)
    ax.axhline(0, linestyle="--", linewidth=0.8)
    ax.set_title("Alpha/epsilon angle pairs")
    ax.set_xlabel("Alpha angle (degrees)")
    ax.set_ylabel("Epsilon angle (degrees)")
    ax.grid(alpha=0.25)

    fig.tight_layout()
    fig.savefig(os.path.join(outdir, "alpha_epsilon_scatter.pdf"))
    plt.close(fig)


def main():
    input_path = sys.argv[1]
    outdir = sys.argv[2]
    os.makedirs(outdir, exist_ok=True)

    rows = read_rows(input_path)
    write_summary(rows, outdir)
    plot_distributions(rows, outdir)
    plot_scatter(rows, outdir)


if __name__ == "__main__":
    main()

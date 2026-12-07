"""Rebuild the figure from the two teaching records in the appendix."""

from pathlib import Path

import matplotlib.pyplot as plt
from matplotlib.ticker import MultipleLocator


def main():
    records = [
        ("A. Steady warming", [0, 10, 40], [20, 21, 24]),
        ("C. Midpoint peak", [0, 20, 40], [20, 22, 20]),
    ]
    fig, axes = plt.subplots(1, 2, figsize=(6.45, 2.75), sharey=True)
    for ax, (title, times, readings) in zip(axes, records):
        ax.plot(times, readings, color="#27536d", lw=2.5, label="Reference")
        ax.plot(times[::2], readings[::2], color="#a24c16", lw=1.5,
                linestyle="--", label="Endpoint interpolation")
        ax.scatter(times, readings, color="white", edgecolor="#27536d", zorder=3)
        ax.set(title=title, xlabel="Time (min)", xticks=[0, 10, 20, 30, 40])
        ax.yaxis.set_major_locator(MultipleLocator(1))
        ax.spines[["right", "top"]].set_visible(False)
    axes[0].set_ylabel("Temperature (°C)")
    fig.legend(*axes[0].get_legend_handles_labels(), loc="lower center", ncol=2,
               frameon=False)
    fig.tight_layout(rect=(0, .15, 1, 1))
    fig.savefig(Path(__file__).with_name("example.pdf"), metadata={"CreationDate": None})
    plt.close(fig)


if __name__ == "__main__":
    main()

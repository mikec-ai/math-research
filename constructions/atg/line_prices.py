"""Numerical and finite checks of LINES.md and the Green 31 application."""

from itertools import combinations_with_replacement, product
from math import cos, fsum, log2, pi, sin, sqrt


def endpoints(rows, columns, steps=64):
    """Composite Simpson integration on a single octant. Values are in bits."""
    assert steps > 0 and steps % 2 == 0
    assert sum(rows) == sum(columns)
    delta = pi / (4 * steps)

    def evaluate(k, degrees):
        c, s = cos(k * delta), sin(k * delta)
        return c * log2(fsum(d ** (s / c) for d in degrees))

    low = (
        2
        * delta
        / 3
        * fsum(
            (1 if i in (0, steps) else 2 + 2 * (i % 2)) * evaluate(i, degrees)
            for i in range(steps + 1)
            for degrees in (rows, columns)
        )
    )
    high = 2 * (sqrt(2) - 1) * log2(len(rows) * len(columns))
    high += 4 * (1 - 1 / sqrt(2)) * log2(sum(rows))
    return low, high


def counts(labels):
    return [labels.count(x) for x in sorted(set(labels))]


def check():
    lo, hi = endpoints([1, 2], [1, 2], 1024)
    assert abs(lo - 3.47398379917581) < 1e-12
    assert abs(hi - 3.51375332363173) < 1e-12
    print(f"Line mixtures at T0 in bits (numerical): {lo:.10f} to {hi:.10f}.")
    checks = 0
    for m, n in [(3, 3), (2, 4), (4, 2)]:
        for mask in range(1, 1 << (m * n)):
            entries = [divmod(i, n) for i in range(m * n) if mask >> i & 1]
            d, f = map(counts, zip(*entries))
            low, high = endpoints(d, f)
            assert low < high + 1e-8
            assert (abs(high - low) < 1e-8) == (len(set(d)) == len(set(f)) == 1)
            checks += 1
    print(f"Endpoint equality and constant degrees matched on {checks} supports.")
    checked = 0
    for dimension in range(1, 4):
        words = list(product(range(2), repeat=dimension))
        for mask in range(1, 1 << len(words)):
            subset = [v for i, v in enumerate(words) if mask >> i & 1]
            sums = [
                tuple(i + j for i, j in zip(x, y))
                for x, y in combinations_with_replacement(subset, 2)
            ]
            low, high = endpoints(counts(sums), [1] * len(sums))
            assert (abs(low - high) < 1e-8) == (len(set(sums)) == len(sums))
            checked += 1
    print(f"Interval collapse and binary Sidon agreed on {checked} sets.")


if __name__ == "__main__":
    check()

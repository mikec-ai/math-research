"""Finite Sidon obstructions. All pairs allow repeated indices."""

from itertools import combinations, combinations_with_replacement
from collections import defaultdict
from math import gcd


def conflicts(values):
    """Yield a support and two distinct unordered index pairs for each collision."""
    buckets = defaultdict(list)
    for a, b in combinations_with_replacement(values, 2):
        bucket = buckets[values[a] + values[b]]
        for c, d in bucket:
            yield frozenset((a, b, c, d)), (a, b), (c, d)
        bucket.append((a, b))


def supports(n, k):
    return {edge for edge, _, _ in conflicts({i: i**k for i in range(1, n + 1)})}


def reduced(edges):
    return {frozenset(i // gcd(*edge) for i in edge) for edge in edges}


def expand(edges, n):
    return {
        frozenset(d * i for i in edge)
        for edge in edges
        for d in range(1, n // max(edge) + 1)
    }


def replay(n, k):
    edges = supports(n, k)
    primitive = reduced(edges)
    if expand(primitive, n) != edges:
        raise ValueError("Scaling mismatch")
    for size in range(n + 1):
        for subset in combinations(range(1, n + 1), size):
            sums = {a**k + b**k for a in subset for b in subset}
            sidon = len(sums) == size * (size + 1) // 2
            if sidon != (not any(edge.issubset(subset) for edge in edges)):
                raise ValueError((k, subset))
    return len(edges), len(primitive)


if __name__ == "__main__":
    for k in (2, 3):
        print(k, "at N=12, supports and primitive supports", replay(12, k))
        edges = supports(100, k)
        if expand(reduced(edges), 100) != edges:
            raise ValueError(k)
        print(
            k,
            "at N=100, supports and primitive supports",
            len(edges),
            len(reduced(edges)),
        )

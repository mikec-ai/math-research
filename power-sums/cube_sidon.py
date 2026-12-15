"""Exact finite benchmarks for Erdős 1206(i). Python 3.10+, standard library only."""

from collections import defaultdict
from functools import cache
from itertools import combinations_with_replacement


def conflicts(n):
    buckets = {}
    for a, b in combinations_with_replacement(range(1, n + 1), 2):
        bucket = buckets.setdefault(a**3 + b**3, [])
        for c, d in bucket:
            yield frozenset((a, b, c, d))
        bucket.append((a, b))


def cover(edges):
    """Minimum deletion set. A bit represents one still-unhit collision."""
    hits = defaultdict(int)
    for i, edge in enumerate(edges):
        for x in edge:
            hits[x] |= 1 << i

    @cache
    def cost(mask):
        if not mask:
            return ()
        # Every cover must pick a member of every unhit edge. Discard
        # choices whose remaining hits are contained in another choice's.
        best = None
        for i, e in enumerate(edges):
            if not (mask >> i) & 1:
                continue
            choices = {hits[x] & mask: x for x in sorted(e)}
            maximal = [
                (m, x)
                for m, x in choices.items()
                if not any(m != k and m & k == m for k in choices)
            ]
            if best is None or len(maximal) < len(best):
                best = maximal
            if len(best) == 1:
                break
        return min(((x,) + cost(mask ^ m) for m, x in best), key=len)

    return cost((1 << len(edges)) - 1)


def solve(n):
    edges = frozenset(conflicts(n))
    remove = cover(edges)
    roots = sorted(set(range(1, n + 1)) - set(remove))
    sums = {a**3 + b**3 for a in roots for b in roots}
    if 2 * len(sums) != len(roots) * (len(roots) + 1):
        raise ValueError("Invalid witness")
    print(n, len(edges), len(roots), sorted(remove))


if __name__ == "__main__":
    print("N, forbidden supports, maximum size, omitted roots")
    for size in (12, 25, 50, 100):
        solve(size)

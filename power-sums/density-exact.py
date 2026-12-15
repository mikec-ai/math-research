from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import defaultdict
from math import prod


def bound(P, M):
    def go(i, n):
        if i == len(P):
            yield n
        else:
            while n <= M:
                yield from go(i + 1, n)
                n *= P[i]

    rows = sorted(go(0, 1))
    buckets = defaultdict(list)
    for i, j in combinations_with_replacement(rows, 2):
        buckets[i**3 + j**3].append((i, j))
    edges = sorted(
        (
            a + b
            for L in buckets.values()
            for a, b in combinations_with_replacement(L, 2)
            if a != b
        ),
        key=max,
    )
    from functools import cache

    incident = defaultdict(int)
    for j, e in enumerate(edges):
        for x in e:
            incident[x] |= 1 << j

    @cache
    def tau(mask):
        if not mask:
            return 0
        options = None
        for j, e in enumerate(edges):
            if mask & 1 << j:
                hits = {incident[x] & mask for x in e}
                choices = {
                    h for h in hits if not any(h != g and h & g == h for g in hits)
                }
                if options is None or len(choices) < len(options):
                    options = choices
                if len(options) == 1:
                    break
        return 1 + min(tau(mask ^ v) for v in options)

    weights = []
    prev = 0
    for i, e in enumerate(edges, 1):
        t = tau((1 << i) - 1)
        if t > prev:
            weights.append(F(1, max(e)))
        prev = t
    print([w.denominator for w in weights])
    return (
        len(rows),
        len(edges),
        len(weights),
        1 - prod(F(p - 1, p) for p in P) * sum(weights),
    )


if __name__ == "__main__":
    for P in [[2, 3, 5]]:
        a, b, c, d = bound(P, 500)
        print(P, a, b, c, float(d), d)

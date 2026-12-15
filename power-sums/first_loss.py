"""First prefix where requiring both square and cube Sidon lowers the maximum."""

from itertools import combinations_with_replacement
from collections import Counter
from collisions import supports
from cube_sidon import cover


def optimum(n, powers):
    edges = set().union(*(supports(n, k) for k in powers))
    roots = sorted(set(range(1, n + 1)) - set(cover(list(edges))))
    for k in powers:
        if (
            len({a**k + b**k for a, b in combinations_with_replacement(roots, 2)})
            != len(roots) * (len(roots) + 1) // 2
        ):
            raise ValueError(roots)
    return roots


def square_sets(n, size, roots=(), differences=0):
    """Independent enumeration via distinct positive differences of squares."""
    if len(roots) == size:
        yield roots
        return
    for x in range(n, size - len(roots) - 1, -1):
        new = sum(1 << (y * y - x * x) for y in roots)
        if not differences & new:
            yield from square_sets(x - 1, size, roots + (x,), differences | new)


def cube_conflicts(roots):
    sums = {}
    for a, b in combinations_with_replacement(roots, 2):
        s = a**3 + b**3
        if s in sums:
            yield tuple(sorted((a, b, *sums[s])))
        sums[s] = (a, b)


def check():
    gaps = []
    for n in range(1, 28):
        square = optimum(n, [2])
        both = optimum(n, [2, 3])
        k = len(square)
        if next(square_sets(n, k + 1), None) is not None:
            raise ValueError("Larger square set", n)
        joint = next(
            (r for r in square_sets(n, k) if not list(cube_conflicts(r))), None
        )
        if (joint is None) != (len(both) < k):
            raise ValueError("Enumerators disagree", n)
        print(n, k, len(both))
        if len(both) < k:
            gaps.append((n, k, len(both)))
            print("Square witness", square, "Joint witness", both)
    histogram = Counter(tuple(cube_conflicts(r)) for r in square_sets(26, 17))
    if gaps != [(26, 17, 16)] or histogram != {((2, 18, 20, 24),): 1}:
        raise ValueError(gaps, histogram)
    print("All square optima at 26 by cube collision", histogram)


if __name__ == "__main__":
    check()

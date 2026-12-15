"""Finite algebra checks for labels.md and rank-labels.md.

Use explicit scale T to test the rounding identity at accessible sizes.
The tests do not search for a cutoff for the asymptotic assertions.
"""
from collections import Counter
from itertools import combinations
from math import gcd, isqrt


def require(value):
    if not value:
        raise ArithmeticError("label check failed")


def multiplier(i):
    return (i & -i).bit_length()


def label(i, x, scale):
    return isqrt(scale**2 * multiplier(i) * x)


def factors(n):
    d = 2
    while d*d <= n:
        if n % d == 0:
            yield d
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        yield n


def direct(xs, ys, n):
    """Count unordered scored pairs at each prime without logarithmic rounding."""
    counts = Counter()
    for i, j in combinations(range(len(xs)), 2):
        if ys[i] != ys[j]:
            g = gcd(xs[i]-xs[j], ys[i]-ys[j])
            counts.update(p for p in factors(g) if p**20 > n)
    return counts


def by_residue(xs, ys, n):
    # On a common label the two indicators cancel exactly.
    counts = Counter()
    ps = {p for x, z in combinations(xs, 2)
          for p in factors(abs(x-z)) if p**20 > n}
    for p in ps:
        joint = Counter((x % p, y % p) for x, y in zip(xs, ys))
        repeated = Counter((x % p, y) for x, y in zip(xs, ys))
        counts[p] = (sum(t*(t-1)//2 for t in joint.values())
                     - sum(t*(t-1)//2 for t in repeated.values()))
    return +counts


def repeated_labels():
    xs = [j*j for j in range(1, 101)]
    n = max(xs)
    ys = [isqrt(x) for x in xs]
    roots = direct(xs, ys, n)
    require(roots == by_residue(xs, ys, n))
    require(all(roots[p] == sum(100-d for d in range(p, 100, p)) for p in roots))
    for vals in [[0]*len(xs), [y % 7 for y in ys], [x//100 for x in xs],
                 [x % 100 for x in xs]]:
        require(direct(xs, vals, n) == by_residue(xs, vals, n))
    require(not direct(xs, [0]*len(xs), n))
    print("square pairs counted with prime multiplicities", sum(roots.values()))


def ranks():
    points = pairs = 0
    # x=(h+e*r^2)/k. Include translated, signed, and rational vertices.
    for k, h, e in [(1, 0, 1), (1, -7, 1), (1, 11, 2), (3, -1, 1), (2, 1, 3)]:
        scale = 23
        data = [(r, (h+e*r*r)//k) for r in range(1000, 6001) if (h+e*r*r) % k == 0]
        selected = [(r, x, label(i, x, scale)) for i, (r, x) in enumerate(data, 1)
                    if multiplier(i) == k*e]
        require(len(selected) >= 20)
        sample = selected[:60]
        for r, x, y in selected:
            require(y == scale*e*r - (h < 0))
            require(y*y <= scale**2*k*e*x < (y+1)**2)
            points += 1
        for (r, x, y), (s, z, w) in combinations(sample, 2):
            for p in factors(abs(r-s)):
                if k % p:
                    require((x-z) % p == (y-w) % p == 0)
                    pairs += 1
        xs, ys = [x for _, x, _ in sample], [y for _, _, y in sample]
        require(direct(xs, ys, max(xs)) == by_residue(xs, ys, max(xs)))
    print("rank roundings, nonexceptional root-prime coincidences", points, pairs)


if __name__ == "__main__":
    repeated_labels()
    ranks()

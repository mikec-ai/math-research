"""Exact finite checks of the combinatorial steps of secants.md."""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm, prod
from random import Random

from check_kakeya import primes, require


def det(matrix):
    rows = [list(map(Fraction, row)) for row in matrix]
    value = Fraction(1)
    for i in range(len(rows)):
        pivot = next((k for k in range(i, len(rows)) if rows[k][i]), None)
        if pivot is None:
            return 0
        if pivot != i:
            value *= -1
            rows[pivot], rows[i] = rows[i], rows[pivot]
        value *= rows[i][i]
        for k in range(i+1, len(rows)):
            ratio = rows[k][i]/rows[i][i]
            rows[k] = [x-ratio*y for x, y in zip(rows[k], rows[i])]
    require(value.denominator == 1)
    return int(value)


def minors():
    rng = Random(1204)
    nonzero = singular = 0
    for d in [1, 2, 3]:
        powers = [(i, j) for i in range(d+1) for j in range(d-i+1)]
        for trial in range(120):
            xs = rng.sample(range(1, 150), len(powers))
            ys = [x**(1+trial % (d+1)) + (rng.randrange(4) if trial % 3 else 0)
                  for x in xs]
            value = det([[x**i*y**j for i, j in powers] for x, y in zip(xs, ys)])
            factors = [[abs(x-xs[i]) for i in range(k)
                        if (ys[k]-ys[i]) % (x-xs[i]) == 0] for k, x in enumerate(xs)]
            earned = prod(lcm(*ds) for ds in factors)
            cost = prod(gcd(abs(x-z), abs(y-z)) for x, y, z in combinations(xs, 3))
            require(value % earned == 0 and earned*cost >= prod(map(prod, factors)))
            nonzero += value != 0
            singular += value == 0
    require(nonzero and singular)
    print("nonsingular and singular minors", nonzero, singular)


def matching():
    rng = Random(47)
    p0, k, b, width = 4096, 32, 4, 55
    h = p0*k
    require(2*h*width < p0**2 and 2*width < p0)
    ps = [p for p in primes(2*p0) if p >= p0]
    pairs, labels = set(), set()
    covered = [0, 0]
    witnesses = target = edges = kept = 0
    for trial in range(5):
        ns = defaultdict(list)
        for p in ps:
            a = (rng.randrange(p) if trial else h//2 % p)
            for n in range((a-1) % p + 1, h+1, p):
                ns[n].append(p)
        for n, row in ns.items():
            if len(row) < 2:
                continue
            xs = sorted((p*r, p) for p in row for r in range(1, b+1))
            wanted = set()
            for (x, p), (z, q) in combinations(xs, 2):
                if p == q or z-x > width:
                    continue
                wanted.update((p, q))
                witnesses += (x//p != z//q)
            found = set()
            for theta in [0, 1]:
                groups = defaultdict(list)
                for x, p in xs:
                    j = (2*n+theta*x)//(2*x)
                    y = n-j*x
                    require(0 <= j <= k+1 and -theta*x <= 2*y < (2-theta)*x)
                    for start in (x//width-1, x//width):
                        groups[start, j].append((x, y, p))
                for (start, j), group in groups.items():
                    if len(group) < 2:
                        continue
                    found.update(p for _, _, p in group)
                    covered[theta] += len(group)
                    require(3*(len(group)//2) >= len(group))
                    for (x, y, p), (z, v, q) in zip(group[::2], group[1::2]):
                        require(x != z and p != q and y+j*x == v+j*z == n)
                        edges += 1
                        # Select one lift per abscissa using a deterministic index.
                        if all((2*t+theta*u)//(2*r) == 0
                               for u, t, r in [(x, y, p), (z, v, q)]):
                            key = (trial, start, theta)
                            require((key, x, z) not in pairs)
                            pairs.add((key, x, z))
                            for a in (x, z):
                                require((key, a, j) not in labels)
                                labels.add((key, a, j))
                            kept += 1
            require(wanted <= found)
            target += len(wanted)
    require(witnesses and min(covered) and kept)
    print("target incidences, mixed multipliers, matched edges, selected edges",
          target, witnesses, edges, kept)


if __name__ == "__main__":
    minors()
    matching()

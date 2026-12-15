"""Finite checks for periods.md. Run python3 -OB erdos1204/check_periods.py."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd, prod

from check_kakeya import primes, require


def conics():
    tested = resonances = splits = 0
    for m in (3, 5, 15, 21, 35, 105):
        factors = [p for p in primes(m) if m % p == 0]
        for a, b in product((1, -2), (0, -4, 8)):
            for i, j in combinations(range(1, 8), 2):
                delta = (i - j) * (i + j + 2*b)
                g = gcd(m, delta)
                pts = [(x, y) for x, y in product(range(m), repeat=2)
                       if (a*(x*x - y*y) + (b+i)*x - (b+j)*y) % m == 0]
                expected = prod(2*p-1 if delta % p == 0 else p-1 for p in factors)
                require(len(pts) == expected)
                for x, y in pts:
                    u, v = 2*a*x + b+i, 2*a*y + b+j
                    require((u*u - v*v - delta) % m == 0)
                    d = gcd(u-v, g)
                    require((u+v) % (g//d) == 0 and gcd(d, g//d) == 1)
                    splits += 1
                tested += 1
                resonances += delta == 0
    print("conics, exact resonances, factor splits", tested, resonances, splits)


def large_factors():
    tested = 0
    for m in (105, 1155, 15015, 255255):
        for bound in (4, 8, 12):
            for b in range(-bound, bound):
                seen = set()
                for i, j in combinations(range(1, bound+1), 2):
                    h = j-i
                    g = gcd(h*(i+j+2*b), m)
                    if g > 2*bound**2:
                        key = (g, h)
                        require(key not in seen)
                        seen.add(key)
                        require((i+j+2*b) % (g//gcd(g, h)) == 0)
                        tested += 1
    require(tested > 0)
    print("unique (G,h) pairs above cutoff", tested)


def overlap(h, ps, offset, shift, m, quadratic=None):
    hits = defaultdict(list)
    for p in ps:
        start = offset[p] + shift
        for n in range((start-1) % p + 1, h+1, p):
            require((n-start) % p == 0)
            hits[n].append((p, (n-start)//p))
    savings = sum(len(row)-1 for row in hits.values())
    counts = Counter()
    for row in hits.values():
        counts["zero"] += sum(i == 0 for _, i in row)
        for (p, i), (q, j) in combinations(row, 2):
            if not i or not j:
                continue
            require(max(abs(i), abs(j)) < min(ps))
            delta = offset[q]-offset[p]
            g = gcd(i, j)
            require(delta != 0 and delta % g == 0)
            require(((i//g)*(p % m) - (j//g)*(q % m) - delta//g) % m == 0)
            if quadratic is None:
                counts["periodic"] += 1
                continue
            a, b = quadratic
            require(i*j > 0 and abs(i*p-j*q) <= m)
            if i < 0:
                a, b, i, j = -a, -b, -i, -j
                counts["negative"] += 1
            require((a*(p*p-q*q) + (b+i)*p - (b+j)*q) % m == 0)
            if i == j:
                d = gcd(p-q, m)
                require((a*(p+q)+b+i) % (m//d) == 0)
                counts["equal"] += 1
            else:
                require(abs((i+j)*(p-q) - (j-i)*(p+q)) <= 2*m)
                counts["unequal"] += 1
    require(savings <= sum(counts.values()) - counts["negative"])
    return counts


def signed_classes():
    h, p0 = 3200, 128
    ps = [p for p in primes(2*p0) if p >= p0]
    counts = Counter()
    for m, shift in product((15, 21, 35, 105), (-h, 0, h//2, h)):
        offsets = {p: (p % m)**3 % (2*h+1) - h for p in ps}
        counts.update(overlap(h, ps, offsets, shift, m))
        for a, b in product((1, -2), (0, -4, 8)):
            offsets = {p: (a*p*p + b*p + 6) % m + 1 for p in ps}
            counts.update(overlap(h, ps, offsets, shift, m, (a, b)))
    require(all(counts[key] for key in ("negative", "equal", "unequal", "periodic", "zero")))
    print("charges and negative subset", dict(counts))


if __name__ == "__main__":
    conics()
    large_factors()
    signed_classes()

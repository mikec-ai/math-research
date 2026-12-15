"""Small exact replays of the two constructions in Admissible.tex.

Cutoffs are finite test fixtures. They are not estimates of the thresholds
where the asymptotic inequalities become effective.
"""
from bisect import bisect_right
from collections import Counter
from fractions import Fraction
from math import isqrt, prod


def require(condition):
    if not condition:
        raise ArithmeticError("finite replay failed")


def primes(h):
    a = bytearray([1]) * (h + 1)
    for d in range(2, isqrt(h) + 1):
        if a[d]:
            a[d*d::d] = bytes((h-d*d)//d + 1)
    return [n for n in range(2, h + 1) if a[n]]


def smooth(n, small):
    for p in small:
        while n % p == 0:
            n //= p
    return n == 1


def construction(h, y, rmax, bottom, crt):
    ps = primes(h)
    small = [p for p in ps if p <= y]
    top = [p for p in ps if p > bottom]
    require(1 < y < bottom and bottom**2 > h)
    require(crt and all(p in ps and p != 2 for p in crt))
    modulus = prod(crt)
    require(modulus < bottom and len(set(crt)) == len(crt))
    cofs = [m for m in range(1, rmax+1) if smooth(m, small)]
    pool = {m*q for q in top for m in cofs if m*q <= h}
    exact = sum(bisect_right(ps, h//m)-bisect_right(ps, bottom) for m in cofs)
    require(rmax*bottom <= h and len(pool) == exact)
    squares = {i*i % modulus for i in range(modulus)}
    require(len(squares) == prod((p+1)//2 for p in crt))
    deleted = set()
    incidences = 0
    for p in top:
        a = (p*p) % modulus
        require(0 < a < p)
        for j, n in enumerate(range(a, h+1, p)):
            require((4*n+j*j) % modulus == pow(2*p+j, 2, modulus))
            require((4*n+j*j) % modulus in squares)
            deleted.add(n)
            incidences += 1
    require(len(deleted) < incidences)
    bound = Fraction((1+h//bottom)*(h+modulus)*len(squares), modulus)
    require(len(deleted) <= bound)
    kept = pool.copy()
    factor = Fraction(1)
    for p in small:
        counts = Counter(n % p for n in kept)
        omit = min(range(p), key=counts.__getitem__)
        kept = {n for n in kept if n % p != omit}
        factor *= Fraction(p-1, p)
        require(len(kept) >= exact*factor)
    kept -= deleted
    require(kept and len(kept) >= exact*factor - len(deleted))
    for p in ps:
        if p > len(kept):
            break
        require(len({n % p for n in kept}) < p)
    print("H, pool, incidences, union, admissible", h, exact, incidences,
          len(deleted), len(kept))


def translated_classes():
    h, length = 8192, 100
    ps = primes(h)
    slopes = [p for p in ps if 128 < p <= 256]
    partners = [p for p in ps if h <= 256*p and 128*p < h]
    pool = {p for p in ps if p > 512}
    pool.update(p*q for p in slopes for q in partners if p*q <= h)
    for seed in [0, 1, 41]:
        offsets = {p: (p*p % 105 + seed) % p for p in slopes}
        def hits(t):
            return {n for p, a in offsets.items()
                    for n in range((a+t-1) % p + 1, h+1, p)}
        original = hits(0)
        require(len(original) == sum(any(n % p == offsets[p] for p in slopes)
                                     for n in range(1, h+1)))
        cost = 0
        for t in range(1, length+1):
            actual = hits(t)
            require(all(n <= t or n-t in original for n in actual))
            cost += len(actual & pool)
        expected_bound = length**2 + sum(n in pool for z in original
                                        for n in range(z+1, z+1+length))
        require(cost <= expected_bound)
    print("translation and boundary checks", 3*length)


if __name__ == "__main__":
    construction(60000, 3, 5, 11000, [3, 5, 7, 11])
    construction(120000, 5, 7, 16000, [3, 5, 7, 11, 13])
    translated_classes()

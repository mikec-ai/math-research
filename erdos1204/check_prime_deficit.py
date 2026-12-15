"""Exact finite controls for prime-deficit.md and sparse-shifts.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb, gcd, isqrt, lcm, prod


def check(ok):
    if not ok:
        raise ArithmeticError("identity failed")


def primes(n):
    a = bytearray([1])*(n+1)
    for p in range(2, isqrt(n)+1):
        if a[p]:
            a[p*p::p] = bytes((n-p*p)//p+1)
    return [p for p in range(2, n+1) if a[p]]


def construction(h, lo, hi, cutoff):
    # J corresponds to lo < q <= hi. All endpoints are integer tests.
    check(h < lo**2 and hi**3 < h**2 and hi <= cutoff)
    ps = primes(h)
    small = [r for r in ps if hi*r >= h > lo*r]
    large = [q for q in ps if lo < q <= hi]
    products = [r*q for r in small for q in large if r*q <= h]
    check(small and large and len(set(products)) == len(products) > 0)
    check(len(products) == sum(sum(lo < q <= h//r for q in ps) for r in small))
    pool = set(products) | {p for p in ps if p > cutoff}
    start = len(pool)
    check(start == len(products) + sum(p > cutoff for p in ps))
    for p in ps:
        if p <= cutoff and p not in small and p not in large:
            check(all(n % p for n in pool))

    prime_budget = product_budget = 0
    for p in large:
        counts = Counter(q % p for q in ps)
        c = min(range(1, p), key=lambda j: counts[j])
        prime_budget += counts[c]
        product_budget += sum(n % p == c for n in products)
        pool = {n for n in pool if n % p != c}
    check(len(pool) >= start - prime_budget - product_budget)
    for p in small + [p for p in ps if p > cutoff]:
        if p > len(pool):
            continue
        counts = [0]*p
        for n in pool:
            counts[n % p] += 1
        c = counts.index(min(counts))
        check(p*counts[c] <= len(pool))
        if counts[c]:
            pool = {n for n in pool if n % p != c}

    check(all(len({n % p for n in pool}) < p for p in ps if p <= len(pool)))
    print("H, products, initial pool, admissible survivors", h, len(products), start, len(pool))


def boxes():
    cases = 0
    for p in [7, 11, 13]:
        for c in range(1, p):
            for r, q in [(4, 5), (10, 37), (26, 15), (32, 42)]:
                points = [(x, y) for x in range(r, 2*r) for y in range(q, 2*q)
                          if x*y % p == c]
                for mask in range(8):
                    factors = [v for i, v in enumerate((2, 3, 5)) if mask >> i & 1]
                    d = prod(factors)
                    actual = sum(x*y % d == 0 for x, y in points)
                    count = main = 0
                    for flags in product((1, 2, 3), repeat=len(factors)):
                        m = prod(ell for ell, t in zip(factors, flags) if t & 1)
                        n = prod(ell for ell, t in zip(factors, flags) if t & 2)
                        sign = (-1)**flags.count(3)
                        b = c*pow(m*n, -1, p) % p
                        ys = Counter(y % p for y in range((q+n-1)//n, (2*q+n-1)//n))
                        count += sign*sum(ys[b*pow(x, -1, p) % p]
                                          for x in range((r+m-1)//m, (2*r+m-1)//m) if x % p)
                        main += sign*F((p-1)*r*q, p*p*m*n)
                    g = prod(F(2*ell-1, ell*ell) for ell in factors)
                    check(actual == count and main == F((p-1)*r*q, p*p)*g)
                    cases += 1
    print("modular box expansions", cases)


def selberg(z):
    ps = primes(z)
    factors = {d: [p for p in ps if d % p == 0]
               for d in range(1, z) if all(d % (p*p) for p in ps)}
    def g(d):
        return prod((F(2*p-1, p*p) for p in ps if d % p == 0), start=F(1))
    h = {d: prod((g(p)/(1-g(p)) for p in fs), start=F(1)) for d, fs in factors.items()}
    total = sum(h.values())
    weights = {d: (-1)**len(fs)*h[d]/(total*g(d))*sum(
        h[u] for u in h if u*d < z and gcd(u, d) == 1) for d, fs in factors.items()}
    check(weights[1] == max(map(abs, weights.values())) == 1)
    check(sum(weights[d]*weights[e]*g(lcm(d, e)) for d in h for e in h) == 1/total)


def reflection():
    # Integer masses on j/7 including the atom at zero. Common denominator
    # cancels by homogeneity. Count equality in R to cover discrete boundary mass.
    cases = 0
    for middle in product(range(3), repeat=6):
        v = (2,) + middle
        w = sum(v)
        delta = sum(max(F(0), v[j]-F((7-j)*v[7-j], j)) for j in range(1, 7))
        pairs = sum(v[i]*v[j] for i in range(7) for j in range(7) if i+j >= 7)
        counts = [1]
        for k in range(1, 9):
            nxt = [0]*(len(counts)+6)
            for i, t in enumerate(counts):
                for j, u in enumerate(v):
                    nxt[i+j] += t*u
            counts = nxt
            check(sum(counts) == w**k)
            if k >= 3:
                check(sum(counts[8:]) <= comb(k, 2)*w**(k-2)*(
                    (1+(k-1)**2)*pairs+2*w*delta))
                cases += 1
    print("reflected tail checks", cases)


if __name__ == "__main__":
    construction(2**15, 192, 300, 305)
    construction(2**16, 340, 512, 530)
    boxes()
    for z in (5, 12, 30, 60):
        selberg(z)
    print("Selberg quadratic forms", 4)
    reflection()

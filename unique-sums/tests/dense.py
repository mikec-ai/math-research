"""Adversarial tests for compression of the arithmetic progression of pair sums."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import comb


def encode(p, x):
    y = x*x % p
    side = 1 if x*2 < p else -1
    sign = int(y > p//2)
    return x, x**3 % p, min(y, p-y), side*(1-sign), side*sign


def coding_test(p):
    words = {x: encode(p, x) for x in range(1, p)}
    for x in words:
        u, v, w, a, b = map(sum, zip(words[x], words[p-x]))
        assert (u, v, a, b) == (p, p, 0, 0)
        assert w == 2*words[x][2]
    triples = {}
    full = set()
    bad = None
    for triple in combinations_with_replacement(words, 3):
        key = tuple(map(sum, zip(*(words[x] for x in triple))))
        count = sum(x*x % p > p//2 for x in triple)
        full.add((key, count))
        if key in triples and bad is None:
            bad = (triples[key], triple, key)
        triples[key] = triple
    assert len(full) == comb(p+1, 3)
    return bad


def mean_test():
    count = cases = 0
    for n in range(1, 7):
        for B in combinations(range(16), n):
            if len({sum(t) for t in combinations_with_replacement(B, 3)}) != comb(n+2, 3):
                continue
            count += 1
            pairs = Counter(a+b for a, b in product(B, repeat=2))
            for width in (1, 2, 4, 5, 10, 24):
                # g is constant on each half unit. Integrate by interval.
                L = Fraction(width, 2)
                bins = Counter()
                for s, v in pairs.items():
                    for j in range(2*s, 2*s+width):
                        bins[j] += v
                mu = Fraction(sum(B), n)
                m = 2*mu + L/2
                assert sum((2*j+1)*v for j, v in bins.items()) == 4*m*n*n*width
                energy = Fraction(2*sum(v*v for v in bins.values()), n**4 * width**2)
                assert 4/(9*m) <= energy <= Fraction(2, n**3)*(1+n*n/L)
                gap = n**3 - 9*mu - Fraction(9*n*n, 4)
                assert gap <= 0 or gap**2 <= 81*n*n*mu
                cases += 1
    print(f"{count} sets and {cases} exact energy checks")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    for p in (7, 11, 19):
        assert coding_test(p) is None
    failure = coding_test(23)
    assert failure == ((2, 8, 14), (3, 3, 18), (24, 21, 20, 1, 0))
    print("p=23 collision", failure)
    mean_test()

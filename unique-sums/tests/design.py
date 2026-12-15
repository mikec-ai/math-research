"""Shift saturation for B3 sets. Run with Python 3.10+ and assertions."""
from collections import Counter
from itertools import combinations_with_replacement, product
from math import comb, isqrt


def prime_after(x):
    return next(p for p in range(x+1, 2*x)
                if all(p % d for d in range(2, isqrt(p)+1)))


def endpoints(n):
    k, c = divmod(n, 2)
    p = prime_after(max(5, 2*k))
    m = 6*p
    shift = 7*m**3
    result = {0, k*shift}
    if c:
        result.add(c)
    for i in range(1, k):
        a = 7*(i + m*pow(i, 3, p) + m*m*pow(i, 5, p))
        result.update((a, c + i*shift - a))
    return result, shift


def square_chains(p, length):
    roots = {x*x % p: x for x in range(1, (p+1)//2)}
    best = []
    for d in range(1, p//(length-1)+1):
        chosen = set()
        for a in sorted(roots):
            chain = set(range(a, a+length*d, d))
            if not chain & chosen and chain <= roots.keys():
                chosen.update(chain)
        if len(chosen) > len(best):
            best, step = chosen, d
    if not best:
        return set(), 0
    labels = {x for a in best for x in (roots[a], p-roots[a])}
    letters = {x*x % p + (3*p)*x + (3*p)**2 * pow(x, 3, p) for x in labels}
    assert len(letters) == 2*len(best)
    return letters, 2*step


def check(letters, t):
    # Direct multiset enumeration, with no access to the intended pairing.
    n = len(letters)
    seen = {sum(triple) for triple in combinations_with_replacement(letters, 3)}
    assert len(seen) == comb(n+2, 3)
    assert not any(x+t in letters for x in letters)
    pairs = Counter(x+y for x, y in product(letters, repeat=2))
    return sum(v*pairs[s+t] for s, v in pairs.items())


def main():
    # Small examples and a control for the off-difference requirement.
    assert check({0, 1, 5, 12}, 6) == 6
    assert check({0, 1, 4, 13, 32}, 16) == 8
    assert sum(a+b-c-d == 1 for a, b, c, d in product((0, 1, 5, 12), repeat=4)) == 12
    total = 0
    for n in range(4, 65):
        letters, t = endpoints(n)
        assert len(letters) == n and min(letters) == 0
        span = max(letters)
        assert span == (n//2)*t and 2*sum(letters) <= n*span
        q = check(letters, t)
        assert q == 2*n-2
        assert 4*span*n - (2*span+t)*q == (0 if n % 2 else 2*t)
        if n <= 19:
            assert q == sum(a+b-c-d == t for a, b, c, d in product(letters, repeat=4))
        total += comb(n+2, 3)
    print(f"n=4..64, {total} unordered triples, all saturated, 30 drift equalities")
    assert square_chains(257, 8) == (set(), 0)
    for p, length in ((257, 3), (257, 5), (509, 8)):
        letters, t = square_chains(p, length)
        assert letters
        q = check(letters, t)
        n = len(letters)
        assert (2*length-2)*n <= length*q <= (2*n-2)*length
        print(f"p={p}, L={length}, n={n}, t={t}, Q={q}, guaranteed {(2*length-2)*n//length}")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    main()

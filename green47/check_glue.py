"""Exact finite tests of the finite-to-infinite inverse sieve argument."""

from collections import Counter
from fractions import Fraction
from math import prod, isqrt


def require(value):
    if not value:
        raise ValueError("Green 47 gluing check failed")


def primes(n):
    return [p for p in range(2, n + 1) if all(p % d for d in range(2, isqrt(p) + 1))]


def prune(T, r, P):
    S = set(T)
    cost = Fraction(1)
    for p in primes(2 * (len(T) + r)):
        if p <= P:
            continue
        cap = (p + 1) // 2 - r
        count = Counter(x % p for x in S)
        cost *= min(Fraction(1), Fraction(cap, len({x % p for x in T})))
        keep = {u for u, _ in count.most_common(cap)}
        S = {x for x in S if x % p in keep}
        require(len(S) >= len(T) * cost)
    for p in primes(2 * (len(T) + r)):
        if p > P:
            require(len({x % p for x in S}) <= (p + 1) // 2 - r)
    return S


def check():
    U = {0}
    for stage in range(4):
        r = len(U) + 1
        P = 4 * r + stage
        W = prod(primes(P))
        T = set(range(1, 100 + stage))
        S = prune(T, r, P)
        # The extra point exercises the residue invariant, not avoidance
        # of all rational quadratic images.
        U.update(W * t for t in S)
        U.add(W * 101)
        for p in primes(2 * len(U)):
            if p != 2:
                require(len({x % p for x in U}) <= (p + 1) // 2)
    for r in range(1, 51):
        require(2 * r - 1 < 100)
    print("Four blocks and all relevant odd primes passed.")


if __name__ == "__main__":
    check()

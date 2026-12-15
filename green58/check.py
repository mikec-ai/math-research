"""Finite controls for the residue argument, plus a rigorous constant check."""

from fractions import Fraction as F
from math import isqrt
from itertools import combinations


def check(ok):
    if not ok:
        raise ValueError("failed Green 58 control")


def constants():
    # log(13/2)=2 atanh(11/15). Bound the omitted terms by a geometric series.
    z = F(11, 15)
    upper = 2 * (
        sum(z ** (2 * i + 1) / (2 * i + 1) for i in range(50))
        + z**101 / (101 * (1 - z * z))
    )
    M = F(169, 4) - 26 + 3 + 2 * upper
    sigma = F(321411, 10**6)
    check((13 * sigma - 1) ** 2 > (2 * sigma + F(1, 50)) ** 2 * M and 13 * sigma > 1)
    check(F(98, 100) - sigma > F(6585, 10000))


def residue_tests():
    count = 0
    for p in [2, 3, 5, 7, 11, 13]:
        for n in range(1, p):
            for S in combinations(range(p), n):
                D = set(range(p)) - set(S)
                r = [sum((x - h) % p in D for x in S) for h in range(p)]
                check(sum(r) == n * (p - n))
                for k in range(1, min(n, p - n) + 1):
                    check(sum(min(k, v) for v in r) >= k * (p - k))
                # Nonuniform positive masses. Check Cauchy before taking the square root.
                u = {x: 1 + x % 3 for x in S}
                v = {y: 1 + y % 5 for y in D}
                g = [max(0, 13 * j - p) for j in range(p + 1)]
                common = 1
                for i in range(2, p + 1):
                    common *= i
                w = [common * g[j] // j if j else 0 for j in r]
                lhs = sum(u[x] * v[y] * w[(x - y) % p] for x in S for y in D)
                rhs = (
                    sum(t * t for t in u.values())
                    * sum(t * t for t in v.values())
                    * sum(t * t * j for t, j in zip(w, r))
                )
                check(lhs * lhs <= rhs)
                count += 1
    return count


def quadratics():
    for p in range(3, 200, 2):
        if any(p % i == 0 for i in range(2, isqrt(p) + 1)):
            continue
        sq = {x * x % p for x in range(p)}
        ns = next(x for x in range(1, p) if x not in sq)
        for a in (1, ns):
            for b in (1, ns):
                X = {a * x % p for x in sq}
                Y = {b * y % p for y in sq}
                check((X == Y) == (a * b % p in sq))
                for h in range(1, p):
                    check(abs(4 * len(X & {(x + h) % p for x in Y}) - p) <= 5)
        # Equal center and opposite square classes can occupy the entire field.
        check(len(sq | {ns * x % p for x in sq}) == p)


if __name__ == "__main__":
    constants()
    quadratics()
    print(residue_tests(), "partitions passed. Quadratic and exponent controls passed.")

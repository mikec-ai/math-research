"""Finite checks for the signed-root bridge and exception sieve."""

from itertools import combinations
from fractions import Fraction
from math import isqrt


def require(value):
    if not value:
        raise ValueError("Green 47 control failed")


def primes(n):
    return [p for p in range(2, n + 1) if all(p % i for i in range(2, isqrt(p) + 1))]


def signed_roots():
    count = 0
    for size in range(1, 13):
        for bases in combinations(range(12), size):
            roots = set(bases) | {-x for x in bases}
            squares = {x * x for x in bases}
            allowed = True
            for p in primes(24):
                R = {x % p for x in roots}
                S = {x % p for x in squares}
                if p == 2:
                    allowed &= len(S) <= 1
                    continue
                require(len(R) == 2 * len(S) - (0 in S))
                allowed &= len(S) <= (p - 1) // 2
                for r in (1, 2, 3):
                    require(
                        (len(S) <= (p + 1) // 2 - r)
                        == (p - len(R) >= 2 * r - 1 + (0 in S))
                    )
            require(allowed == all(len({x % p for x in roots}) < p for p in primes(24)))
            count += 1
    return count


def check_exceptions():
    for p in primes(23)[1:]:
        image = {x * x % p for x in range(p)}
        for j in range(len(image) + 1):
            for missing in combinations(image, j):
                require(
                    sum(x * x % p in missing for x in range(p)) >= max(0, 2 * j - 1)
                )
    require((100 + Fraction(1, 2**101)) * (1 - Fraction(1, 2**110)) > 100)
    require(2 * 50 - 1 < 100 < 2 * 51 - 1)


if __name__ == "__main__":
    check_exceptions()
    print(
        signed_roots(),
        "signed root sets passed. Missing-class and exponent checks passed.",
    )

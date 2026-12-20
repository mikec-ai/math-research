"""Exact checks of the two-site reconstruction, using only Python 3.10+."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import gcd, prod


def require(ok, what):
    if not ok:
        raise ValueError(what)


def determinant(matrix):
    if not matrix:
        return 1
    return sum(
        (-1) ** i * a * determinant([row[:i] + row[i + 1 :] for row in matrix[1:]])
        for i, a in enumerate(matrix[0])
    )


def factors(m):
    """Use all minors. Zero means rank exhausted."""
    last, result = 1, []
    for k in range(1, min(len(m), len(m[0])) + 1):
        g = 0
        for rs in combinations(m, k):
            for js in combinations(range(len(m[0])), k):
                g = gcd(g, determinant([[row[j] for j in js] for row in rs]))
        if not g:
            break
        require(g % last == 0, "minor divisibility")
        result.append(g // last)
        last = g
    return result


def prime_divisors(n):
    p = 2
    while p * p <= n:
        if n % p == 0:
            while n % p == 0:
                n //= p
            yield p
        p += 1
    if n > 1:
        yield n


def part(n, p):
    result = 1
    while n % p == 0:
        n //= p
        result *= p
    return result


def ratio(a, t):
    """exp(t sum L_p(t)), with t a positive integer."""
    r = len(a)
    return prod(
        r / sum(Fraction(1, part(x, p) ** t) for x in a)
        for p in prime_divisors(prod(a))
    )


def matrix_test():
    checks = 0
    for entries in product(range(-2, 3), repeat=6):
        if not any(entries):
            continue
        m = [entries[:3], entries[3:]]
        a = factors(m)
        r = len(a)
        delta = prod(a)
        require(delta**2 * r**r <= sum(x * x for x in entries) ** r, "norm bound")
        for t in (1, 2, 3):
            require(ratio(a, t) ** r <= delta**t, "AM-GM")
        checks += 1
    require(ratio(factors([[1, 1], [1, 31]]), 1) == Fraction(10, 3), "three primes")
    require(ratio(factors([[1, 1], [1, 2]]), 1) == 1, "no local loss")
    # Equal determinants need not have the same finite-t losses.
    require(ratio([1, 1, 4], 1) != ratio([1, 2, 2], 1), "profile control")
    print(
        f"{checks} nonzero 2-by-3 matrices, each with 3 scales. Three-prime ratio 10/3."
    )


def sieve_test():
    checks = 0
    for m in range(2, 6):
        for points in combinations(range(10), m):
            d = abs(determinant([[x**j for j in range(m)] for x in points]))
            require(d == prod(y - x for x, y in combinations(points, 2)), "Vandermonde")
            for p in (2, 3, 5, 7, 11):
                power = p
                valuation = 0
                while power <= points[-1] - points[0]:
                    fibers = Counter(x % power for x in points)
                    valuation += sum(n * (n - 1) // 2 for n in fibers.values())
                    power *= p
                require(p**valuation == part(d, p), "prime powers")
                occupied = len({x % p for x in points})
                require(
                    2 * valuation * occupied >= m * m - m * occupied, "larger sieve"
                )
            checks += 1
    print(f"{checks} Vandermonde determinants, all tested with 5 primes.")


if __name__ == "__main__":
    matrix_test()
    sieve_test()

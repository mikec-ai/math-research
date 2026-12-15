"""Exact finite controls. These do not test the asymptotic character estimates."""

from fractions import Fraction as F
from math import gcd
from collections import Counter


def check(t):
    if not t:
        raise ValueError("control failed")


def factors(n):
    p = 2
    while p * p <= n:
        while n % p == 0:
            yield p
            n //= p
        p += 1
    if n > 1:
        yield n


def convolution(moduli):
    # Coefficient of each log p in b(n) log n = (b * (Lambda + chi Lambda))(n).
    for primes in moduli:

        def chi(n):
            val = 1
            for p in primes:
                t = pow(n, (p - 1) // 2, p)
                val *= -1 if t == p - 1 else t
            return val

        b = [0] * 1501
        for d in range(1, len(b)):
            for n in range(d, len(b), d):
                b[n] += chi(d)
        for n in range(1, len(b)):
            check(b[n] >= 0)
            for p, e in Counter(factors(n)).items():
                check(
                    e * b[n]
                    == sum((1 + chi(p**j)) * b[n // (p**j)] for j in range(1, e + 1))
                )


def roots():
    for k in range(1, 501):
        c = Counter(x * x % k for x in range(k) if gcd(x, k) == 1)
        check(max(c.values()) <= 4 * 2 ** len(set(factors(k))))


def exponents():
    theta = F(49, 100) * F(9, 10)
    delta = F(1, 2) - theta
    P, u, v = F(22, 100), F(7, 100), F(21, 100)
    check(2 * P <= F(1, 2) and delta < u and 2 * u < v < P and P - u > 2 * delta)
    check(F(49, 100) * F(125, 147) == F(5, 12))
    m, t = F(48, 100), F(1, 100)
    for a in [F(14, 15), F(84, 85)]:
        check(m * a / (a - m) + t * (1 - a) / (1 - a - t) == 1)


if __name__ == "__main__":
    roots()
    convolution([(3,), (5,), (3, 5), (7, 11), (3, 5, 13)])
    exponents()
    print(
        "Root classes, character convolution, exponent gaps and block constants passed."
    )

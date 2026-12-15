"""Exact controls for the one-sided reduction. No asymptotic inference from examples."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import factorial, prod


def require(value):
    if not value:
        raise ValueError("failed inverse-sieve control")


def root_control():
    # For every possible set of available actual roots, reflected residues
    # disjoint from its square image can only use squares from missing roots.
    count = 0
    for p in (3, 5, 7, 11, 13):
        for d in (1, -1, 2):
            image = [(-d * r * r) % p for r in range(p)]
            full = set(image)
            for mask in range(1 << p):
                used = {v for r, v in enumerate(image) if mask >> r & 1}
                misses = p - bin(mask).count("1")
                require(len(full - used) <= misses)
                require(
                    all(
                        not (mask >> r & 1)
                        for r, v in enumerate(image)
                        if v in full - used
                    )
                )
                count += 1
    return count


def moment_control():
    primes = [3, 5, 7, 11, 13]
    for j in range(1, 7):
        multiplicities = Counter(prod(t) for t in product(primes, repeat=j))
        require(
            sum(v * v for v in multiplicities.values())
            <= factorial(j) * len(primes) ** j
        )
        for d in [-7, -1, 1, 2, 3, 13]:

            def leg(p):
                a = pow(d, (p - 1) // 2, p)
                return -1 if a == p - 1 else a

            def character(n):
                value = 1
                for p in primes:
                    while n % p == 0:
                        value *= leg(p)
                        n //= p
                return value

            require(
                sum(leg(p) for p in primes) ** j
                == sum(c * character(n) for n, c in multiplicities.items())
            )


def gaps():
    require(F(49, 100) * F(25, 49) == F(1, 4))
    require(F(1, 4) + F(3, 4) * F(32, 100) == F(49, 100))
    # Effective split argument in units of 1/100.
    q, P, u, v, split = 4, 25, 9, 24, 1
    require(P - u > 3 * q and 2 * u < v < P and min(u - split, F(u, 2)) > q)
    # Moving centers. On normalized exponent intervals K+M is piecewise
    # linear. Test all endpoints and slope changes in units of .001.
    for rho in (0, 90):
        t = 93 + rho
        for z in (0, 490, 490 + t, 980, 1000 + rho, 1000 - rho, 500 - rho):
            K = min(t + max(0, z - 490), 2 * t + max(0, z - 980))
            M = min(250, F(max(0, 1000 - rho - z), 2))
            require(K + M < 489)


def cubic_and_lift_controls():
    from math import isqrt

    primes = [n for n in range(2, 2000) if all(n % d for d in range(2, isqrt(n) + 1))]
    w = F(4, 59)
    require((F(49, 100) - w) * (1 / (1 - 3 * w) + 1 / (1 - F(3, 2) * w)) == 1)
    require((w + F(1, 3)) / 2 == F(71, 354))
    count = 0
    for p in primes:
        if not 3 < p < 200:
            continue
        for c in range(p):
            size = len({(x**3 + c * x) % p for x in range(p)})
            if c:
                require(abs(3 * size - 2 * p) <= 1)
            elif p % 3 == 2:
                require(size == p)
            count += 1

    # Agreement patterns and disjointness of affine copies.
    M = 100
    x = [q * q for q in primes if q > M][:M]
    require(len(x) == M)
    for p in primes:
        if p > M:
            break
        if p == 2:
            first, second = [0] * M, [1] * M
        else:
            lam = next(t for t in range(1, p) if pow(t, (p - 1) // 2, p) == p - 1)
            first = [(7 + a) % p for a in x]
            second = [(7 + lam * a) % p for a in x]
        require(set(first).isdisjoint(second))
        for i in range(M):
            for j in range(i):
                require(
                    (first[i] == first[j])
                    == ((x[i] - x[j]) % p == 0)
                    == (second[i] == second[j])
                )
    print(count, "cubic images and all pairs of 100 labels through prime 97 passed.")


def determinant_control():
    from itertools import combinations
    from math import gcd

    # N=256 and beta=1/4. Keep all denominator collisions in each field.
    points = [(i * i, (37 * i + 61 * i * i) % 251 + 1) for i in range(17)]
    require(len(set(x for t, x in points)) == 17)
    lines = Counter()
    for (t, x), (u, y) in combinations(points, 2):
        a, b = u - t, y - x
        g = gcd(a, b)
        lines[(a // g, b // g, (a * x - b * t) // g)] += 1
    m = len(points)
    L = max(l for l in range(2, m + 1) if l * (l - 1) // 2 <= max(lines.values()))
    total = 0
    for p in range(5, 257):
        if any(p % d == 0 for d in range(2, p) if d * d <= p):
            continue
        k = max(
            max(Counter((x - v * t) % p for t, x in points).values()) for v in range(p)
        )
        total += k * (k - 1) * max(0, k - L)
    require(0 < total <= 8 * m * (m - 1) * (m - 2))
    print("Determinant count passed for 17 points and all primes from 5 to 256.")


if __name__ == "__main__":
    determinant_control()
    moment_control()
    gaps()
    print(
        root_control(),
        "root-set cases passed. Signed moments and exponent checks passed.",
    )
    cubic_and_lift_controls()

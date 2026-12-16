"""Exact controls for height.md and capacity.md. Run from this directory with python3 -B check.py."""

from collections import defaultdict
from fractions import Fraction
from math import comb


def accumulate(target, source, scalar=1):
    for key, value in source.items():
        target[key] += scalar * value
        if not target[key]:
            del target[key]


def product(left, right, cap):
    result = defaultdict(int)
    for (i, l), value in left.items():
        for (j, k), other in right.items():
            if i + j <= cap:
                result[i + j, l + k] += value * other
    return result


def curve(d, b, c):
    # Exponent pairs are powers of s and w.
    result = defaultdict(int)
    for k, sign in [(d, 1), (0, 1), (b, -1), (c, -1)]:
        term = {(0, 0): 1}
        for length, variable in [(k, 0), (d - k, 1)]:
            for i in range(length):
                term = product(term, {(0, variable): 1, (1, 0): -i}, d)
        accumulate(result, term, sign)
    return result


def synthetic(polynomial, cap, analytic):
    # Divide by w-1 or w-(1+u), discard the scalar remainder.
    quotient = defaultdict(int)
    for (i, l), value in polynomial.items():
        for h in range(l):
            for j in range(min(l - 1 - h, cap - i) + 1 if analytic else 1):
                quotient[i + j, h] += value * comb(l - 1 - h, j)
    return quotient


def remainder(polynomial, divisor, d, cap):
    for l in range(2 * d - 2, d - 1, -1):
        for i in range(cap + 1):
            value = polynomial.get((i, l), 0)
            if value:
                accumulate(polynomial, product({(i, l - d): 1}, divisor, cap), -value)
    return polynomial


def compose(g, mu, cap):
    # Exact substitution s = mu(u) by Horner.
    result = defaultdict(int)
    for i in range(max(i for i, _ in g), -1, -1):
        result = product(result, mu, cap)
        accumulate(result, {(0, k): x for (j, k), x in g.items() if j == i})
    return result


def inverse(g, cap, K):
    mu = {}
    for j in range(1, cap + 1):
        polynomial = compose(g, mu, j)
        error = sum(comb(l, j - i) * value for (i, l), value in polynomial.items())
        mu[j, 0] = Fraction(error, K)
    return mu


def independent_modulo(vectors, p):
    pivots = {}
    for vector in vectors:
        row = {key: value % p for key, value in vector.items() if value % p}
        while row:
            key = max(row)
            if key not in pivots:
                unit = pow(row[key], -1, p)
                pivots[key] = {k: (unit * v) % p for k, v in row.items()}
                break
            factor = row[key]
            for k, v in pivots[key].items():
                row[k] = (row.get(k, 0) - factor * v) % p
                if not row[k]:
                    del row[k]
        else:
            return False
    return True


def check_shape(d, b, c, cap):
    a = d - b
    K, m = a * b + c * (d - c), a - c
    g = curve(d, b, c)
    E = synthetic(g, d, False)
    mu = inverse(g, cap, K)
    assert mu[1, 0] == Fraction(-m, K)
    specialized = compose(g, mu, cap)
    quotient = synthetic(specialized, cap, True)
    accumulate(specialized, product(quotient, {(0, 1): 1, (0, 0): -1, (1, 0): -1}, cap), -1)
    assert not any(specialized.values())
    # Compute C analytically using the inverse and synthetic division.
    C = [defaultdict(int) for _ in range(cap + 1)]
    for q in range(cap + 1):
        for (j, l), value in quotient.items():
            if value:
                assert q <= j
                C[j][q, l] = value
                assert abs(value) * K**j * (16 * d**2) ** q <= 5 * (512 * d**3) ** j
        quotient = product(quotient, mu, cap)
    # Compute T independently in the integral quotient by G.
    vectors = []
    term = {(0, 0): 1}
    for j in range(cap + 1):
        term = remainder(product(term, E, cap), g, d, cap)
        residual = defaultdict(int)
        for (i, l), value in term.items():
            if i <= j and value:
                residual[j - i, l] = value
        vectors.append(dict(residual))
        assert residual[j, d - 1] == (-m) ** j
        for k in range(j, -1, -1):
            scalar = Fraction(residual.get((k, d - 1), 0), C[k][k, d - 1])
            if k == j:
                assert scalar == K**j
            accumulate(residual, C[k], -scalar)
        assert not residual, (d, b, c, j, residual)
    primes = (2, 3, 5, 7)
    for p in primes:
        assert independent_modulo(vectors, p) == (m % p != 0 or K % p != 0)
    return len(primes)


def check_capacity():
    # Search all t, M and maximal L from the parameter test in capacity.md.
    tested = 0
    for f in range(3, 15):
        g = (f - 1) * (f - 2) // 2
        optimum, unassisted = None, None
        for R in range(2 * (g + f) + 1):
            N = comb(R + 2, 2) - (comb(R + 2 - f, 2) if R >= f else 0)
            for t in range((N - 1) // (f - 1) + 1):
                upper = N - 1 - (f - 1) * t
                for M in range(max(0, f * (R - t) + 1), upper + 1):
                    gain = f * (t - R) + M
                    assert gain > 0
                    assert gain * (f - 1) <= f * R - M
                    L = 1 + (gain - 1) // (f * (f - 2))
                    cost = Fraction(f * R, L)
                    if optimum is None or cost < optimum:
                        optimum = cost
                    if M == 0 and (unassisted is None or cost < unassisted):
                        unassisted = cost
                    tested += 1
        assert optimum == f * (g + 1)
        if f >= 4:
            assert unassisted == f * (g + f - 1)
    return tested


def main():
    # Full D for small spans, truncated orders above that.
    shapes = 0
    identities = 0
    saturations = 0
    for d in range(3, 10):
        for b in range(1, d):
            for c in range(1, min(b + 1, d - b)):
                cap = d**2 if d <= 4 else 8
                saturations += check_shape(d, b, c, cap)
                shapes += 1
                identities += cap + 1
    for d in range(3, 301):
        D, L = d**2, 512 * d**3
        assert D * (D + 1) > d * (d - 1) * (D + 1)
        assert 10 * (D + 1) + 1 < L
        assert 5 * d * (D + 1) ** 2 + 1 <= d**8
        assert 50 * (D + 1) ** 2 * d * 3**d <= d ** (2 * d * (d - 1) + 8 * d)
        assert 3 * D + 4 * (D + 1) <= 3 * d * D
        t, v = Fraction(1, 256 * d**4), Fraction(1, 16 * d**2)
        assert 4 * (d**2 * t / ((1 - d**2 * t) * (1 - d * v)) + (d * v)**2 / (1 - d * v)) < v
    # Retain actual rows and the designated near misses.
    for n in (19, 52, 63, 627):
        hits = []
        row = [comb(n, i) for i in range(n // 2 + 1)]
        seen = set()
        for j, value in enumerate(row):
            for i in range(j + 1):
                pair = value + row[i]
                if pair in seen:
                    hits.append(pair)
                seen.add(pair)
        assert len(hits) == int(n in (19, 52))
    print(f"{check_capacity()} capacity triples, {shapes} shapes, {identities} exact triangular identities, "
          f"{saturations} modular rank checks, constants through d=300, "
          "row controls 19/52/63/627 passed")


if __name__ == "__main__":
    main()

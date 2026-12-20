"""Positive and negative controls for the extracted common-center lemma."""

from fractions import Fraction
from math import gcd, perm


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def check(numerators):
    primes = (11, 13, 17, 19, 23, 29, 31, 37)
    lifts = range(-4, 7)
    a, cutoff, k = 2, 4, 1
    require(0 < a < min(primes), "bad denominator")
    require(max(lifts) - min(lifts) < min(primes) ** (k + 1), "diameter")
    require(2 * k * len(primes) <= cutoff**2, "overlap threshold")
    residues = {
        p: h * pow(a, -1, p) % p for p, h in zip(primes, numerators, strict=True)
    }
    counts = [sum((z - a * t) % p == 0 for p, t in residues.items()) for z in lifts]
    require(sum(counts) == 8, "expected one match per prime")
    # Moment inequality for n = 2 and lo = 2.
    gap = sum(perm(r, 3) - cutoff * perm(r, 2) for r in counts)
    # Check every reduced center allowed by H = 6 and the denominator bound.
    centers = {
        Fraction(h, m): sum((h - m * t) % p == 0 for p, t in residues.items())
        for h in range(-6, 7)
        for m in (1, 2)
        if gcd(h, m) == 1
    }
    return gap, {q: n for q, n in centers.items() if n >= cutoff}


if __name__ == "__main__":
    good = check([3] * 7 + [-3])
    bad = check(range(-4, 4))
    require(good == (42, {Fraction(3, 2): 7}), "concentrated case")
    require(bad == (0, {}), "spread case")
    print(
        "Eight matches in each test. Moment gaps 42 and 0. Only the first has a qualifying center, 3/2."
    )

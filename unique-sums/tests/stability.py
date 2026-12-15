"""Exact controls for the loss of information in modular smoothing."""
from collections import Counter
from fractions import Fraction
from itertools import product


def audit(letters, width):
    n = len(letters)
    assert len(set(letters)) == n and min(letters) == 0
    assert width / 24 < max(letters) <= width
    assert 2 * sum(letters) <= n * width
    m = Counter(a - b for a, b in product(letters, repeat=2))
    rows = Counter(a + b - c - d for a, b, c, d in product(letters, repeat=4))
    assert rows[0] > 2*n*n-n
    failures = []
    tested = 0
    for q in range(1, 2*width+1):
        terms = [t for t in rows if t % q == 0]
        energy = sum(rows[t] for t in terms)
        v0 = sum(m[t] for t in terms)
        classes = Counter(t % q for t in (a-b for a, b in product(letters, repeat=2)))
        assert energy == sum(v*v for v in classes.values())
        assert classes[0] == v0
        # Sufficient for (7) for all L, using kappa <= 2/3 and b_* >= kappa.
        assert q*energy <= 3*width*n+q*(n*n+2*n*v0)
        for k in range(1, n**3//3+1):
            length = k*q

            def kernel(t):
                return max(2*length-abs(t), 0)**3-4*max(length-abs(t), 0)**3

            lhs = q*sum(rows[t]*kernel(t) for t in terms)
            rhs = 12*n*length**4+2*n*q*sum(m[t]*kernel(t) for t in terms)
            tested += 1
            if lhs > rhs:
                failures.append((q, k))
    # Larger moduli have only the zero term. Larger k have K <= 2/(3L).
    assert rows[0] <= min(3*n*n, 2*n*n+3*n)
    return rows[0], tested, failures


def main():
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    # Q(0) <= 3n² alone is insufficient at L=q>2N. This example exposes the gap.
    bad = (0, 1, 2, 3, 5)
    q0 = sum(a+b == c+d for a, b, c, d in product(bad, repeat=4))
    assert 2*len(bad)**2+3*len(bad) < q0 == 73 <= 3*len(bad)**2
    # Check the worst exponents in (C), including the constant branch of max.
    for k in (2, 3, 4):
        for a in (0, Fraction(5, 2)):
            power = (k == 2) + (k-Fraction(1, 2))*max(0, 1+(Fraction(1, 64)-a)/k)
            assert power-(4-a) <= -Fraction(1, 6)
    assert 128*(Fraction(1, 6)-Fraction(1, 32)) >= 17
    for letters, expected in [((0, 12, 13, 22, 26), (49, 0)),
                              ((0, 1, 2, 8, 9), (65, 60))]:
        zero, tested, failures = audit(letters, 36)
        assert (zero, len(failures)) == expected and tested == 2952
        if failures:
            assert (1, 3) in failures
        print(f"{letters}, Q(0)={zero} against 45, scalar pass, "
              f"{len(failures)} of {tested} smoothed tests fail")


if __name__ == "__main__":
    main()

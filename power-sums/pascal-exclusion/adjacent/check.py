"""Exact small controls for adjacent.md and height.md, using only the stdlib."""

from math import comb, factorial, lcm, prod


def det(a):
    """Fraction-free elimination on a fresh square matrix."""
    n = len(a)
    sign = prev = 1
    for i in range(n-1):
        j = next((j for j in range(i, n) if a[j][i]), None)
        if j is None:
            return 0
        if i != j:
            a[i], a[j] = a[j], a[i]
            sign *= -1
        for j in range(i+1, n):
            for k in range(i+1, n):
                v = a[i][i] * a[j][k] - a[i][k] * a[j][i]
                q, r = divmod(v, prev)
                assert r == 0
                a[j][k] = q
        prev = a[i][i]
    return sign * a[-1][-1]


def coeff(d, i, r):
    """[T^r] W_d^i via Lagrange inversion."""
    if r <= 0:
        return int(r == 0)
    return i * comb(d*r+i, r) // (d*r+i)


def matrix(d, k, s):
    return [[coeff(d, i, r-h) for h in range(s) for i in range(k+1)]
            for r in range(s*(k+1))]


def determinants():
    good = bad = 0
    for k in range(1, 6):
        for s in range(2, 6):
            for d in (k+1, k+2, 14, 63, 128):
                assert det(matrix(d, k, s)) != 0
                good += 1
            # T W_d^d = W_d - 1 already lies in the box.
            assert det(matrix(k, k, s)) == 0
            bad += 1
    for h in range(11):
        # The specialization a=1 scaled by 2^(i+j+2) has Catalan entries.
        assert det([[comb(2*r, r)//(r+1) for r in range(i+1, i+h+2)]
                    for i in range(h+1)]) == 1
    print(good, 'nonzero Taylor determinants,', bad, 'singular controls, 11 Catalan matrices')


def shifted(B, h, d):
    """Coefficients of B^d ((u+h)/B)_d, low degree first."""
    p = [1]
    for i in range(d):
        p = [x + (h-B*i)*y for x, y in zip([0]+p, p+[0])]
    return p


def jets():
    tests = 0
    for d in range(3, 23):
        a, eps = d-1, (-1)**(d-1)
        z4 = 4*(a+eps)//(1-3*eps)
        for B, h, l in [(4, z4, 4*(a-1)-z4), (4, -7, 2*d+1),
                        (1, a//2, a//3), (1, a-2, 3*a-4)]:
            X, Y, Z = shifted(B, h, d), shifted(B, l, d), shifted(B, l, a)
            D = lcm(*range(1, d+1))
            E = B**d
            if B == 4:
                E *= 2**(d-d.bit_count())  # Legendre's formula
            for i in range(d+1):
                for j in range(d-i+1):
                    value = (j == 0)*X[i] + (i == 0)*Y[j]
                    if i <= 1 and j <= a:
                        value -= 2*(h if i == 0 else 1)*Z[j]
                    assert (value * E * D**(i+j+1)) % (B**d * factorial(d)) == 0
                    tests += 1
    print(tests, 'normalized coefficients satisfy the claimed denominator bound')


def falling(x, d):
    return prod(x-i for i in range(d))


def F(x, y, d):
    return falling(x, d) - (2*x-y+d-1)*falling(y, d-1)


def rows():
    tests = 0
    hits = []
    for n in range(6, 121):
        b = [comb(n, j) for j in range(n//2+1)]
        for j in range(3, len(b)):
            for d in range(3, j+1):
                a, eps = d-1, (-1)**(d-1)
                hit = b[j-d]+b[j] == 2*b[j-1]
                assert (F(j, n-j+d, d) == 0) == hit
                assert F(j, a-j, d) == (1-3*eps)*falling(j, d)
                assert F(j, a-1-j, d) == ((1-3*eps)*j-a-eps)*falling(j, a)
                if hit:
                    hits.append((n, j, d))
                tests += 1
    assert hits == [(19, 7, 3)]
    assert comb(52, 16)+comb(52, 21) == comb(52, 19)+comb(52, 20)
    assert F(26, 63-26+3, 3) == -6240
    assert F(222, 627-222+3, 3) == 4483512
    print(tests, 'row triples checked, adjacent hits', hits, 'and both near misses rejected')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O to enable assertions")
    determinants()
    jets()
    rows()

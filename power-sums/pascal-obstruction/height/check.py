"""Exact controls for height/README.md. Python standard library only."""
from fractions import Fraction as Q
from math import gcd, lcm, prod, comb


def ff(z, k):
    return prod(z - i for i in range(k))


def terms(d, b, c):
    return [(0, 1), (b, -1), (c, -1), (d, 1)]


def curve(d, b, c, x, y):
    return sum(w*ff(x, q)*ff(y, d-q) for q, w in terms(d, b, c))


def diagonal_and_collision():
    nident = nrational = 0
    for d in range(3, 23):
        for b in range(1, d):
            for c in range(1, min(b, d-b-1)+1):
                u = sum(w*(-1)**(d-q) for q, w in terms(d, b, c))
                v = sum(w*(-1)**(d-q)*(1-q) for q, w in terms(d, b, c))
                assert u or v
                for x in (d+8, -5, Q(3, 4)):
                    assert curve(d, b, c, x, d-1-x) == u*ff(x, d)
                    assert curve(d, b, c, x, d-2-x) == (u*x+v)*ff(x, d-1)
                    nident += 2
                if u:
                    z = Q(-v, u)
                    assert 4 % z.denominator == 0
                    assert curve(d, b, c, z, d-2-z) == 0
                    nrational += z.denominator > 1
    for n, j, d, b, c in ((19, 7, 3, 1, 1), (52, 21, 5, 2, 1)):
        assert comb(n, j-d)+comb(n, j) == comb(n, j-b)+comb(n, j-c)
        assert curve(d, b, c, j, n-j+d) == 0
    print("diagonal identities", nident, "nonintegral roots", nrational)


def poly_product(series, k, r):
    out = [1] + [0]*(r-1)
    for j in range(k):
        temp = [0]*r
        for i, z in enumerate(series[:r]):
            if i == 0:
                z -= j
            if z:
                for t in range(r-i):
                    temp[t+i] += out[t]*z
        out = temp
    return out


def curve_jet(d, b, c, x, y, r):
    out = [0]*r
    for q, w in terms(d, b, c):
        u = poly_product(x, q, r)
        v = poly_product(y, d-q, r)
        for i in range(r):
            out[i] += w*sum(u[t]*v[i-t] for t in range(i+1))
    return out


def local_checks():
    # Compute a smooth branch through order s-1, then take the primitive H
    # obtained by clearing the branch's denominators. Test p^s divisibility
    # of the product over the localized roots only, including repeated roots
    # modulo p. Test one order higher as a negative control.
    s = 6
    total = negatives = distributed = 0
    for d, b, c in [(9, 3, 2), (14, 6, 4), (17, 1, 1), (24, 7, 2)]:
        a = d-b
        for h in (0, 1, b, d-2, d//2):
            for ell in (0, 1, a-1):
                fx = curve_jet(d, b, c, [h, 1], [ell], 2)[1]
                assert fx
                root = [h]
                for t in range(1, s):
                    v = curve_jet(d, b, c, root, [ell, 1], t+1)[t]
                    root.append(Q(-v, fx))
                assert not any(curve_jet(d, b, c, root, [ell, 1], s))
                den = lcm(*(z.denominator for z in root))
                coeff = [int(den*z) for z in root]
                assert gcd(den, *coeff) == 1
                for p in (2, 3, 5, 7, 11, 13):
                    for y in range(ell % p, a, p):
                        if y == ell:
                            continue
                        z = sum(v*(y-ell)**i for i, v in enumerate(coeff))
                        vals = [den*x-z for x in range(h % p, d, p)]
                        assert prod(vals) % p**s == 0
                        total += 1
                        negatives += prod(vals) % p**(s+1) != 0
                        distributed += all(v % p**s for v in vals)
    assert negatives and distributed
    print("localized products", total, "fail one order higher", negatives,
          "no single factor suffices", distributed)


def thin_checks():
    # Use c=a-2, a even. On the central antidiagonal both residuals
    # vanish. The Hensel-localized list includes a reflected residual root,
    # which can coincide with a block root.
    shifts = repeated = invalid = 0
    for p in (7, 11, 13):
        for a in (4, 6):
            d = 8*p+3
            b, c = d-a, a-2
            for h in range(c, b):
                ell = d-1-h
                if not (a <= ell < d-c):
                    continue
                assert curve(d, b, c, h, ell) == 0
                for y in range(ell % p, d-c, p):
                    assert ff(d-1-y-b, a) == ff(y, a)
                    roots = list(range(h % p, b, p)) + [d-1-y]
                    for x in roots:
                        assert curve(d, b, c, x, y) == 0
                    shifts += 1
                    repeated += len(set(roots)) < len(roots)
                    jet = poly_product([h-b, 1], a, 2)
                    if jet[1] % p == 0:
                        # One must exclude primes at which the residual
                        # derivative is not a unit before using this list.
                        invalid += 1
                        continue
                    r = len(roots)
                    vals = curve_jet(d, b, c, [h, 1], [y], r+1)
                    assert all(v % p == 0 for v in vals[:r]) and vals[r] % p
    assert repeated and invalid
    print("thin shifts", shifts, "repeated roots", repeated,
          "nonunit derivative discarded", invalid)


def runge_index_check():
    # t^i w^j becomes x^j y^(J-i-j), not x^j y^(i-j).
    tested = 0
    for deg in range(1, 19):
        order = deg*deg+1
        indices = [(i, j) for j in range(deg) for i in range(order-j+1)]
        size = deg*(order+1)-deg*(deg-1)//2
        assert size == len(indices) > (deg-1)*(order+1)
        assert len({(j, order-i-j) for i, j in indices}) == size
        assert all(order-i-j >= 0 for i, j in indices)
        tested += size
    print("Runge monomial indices", tested)


if __name__ == "__main__":
    diagonal_and_collision()
    local_checks()
    thin_checks()
    runge_index_check()

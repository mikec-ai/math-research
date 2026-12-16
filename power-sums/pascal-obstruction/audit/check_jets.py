"""Modular rank certificates for two extreme jet allocations on adjacent curves."""

from math import isqrt, prod


def split_prime(d):
    # The first prime at which every direction at infinity splits simply.
    for p in range(d + 1, 5000):
        if all(p % m for m in range(2, isqrt(p) + 1)):
            roots = [x for x in range(p) if (pow(x, d, p) - 2*x + 1) % p == 0]
            if len(roots) == d:
                return p, sorted(set(roots) - {1})
    raise ValueError(d)


def mul(a, b, length, p):
    c = [0] * length
    for i, x in enumerate(a):
        if x:
            for j in range(min(len(b), length - i)):
                c[i+j] += x * b[j]
    return [x % p for x in c]


def falling(x, z, d, p):
    a = [1]
    for i in range(d):
        a = mul(a, [u - i*v for u, v in zip(x, z)], len(x), p)
    return a


def residual(x, y, z, d, p):
    a = falling(x, z, d, p)
    b = falling(y, z, d, p)
    c = mul(x, falling(y, z, d-1, p), len(x), p)
    return [(u + v - 2*w) % p for u, v, w in zip(a, b, c)]


def jets(d, r, p, initial, length):
    # Solve for x(t) on the affine chart (y,z)=(t,1) or (1,t).
    infinity = initial != 0
    y, z = ([1, 0], [0, 1]) if infinity else ([0, 1], [1, 0])
    deriv = d * initial**(d-1) - 2 if infinity else prod(range(1-d, 0))
    inv = pow(deriv, -1, p)
    x = [initial]
    for j in range(1, length):
        x.append(0)
        coeff = residual(x, y, z, d, p)[j]
        x[j] = (-inv * coeff) % p
        y.append(0)
        z.append(0)
    assert not any(residual(x, y, z, d, p))

    # Basis x^i y^j z^(r-i-j), i < d, modulo the equation, monic in x.
    columns = []
    power = [1] + [0]*(length-1)
    for i in range(min(d, r + 1)):
        for j in range(r-i+1):
            shift = r-i-j if infinity else j
            columns.append(([0]*shift + power)[:length])
        power = mul(power, x, length, p)
    return list(zip(*columns))


def injective(rows, p):
    pivots = {}
    for row in rows:
        v = list(row)
        for j, a in enumerate(v):
            if a == 0:
                continue
            if j not in pivots:
                inv = pow(a, -1, p)
                pivots[j] = [(x * inv) % p for x in v]
                break
            for k in range(j, len(v)):
                v[k] = (v[k] - a * pivots[j][k]) % p
    return len(pivots) == len(rows[0])


def certificate(d, r):
    p, roots = split_prime(d)
    e = len(roots)
    dim = d*r + 1 - (d-1)*(d-2)//2
    real = (dim-1)//e
    assert injective(jets(d, r, p, 0, dim), p)
    rows = [v for a in roots for v in jets(d, r, p, a, real + 1)]
    assert injective(rows, p)
    return p, dim-1, real


def controls():
    def fall(x, m):
        return prod(range(x-m+1, x+1))

    for n, x, d, b, c, value in [(19, 7, 3, 1, 1, 0),
                                  (52, 21, 5, 2, 1, 0),
                                  (63, 26, 3, 1, 1, -6240)]:
        y = n - x + d
        f = fall(x, d) + fall(y, d) - sum(fall(x, i)*fall(y, d-i) for i in (b, c))
        assert f == value
        if b == c == 1:
            assert residual([x], [y], [1], d, 10009) == [value % 10009]


if __name__ == "__main__":
    controls()
    print("d r p finite infinity")
    for d in range(3, 7):
        r = (d-1)**2
        print(d, r, *certificate(d, r))

    print("d first_missing_order")
    for d in range(3, 16):
        dim = d * (d-1) // 2
        assert injective(jets(d, d-2, 1009, 1, dim), 1009)
        print(d, dim)

    for d in range(3, 13):
        for m in range(2, 6):
            dim = d * (d-1) // 2 + d * (m-1)
            assert injective(jets(d, d+m-3, 1009, 1, dim), 1009)
    print("40 larger-saving tests passed")

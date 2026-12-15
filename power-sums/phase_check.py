"""Exact finite checks of the cluster construction in phase-barrier.md."""
from fractions import Fraction


def cluster(q, k):
    assert q > 0 and (k-1) % q == 0
    e = Fraction(q, k)
    h = 1 + 6*e**2
    p = (h**6 - 1) / (12*e)
    x, y = p+e, (p-e)/h
    scale = k**11 * (k**2 + 6*q**2)
    roots = [scale*t for t in (1+x, 1-x, h*h+y, h*h-y)]
    assert all(t.denominator == 1 and (t-1) % q == 0 for t in roots)
    return tuple(map(int, roots))


if __name__ == '__main__':
    for modulus in range(1, 101):
        for width in (2, 10, 100, 1000):
            a, b, c, d = roots = cluster(modulus, 20*width*modulus + 1)
            assert a**3+b**3 == c**3+d**3
            assert len(set(roots)) == 4 and min(roots) > 0
            assert width*max(roots) < (width+1)*min(roots)
    print('400 exact clustered collisions checked')


def quintic(q, c):
    v = c*q+1
    u = v+12*q
    f = Fraction(u**4+u*u*v*v+v**4, 3)
    g = Fraction(q*q*(u*u-v*v), 4)
    a, b = u*(f+g), v*(f-g)
    x, y = q*u*v**3, q*v*u**3
    roots = a+x, b-y, a-x, b+y
    assert all(t.denominator == 1 and (t-1) % q == 0 for t in roots)
    return tuple(map(int, roots))


if __name__ == '__main__':
    for q in range(1, 301):
        a, b, c, d = roots = quintic(q, 1000)
        assert a**3+b**3 == c**3+d**3
        assert len(set(roots)) == 4 and min(roots) > 0
        assert 100*max(roots) < 102*min(roots)
    print('300 exact quintic clusters checked')


def shapes(q, c, count):
    from math import gcd
    v = c*q+1
    u = v+12*q
    a, b, h, k = quintic(q, c)
    A, B = (a+h)//2, (b+k)//2
    r, s, t = A*v+B*u, A*v-B*u, q*u*v
    modulus = 2*u*v*q
    seen = set()
    for l in range(100, 100+count):
        i, j = modulus*l+1, modulus*(l+1)+1
        assert gcd(i, j) == 1
        x, y = divmod(r*i*i+s*j*j, 2*v)
        z, w = divmod(r*i*i-s*j*j, 2*u)
        assert y == w == 0
        p, d = v*v*t*i*j, u*u*t*i*j
        a, b, h, k = roots = x+p, z-d, x-p, z+d
        assert a**3+b**3 == h**3+k**3
        assert a > h > k > b > 0 and all((n-1) % q == 0 for n in roots)
        assert u*u*(a-h) == v*v*(k-b)
        seen.add(tuple(n//gcd(*roots) for n in roots))
    assert len(seen) == count


if __name__ == '__main__':
    for q in range(1, 21):
        shapes(q, 1000, 100)
    print('2000 distinct-shape checks across 20 moduli passed')

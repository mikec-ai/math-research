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

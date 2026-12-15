"""Rational bounds for the spectral atom under hypothetical saturation."""
from fractions import Fraction as F
from itertools import product
from math import acos, sin, pi


def gram(weights):
    """Autocorrelate nonnegative integer weights with carry-free digits."""
    assert min(weights) >= 0 and sum(weights) > 0
    width = ((sum(weights)**2).bit_length() + 7) // 8
    def pack(row):
        return int.from_bytes(b''.join(x.to_bytes(width, 'little') for x in row), 'little')
    size = (2*len(weights)-1)*width
    raw = (pack(weights)*pack(reversed(weights))).to_bytes(size, 'little')
    return [int.from_bytes(raw[i:i+width], 'little') for i in range(0,size,width)]


def witness(n):
    # Floating point only chooses integers. Their properties are checked below.
    def mass(i):
        t = acos(1-2*i/n)
        return round(10**12 * (t - 0.00686*sin(2*t) - 0.00009*sin(4*t))/pi)
    cumulative = [mass(i) for i in range(n+1)]
    return [b-a for a,b in zip(cumulative, cumulative[1:])]


def certify(w, k):
    n = len(w)
    assert n % k == 0
    step = n // k
    c = gram(w)
    total = sum(w)**2
    assert sum(c) == total
    knots = [0] + c + [0]
    energy = F(n*sum(a*a+a*b+b*b for a,b in zip(knots, knots[1:])), 3*total**2)

    # Integral of piecewise linear q0 against hats at j/k.
    row = []
    for j in range(k):
        i = n+j*step
        area = sum(knots[i+r]*(step-abs(r)) for r in range(1-step,step))
        correction = knots[i-step]-2*knots[i]+knots[i+step]
        row.append(6*area + correction)
    base = 6*step*total
    v = [[row[abs(i-j)] for j in range(k)] for i in range(k)]
    v2 = [[sum(a*b for a,b in zip(r,s)) for s in v] for r in v]
    y0 = F(sum(map(sum,v)), k*base)
    l0 = F(sum(sum(a*b for a,b in zip(r,s)) for r,s in zip(v,v2)),base**3)
    err2 = sum((F(z,base**2)-y0**2/k)**2 for r in v2 for z in r)
    return energy,y0,l0,err2


def direct(w, k):
    """Independently integrate small witnesses by Simpson's rule on each cell."""
    n = len(w)
    q = [F(n*sum(w[j]*w[j+i] for j in range(n-i)), sum(w)**2) for i in range(n+1)]
    knots = q[:0:-1] + q

    def integrate(f):
        return sum((a*b + (a+c)*(b+d) + c*d) / (6*n)
                   for a,b,c,d in zip(knots, f, knots[1:], f[1:]))

    def test(j):
        return integrate([max(0, 1-abs(F(i*k, n)-j)) for i in range(-n,n+1)])

    e = integrate(knots)
    y = integrate([1-F(abs(i), n) for i in range(-n,n+1)])
    v = [[test(a-b) for b in range(k)] for a in range(k)]
    l0 = sum(v[a][b]*v[b][c]*v[c][a] for a,b,c in product(range(k),repeat=3))
    r2 = sum((sum(v[a][b]*v[b][c] for b in range(k)) - y*y/k)**2
             for a,c in product(range(k),repeat=2))
    return e,y,l0,r2


def cross_check():
    count = 0
    for n in range(1, 5):
        for k in range(1, n+1):
            if n % k:
                continue
            for w in product(range(3), repeat=n):
                if any(w):
                    assert direct(w, k) == certify(w, k)
                    count += 1
    assert count == 310
    print(count, 'witness and resolution choices checked by direct integration')


def atom_bounds():
    energy, y0, l0, err2 = certify(witness(65536), 64)
    lower = F('0.57463960')  # External lower endpoint, see packing-r4.md
    assert F(2) / F('3.480442306986064') > lower
    radius, distance, residual = map(F, ('0.00163','0.000666','0.0422'))
    assert 0 <= energy - lower < radius**2 < 6*distance**2
    assert err2 < residual**2
    assert F('0.595957') < y0 < F('0.595958')
    assert l0 > F('0.218846')
    print('energy, y0, L0, residual squared', *map(float, (energy,y0,l0,err2)))

    # A(y) = c + m*y majorizes the denominator in the atom bound.
    m = 2 - 6*y0**2/energy
    c = 2*(3*y0**3 + 3*residual*radius - l0)/energy
    left, right = y0-distance, y0+distance
    assert 0 < left < right < 1
    for y in (left, right):
        assert c+m*y > 0 and 2*c + m*(1+y) > 0
    assert (1-right)/4 > F('0.1008')
    upper = (1-(1-right)**2/(c+m*right))/2
    assert upper < F('0.3108')
    # A proposed stronger lower endpoint is beyond this certificate.
    assert (1-right)/4 < F('0.101')
    print('Certified range for the conditional atom mass: 0.1008 < p < 0.3108')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O so that all assertions are active.")
    assert gram([1, 2, 3]) == [3, 8, 14, 8, 3]
    # Uniform density has energy 2/3 and E(1-|x-y|)=2/3 at all resolutions.
    for n,k in ((1,1), (8,2), (8,8)):
        e,y,_,_ = certify([1]*n,k)
        assert e == y == F(2,3)
    cross_check()
    atom_bounds()

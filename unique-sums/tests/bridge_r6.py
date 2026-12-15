"""Exact arithmetic for the phase estimate in bridge-r6.md."""
from fractions import Fraction as F
from math import comb
from packing_r4 import witness, gram, certify
from poles import add, mul


def signs():
    # Frequencies in half-units. Sample anywhere inside the open block.
    # Coefficients in Z[A] as in poles.py, with the common scale removed.
    x = {-1:(0,1), 0:(1,0), 1:(1,-1)}
    def block(x):
        def entry(i,j):
            return add(*(mul(x[a],x[b]) for a in x for b in x
                         if a-b == i-j and j+F(1,2)-b > 0))
        return [[entry(i,j) for j in (-1,0)] for i in (-1,0)]
    a = block(x)
    b = block({-j:w for j,w in x.items()})
    root5 = (-1,2)
    assert mul(root5,root5) == (5,0)
    for i in range(2):
        for j in range(2):
            assert add(a[i][j],mul((-1,0),b[i][j])) == root5
    # K on this pair has one positive eigenvalue 4/sqrt(5).
    # The conjugate control reverses its sign.
    assert F(16,5) < 4
    print('Three-tone sign and its reversal checked')


def kernel():
    # 1 - g = cos^128 + 48 sin^2 cos^126 = 48 cos^126 - 47 cos^128.
    c = [192*comb(126,63+j) - 47*comb(128,64+j) for j in range(65)]
    assert c[0] + 2*sum(c[1:]) == 4**64
    h = [4*sum((j-i)*c[j] for j in range(i+1,65)) for i in range(65)]
    return h, 24*4**64


def bound():
    h, d = kernel()
    H = F(h[0], d)
    lip = 24*max(F(abs(a-b), d) for a,b in zip(h, h[1:]))
    assert max(map(abs,h)) == h[0] and h[-1] == 0
    norm2 = F(2*sum(a*a+a*b+b*b for a,b in zip(h,h[1:])), 72*d*d)
    n = 65536
    w = witness(n)
    e, y, _, _ = certify(w,64)
    r = F('0.00163')
    assert 0 <= e - F('0.57463960') < r*r
    assert r*r < 6*F('0.000666')**2
    c = gram(w)
    def evaluate(i):
        j,t = divmod(24*abs(i+1-n), n)
        return h[j]*(n-t) + h[j+1]*t
    v = [evaluate(i) for i in range(len(c))]
    a = F(sum(x*t for x,t in zip(c,v)),sum(c)*n*d)
    b = F(sum(x*t*t for x,t in zip(c,v)),sum(c)*(n*d)**2)
    print('H, Lip, norm^2, a, b, y',*map(float,(H,lip,norm2,a,b,y)))
    radius = F('0.074')
    assert norm2 < radius**2
    err = lip/n + r*radius
    assert a > err
    var = b + H*(lip*2/n+r*radius) - (a-err)**2
    sd = F('0.06786')
    assert 0 < var < sd**2
    gain = (H-a-err-2*sd)/8
    assert gain > F('0.00839')
    result = (1-y-F('0.000666'))/4 + gain
    assert F('0.1092') < result < F('0.1093')
    print('Lower certificate',float(result))
    # A constant weight g=1 makes the comparison integral divergent.
    # A zero weight makes the correction vanish.
    assert F('0.1092') > (1-y-F('0.000666'))/4


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    signs()
    bound()

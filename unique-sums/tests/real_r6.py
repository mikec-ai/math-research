"""Rational checks for real-r6.md. Run with python3 -B and assertions."""
from fractions import Fraction as F
from packing_r4 import certify, gram, witness


def hs_and_compression(w, k):
    """Squared Hilbert-Schmidt norms of R0 and V = P R0 P."""
    n = len(w)
    assert n % k == 0
    total = sum(w)**2
    c = gram(w)
    h = n//k
    right = c[n-1:] + [0]
    hs = F(sum(4*(n-j)*(a*a+a*b+b*b) - (a*a+2*a*b+3*b*b)
               for j,(a,b) in enumerate(zip(right,right[1:]))), 6*total**2)
    # Each entry is a triangular test as in packing_r4.certify.
    knots = [0] + c + [0]
    def entry(i):
        area = sum(knots[i+r]*(h-abs(r)) for r in range(1-h,h))
        return F(6*area + knots[i-h] - 2*knots[i] + knots[i+h], 6*h*total)
    vs = sum((k if j == 0 else 2*(k-j))*entry(n+h*j)**2 for j in range(k))
    return hs,vs


def main():
    # Three-tone control. The real part of each phase-adjusted vector
    # is in the 4/5 eigenspace and its C-quadratic form is 2/3.
    r = F(1,2)
    eigenvalue = 2-(F(8,5)-F(2,5))
    d = r*(1-F(2,3)/eigenvalue)
    assert d == F(1,12)
    assert r/eigenvalue == F(3,2)*(r-d) < F(3,2)*r
    # Loss in the phase-adjusted estimate.
    R = 400
    m = F('.19')
    assert F(2,5)*F('.4792') > m
    assert F('.15')**4 > F('.575')/(3*R)
    assert (1-m)/m < F('2.1')**2 and 2/m < F('3.3')**2
    assert 1-F('.15')*(F('2.1')+F('3.3')) == m
    assert F('.4792')*R*m/(51*(R+1)**2) > F('.000004')
    # Uniform profile: q(t) = 1 - |t| on [-1,1].
    for n in (1,3,8):
        assert hs_and_compression([1]*n,1) == (F(1,2), F(4,9))
    w = witness(65536)
    hs,vs = hs_and_compression(w,64)
    energy,y0,l0,_ = certify(w,64)
    radius,lower = F('.00163'),F('.57463960')
    assert 0 <= energy-lower < radius**2
    assert radius**2 < 6*F('.000666')**2
    assert F('.595957') < y0 < F('.595958')
    assert l0 < F('.218847')
    assert 0 <= hs-vs < F('.00123') < F('.036')**2
    assert vs <= hs < F('.635')**2
    assert F('.635')+radius < F('.637')
    L = (F('.218847') + (F('1.5')*F('.635') + F('.036'))*F('.00123')
         + 3*radius*F('.637')**2)
    assert 2+2*L/lower < F('2.773')
    assert 1+y0-F('.000666') > F('1.59529')
    assert (1-y0-F('.000666'))/4 > F('.1008')
    # Two positive roots realize the exact first three scalar moments.
    assert l0 > F('.218846') and energy < F('.575')
    Lmin = F('.218846')-3*F('.596')**2*F('.000666')-3*F('.0422')*radius
    assert 2+2*Lmin/F('.575') > F('2.75')
    u,lo,hi = map(F,('.8','2.17','2.26'))
    assert 1+y0+F('.000666') < F('1.597')
    assert lo < (F('2.75')-F('1.597')/u)/(F('1.597')-1/u)
    assert hi > (F('2.773')-F('1.595')/u)/(F('1.595')-1/u)
    assert 4-(2-1/u)*hi-F('1.597')/u > 0
    assert (hi*u-1)*u/(lo-F('1.597')) < F('1.5')*(u-F('.01'))
    print("Squared norms of R0, V and difference", *map(float,(hs,vs,hs-vs)))
    a,b = F('3.2'), F('1.47')
    d = 2*a-F('1.5')
    c = 2*b+a*a-2*a*b*F('1.59529')+b*b*F('2.773')
    e = 2*b+(a+2*b)**2
    assert c/d < F('.85')
    assert (c+e*F('.8992'))/(d+e) < F('.894')
    # The same bound alone misses the next rounded thresholds.
    assert c/d > F('.849')
    assert (c+e*F('.8992'))/(d+e) > F('.893')
    print("Conditional upper bounds for s = 0 and general s", float(c/d),
          float((c+e*F('.8992'))/(d+e)))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O so that all assertions are active.")
    main()

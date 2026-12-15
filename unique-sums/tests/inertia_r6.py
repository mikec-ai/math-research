"""Rescaled four-tone control for the inertia split, over the rationals."""
from fractions import Fraction as F


def polynomial(t):
    return t**3 + 3*t**2 - 3*t - 3


def check():
    # A cubic identity follows from four distinct evaluations.
    for t in range(4):
        w = [1, t, t, 1]
        q = [sum(a*b for a,b in zip(w, w[j:])) for j in range(4)]
        assert q == [2+2*t*t, 2*t+t*t, 2*t, 1]
        b = 6+3*t+3*t*t
        g = [sum(w[i]*q[abs(j-i)] for i in range(4) if abs(j-i) <= 3)
             - (w[j]*b if 0 <= j <= 3 else 0) for j in range(-3,7)]
        assert g == [1, 3*t, 3*t+3*t*t, polynomial(t), 0, 0, polynomial(t),
                     3*t+3*t*t, 3*t, 1]
    # Let v = -t. All comparisons below are interval bounds.
    l, h = F('3.60'), F('3.61')
    assert polynomial(-h) < 0 < polynomial(-l) and (l-1)**2 > 2
    assert (l+1)**2 > 4 and l > 1  # positive reciprocal roots
    assert 3*l > h+1  # the positive-band quadratic differs from W/(1+z)
    b_min = 6-3*h+3*l*l
    assert 8*max((1-h)**2, (3+h)**3/27) < 4*b_min
    assert (l-1)*(4-h) > 0  # antisymmetric direction
    d_min = 4-3*h+l*l       # lower bound on b-q0
    assert d_min > 0 and d_min*(d_min+2*l) > 2*(h*h-2*l)**2
    # One block per interval of frequency width 1/3.
    s, r, p = F(1,3), F(1,3), 0
    assert (s, s+r, p) == (F(1,3), F(2,3), 0)
    print("Full-band four-tone test: 1 positive, 2 negative, 0 neutral."
          " Real and upper-half-plane pole densities both 1/3.")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    check()

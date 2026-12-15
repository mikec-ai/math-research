"""Exact integer certificate for the deficit boxes of sharp-grid.md."""
from functools import lru_cache
from fractions import Fraction as F


@lru_cache(None)
def lower_root(q, m):
    """Floor of 100 times the mth root of q/4000."""
    lo, hi = 0, 101
    while hi - lo > 1:
        mid = (lo+hi)//2
        if 4000 * mid**m <= q * 100**m:
            lo = mid
        else:
            hi = mid
    return lo


def margins():
    for q, cap in [(F('.31'), F('.555')), (F('.379'), F('.55'))]:
        if not (cap-F('.5'))**2 > F('.25')-F('.51')*q/(F('.02')+2*q):
            raise ArithmeticError('projection')
    if not (F('.555')**2 < F('.31') and F('.379')/F('.55') > F('.6')):
        raise ArithmeticError('collision budget')
    for h in (F('.49'), F('.50')):
        # Verify the smaller root e=h(4-sqrt(13)) and the slack branch.
        lo,hi = h*F('.39444'),h*F('.39445')
        def gap(e):
            return (h-2*e)*(h-e)-(3*e-h)*(h+e)/2
        if not (gap(lo)>0>gap(hi) and 3*hi-h<lo/2):
            raise ArithmeticError('product root')
    e=F('.193')
    if not F('.98')/e-4 < min((F('.245')+e/2)/(F('.49')-e),6*e-F('.02')):
        raise ArithmeticError('rare levels')


def check():
    margins()
    if not (40**2 * 2**17 > 4000 * 10000):
        raise ArithmeticError("small K")
    covered = old = 0
    smallest = 200
    # σ and τ lie in [i,i+1]/10000 and [j,j+1]/10000.
    for i in range(600):
        for j in range((600-i+1)//2):
            if i+2*j+3 < 40:
                continue
            covered += 1
            s,t = i+1,j+1
            u,v = 2*j,i+j
            left = 27*((4900-u-2*s)*u*u*t + (4900-v-2*t)*v*v*s)
            right = 10*10000*(400+2*(s+2*t))*s*t
            if left > right:
                old += 1
                continue
            b = min(350,u,v)
            total = lower_root(b,750//s)+lower_root(b,750//t)
            if total <= 100:
                raise ArithmeticError((i,j,total))
            smallest = min(smallest,total)
    print(covered, 'boxes checked,', old, 'by old grid. Minimum remaining sum', F(smallest,100))


if __name__ == '__main__':
    check()

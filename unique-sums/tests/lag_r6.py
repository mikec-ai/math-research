"""A finite fourth-moment separation test, with exact cosine coefficients."""
from fractions import Fraction as F


def product(a, b):
    """cos i cos j = (cos(i+j) + cos(i-j))/2 with a common angle."""
    c = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            h = F(x*y, 2)
            c[i+j] += h
            c[abs(i-j)] += h
    return c


def check():
    # cos(pi/8)^2 = (2+sqrt(2))/4.
    c = F(231,250)
    assert 4*c*c-2 > 0 and (4*c*c-2)**2 > 2
    p = [509,1000,945,859,749,625,496,371,258,164,91,41,12]
    a = product(product([-c,1],[1,-1]),product(p,p))
    assert len(a) == 27 and sum(a) == 0
    assert sum(x*(-1)**k for k,x in enumerate(a)) == -2*(1+c)*sum(
        x*(-1)**k for k,x in enumerate(p))**2
    norm = sum(abs(x) for x in a[1:])
    # Use kappa < 0.575, i.e. nonzero lag vector of norm < sqrt(0.075).
    error2 = F(3,40)*sum(x*x for x in a[1:] if x<0)
    margin = a[0]-norm/100
    assert margin > 0 and margin**2 > error2
    # Removing the DC zero would allow energy offsets in the periodic mixture.
    assert sum(product([-c,1],product(p,p))) > 0
    print("26 half-unit lags separate the spectrum with gap 1/8 by > 0.01")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    check()

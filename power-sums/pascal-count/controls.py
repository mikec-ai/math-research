"""Rational interval tests for the asymmetric estimate. Standard Python, no floating point."""
from fractions import Fraction as Q
from math import comb, prod


def falling(p, q, k):
    """q^k times the falling factorial of p/q."""
    return prod(p - j*q for j in range(k))


def bracket(fn, scale, d):
    # Bracket x, not X. The right endpoint stays away from the root at 1.
    lo = scale//2
    hi = scale - (scale + 12*d*d - 1)//(12*d*d)
    assert fn(lo) > 0 > fn(hi)
    while lo+1 < hi:
        mid = (lo+hi)//2
        if fn(mid) > 0:
            lo = mid
        else:
            hi = mid
    assert fn(lo) > 0 >= fn(hi)
    return Q(lo, scale), Q(hi, scale)


def poly_interval(terms, left, right):
    # Every x^i is monotone on this nonnegative interval.
    low, high = Q(0), Q(0)
    for coeff, i in terms:
        a, b = coeff*left**i, coeff*right**i
        low += min(a, b)
        high += max(a, b)
    return low, high


def exercise(d, b, c):
    # Large heights beyond the stated cutoff. We deliberately drop integrality
    # of X to find actual roots of the polynomial in asymmetric shapes.
    Y = 40001*d**14
    scale = 2**(2*Y.bit_length()+48)
    a = d-b
    def g(x):
        return scale**d + x**d - x**b*scale**a - x**c*scale**(d-c)
    def F(x):
        return (falling(Y*x, scale, d) + falling(Y, 1, d)*scale**d
                - falling(Y*x, scale, b)*falling(Y, 1, a)*scale**a
                - falling(Y*x, scale, c)*falling(Y, 1, d-c)*scale**(d-c))

    rho = bracket(g, scale, d)
    root = bracket(F, scale, d)
    assert rho[0] > Q(1,2) and 1-rho[1] >= Q(1,d*d)
    slope = poly_interval([(d,d-1),(-b,b-1),(-c,c-1)], *rho)
    assert slope[1] <= -Q(1,2*d*d)
    gq = poly_interval([(-comb(d,2),d-1),(-comb(d,2),0),
                        (comb(b,2),b-1),(comb(a,2),b),
                        (comb(c,2),c-1),(comb(d-c,2),c)], *rho)
    shifts = [-q/m for q in gq for m in slope]
    # Interval for X - rho*Y, including uncertainty at both endpoints.
    low = Y*(root[0]-rho[1])
    high = Y*(root[1]-rho[0])
    assert max(abs(low),abs(high)) <= 32*d**4
    assert max(abs(low-max(shifts)),abs(high-min(shifts)))*Y <= 4356*d**12
    # Negative control. Is the interval with opposite intercept sign disjoint?
    return (low+min(shifts))*Y > 10000*d**12 or (high+max(shifts))*Y < -10000*d**12


def main():
    if not __debug__:
        raise SystemExit("Run without -O to keep assertions enabled.")
    shapes = [(d,b,c) for d in range(3,14) for b in range(1,d)
              for c in range(1, min(b,d-b-1)+1)]
    shapes += [(d,b,c) for d in [16,32,64]
               for b,c in [(1,1),(d-2,1),(d//2,d//2-1),(d//2-1,d//2-1)]]
    wrong = sum(exercise(*s) for s in shapes)
    assert wrong > 0
    print(f"Exact real-root brackets validated the strip in {len(shapes)} shapes.")
    print(f"Reversing the intercept sign fails in {wrong} shapes.")
    print("X was allowed to be nonintegral. No new Pascal collision is claimed.")


if __name__ == "__main__":
    main()

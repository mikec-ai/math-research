"""A separate rational-center stress test of the localized product in ../height."""

from fractions import Fraction as Q
from math import comb, gcd, lcm, prod


def multiply(u, v, order):
    out = [0] * order
    for i, a in enumerate(u):
        for j in range(min(len(v), order - i)):
            out[i+j] += a*v[j]
    return out


def falling_coefficients(x, length, order):
    # Coefficients of (x+t)_length without denominators.
    out = [1]
    for i in range(length):
        out = multiply(out, [x.numerator-i*x.denominator, x.denominator], order)
    return out


def local_branch(d, sizes, h, ell, order):
    # Table of coefficients of den^d F(h+u,ell+v), up to an overall scale.
    den = h.denominator
    assert den == ell.denominator and 4 % den == 0
    table = [[0]*order for _ in range(order)]
    for length, sign in sizes:
        x = falling_coefficients(h, length, order)
        y = falling_coefficients(ell, d-length, order)
        for i, a in enumerate(x):
            for j, b in enumerate(y[:order-i]):
                table[i][j] += sign*a*b
    assert table[0][0] == 0
    assert table[1][0] != 0

    def substitute(root):
        # Evaluate the table with u=root(v) by Horner's rule.
        result = [0] * order
        for row in reversed(table):
            result = [a+b for a, b in zip(multiply(result, root, order), row)]
        return result

    root = [Q(0)] * order
    for i in range(1, order):
        root[i] = -Q(substitute(root)[i], table[1][0])
    assert not any(substitute(root))
    root[0] += h
    # Form the primitive polynomial H(x,y) = D*x - S(y).
    shifted = [sum(root[j]*comb(j, i)*(-ell)**(j-i) for j in range(i, order))
               for i in range(order)]
    scale = lcm(*(a.denominator for a in shifted))
    coeff = [int(a*scale) for a in shifted]
    assert gcd(scale, *coeff) == 1
    return scale, coeff


def test(d, b, c, order, counts):
    sizes = [(0, 1), (d, 1), (b, -1), (c, -1)]
    linear = sum((-1)**(d-i)*sign for i, sign in sizes)
    if not linear:
        return
    h = -Q(1) + Q(sum(i*(-1)**(d-i)*sign for i, sign in sizes), linear)
    if h.denominator == 1:
        return
    ell = d-2-h
    scale, coeff = local_branch(d, sizes, h, ell, order)
    counts["centers"] += 1
    for p in [3, 5, 7, 11, 13]:
        inv = pow(h.denominator, -1, p)
        residue = h.numerator*inv % p
        roots = range(residue, d, p)
        if not roots:
            continue
        for y in range(ell.numerator*inv % p, d-b, p):
            s = sum(a*y**i for i, a in enumerate(coeff))
            terms = [scale*x-s for x in roots]
            value = prod(terms)
            assert value % p**order == 0
            counts["shifts"] += 1
            counts["fails_next"] += value % p**(order+1) != 0
            counts["distributed"] += all(v % p**order for v in terms)
            counts["divides_scale"] += scale % p == 0


if __name__ == "__main__":
    # The additive shift in the root formula is -1. The other sign
    # gives the nonzero residual 1 in the smallest adjacent shape.
    def diagonal_three(x):
        y = 1-x
        return x*(x-1)*(x-2) + y*(y-1)*(y-2-2*x)

    assert diagonal_three(Q(-3, 2)) == 0
    assert diagonal_three(Q(1, 2)) == 1
    counts = dict(centers=0, shifts=0, fails_next=0, distributed=0, divides_scale=0)
    for d in range(3, 19):
        for b in range(1, d):
            for c in range(1, min(b, d-b-1)+1):
                test(d, b, c, 5, counts)
    assert all(counts.values())
    print(counts)

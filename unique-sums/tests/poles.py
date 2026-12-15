"""Finite arithmetic for poles.md. Integer pairs represent a+bA with A²=A+1."""
from fractions import Fraction as F


def add(*args):
    return tuple(map(sum,zip(*args)))


def mul(x,y):
    a,b = x
    c,d = y
    return (a*c+b*d, a*d+b*c+b*d)


def product(P,Q):
    R = {}
    for j,a in P.items():
        for k,b in Q.items():
            R[j+k] = add(R.get(j+k,(0,0)),mul(a,b))
    return {i:c for i,c in R.items() if c != (0,0)}


def value(P,z):
    v = (0,0)
    for j in range(max(P),-1,-1):
        v = add(mul(v,z),P.get(j,(0,0)))
    return v


def atom(step,diag,off):
    # One frequency band of width 1. A two-site chain occurs for each
    # lowest frequency in an interval of width 1-step, modulo endpoints.
    assert F(1,2) <= step <= 1 and off > 0
    return ((1-step)*((diag+off == 2)+(diag-off == 2))
            + (2*step-1)*(diag == 2))


def controls():
    A,one,C = (0,1),(1,0),(1,-1)
    X = {-1:A,0:one,1:C}
    U = product(X,{-j:a for j,a in X.items()})
    assert U == {0:(4,0),1:one,-1:one,2:(-1,0),-2:(-1,0)}
    U[0] = add(U[0],(-5,0))  # factor 2/5 outside
    R = product(U,X)
    assert all(abs(i)>1 for i in R)
    positive = {j:a for j,a in R.items() if j>0}
    assert positive == {2:(0,-1),3:(-1,1)}
    poly = {i+1:a for i,a in X.items()}
    roots = [(-1,0),mul(A,A)]
    assert all(value(poly,z) == (0,0) for z in roots)
    assert value(positive,roots[0]) != (0,0)
    assert value(positive,roots[1]) == (0,0)
    assert atom(F(1,2),F(8,5),F(2,5)) == F(1,2)
    # Narrower bandwidth. Two frequencies at ±3/10, scale squared 2/3.
    X = {-1:one,1:one}
    U = product(X,X)
    U[0] = add(U[0],(-3,0))
    assert product(U,X) == {-3:one,3:one}
    assert atom(F(3,5),F(4,3),F(2,3)) == F(2,5) > 0
    print("Two periodic residual checks. Full-band p=c=1/2, narrower p=2/5 but c=0.")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    controls()

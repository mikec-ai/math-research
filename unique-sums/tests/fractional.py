"""Exact tests of the fractional difference proposal on the positive triangular profile."""
from fractions import Fraction as F


def check(p,n):
    N = p**3
    q0 = 2*n*n-n
    a = F(n**4-q0,2*N-1)
    assert 0 <= a <= 2*n-2 < q0
    Q = [q0]+[a*(2*N-t)/(2*N) for t in range(1,2*N+1)]
    S = 2*sum(Q[1:N+1])
    assert S == a*(3*N-1)/2 and q0 + 2*sum(Q[1:]) == n**4
    m = [F(0)]+[q*n*(n-1)/S for q in Q[1:N+1]]+[F(0)]*N
    assert 2*sum(m) == n*(n-1)
    for t in range(1,2*N+1):
        assert 0 <= m[t] < 1
        assert (4*n-4)*m[t] <= Q[t] <= 2*n-2
        assert (2*N+t)*Q[t] <= 4*N*n
    assert all(0 < Q[t] < 4*n-4 for t in range(1,N+1))
    return n*n*n


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    for p,n in ((7,10),(11,17),(13,20),(17,26),(31,48)):
        assert check(p,n) <= 4*p**3
    print('Five triangular profiles satisfy the fractional gates. None permits an integral mask.')

"""Exact finite controls for the cubic-scale one-third example and peer corrections."""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, product


def counts(B):
    D = {x-y for x in B for y in B if x > y}
    Q = Counter(a+b-c-d for a,b,c,d in product(B, repeat=4))
    return D, Q


def replay(p, replacement):
    N = p**3
    m = 5*(N//15)
    D = (0,30,31,52,148,225,replacement,319)
    A = (0,m,3*m)
    B = A + tuple(5*d+1 for d in D)
    n = len(B)
    X, Q = counts(B)
    assert len(X) == n*(n-1)//2 and min(B) == 0 and N//24 < max(B) <= N
    assert 2*sum(B) <= n*N and 3*5*(max(D)-min(D)) < m
    extra = {t:v-4*n+4 for t,v in Q.items() if t in X and v != 4*n-4}
    if replacement == 294:
        assert min(extra) < m
        return
    assert extra == {m:2, 2*m:1}
    T = Counter(sum(r) for r in combinations_with_replacement(B,3))
    assert {s:k for s,k in T.items() if k>1} == {3*m:2}
    off = {t:v for t,v in Q.items() if t>0 and t not in X}
    assert max(off.values()) <= 2*n-2
    assert all((2*N+t)*v <= 4*N*n for t,v in off.items())
    print(f"p={p}, first excess={min(extra)} of span {max(B)}, outside peak={max(off.values())}")


def peer_checks():
    B = (0,7,8,37,62,142,249,251,292)
    X,Q = counts(B)
    def mean(N):
        L = N//4
        return Fraction(sum(Q[t]-4*len(B)+4 for t in X if t <= L),L)
    assert mean(max(B)) == Fraction(37,73) and mean(7**3) == Fraction(47,85)
    B = (0,1,4,16)
    assert len(set(map(sum, combinations_with_replacement(B,3)))) == 20
    X,_ = counts(B)
    X |= {-x for x in X}
    assert {(x,x-1) for x in X if x-1 in X} == {(-15,-16), (-3,-4), (4,3), (16,15)}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O")
    for p in (29,31,37,41):
        for replacement in (270,294):
            replay(p,replacement)
    peer_checks()

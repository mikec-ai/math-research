"""Exhaust the cut and translation in outside.md, with finite failure controls."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product


def hist(B):
    return Counter(a-b for a in B for b in B)


def check(B):
    w = hist(B)
    X, n = set(w), len(B)
    Q = Counter(a+b-c-d for a,b,c,d in product(B, repeat=4))
    h = max(v for t,v in Q.items() if t not in X)
    assert sum(Q[t] for t in X) == sum(w[x]*w[y] for x in X for y in X if x-y in X)
    for K in sorted({w[t] for t in X if t}):
        H = {t for t in X if t and w[t] >= K}
        mass = sum(w[t] for t in H)
        delta = Fraction(mass, n*n)
        def edges(U):
            return sum(a-b in H for a in U for b in U)
        def score(U):
            return Fraction(edges(U),len(U)) - delta*len(U)/2
        S = max((U for s in range(1,n+1) for U in combinations(B,s)), key=score)
        assert score(S) >= delta*n/2
        r = hist(S)
        t = max(H, key=lambda d: r[d])
        assert 4*r[t] >= delta*K
        z = B[0]
        while all(z+t-a in X for a in S):
            z += t
        assert all(z-a in X for a in S)
        A = {a for a in S if z+t-a in X}
        C = set(S)-A
        assert C and len(A) >= r[t]
        assert 2*sum(a-c in H for a in A for c in C) >= delta*len(A)*len(C)
        for c in C:
            assert K*sum(a-c in H for a in A) <= Q[z+t-c] <= h
        assert (delta*K)**2 <= 8*h
    return h <= 2*n-2, len(X) < n*(n-1)+1


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O")
    counts = Counter(check((0,)+tail) for n in range(2,7)
                     for tail in combinations(range(1,11),n-1))
    assert check((0,1,2)) == (True, True)
    assert check((0,1,2,3)) == (False, True)
    # In a cyclic subgroup every row lies on a difference, with zero outside cap.
    B = (0,3,6,9)
    D = {(a-b)%12 for a,b in product(B,repeat=2)}
    assert all((a+b-c-d)%12 in D for a,b,c,d in product(B,repeat=4))
    assert all((x+3)%12 in D for x in D)
    assert all(counts[k] for k in product((True,False),repeat=2))
    print(f"{sum(counts.values())} sets, {counts[True,True]} non-Sidon sets "
          "passing the outside cap, and a periodic obstruction checked")

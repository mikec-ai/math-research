"""Tests for the short-window obstruction. Python integers only."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
from math import comb


def check(B, N, L):
    n = len(B)
    D = {b-a for a,b in combinations(B,2)}
    assert len(D)==comb(n,2) and min(D)>0
    assert B[0]==0 and N//24 < B[-1]<=N and 2*sum(B)<=n*N
    P = Counter(a+b for a in B for b in B)
    def q(t):
        return sum(v*P[s-t] for s,v in P.items())
    small = sorted(t for t in D if t<=L)
    assert small and all(q(t)==4*n-4 for t in small)
    triples = {}
    for tri in combinations_with_replacement(B,3):
        s = sum(tri)
        if s in triples:
            a,b = triples[s],tri
            assert set(a).isdisjoint(b)
            t = min(abs(x-y) for x in a for y in b)
            assert L<t and 3*t<=N and q(t)>4*n-4
            return len(small),a,b
        triples[s] = tri
    raise AssertionError("Expected a collision")


# Hydrogen's finite witness. Check both off-difference inequalities directly.
B = [0,2,35,176,206,224,235,338]
N = 343
P = Counter(a+b for a in B for b in B)
D = {b-a for a,b in combinations(B,2)}
Q = Counter()
for s,v in P.items():
    for r,w in P.items():
        Q[s-r] += v*w
assert min(t for t in D if Q[t]>4*len(B)-4)==103
assert all(v<=2*len(B)-2 and (2*N+t)*v<=4*N*len(B)
           for t,v in Q.items() if t>0 and t not in D)
print("p=7, first excess at 103, both off-difference controls pass", check(B,N,102))

for p in [29,43,59,83,101,149,197]:
    M = p//2
    gaps = list(range(M//6+1,(M-1)//3+1))
    base = [2*p*i+i*i%p for i in range(p)]
    B = sorted([a*M for a in base]+[a*M+d for a,d in zip(base,gaps)])
    short, a,b = check(B,p**3,p*M)
    assert short == len(gaps)
    print(p,len(B),short,p*M,a,b)

from collections import Counter
from itertools import combinations, combinations_with_replacement, product
cases=checks=controls=0
for n in range(1,7):
    for A in combinations(range(15),n):
        triples=list(map(sum,combinations_with_replacement(A,3)))
        if len(triples)!=len(set(triples)): continue
        cases+=1
        m=Counter(x-y for x,y in product(A,repeat=2))
        Q=Counter(a+b-c-d for a,b,c,d in product(A, repeat=4))
        for q in range(1,9):
            counts=Counter(x%q for x in A)
            v=[sum(k*counts[(r+d)%q] for r,k in counts.items()) for d in range(q)]
            E=sum(k*k for k in v)
            assert E==sum(w for d,w in Q.items() if d%q==0)
            w={d:sum(counts[(a+s)%q]*counts[(b+s)%q] for s in range(q))
                          for a,b in product(A,repeat=2) for d in [b-a]}
            assert all(t==v[d%q] for d,t in w.items())
            for L in (q,2*q,3*q):
                # numerator, common denominator 6 L^4
                def K(t): return max(2*L-abs(t),0)**3-4*max(L-abs(t),0)**3
                M=6*L**4//q
                assert sum(K(t) for t in range(-2*L,2*L+1,q))==M
                T=sum(k*K(t) for t,k in Q.items() if t%q==0)
                U=sum(k*K(t) for t,k in m.items() if t%q==0)
                assert T==sum(ma*mb*K(a-b) for a,ma in m.items() for b,mb in m.items() if (a-b)%q==0)
                assert T<=2*n*(M+U)
                controls+=T>2*n*M
                checks+=1
print(cases,checks,controls)
assert (cases,checks,controls)==(558,13392,7280)

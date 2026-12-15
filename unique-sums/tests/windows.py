"""Integer checks of the sliding-window identity, including negative differences."""
from itertools import combinations, product
from collections import Counter

tested=0
for n in range(2,6):
    for tail in combinations(range(1,17), n-1):
        B=(0,)+tail
        N=B[-1]
        gaps={y-x for x,y in combinations(B,2)}
        if len(gaps)!=n*(n-1)//2:
            continue
        q=Counter(a+b-c-d for a,b,c,d in product(B,repeat=4))
        for M in range(1,N+1):
            A={d//M for d in gaps if d%M==0}
            A |= {-d for d in A}
            U=N//M
            r=Counter(a-b for a,b in product(A, repeat=2))
            for D in range(2,U+2):
                windows=Counter(a-j for a in A for j in range(D))
                sq=sum(v*v for v in windows.values())
                assert sq==len(A)*D+2*sum((D-s)*r[s] for s in range(1,D))
                assert (len(A)*D)**2 <= (2*U+D)*sq
                assert sq<=len(A)*D+2*sum((D-s)*q[M*s] for s in range(1,D))
                J=sum(s in A for s in range(1,D))
                assert J*J<=q[0]+2*sum(q[M*s] for s in range(1,D))
                tested+=1
print(tested,'signed sliding-window checks')

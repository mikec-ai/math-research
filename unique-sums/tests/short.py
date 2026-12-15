"""Finite stress test. Standard library only."""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement as multisets, combinations, product
from math import comb
from pathlib import Path
import runpy

def geometry(N):
    # Normalize minimum to zero, use exact span as N. All relevant changes
    # in L happen at integer gaps, or immediately above N/4.
    classes=defaultdict(list)
    for t in multisets(range(N+1),3):
        classes[sum(t)].append(t)
    count=0
    for ts in classes.values():
        for a,b in combinations(ts,2):
            if a[0] or max(a+b)!=N or set(a)&set(b): continue
            g=sorted(abs(x-y) for x,y in product(a,b))
            assert 3*g[1]<=N, (a,b)
            # As L increases these four intervals shrink. Test L=g[1]
            # with closed bounds, covering all L<g[1].
            L=g[1]
            if 4*L>N:
                assert all(any(j*L<=x<=N-(3-j)*L for j in range(4)) for x in a+b), (a,b)
                assert all(any(j*L<=x<=N-(3-j)*L for j in range(1,4)) for x in g[1:])
            count+=1
    return count

def excess(B,N):
    n=len(B)
    assert len(set(map(sum,multisets(B,2))))==comb(n+1,2)
    D={x-y for x,y in combinations(sorted(B,reverse=True),2)}
    q=Counter(x+y-z-w for x,y,z,w in product(B,repeat=4))
    E={d:q[d]-4*n+4 for d in D}
    assert min(E.values())>=0
    total=sum(E.values())
    short=sum(v for d,v in E.items() if 3*d<=N)
    assert 2*total<=9*short
    for L in range(N//4+1,N//3+1):
        bands=sum(v for d,v in E.items() if d>L and any(j*L<=d<=N-(3-j)*L for j in range(1,4)))
        assert 2*total<=9*sum(v for d,v in E.items() if d<=L)+2*bands
    return total,short

if __name__=='__main__':
    print('disjoint equal-sum pairs through span 36:',sum(map(geometry,range(1,37))))
    assert excess([0,1,5,8],8)==(9,2)
    assert excess([0,2,3],3)==(3,2)
    sample=runpy.run_path(str(Path(__file__).with_name('sidon_control.py')))['sample']
    for args in [(5,7,10,2),(5,11,10,30),(7,13,14,0),(7,13,18,30028),(13,23,22,68),(17,31,30,367),(29,59,49,70)]:
        print(args,excess(sample(*args),args[0]**3))

    # Check the equivalence without assuming pair uniqueness.
    cases = 0
    for n in range(4, 10):
        for rest in combinations(range(1, 15), n-1):
            B = (0,)+rest
            N = B[-1]
            pairs = Counter(a+b for a,b in product(B,repeat=2))
            gaps = {b-a for a,b in combinations(B,2) if 3*(b-a)<=N}
            ok = all(sum(v*pairs[s-d] for s,v in pairs.items())<=4*n-4 for d in gaps)
            unique = len(set(map(sum,multisets(B,3)))) == comb(n+2,3)
            assert ok == unique, B
            cases += 1
    print(cases, 'normalized sets checked without a Sidon precondition')
    # A three-point failure, and witnesses to sharpness at every tested size.
    assert not any(0 < 3*(b-a) <= 2 for a,b in combinations([0,1,2],2))
    assert 0+0+2 == 0+1+1
    for k in range(1, 9):
        m = 4**k
        B = (0,)+tuple(4**j for j in range(k))+(2*m,3*m)
        assert excess(B,3*m)==(3,2)
        counts = Counter(a+b for a,b in product(B,repeat=2))
        assert all(sum(v*counts[s-d] for s,v in counts.items())==4*len(B)-4
                   for a,b in combinations(B,2) if (d:=b-a)<m)

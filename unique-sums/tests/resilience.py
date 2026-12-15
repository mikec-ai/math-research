from itertools import permutations, combinations
from collections import Counter,defaultdict
B = (0,7,8,37,62,142,249,251,292)
def Q(A):
    h = Counter(x+y for x in A for y in A)
    return {t:sum(h[x]*h[x-t] for x in h) for t in {x-y for x in A for y in A if x!=y}}
rows=defaultdict(list)
for x,y,z,v in permutations(B,4):
    rows[x+y-z-v].append((x,y,z,v))
assert Q(B)[80]==42
tests=0
for t in Q(B):
    E={frozenset(r) for r in rows[t]}
    assert 4*len(E)==len(rows[t])
    degrees = [sum(x in e for e in E) for x in B]
    pairs=sum(r*(r-1) for r in degrees)
    assert sum(degrees)==4*len(E)
    assert 4*pairs==sum(a[0]==b[0] and set(a)!=set(b) for a in rows[t]+rows[-t] for b in rows[t]+rows[-t])
    budget=pairs-2*sum(degrees)+2*len(B)
    assert budget==sum((r-1)*(r-2) for r in degrees)
    for d in range(len(B)-1):
        for A in combinations(B,len(B)-d):
            if not any(x-t in A for x in A): continue
            excess=Q(A)[t]-4*len(A)+4
            assert excess>=4*sum(e.issubset(A) for e in E)
            assert 10*excess>=10*len(rows[t])-160*d-4*budget
            tests+=1
print(tests, 'retained-subset and difference checks passed')

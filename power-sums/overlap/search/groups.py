from collections import defaultdict
from itertools import combinations
import sys
edges = [tuple(map(int,l.split())) for l in sys.stdin]
groups=defaultdict(set)
for a,b,c,d in edges:
    groups[0,a**3+d**3].update(((a,d),(b,c)))
    groups[1,b**3-a**3].update(((a,b),(c,d)))
    groups[1,c**3-a**3].update(((a,c),(b,d)))
rows={e:1 for e in edges}
for pairs in groups.values():
    if len(pairs)<3:continue
    p=sorted(pairs,key=lambda x:x[1])
    for k in range(3,len(p)+1):
        vertices=tuple(sorted(v for pair in p[:k] for v in pair))
        if len(set(vertices))==2*k: rows[vertices]=k-1
for e in sorted(rows,key=lambda e:(e[-1],e)):
    print(rows[e],*e)

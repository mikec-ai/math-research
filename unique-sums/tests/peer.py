"""Replays of provisional claims that changed after Superbee review."""
from itertools import combinations_with_replacement, product
from collections import Counter

bad = (0,30,31,52,148,225,294,319)
good = (0,30,31,52,148,225,270,319)
def sums(B):
    return Counter(map(sum,combinations_with_replacement(B,3)))
assert sums(bad)[519] == 2 and len(sums(bad)) == 119
assert len({v%400 for v in sums(good)}) == 120
assert len({v%156 for v in sums((0,16,25,84,85,107))}) == 56
B = (0,6,47,49,89,135,261,280,290,295)
D = {x-y for x,y in product(B,repeat=2) if x>y}
Q = Counter(a+b-c-d for a,b,c,d in product(B,repeat=4))
assert min(D)==2 and Q[2]==36
assert sum(Q[t]-36 for t in D if t<=34)==29
# Carbon and Neon used different p=7 witnesses. Pin both.
for letters, signed, surplus in [(B,360,120), ((0,7,8,37,62,142,249,251,292),210,72)]:
    gaps = {x-y for x,y in product(letters,repeat=2) if x>y}
    rows = Counter(a+b-c-d for a,b,c,d in product(letters,repeat=4))
    assert 2*sum(rows[t]-4*len(letters)+4 for t in gaps)==signed
    pairs = set(map(sum,combinations_with_replacement(letters,2)))
    g = Counter(s-x for s in pairs for x in letters)
    for x in letters:
        g[x] -= len(letters)
    assert max(g.values())==3 and sum(z*(z-1) for z in g.values())==surplus
print('p=7: 119 sums before correction, 120 modulo 400 after. Signed excess 360 for n=10, 210 for n=9.')

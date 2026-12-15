"""Compare Sidon insertion with signed coverage for every small B3 set."""
from collections import Counter
from itertools import combinations, combinations_with_replacement


def unique(A, k):
    sums = list(map(sum, combinations_with_replacement(A, k)))
    return len(sums) == len(set(sums))


cases = 0
for N in range(1, 15):
    I = set(range(N+1))
    for n in range(1, N+2):
        if n*(n+1)*(n+2) > 6*(3*N+1):
            break
        for A in combinations(range(N+1),n):
            if not unique(A,3):
                continue
            cases += 1
            rows = Counter(a+b-c for a in A for b in A for c in A if c not in (a,b))
            assert all(v <= 2 and t not in A for t,v in rows.items())
            assert sum(v == 1 for v in rows.values()) == n*(n-1)
            mids = {(a+b)//2 for a,b in combinations(A,2) if (a+b)%2 == 0}
            legal = {t for t in I.difference(A) if unique(A+(t,),2)}
            assert legal == I.difference(A, rows, mids)
            missing = sum(2-rows[t] for t in I)
            assert missing == 2*(len(legal)+n+len(mids.difference(rows))) + sum(rows[t]==1 for t in I)
            assert 0 <= missing-2*len(legal) <= 2*n*n
# Without midpoint removal, 1 would be counted as legal.
assert unique((0,2),3) and not unique((0,1,2),2)
print(cases, 'B3 sets across widths 1 to 14 passed the insertion and coverage identities')

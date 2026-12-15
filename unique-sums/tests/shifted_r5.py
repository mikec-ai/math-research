"""Independent integer version of Carbon's positive cubic kernel control."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product


def unique(B, k):
    sums = list(map(sum, combinations_with_replacement(B, k)))
    return len(set(sums)) == len(sums)


def check(B):
    assert unique(B,2)
    rows = Counter()
    diagonal = 0
    for a,b,c in product(B, repeat=3):
        if c == a or c == b:
            continue
        w = 1+a+b+a*b+2*c
        rows[a+b-c] += w
        diagonal += (1 if a == b else 2)*w*w
    assert not set(B).intersection(rows)
    surplus = sum(x*x for x in rows.values()) - diagonal
    assert surplus >= 0 and (surplus == 0) == unique(B,3)
    return surplus == 0


# Seven elements would require 21 distinct positive differences.
counts = Counter(check((0,)+tail) for k in range(2,6)
                 for tail in combinations(range(1,15),k) if unique((0,)+tail,2))
assert counts == {True:124, False:258}
assert check((0,1,4,27))
assert check((0,30,31,52,148,225,270,319))
assert not check((0,7,8,37,62,142,249,251,292))
assert not check((0,6,47,49,89,135,261,280,290,295))
print('R5 positive weighted cubic norm checked on 382 small Sidon sets and four controls.')

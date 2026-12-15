"""Exact finite permutation screen for centres.md. No asymptotic certificate."""
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import factorial, prod


@lru_cache(None)
def allowed_permutations(n, mask):
    # Count permutations by the length of the cycle containing point 1.
    counts = [1]
    for size in range(1,n+1):
        counts.append(sum(factorial(size-1)//factorial(size-k)*counts[size-k]
                          for k in range(1,size+1) if mask & (1 << k)))
    return counts[-1]


def search(n, colours):
    full=(1 << (n+1))-2
    best=0
    example=()
    checked=0
    for labels in product(range(colours),repeat=n-1):
        # The objective is invariant under permutations of the colour names.
        if labels[0] or len(set(labels))<colours:
            continue
        checked+=1
        masks=[full]*colours
        for j,label in enumerate(labels,1):
            masks[label]-=1 << j
        value=n*prod(allowed_permutations(n,mask) for mask in masks)
        if value>best:
            best,example=value,labels
    print(n,colours,checked,Fraction(best,factorial(n)**colours),example)
    allowed_permutations.cache_clear()


if __name__=='__main__':
    for n,c in [(16,2),(11,3),(9,4)]:
        search(n,c)

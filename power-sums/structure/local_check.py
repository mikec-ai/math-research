"""Exact controls for the residue kernels, not a proof at arbitrary primes."""
from math import isqrt
from collections import Counter


def test(p):
    cubes = [pow(a, 3, p) for a in range(p)]
    counts = Counter(cubes)
    M = [0]*p
    for a, r in counts.items():
        for b, s in counts.items():
            M[(a+b)%p] += r*s
    assert M[0] == 3*p-2 and sum(M) == p*p
    assert sum(t*t for t in M) == p**3+6*p*p-6*p
    assert all((t-p+2)**2 <= 4*p for t in M[1:])
    rows = {sum(M[(a+b)%p] for b in cubes) for a in set(cubes[1:])}
    assert len(rows) == 1


if __name__ == '__main__':
    primes = [p for p in range(7,1001,3) if all(p%d for d in range(2,isqrt(p)+1))]
    for p in primes:
        test(p)
    print(len(primes), 'prime moduli passed through 1000')

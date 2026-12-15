"""Exact prefix counts by merging sorted rows of cube sums, with repetitions."""
from heapq import merge
from itertools import groupby, combinations
import sys


def conflicts(bound):
    cubes = [i**3 for i in range(bound+1)]

    def row(i):
        return ((cubes[i]+cubes[j], i, j) for j in range(i, bound+1))

    ordered = merge(*(row(i) for i in range(1, bound+1)))
    for _, pairs in groupby(ordered, key=lambda item: item[0]):
        for (_, i, j), (_, k, l) in combinations(pairs, 2):
            yield tuple(sorted({i, j, k, l}))


def run(max_power):
    bound = 2**max_power
    seen = set(conflicts(bound))
    tests = {
        "Thue-Morse even": [n.bit_count() % 2 == 0 for n in range(bound+1)],
        "Rudin-Shapiro even": [(n & (n >> 1)).bit_count() % 2 == 0 for n in range(bound+1)],
    }
    # Independent check on a short prefix, including repeated summands.
    values = {}
    for x in range(1, 257):
        for y in range(1, x+1):
            values.setdefault(x**3 + y**3, []).append((x,y))
    reference = {tuple(sorted(set(p+q))) for row in values.values() for p,q in combinations(row, 2)}
    if {e for e in seen if max(e) <= 256} != reference:
        raise ValueError("bad cube sum enumeration")
    print("N,rule,kept,conflicts,greedy_disjoint")
    for j in range(8, max_power+1):
        n = 2**j
        for name, mask in tests.items():
            support = sorted((e for e in seen if e[-1] <= n and all(mask[x] for x in e)),
                             key=lambda e: (e[-1],e))
            used = set()
            packed = 0
            for e in support:
                if used.isdisjoint(e):
                    used.update(e)
                    packed += 1
            print(n, name, sum(mask[1:n+1]), len(support), packed, sep=',')


if __name__ == "__main__":
    run(int(sys.argv[1]) if len(sys.argv)>1 else 12)

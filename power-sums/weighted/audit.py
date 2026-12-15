"""Check the pinned score without assuming either type of pair grouping."""
from collections import Counter
from fractions import Fraction
import gzip
from itertools import combinations
from math import prod
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MAX = 10_000_000
S = 10**12


def check(ok, message):
    if not ok:
        raise ValueError(message)


def forced(roots):
    # Among 2k elements each subset of k+2 must contain an equal sum.
    check(len(set(roots)) == len(roots) and len(roots) % 2 == 0, "bad roots")
    target = len(roots) // 2 + 2
    check(4 <= target <= len(roots), "bad group size")
    for chosen in combinations([x**3 for x in roots], target):
        sums = {x + y for x, y in combinations(chosen, 2)}
        check(len(sums) < target * (target-1) // 2, "Sidon subset found")
    return len(roots) - target + 1


def main():
    sieve = bytearray([1])*252
    for p in range(2, 16):
        for i in range(p*p, 252, p):
            sieve[i] = 0
    primes = [p for p in range(2, 252) if sieve[p]]
    remaining = {1: S}
    for p in primes:
        for m in list(remaining):
            v = p*m
            while v <= MAX:
                remaining[v] = S // v
                v *= p
    groups = {}
    for i, line in enumerate((ROOT / 'groups.txt').read_text().splitlines(), 1):
        roots = sorted(int(x) for x in line.split()[1:])
        groups[i] = (roots, forced(roots))
    by_saving = Counter()
    with gzip.open(ROOT / 'weights.gz', 'rb') as f:
        for row in f:
            idx, scale, units = map(int, row.split())
            check(units > 0, "nonpositive weight")
            roots, saving = groups[idx]
            by_saving[saving] += units
            for x in roots:
                # Missing, negative or nonsmooth indices raise KeyError.
                remaining[x*scale] -= units
    check(min(remaining.values()) >= 0, "over budget")
    numerator = sum(k*w for k,w in by_saving.items())
    check(numerator == 1716168925648, "unexpected total")
    density = 1 - Fraction(numerator * prod(p-1 for p in primes), S * prod(primes))
    check(827776791368 < S*density <= 827776791369, "wrong bound")
    print(f"Subset audit passed for {len(groups)} seeds. Score {numerator}/{S}.")


if __name__ == "__main__":
    main()

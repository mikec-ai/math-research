"""Replay the harmonic packing in Python 3.10+ with exact integers."""
from fractions import Fraction
from functools import lru_cache
from gzip import open as gunzip
from math import prod
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent
UNIT = 10**12
PRIMES = tuple(p for p in range(2, 252) if all(p % q for q in range(2, p)))
RHO = prod(Fraction(p - 1, p) for p in PRIMES)


@lru_cache(maxsize=None)
def smooth(n):
    if n < 1:
        return False
    for p in PRIMES:
        while n % p == 0:
            n //= p
        if n == 1:
            return True
    return False


def group(line):
    op, *fields = line.split()
    roots = tuple(map(int, fields))
    if (op not in ('+', '-') or len(roots) < 4 or len(roots) % 2
            or len(set(roots)) != len(roots) or not all(map(smooth, roots))):
        raise ValueError("expected disjoint pairs of positive smooth roots")
    values = {b**3 + (a**3 if op == '+' else -a**3)
              for a, b in zip(roots[::2], roots[1::2])}
    if len(values) != 1 or min(values) <= 0:
        raise ValueError("unequal or nonpositive pair values")
    return roots


def replay(seeds, records):
    groups = [group(line) for line in seeds]
    loads = {}
    score = count = 0
    for line in records:
        i, scale, weight = map(int, line.split())
        if not (1 <= i <= len(groups) and smooth(scale) and weight > 0):
            raise ValueError("bad group index, multiplier or weight")
        roots = groups[i - 1]
        for root in roots:
            m = root * scale
            loads[m] = loads.get(m, 0) + weight
            if m * loads[m] > UNIT:
                raise ValueError(f"capacity exceeded at {m}")
        score += weight * (len(roots) // 2 - 1)
        count += 1
    if not count:
        raise ValueError("empty packing")
    return count, len(loads), max(loads), score


def main():
    path = Path(sys.argv[1]) if len(sys.argv) == 2 else BASE / 'weights.gz'
    with (BASE / 'groups.txt').open() as seeds, gunzip(path, 'rt') as records:
        count, vertices, height, score = replay(seeds, records)
    bound = 1 - RHO * score / UNIT
    rounded = -(-bound.numerator * UNIT // bound.denominator)
    print(f"{count} weighted groups, {vertices} roots used, maximum {height}")
    print(f"Weighted deletion score {score}/{UNIT}")
    print(f"Upper logarithmic density <= {rounded}/{UNIT} (rounded up)")
    if bound >= Fraction(83, 100):
        raise ValueError("does not certify a bound below 0.83")


if __name__ == '__main__':
    main()

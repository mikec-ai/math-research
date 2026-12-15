"""Independent overlap certificate audit (Python 3.9+).

Run next to weights.gz or pass its parent directory. The small/levels.txt
file is assumed independently certified by small/verify.py.
"""
from fractions import Fraction
from gzip import open as gunzip
from itertools import combinations
from pathlib import Path
from struct import Struct, unpack
import sys

N = 100_000
CAP = 1_000_000
base = Path(sys.argv[1]) if len(sys.argv) == 2 else Path(__file__).resolve().parent
if not __debug__:
    raise RuntimeError("Run without -O")

# Divide every integer by all small primes, discovered in the same sieve.
residual = list(range(N + 1))
rho = Fraction(1)
for p in range(2, 252):
    if residual[p] != p:
        continue
    rho *= Fraction(p - 1, p)
    for n in range(p, N + 1, p):
        while residual[n] % p == 0:
            residual[n] //= p
eligible = {n: n**3 for n in range(1,N+1) if residual[n] == 1}

def violates(kept):
    sums = set()
    for x,y in combinations(kept, 2):
        s = eligible[x] + eligible[y]
        if s in sums:
            return True
        sums.add(s)
    return False

level = [0] * (N + 1)
for line in (base / "small" / "levels.txt").read_text().splitlines():
    h, b = map(int, line.split())
    assert 1 <= h <= 300 and 0 <= b <= h
    level[h] = max(level[h], b)

rows = []
lists = records = 0
pair = Struct("<II")
with gunzip(base / "weights.gz", "rb") as f:
    count, = unpack("<I", f.read(4))
    for i in range(count):
        b, = unpack("B", f.read(1))
        m = 2*(b+1)
        vertices = unpack(f"<{m}I", f.read(4*m))
        assert b >= 1 and tuple(sorted(set(vertices))) == vertices, i
        assert all(v in eligible for v in vertices), i
        # Directly check all ways of deleting b-1 vertices.
        assert all(violates(s) for s in combinations(vertices, m-b+1)), i
        rows.append((b, vertices))

    while True:
        header = f.read(8)
        if not header:
            break
        height, length = pair.unpack(header)
        assert 1 <= height <= N and length > 0
        lists += 1
        records += length
        load = [0] * (height+1)
        previous = total = 0
        data = f.read(8 * length)
        assert len(data) == 8 * length
        for index, weight in pair.iter_unpack(data):
            assert index < count and 0 < weight <= CAP
            b, vertices = rows[index]
            h = vertices[-1]
            assert previous <= h <= height
            previous = h
            for v in vertices:
                load[v] += weight
                assert load[v] <= CAP
            total += b * weight
            # Nonnegative weights make each prefix feasible.
            level[h] = max(level[h], (total + CAP - 1) // CAP)

bound = Fraction(1)
best = jumps = 0
for h in range(1,N+1):
    if level[h] > best:
        jumps += 1
        bound -= rho * Fraction(level[h] - best, h)
        best = level[h]
assert 0 < bound < 1
scale = 10**12
up = -(-(bound.numerator * scale) // bound.denominator)
assert Fraction(up-1,scale) < bound <= Fraction(up,scale)
print(f"{count} rows, {lists} lists, {records} weights, {jumps} jumps")
print(f"at least {best} deletions among {len(eligible)} smooth roots")
print(f"limsup upper bound rounded upward: {up//scale}.{up%scale:012d}")

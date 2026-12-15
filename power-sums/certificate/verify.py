"""Verify the cube matching density bound with Python 3.10+, standard library."""
from fractions import Fraction
from pathlib import Path
import gzip
from math import prod

primes = [i for i in range(2, 252) if all(i % p for p in range(2, i))]
rho = prod(Fraction(p-1, p) for p in primes)
smooth = bytearray([1])*100001
smooth[0] = 0
for i in range(2, len(smooth)):
    smooth[i] = any(i % p == 0 and smooth[i//p] for p in primes)

heights = {}
rows = 0
with gzip.open(Path(__file__).with_name("packing.txt.gz"), "rt") as f:
    for line in f:
        rows += 1
        v = list(map(int, line.split()))
        if not v or len(v)%4 or len(set(v)) != len(v):
            raise ValueError(f"Invalid packing on row {rows}")
        if any(x <= 0 or x >= len(smooth) or not smooth[x] for x in v):
            raise ValueError(f"Root outside smooth pool on row {rows}")
        previous = 0
        for i in range(0,len(v),4):
            a,b,c,d = v[i:i+4]
            if not (a<b<c<d and previous<=d and a**3+d**3==b**3+c**3):
                raise ValueError(f"Invalid edge or order on row {rows}")
            previous = d
            k = 1 + i//4
            heights[k] = min(d, heights.get(k,d))

if sorted(heights) != list(range(1,len(heights)+1)):
    raise ValueError("Missing prefix")
bound = 1-rho*sum(Fraction(1,h) for h in heights.values())
print(rows, "packings,", len(heights), "levels, largest threshold", max(heights.values()))
print("limsup upper bound rounded upward to 9 decimals:",
      (bound.numerator*10**9+bound.denominator-1)//bound.denominator, "/ 1000000000")
if bound >= Fraction(9,10):
    raise ValueError("Failed to certify below 90 percent")

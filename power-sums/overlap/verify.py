"""Integer and rational verification of the overlap bound. Python 3.10+."""
from pathlib import Path
from math import prod
from fractions import Fraction
import gzip
from struct import unpack
import subprocess
import sys

base = Path(__file__).resolve().parent
S = 10**6
M = 100000
primes = [p for p in range(2,252) if all(p%j for j in range(2,p))]
rho = prod(Fraction(p-1,p) for p in primes)
smooth = bytearray(M+1)
smooth[1] = 1
for x in range(2,M+1):
    smooth[x] = any(x%p==0 and smooth[x//p] for p in primes)


def require(condition):
    if not condition:
        raise ValueError("invalid certificate")


def valid(e):
    # Test sum pairs, then positive-difference pairs. After choosing a
    # difference the least remaining cube has just one possible partner.
    a = [x**3 for x in e]
    if all(x+y == a[0]+a[-1] for x,y in zip(a,reversed(a))):
        return True
    for y in a[1:]:
        delta = y-a[0]
        remaining=set(a)
        for x in a:
            if x not in remaining:
                continue
            if x+delta not in remaining:
                break
            remaining.remove(x)
            remaining.remove(x+delta)
        if not remaining:
            return True
    return False


subprocess.run([sys.executable,str(base/"small"/"verify.py")],check=True)
levels = [0]*(M+1)
for line in (base/"small"/"levels.txt").read_text().splitlines():
    h,k = map(int,line.split())
    levels[h] = k

with gzip.open(base/"weights.gz","rb") as f:
    count, = unpack("<I",f.read(4))
    rows = []
    for _ in range(count):
        b = f.read(1)[0]
        require(1<=b<=5)
        n = 2*(b+1)
        e = unpack("<"+"I"*n,f.read(4*n))
        require(tuple(sorted(set(e)))==e and all(0<x<=M and smooth[x] for x in e))
        require(valid(e))
        rows.append((b,e))
    blocks = 0
    while header := f.read(8):
        h,n = unpack("<II",header)
        require(0<h<=M and n<=count)
        blocks += 1
        load = [0]*(h+1)
        total = last = 0
        for _ in range(n):
            i,w = unpack("<II",f.read(8))
            b,e = rows[i]
            require(last<=e[-1]<=h and 0<w<=S)
            last=e[-1]
            for x in e:
                load[x]+=w
                require(load[x]<=S)
            total += b*w
            levels[last] = max(levels[last],(total+S-1)//S)
        if h==M:
            print("At",h,"smooth roots",sum(smooth),"weighted total",total,"/",S)

best=0
terms=[]
for h,k in enumerate(levels):
    if k>best:
        terms.append(Fraction(k-best,h))
        best=k
bound=1-rho*sum(terms)
up=lambda digits: -(-bound.numerator*10**digits//bound.denominator)
print(count,"constraints,",blocks,"weight lists,",len(terms),"jumps,",best,"deletions")
print("limsup upper bound, rounded up:",up(12),"/ 10^12")
require(bound<Fraction(87,100))

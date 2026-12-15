"""Run after verify.py, which checks the shared groups in weights.gz."""
from pathlib import Path
from math import prod
from fractions import Fraction
import gzip
import struct

base=Path(__file__).resolve().parent
scale=10**14
with gzip.open(base/'weights.gz','rb') as f:
    count,=struct.unpack('<I',f.read(4))
    groups=[]
    for _ in range(count):
        b=f.read(1)[0]
        n=2*(b+1)
        groups.append((b,struct.unpack('<'+'I'*n, f.read(4*n))))
loads=[0]*100001
total=0
for line in (base/'harmonic.txt').read_text().splitlines():
    i,w=map(int,line.split())
    if not 0<=i<count or w<=0:
        raise ValueError('bad weight')
    b,vertices=groups[i]
    total+=b*w
    for v in vertices:
        loads[v]+=w
        if loads[v]*v>scale:
            raise ValueError('capacity exceeded')
rho=prod(Fraction(p-1,p) for p in range(2,252) if all(p%d for d in range(2,p)))
limit=1-rho*Fraction(total,scale)
print(total,'/',scale,'weighted deletions')
print('upper logarithmic density, rounded up:',-(-limit.numerator*10**12//limit.denominator),'/ 10^12')

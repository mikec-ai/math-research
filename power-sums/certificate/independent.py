"""Independent cube packing verifier. Standard library Python 3.10+."""
from fractions import Fraction
from math import prod, lcm, isqrt
from pathlib import Path
import gzip

def run():
    primes=[v for v in range(2,252) if all(v%d for d in range(2,isqrt(v)+1))]
    rho=prod(Fraction(p-1,p) for p in primes)
    # Mark all integers divisible by a prime beyond the cutoff via a sieve.
    limit=100000
    prime=bytearray([1])*(limit+1)
    okay=bytearray([1])*(limit+1)
    for p in range(2,limit+1):
        if prime[p]:
            if p>251: okay[p::p]=bytes(limit//p)
            if p*p<=limit: prime[p*p::p]=bytes(limit//p-p+1)
    cube=[x**3 for x in range(limit+1)]
    heights=[]
    total=0
    with gzip.open(Path(__file__).resolve().parent/'packing.txt.gz','rt',encoding='ascii') as lines:
        for i,line in enumerate(lines,1):
            x=list(map(int,line.split()))
            if not x or len(x)%4 or len(set(x))!=len(x):
                raise ValueError('malformed matching or repeated root',i)
            if not all(1<=u<=limit and okay[u] for u in x):
                raise ValueError('inadmissible root',i)
            hs=[]
            for j in range(0,len(x),4):
                a,b,c,d=sorted(x[j:j+4])
                if cube[a]+cube[d]!=cube[b]+cube[c]:
                    raise ValueError('bad collision',i,j)
                hs.append(d)
            total+=len(hs)
            # A k-matching is available by h iff the smallest k-th order
            # statistic of its line maxima across the file is at most h.
            for k,h in enumerate(sorted(hs)):
                if k==len(heights): heights.append(h)
                elif h<heights[k]: heights[k]=h
    denominator=lcm(*heights)
    integral=Fraction(sum(denominator//h for h in heights),denominator)
    upper=1-rho*integral
    print(i,'lines',total,'quadruples',len(heights),'jumps',len(set(heights)),'distinct heights')
    print('rho',rho,'integral',float(integral))
    for digits in (6,9,12):
        scaled=upper*10**digits
        up=-(-scaled.numerator//scaled.denominator)
        print('upper rounded upward','0.'+str(up).zfill(digits))
if __name__=='__main__':
    run()

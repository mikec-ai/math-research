"""Exact a<c Pascal search, independent of any n-cutoff or modular arithmetic.

Index by j>=d, t=n-2j>=0. Write B_h=choose(2j+t,j-h), Δ_h=B_h-B_{h+1}.
For h<d-1 the quotient
 Δ_{h+1}/Δ_h = (j-h)/(j+t+h+2) * (t+2h+3)/(t+2h+1)
strictly increases with j. Thus R=sum_{d-a<=h<d} Δ_h / sum_{0<=h<c} Δ_h
increases strictly too, by pairwise cross multiplication, since d-a>=c.
Its limit is a(t+2d-a)/(c(t+c)), so R=1 requires (c-a)t<2ad-a²-c².
For each allowed t, bracket the crossing by doubling j then bisect.
No unproved global bound on n is assumed. Integer product arithmetic only.
Verified runs: through d=32, 87189 cases, zero hits. Through d=48, 517479
cases, zero hits. Output order for any hit is n,i,r,s,j.
"""
from math import prod, comb
from sys import argv

def difference(j,t,d,a,c):
    # sign of B_{d-a} + B_c - B_d - B_0, using
    # B_h/B_0 = product_{k=0}^{h-1} (j-k)/(j+t+1+k).
    # Group factors into segments [0,c), [c,d-a), [d-a,d).
    x = prod(range(j-c+1,j+1))
    y = prod(range(j+t+1,j+t+c+1))
    r = prod(range(j-d+a+1,j-c+1))
    s = prod(range(j+t+c+1,j+t+d-a+1))
    q = prod(range(j-d+1,j-d+a+1))
    w = prod(range(j+t+d-a+1,j+t+d+1))
    return x*r*(w-q) - (y-x)*s*w

def crossing(t,d,a,c):
    low = high = d
    step = difference(high,t,d,a,c)
    if step > 0:
        return None
    while step < 0:
        low = high
        high *= 2
        step = difference(high,t,d,a,c)
    if step == 0:
        return high
    while high-low>1:
        j=(low+high)//2
        sign=difference(j,t,d,a,c)
        if not sign:
            return j
        if sign<0:
            low=j
        else:
            high=j
    return None

def direct(limit):
    result=set()
    for n in range(2*limit+1):
        b=[comb(n,i) for i in range(n//2+1)]
        for j in range(3,len(b)):
            for i in range(j-2):
                for r in range(i+1,j):
                    for s in range(r,j):
                        if r-i<j-s and b[i]+b[j]==b[r]+b[s]:
                            result.add((n,i,r,s,j))
    return result

def controls():
    # Positive square-family controls. These use the same crossing search
    # but do not involve division by c-a because t is supplied directly.
    for d,a in [(2,1),(3,1),(4,2)]:
        for t in range(100):
            j=(t+d)*(t+d-1)//2
            if crossing(t,d,a,a)!=(j if j>=d else None):
                raise RuntimeError("square control mismatch")
    # Compare every sign against literal binomial coefficients in small rows.
    for n in range(40):
        for j in range(3,n//2+1):
            for d in range(3,j+1):
                for a in range(1,(d+1)//2):
                    for c in range(a+1,d-a+1):
                        exact=comb(n,j-d+a)+comb(n,j-c)-comb(n,j-d)-comb(n,j)
                        value=difference(j,n-2*j,d,a,c)
                        if (exact>0)-(exact<0)!=(value>0)-(value<0):
                            raise RuntimeError("direct sign mismatch")
    print("Controls passed",flush=True)

def run(limit=32):
    controls()
    hits=[]
    tested=0
    for d in range(3,limit+1):
        for a in range(1,(d+1)//2):
            for c in range(a+1,d-a+1):
                for t in range(1+(2*a*d-a*a-c*c-1)//(c-a)):
                    tested+=1
                    j=crossing(t,d,a,c)
                    if j is not None:
                        hits.append((2*j+t,j-d,j-d+a,j-c,j))
        if d % 8 == 0:
            print(d, tested, sorted(hits), flush=True)
    small=min(limit,22)
    if {h for h in hits if h[0]<=2*small}!=direct(small):
        raise RuntimeError("small-range direct cross-check failed")
    print("max span",limit,"(d,a,c,t) cases",tested,"(n,i,r,s,j)",sorted(hits))
    return hits

if __name__=="__main__":
    run(int(argv[1]) if len(argv)>1 else 32)

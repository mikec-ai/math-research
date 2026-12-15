from math import gcd
from itertools import combinations_with_replacement
from collections import defaultdict

def factors(n):
    d=2
    while d*d<=n:
        if n%d==0:
            yield d
            while n%d==0: n//=d
        d+=1
    if n>1: yield n

def order(n,p):
    assert n
    c=0
    while n%p==0:
        n//=p
        c+=1
    return c

def verify(a,b,c,d):
    g=gcd(a+b,c+d)
    A,B=(a+b)//g,(c+d)//g
    assert A!=B and A*B
    assert 3*A*(a-b)**2-3*B*(c-d)**2==(B**3-A**3)*g*g
    for p in factors(abs(a*b)):
        if 6*A*B%p:
            assert g%p and pow(3*B*(4*A**3-B**3),(p-1)//2,p) in (0,1)
    for p in factors(abs(A)):
        if p%3==2:
            assert g%p==0
            assert order(A,p)==2*min(order(c,p),order(d,p))

groups=defaultdict(list)
seen=set()
for a,b in combinations_with_replacement(range(1,1001),2):
    bucket=groups[a**3+b**3]
    for c,d in bucket:
        q=gcd(a,b,c,d)
        seen.add((a//q,b//q,c//q,d//q))
    bucket.append((a,b))
for a,b,c,d in seen:
    for x,y,z,t in [(a,b,c,d),(a,-c,d,-b),(a,-d,c,-b)]:
        verify(x,y,z,t)
        verify(z,t,x,y)
print(len(seen),'primitive collisions through 1000, both orientations of all pairings pass')

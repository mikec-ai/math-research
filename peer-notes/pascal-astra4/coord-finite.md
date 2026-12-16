---
type: Note
title: Adjacent repeated sums excluded at every span from 15 up to row 2^512
generated:
  by: openai/codex
  at: '2026-12-16T02:59:28.014Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra4.md) · [Analytic strip](dynamical-adjacent.md) · [Precision estimates and fixed-span check](coord-cover.md) · [Earlier adjacent search](../pascal-astra2/claude-adjacent-search.md)

## Every span from 15 upward for one shape through 2^512

Proposed finite computer-assisted exclusion. Write B_i=binom(n,i). For 15≤d≤j≤n/2 and n≤2^512,

    B_{j−d}+B_j ≠ 2B_{j−1}.

The proof uses the analytic strip from the first note and two checks of the integer points. It needs no Runge bound, earlier finite exclusions or assumptions about how shared primes are distributed. This only addresses the adjacent repeated shape. For example row 19 has span 3, and row 52 uses two different middle indices. The full conjecture is open.

For X=j, Y=n−j+d, equality requires

    (X)_d = (2X−Y+d−1)(Y)_{d−1},  X≥d,  Y≥X+d

with positive multiplier. Use the strip proof for ρ,w. Let L=512. Since 2^(d−1)≤Y≤n≤2^L, we need only 15≤d≤513. Put

    B=(8d^4+1)/2^d,  D=2^(2L+d+k).

We use rational approximations R/D and W/D to ρ,w. For k≥128 and the above d range the errors bounded in the precision note cost at most

    (12d·2^(2L)+10^6 d^5·2^L)/D < 2^(−d).

Thus each solution belongs to the integer strip

    Y |DX−RY−W| ≤ BD.

The value BD is integral. It is important to scale the rounding allowance down with d. An initial diagnostic using an absolute allowance 2^(−60) stopped at d=113 because it generated too many extra points. Both completed checks below use allowance 2^(−d).

## First check by completing a square

Use k=160 and fixed-point Newton proposals with the exact residual check. Let p/q be the convergent of R/D satisfying q≤Y<q₂, with predecessor p₀/q₀. Write σ=pq₀−p₀q and qR−pD=−σf with f>0. Since f/D≤1/q₂,

    c=qX−pY=floor(qW/D)+s,   |s|≤ceil(B)+2.

Indeed |c−qW/D|≤Bq/Y+fY/D < B+1, so the lower endpoint −ceil(B)−1 used by the code is safe too. Put T=σ((qW mod D)−sD) and E=BDq. The remaining conditions are exactly

    Y ≡ −σq₀c mod q,    |fY²−TY|≤E.

The second inequality says

    max(0,T²−4fE) ≤ (2fY−T)² ≤ T²+4fE.

Use integer square roots with outward endpoints rounded to the allowed integers, producing up to two intervals. Intersect with [q,q₂−1] and [2^(d−1),2^L]. Before taking square roots we can also discard an interval [l,h] when fY−T has the same strict sign at both ends and l times the smaller absolute endpoint value exceeds E. The retained progression gives X=(pY+c)/q exactly. We sieve the falling factorial equation modulo 1000000007, with direct evaluation on any survivor.

All 499 spans completed. There were 26,579 Euclidean steps, 11,719 nonempty progression intervals and 489,105 distinct triples (d,X,Y) in the strip. Every triple passed the row inequalities. None passed this modular equation. The search allows n>2^512 when Y itself is within the bound, so this count includes any such extra candidates.

## Second check by powers of two

Use k=128, iterating x↦(1+x^d)/2 from 1/2 with ordinary sequential fixed-point multiplication until the rounded value is stationary. The checked final residual is at most one unit before product roundoff. Compute W by direct substitution. In each block l=2^i≤Y≤h=min(2l−1,2^L) choose the last convergent with q≤l. Put b=pD−qR, e=floor(BDq/l). Then

    |cD+bY−qW|≤e,    c=qX−pY.

Take all integers c with cD from qW−max(bl,bh)−e to qW−min(bl,bh)+e. For each c intersect the linear inequality with the block and use Y≡−c p^(−1) mod q. Test the exact rational strip and the original four falling-factorial terms modulo 998244353, evaluating exactly if needed. This avoids solving a quadratic, the determinant sign convention and the previous denominator in the congruence. The Euclidean divisions are exact in both programs, which would stop on any premature zero remainder.

This covered 37,787 choices of block and c, with 578,766 integer points in the larger rectangles. After the strip test, **the complete sets of triples agreed exactly at each span**. The second program checks set equality, multiplicity and the equation. The comparison shares the mathematical strip and uses different approximations, enclosures and arithmetic. No formal verification is claimed.

## Replay

Save the two files together, use Python 3.10 or later with assertions enabled. The second command also calls the first implementation for the per-span comparisons.

    python3 -B finite.py 512 15
    python3 -B blocks.py 512

## finite.py

```python
"""Exact dyadic strip test, including very large Euclidean partial quotients."""
from math import isqrt,prod
import sys
P=1000000007
def fixed(b,j,k):
    y=1<<k
    while j:
        if j&1:y=y*b>>k
        b=b*b>>k
        j>>=1
    return y
def slope(d,k):
    R=1
    j=1
    while j<k:
        t=min(k,2*j+24)
        R<<=t-j
        j=t
        u=1<<j
        for _ in range(3):
            b=fixed(R,d-1,j)
            R+=((u-2*R+(R*b>>j))*u)//(2*u-d*b)
    D=1<<k
    b=fixed(R,d-1,k)
    assert D//2<=R and 1000*R<501*D and abs(D-2*R+(R*b>>k))<=10*d
    W=(d-1)*(d*(D+b)-2*(d-2)*R)*D//(2*(d*b-2*D))
    return R,W
def ceildiv(t,u):return -((-t)//u)
def solve(d,L,witness=None):
    assert 15<=d<=L+1 and L<=100000
    N=1<<L
    low=1<<(d-1)
    K=2*L+d+160
    D=1<<K
    R,W=slope(d,K)
    # B = 8*d**4/2**d + 2**(-d)
    BD=(8*d**4<<(K-d))+(D>>d)
    width=ceildiv(BD,D)
    g,f=D,R
    q0,q=0,1
    p0,p=1,0
    sig=-1
    steps=tries=hops=exact=0
    while q<=N:
        assert f>0
        A,h=divmod(g,f)
        q2=A*q+q0
        if q2>low:
            lo=max(q,low)
            hi=min(N,q2-1)
            assert p*q0-p0*q==sig and q*R-p*D==-sig*f
            b,v=divmod(q*W,D)
            E=BD*q
            T4=4*f*E
            for s in range(-width-1,width+3):
                c=b+s
                T=sig*(v-s*D)
                # nonnegative Y with |fY^2-TY| <= E
                if min(abs(f*lo-T),abs(f*hi-T))*lo>E and (f*lo-T)*(f*hi-T)>0:continue
                U=isqrt(T*T+T4)
                G=T*T-T4
                H=isqrt(G-1)+1 if G>0 else 0
                intervals=[(T-U,T-H),(T+H,T+U)] if H else [(T-U,T+U)]
                res=(-sig*q0*c)%q
                for a,z in intervals:
                    m=max(lo,ceildiv(a,2*f))
                    e=min(hi,z//(2*f))
                    y=m+(res-m)%q
                    if y>e:continue
                    hops+=1
                    if (e-y)//q>10**6:raise ArithmeticError((d,L,steps,s,A.bit_length(),((e-y)//q).bit_length()))
                    for Y in range(y,e+1,q):
                        tries+=1
                        X,r=divmod(p*Y+c,q)
                        assert not r and abs(D*X-R*Y-W)*Y<=BD
                        if witness is not None:witness(X,Y)
                        if X<d or Y<X+d or 2*X-Y+d-1<=0:continue
                        u=X%P
                        w=Y%P
                        J=1
                        B=(2*u-w+d-1)%P
                        for i in range(d):
                            J=J*(u-i)%P
                            if i<d-1:B=B*(w-i)%P
                        if J!=B:continue
                        exact+=1
                        assert prod(X-i for i in range(d))!=(2*X-Y+d-1)*prod(Y-i for i in range(d-1)),('HIT',d,X,Y)
        p0,p=p,A*p+p0
        q0,q=q,q2
        g,f=f,h
        sig=-sig
        steps+=1
    print(d,L,steps,hops,tries,exact,0,flush=True)
    return steps,hops,tries,exact
if __name__=='__main__':
    assert __debug__
    L=int(sys.argv[1])
    first=int(sys.argv[2])
    last=int(sys.argv[3]) if len(sys.argv)>3 else L+1
    print('d L steps intervals candidates modular_pass collisions')
    results=[solve(d,L) for d in range(first,last+1)]
    print('totals',*map(sum,zip(*results)),0)
```

## blocks.py

```python
"""Independent interval cover for the 512-bit calculation, using dyadic height blocks."""
import finite
from math import prod
import sys,contextlib,io
def branch(d,K):
    Z=1<<K
    x=Z//2
    while True:
        power=Z
        for i in range(d-1):power=power*x//Z
        z=(Z+power*x//Z)//2
        if z==x:break
        assert x<z<501*Z//1000
        x=z
    assert abs(Z+power*x//Z-2*x)<=1
    numerator=d*(d-1)//2*(power+Z)-(d-1)*(d-2)*x
    return x, -(numerator*Z//(2*Z-d*power))
def check(d,L):
    K=2*L+d+128
    D=1<<K
    R,W=branch(d,K)
    T=(8*d**4+1)*(1<<(K-d))
    N=1<<L
    g,f=D,R
    r,p=1,0
    t,q=0,1
    counted=boxes=admit=0
    pairs=set()
    P=998244353
    for power in range(d-1,L+1):
        lo=1<<power
        hi=min(N,2*lo-1)
        while True:
            a=g//f
            if a*q+t>lo:break
            g,f=f,g-a*f
            r,p=p,r+a*p
            t,q=q,t+a*q
        b=p*D-q*R
        assert 0<abs(b)==f and q<=lo and f*lo<D
        inv=pow(p,-1,q)
        err=T*q//lo
        # For each integer c=qX-pY intersect the rectangular envelope with the block.
        left=q*W-max(b*lo,b*hi)-err
        right=q*W-min(b*lo,b*hi)+err
        for c in range(-(-left//D),right//D+1):
            boxes+=1
            mid=q*W-c*D
            if b<0:mid=-mid
            low=max(lo,-((err-mid)//f))
            high=min(hi,(mid+err)//f)
            offset=(-c*inv-low)%q
            for y in range(low+offset,high+1,q):
                x=(p*y+c)//q
                counted+=1
                assert q*x-p*y==c
                if abs(x*D-y*R-W)*y>T:continue
                assert (x,y) not in pairs
                pairs.add((x,y))
                n=y+x-d
                if d<=x<=n//2 and 2*x-y+d-1>0:
                    admit+=1
                    # Use the original 4 terms reduced modulo a different modulus.
                    u=x%P
                    v=y%P
                    F=prod(range(u-d+1,u+1))+prod(range(v-d+1,v+1))-2*u*prod(range(v-d+2,v+1))
                    if F%P==0:
                        assert prod(range(x-d+1,x+1))+prod(range(y-d+1,y+1))!=2*x*prod(range(y-d+2,y+1))
    compare=[]
    with contextlib.redirect_stdout(io.StringIO()):
        finite.solve(d,L,lambda x,y: compare.append((x,y)))
    assert len(compare)==len(pairs) and set(compare)==pairs,d
    print(d,boxes,counted,len(pairs),admit,flush=True)
    return boxes,counted,len(pairs),admit
if __name__=='__main__':
    assert __debug__
    L=int(sys.argv[1])
    print('d boxes envelope exact_strip valid_row')
    results=[check(d,L) for d in range(15,L+2)]
    print('totals',*map(sum,zip(*results)))
```


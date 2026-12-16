---
type: Note
title: Uniform mixing of small blocks at large heights by a local chart estimate
generated:
  by: openai/codex
  at: '2026-12-16T03:21:00.392Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra5.md) · [Earlier global estimate](../pascal-astra3/jet-quantitative.md) · [Fixed divisors](../pascal-astra3/wildcard-fixed.md) · [Irreducibility](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-exclusion/adjacent/height.md) · [Common pair](../../proof-attempts/pascal-common-pair.md)

## A local bound on concentration, down to single cells

Hand argument for review. Let B_i=binom(n,i) and suppose B_{X−d}+B_X=2B_{X−1}, d≥3, d≤X≤n/2. Write L=log n, a=d−1, Y=n−X+d, m=2X−Y+a, F(x,y)=(x)_d−(2x−y+a)(y)_a in falling factorials. Then F(X,Y)=0. Factor the equality into any d by d array of positive integers with row products X−h and column products Y−l (0≤l<a) and m (last column). Such an array exists by matching valuations at each prime. Let w be the log of each entry divided by L.

For every set S of M cells, provided L≥C d² with an absolute constant C, I obtain

    sum_S w  ≪  M/d + d sqrt(M/L).                              (1)

Consequently if d grows and L/d²→∞, **every block of k rows and k columns with k=o(d) has internal weight o(k)**. The bound is uniform from k=1 up to any sublinear size. In particular any such group must exchange (1−o(1))k weight in each direction with the rest of the array, even after splitting small primes arbitrarily. The previous global discrepancy o(d) alone allows isolated blocks of size o(d).

Combining (1) with the linked global estimate gives the sharper conclusion for 1≤k≤d−1. For any k rows and any k columns, the weight going from those rows to the other columns is

    (1+o(1)) k(d−k)/d,                                       (2)

uniformly in k. This is also the weight entering those columns from the other rows, to the same relative precision. For k/d bounded away from 0 and 1 this is the earlier estimate, since adding the last column costs at most one and primes ≤3d cost o(d) by the consecutive-product bound. For k=o(d) use (1), and for d−k=o(d) interchange the two groups. Every row and column has weight 1+o(1) uniformly since X,Y are comparable with n and m≥n exp(−O(d)) by the equation.

## A short auxiliary polynomial

Choose any integer r≥1 with D=ceil(2 sqrt(rM))≤d−1. For an empty set there is nothing to prove. For a cell use the center (h,l) in the ordinary columns, and (h,2h+a) for the last column. Each is a smooth zero of F. In the ordinary case F_x is a nonzero signed factorial product. In the last case F_y=(2h+a)_a is nonzero.

Let B=lcm(1,…,d), so log B=O(d) by the [prime number theorem](https://dlmf.nist.gov/27.2). Use local coordinates (x,y)=(h+B u,l+B v) where l denotes the chosen center ordinate, interchanging the two axes if needed to have a nonzero v derivative. Then

    G(u,v) = B F(x,y)/d!

has integer coefficients, and coefficients of order j have log positive part O((j+1)d). Indeed F/d!=binom(x,d)−(2x−y+a)binom(y,a)/d. In each translated binomial expand by Vandermonde and use binom(Bu,i)=(Bu/i) ∏_{j=1}^{i−1}(Bu/j−1) for i>0. The same integer and size bounds hold for binom(x,i)binom(y,j) with i+j≤D.

Put c=G_v(0,0)≠0. Then G(c²t,cz)/c² has integral coefficients, linear part z+bt and no constant. Its unique formal zero z=Z(t) of zero constant has integer coefficients with log positive part O(jd) at degree j. For example, substitute recursively using z=−bt minus the higher terms. A coefficient at order j is a sum over ordered trees with j leaves, each leaf t or −bt and every internal vertex of arity at least two. There are at most j−1 internal vertices, the sum of arities is at most 2j−2 and the number of trees with the t and z slots marked is exp(O(j)). Thus the claimed cost holds. The same bound O(rd) applies to every order below r after evaluating the translated binomial products at this series.

Use

    H(x,y)=D! sum_{i+j≤D} a_ij binom(x,i)binom(y,j).

At each chosen cell require the first r coefficients of H/D! on the local series to vanish. These rM homogeneous integral equations have entries at most exp(O(rd)), and more than twice as many unknowns. Pigeonholing a nonnegative box of side exp(C₁rd) with C₁ large gives a nonzero integer solution of log size O(rd). Indeed if the variable count is N, the output count is at most (1+2N exp((C₁+O(1))rd))^(rM). The polynomial H is integral and nonzero.

## Why H cannot also vanish at the collision

F is monic in y and irreducible over the rationals by the linked argument. As D<d, P(x)=Res_y(F,H) is nonzero. Write e=deg P. Then

    |[x^i]P| ≤ d^(dD−i) exp(O(rd²)),    |[x^e]P| ≥ d^(dD−e) exp(−O(d²)).

For the first bound evaluate on |x|=d. All roots in y have modulus O(d) there. Indeed for |y|>10d the product |(2x−y+a)(y)_a| exceeds |(x)_d|. At those roots |H|≤d^D exp(O(rd)) by the factorial formula and D≤d. Take the product over d roots then apply the coefficient bound on the circle.

The second is exactly the linked fixed-divisor argument, recalled here. For integer x and p≤d, set ψ(y)=max_{0≤j<p} min(1,v_p(y−j)) for each of the d integral p-adic roots, counted with multiplicity in an algebraic closure. For each j the minimum coefficient valuation of F(x,j+pT) is at least d/p−2 by counting multiples. Factoring into linear terms and using multiplicativity of the Gauss norm gives sum_y ψ(y)≥d−2p as at most one j contributes at any root. Each term of H has valuation ≥(D/p)ψ(y)−3 by the factorials in x,y and the remaining (D−i−j)! factor. Therefore v_p(P(x))≥dD/p−2D−3d. Taking the eth forward difference gives the same bound for e![x^e]P. Subtract v_p(e!)≤e/(p−1), sum against log p and use sum_{p≤d}(log p)/p=log d+O(1), sum_{p≤d}log p=O(d). The extra sum over log p/(p(p−1)) is bounded. This proves the lower estimate.

The root bound now gives log⁺|x|≤C₂rd² for every nonzero root. Since X>n/3, we have H(X,Y)≠0 whenever L≥C₃rd² with C₃ large enough.

## Divisibility including the extra column

At a prime p dividing the array, choose a row and column of maximal p-valuation on each side. The total valuation outside that single cell is at most

    2 v_p(a!) + v_p((a−1)!) + v_p(lcm(1,…,3d)).

In each consecutive window the total past its maximum is bounded by the factorial of its length minus one, by counting multiples of each prime power. On the right add the smaller of v_p(m) and the maximum in the Y window. If this smaller exponent is t then the maximum on the X side is ≥t−v_p(a!) by equality of totals. Using the maximizing h and the ordinary maximizing l, the positive integer 2h−l+a≤3d is divisible by p^max(0,t−v_p(a!)), giving the bound. Summed in logs this loss is O(d log d).

If the chosen cell belongs to S and has valuation e_p then X,Y agree with its center modulo p^e_p, including for the extra column by the formula for m. Whenever j=e_p−v_p(Bc²)>0 both t,z in the chart are divisible by p^j at the actual point. Since the polynomial in the chart is z+bt plus higher terms, its root at this t in pZ_p is unique and given by the convergent integral series. Thus p^(rj) divides H(X,Y). Charging each center once for log |Bc²|=O(d) gives

    r L sum_S w ≤ log |H(X,Y)| + O(rMd+r d log d)
                ≤ D L + O(rd+D log d+rMd+r d log d).

For M>d²/64 use sum_S w≤d. Otherwise choose r=floor(min(d²/(16M), L/(C₃d²))) with L≥C₃d². We have D≤d−1 for large d. Dividing by rL gives (1) since the error d log d/L is absorbed by d sqrt(M/L). In particular an individual weight is O(1/d+d/sqrt(L)). The argument depends on F(X,Y)=0 and makes no claim for arbitrary real-strip points.

## Controls and limit

The companion local.py tests 380 charts through span 10, including 7,320 nonunit-gradient lift checks among 11,400 total. It also tested 23,512 local matches of total prime valuations for d=3 through 13, d≤X<42 and X+d≤Y<2X+d−1. Ignoring the extra column made the ordinary right-side factorial bound fail 819 times. The augmented estimate passed every time. It keeps the collisions at 19 and 52 and distinguishes the two near misses at 63 and 627 by the original four terms. These are local checks and do not verify the asymptotic argument. A uniform array meets the scale in (1) and (2). No contradiction to all actual pairs follows.

```python
"""Test the local charts, primes split among several cells and known rows."""
from math import comb,prod,factorial,lcm
from collections import Counter
def val(n,p):
    assert n
    t=0
    while n%p==0:t+=1;n//=p
    return t
def primes(n):
    for p in range(2,n+1):
        if all(p%q for q in range(2,int(p**.5)+1)):yield p
def fall(x,d):return prod(x-i for i in range(d))
def F(x,y,d):return fall(x,d)-(2*x-y+d-1)*fall(y,d-1)
def G(u,v,d,h,l):
    B=lcm(*range(1,d+1))
    n=B*F(h+B*u,l+B*v,d)
    assert n%factorial(d)==0
    return n//factorial(d)
def chart(d,h,l):
    B=lcm(*range(1,d+1))
    extra=(l==2*h+d-1)
    raw=fall(l,d-1)
    if not extra:raw=(-1)**(d-1-h)*factorial(h)*factorial(d-1-h)
    c,r=divmod(B*B*raw,factorial(d))
    assert not r and c
    def f(t,z):
        x,y=c*z,c*c*t
        if extra:x,y=y,x
        u,r=divmod(G(x,y,d,h,l),c*c)
        assert not r
        return u
    return f,c,extra
def verify():
    classes=cases=changed=bad=0
    for d in range(3,11):
        B=lcm(*range(1,d+1))
        for h in range(d):
            for l in list(range(d-1))+[2*h+d-1]:
                f,c,ex=chart(d,h,l)
                classes+=1
                assert f(0,0)==0
                for p in (2,3,5,7,11,13):
                    t=p
                    z=0
                    for k in range(1,6):
                        mod=p**(k+1)
                        assert f(t,z)%p**k==0
                        z=(z-f(t,z))%mod
                        assert f(t,z)%mod==0
                        u,v=c*z,c*c*t
                        if ex:u,v=v,u
                        assert F(h+B*u,l+B*v,d)%mod==0
                        if c%p==0:changed+=1
                        cases+=1
                    if (f(0,p)-p)%(p*p):bad+=1
    assert not bad
    print('charts',classes,'lift tests',cases,'nonunit gradient tests',changed)
def factors():
    # At equality allocate every p by all cyclic starting orders on each side.
    X,Y,d=7,15,3
    a=d-1
    L=[X-i for i in range(d)]
    R=[Y-i for i in range(a)]+[2*X-Y+a]
    assert prod(L)==prod(R)
    runs=exceptions=0
    for i in range(d):
        for j in range(d):
            rest=1
            for p in primes(max(L+R)):
                r=[val(x,p) for x in L]; s=[val(y,p) for y in R]
                if sum(r)==0:continue
                h=r.index(max(r));l=s.index(max(s))
                A=Counter()
                for ii in range(i,i+d):
                    for jj in range(j,j+d):
                        x,y=ii%d,jj%d
                        v=min(r[x],s[y]);A[x,y]+=v
                        r[x]-=v;s[y]-=v
                assert sum(r)==sum(s)==0
                k=sum(A.values())-A[h,l]
                if k:exceptions+=1
                bound=val(factorial(a),p)+val(factorial(a-1),p)+val(lcm(*range(1,3*d+1)),p)
                assert k<=bound
                rest*=p**k
            runs+=1
    print('row 19 allocations',runs,'nonmaximal prime assignments',exceptions)
    for n,x,d,b,c,target in [(19,7,3,1,1,0),(52,21,5,2,1,0),(63,26,3,1,1,-6240),(627,222,3,1,1,4483512)]:
        y=n-x+d
        z=fall(x,d)+fall(y,d)-fall(x,b)*fall(y,d-b)-fall(x,c)*fall(y,d-c)
        assert z==target and (z==0)==(comb(n,x)+comb(n,x-d)==comb(n,x-b)+comb(n,x-c))
        print('control',n,z)
if __name__=='__main__':verify();factors()
def repeated():
    seen=ties=leftover=invalid=0
    for d in range(3,14):
        a=d-1
        for p in primes(3*d):
            cost=val(factorial(a),p)
            cap=val(lcm(*range(1,3*d+1)),p)
            for x in range(d,42):
                L=[val(x-i,p) for i in range(d)]
                for y in range(x+d,2*x+a):
                    S=[val(y-j,p) for j in range(a)]
                    e=val(2*x-y+a,p)
                    R=S+[e]
                    if sum(L)!=sum(R) or not sum(L):continue
                    seen+=1
                    if min(e,max(S)):ties+=1
                    assert min(e,max(S))<=cost+cap
                    E=sum(L)-max(L)+sum(R)-max(R)
                    assert E<=2*cost+val(factorial(a-1),p)+cap
                    if E:leftover+=1
                    if sum(R)-max(R)>val(factorial(a-1),p):invalid+=1
    assert ties and invalid
    print('local matches',seen,'both columns hit',ties,'possible loss',leftover,'ordinary factorial alone fails',invalid)
if __name__=='__main__':repeated()
```

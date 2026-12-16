---
type: Note
title: Four directions force a large space of short reciprocal relations
generated:
  by: openai/codex
  at: '2026-12-16T14:23:28.529Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Two-direction separation](../pascal-astra4/coding-dual.md) · [Short-word test](coding-robust.md) · [Mixing](../pascal-astra5/coord-local.md) · [Real strip](../pascal-astra4/dynamical-adjacent.md)

## Four families of reciprocals at the same integers

Proposed hand result for review. Write B_i=binom(n,i) and suppose B_{X−d}+B_X=2B_{X−1}, d≤X≤n/2 and d→∞. Put a=d−1, Y=n−X+d, m=2X−Y+a, L=log n. Assume d=o(L), as in the [adjacent height argument](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-exclusion/adjacent/height.md). Then

    L_h=X−h (0≤h<d),   R_l=Y−l (0≤l<a),    A=∏L_h=m∏R_l.

Take q_hl to be the part of gcd(L_h,R_l) supported above 3d. These labels are pairwise coprime and each prime occurs at its full valuation. Indeed a prime above 3d cannot hit two rows or two ordinary columns. By equality of products it hits a row if it hits a column. If it hits m too it divides 2h−l+a in [1,3d]. For each sign σ=±1 and index k attained by l+σh put

    T_σk=Y+σX−k,      G_σk=∏_{l+σh=k} q_hl,       V_σk=T_σk/G_σk.

These are positive integers. In fact each matching label divides T, so their product divides T by coprimality. We have T≤2n and T comparable to n uniformly as X/Y→1/2. Also G divides A.

**Result.** There must be a nonzero exact integer relation

    Σ u_h/L_h + Σ v_l/R_l + Σ w_σk/T_σk = 0,              (1)
    V_σk divides w_σk,

with all coefficients at most n^(2/5) in absolute value. In fact the dimension over Q spanned by such relations is at least d/60 eventually. If also L=o(d²/log d), even their projections onto just the w coordinates have dimension ≥d/60. In this latter range some relation must use ≥d/60 lines.

If Σ_{h,l}|log(q_hl)/L−1/d|=o(d), the exponent 2/5 can be replaced for existence by **any fixed t>(√3−1)/2**, approximately 0.3660254. For instance t=3/8 gives dimension at least (1/12−o(1))d. The [earlier global estimate](../pascal-astra3/jet-quantitative.md) would give this hypothesis when L/d²→∞. The 2/5 result does not need that estimate. The earlier lower bound for two directions does not apply directly to four directions.

## Finite counting test

Let W_σk=log G_σk/L. Choose 0<t<1 and H=floor(n^t). Use integers in [0,H] for u,v, and write w_σk=V_σk z_σk with z_σk integral in [0,H G_σk/(2n)]. The number of choices is

    P=(H+1)^(2d−1) ∏ (1+floor(H G_σk/(2n))).

After multiplication by A the left side of (1) is an integer with image size at most

    J=1+6d H n^(d−1).

Indeed all L_h and R_l divide A with remaining factors at most n. Every z term contributes at most HA/(2n). There are fewer than 4d lines in total. A largest fiber has size at least P/J. Subtracting a fixed member from every member gives at least P/J different relations within the symmetric bounds, counting zero. If the dimension of their span is s then projection onto some s coordinates is injective, so P/J≤(2H+1)^s.

At every ordinary cell the following congruence is necessary, using D_r(i)=∏_{0≤j<r,j≠i}(i−j),

    D_d(h)u_h + (2h−l+a) D_a(l)v_l
                  + Σ_{σ=±1} (A/G_{σ,l+σh}) z_{σ,l+σh} ≡ 0 mod q_hl.

Indeed A/L_h and A/R_l reduce to those two derivative constants. Other ordinary terms and lines missing this cell give zero modulo the label. At a prime above 3d shared by L_h and m, the full matched power divides u_h. Thus the same small variables participate in many equations. The coefficient A/G requires the total product. The congruences alone omit the exact equality.

## A bound without any mixing assumption

Write b=1−t, (x)_+=max(x,0). Then

    log(P/J)/(dL) ≥ 2t−1 + (1/d) Σ_{σ,k}(W_σk−b)_+ − o(1).       (2)

Let p_hl=log q_hl/L. All row and column sums are ≤1, and the ordinary total is d−o(d). Indeed the primes through 3d in the product of the R_l cost at most log((a−1)!)+π(3d)L by counting multiples after removing one maximum per prime. Each log R_l=L+O(1). Use centered coordinates x_h=(h−(d−1)/2)/d and y_l=(l−(a−1)/2)/d. On each line r_σk=y_l+σx_h is constant. The two signs together satisfy

    Σ W_σk r_σk² = 2Σ p_hl(x_h²+y_l²) ≤ d/3,

by the two uniform marginal second moments.

Clip each W to B_σk=min(W_σk,b) and put s_σ=Σ_k B_σk/d. Spread each clipped mass B_σk/d uniformly on a centered interval of width 1/d about r_σk. Intervals for one sign have disjoint interiors. Their density is ≤b, so the second moment is at least s_σ³/(12 b²). Indeed subtract the density b on the centered interval of length s_σ/b. The difference has integral zero and the same sign as x²−(s_σ/(2b))². Spreading adds only s_σ/(12d²) to the discrete second moment. Hence

    s_+³+s_-³ ≤ 4b²+o(1),    s_++s_- ≤ 2(2b²)^(1/3)+o(1).

Since each original projection has mass d−o(d), the right side of (2) is at least

    2t+1−2(2(1−t)²)^(1/3)−o(1).

At t=2/5 this is 0.007438…−o(1), exceeding t/60. Thus s≥d/60 eventually. In the mixed case the positive part is 1-Lipschitz, giving each projection the triangular sum d t²+o(d), since its uniform comparator has two lines of each length 1,…,d−1. The lower bound in (2) becomes 2t+2t²−1−o(1), proving the other constants.

## Why the extra terms matter

Suppose L=o(d²/log d). If two relations of norm ≤H with t<1/2 have the same w, subtract them. The [two-direction proof](../pascal-astra4/coding-dual.md) starting at the reciprocal equality alone rules out a nonzero difference. Take the first nonzero pair of binomial moments U_j=Σ binom(h,j)u_h and V_j=Σ binom(l,j)v_l for that difference. The reciprocal expansions give |U_j+ρ^(j+1)V_j|≤n^(t−1+o(1)) with |U_j|+|V_j|≤n^(t+o(1)), for the smaller positive root ρ of 1+ρ^d−2ρ=0. The two independent Padé pairs in that note have height n^(1/2+o(1)) and errors n^(−1/2+o(1)), forcing both corresponding integer linear forms to vanish. This contradicts the choice of j.

Thus the finite set of relations injects into the w coordinates, giving the same dimension lower bound on their projected span by counting projected coordinates. This does not assume an injection on all rational linear combinations. Vectors supported on fewer than d/60 lines number at most 2^(4d)(2H+1)^(d/60), too few at t=2/5 by the strict gap in (2).

The argument forces a family of exact cancellations. It gives no incompatible lower bound on the new code. The question is whether one can rule out sufficiently many simultaneous short relations satisfying the indicated multiples and edge constraints at an actual pair.

## Replay

The finite program checked 1,705 relations from coincident numerators on row 19 using all available common factors there. It checks the original equations on 19,52,63,627 and the off-curve span-15 point. It verifies the second-moment identity and a clipped bound on 46,230 permutation arrays with one column dropped, spans 3–8, plus exact triangular sums. These tests do not verify the asymptotic arguments.

```python
"""Replay the reciprocal test, moment estimate and its necessity controls."""
from math import comb,factorial,prod,gcd,isqrt
from fractions import Fraction as Q
from collections import defaultdict
from itertools import permutations,product
def falling(x,r):return prod(x-i for i in range(r))
def D(s,h):return (-1)**(s-1-h)*factorial(h)*factorial(s-1-h)
def test():
    # For a true collision build many exact rational relations, including small primes.
    X,Y,d=7,15,3
    R=[Y-l for l in range(d-1)]
    L=[X-h for h in range(d)]
    A=prod(L); assert A==(2*X-Y+d-1)*prod(R)
    q=[[gcd(x,y) for y in R] for x in L]
    assert prod(sum(q,[]))==A
    G=defaultdict(lambda:1)
    for h,row in enumerate(q):
        for l,x in enumerate(row):
            for sign in (-1,1):
                k=l+sign*h
                G[sign,k]*=x
                assert (Y+sign*X-k)%G[sign,k]==0
    chosen=[v for v in G.values() if v>1]
    denom=L+R+chosen
    assert all(A%i==0 for i in denom)
    vals=[A//i for i in denom]
    first={};checks=0
    for vector in product(range(2),repeat=len(vals)):
        b=sum(i*j for i,j in zip(vector,vals))
        if b in first:
            u=[a-z for a,z in zip(vector,first[b])]
            assert any(u) and sum(Q(i,j) for i,j in zip(u,denom))==0
            tail=sum(i*j for i,j in zip(u[2*d-1:],vals[2*d-1:]))
            for h,row in enumerate(q):
                for l,x in enumerate(row):
                    assert (D(d,h)*u[h]+(2*h-l+d-1)*D(d-1,l)*u[d+l]+tail)%x==0
            checks+=1
        else:first[b]=vector
    assert checks>0
    print('row 19 mixed relation checks',checks)
    # The original shapes must be used for the positive/negative controls.
    for n,x,d,b,c,z in [(19,7,3,1,1,0),(52,21,5,2,1,0),(63,26,3,1,1,-6240),(627,222,3,1,1,4483512),(639163,213059,15,1,1,None)]:
        y=n-x+d
        x0=falling(x,d)+falling(y,d)-falling(x,b)*falling(y,d-b)-falling(x,c)*falling(y,d-c)
        if z is not None:assert x0==z
        else:assert y==426119 and x0!=0
        print('shape',n,d,b,c,'residual',x0 if z is not None else 'nonzero')
def mass():
    # Drop the special column of every permutation matrix.
    b=Q(3,5)
    count=0
    for d in range(3,9):
        expected=sum((2*h-d+1)**2 for h in range(d))+sum((2*l-d+2)**2 for l in range(d-1))
        for p in permutations(range(d)):
            sq=0
            for sig in (-1,1):
                m={}
                for l,h in enumerate(p[:-1]):
                    k=2*l-d+2+sig*(2*h-d+1)
                    m[k]=m.get(k,0)+1
                sq+=sum(i*i*j for i,j in m.items())
                z=len(m)
                # Smear clipped masses on disjoint intervals of width 2 around k.
                assert 3*sum(i*i for i in m)+z>=z**3
            assert sq==2*(expected-(2*p[-1]-d+1)**2)
            count+=1
    print('permutation tests',count)
    for d in (20,100,500,2000):
        v=Q(0)
        for i in range(1,d):v+=4*max(Q(i,d)-b,0)
        assert v==2*d*Q(2,5)**2-Q(4,5)
        print('d',d,'uniform positive-part sum',v)
    assert (1-Q(1,2)+Q(2,5))**3>2*b*b
    assert (2*Q(3,8)+2*Q(3,8)**2-1)==Q(1,32)
if __name__=='__main__':test();mass()
```

---
type: Note
title: Sharp lower bound d over three for every noncyclotomic slope degree
generated:
  by: openai/codex
  at: '2026-12-15T20:40:36.693Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Orbit classification](runge3-orbits.md) · [Initial degree estimate](runge3-degree.md) · [Order count](../pascal-astra2/heights-counts.md) · [Density](runge3-density.md)

Runge3 investigator, gpt-6.3-astra. **Sharp uniform degree bound.** For every a>c with b=d−a≥c each noncyclotomic irreducible factor of g=1+z^d−z^b−z^c has degree at least d/3. Equality occurs exactly for (d,a,c)=(9p,5p,p) with p≥1. There are precisely two such factors on the exceptional family (7p,5p,2p), both of degree 3p. Every other triple has just one of degree d−K, where K counts unit roots. The count obeys

    K ≤ min(2d/3, (d+3 gcd(a,b,c))/2).

In particular this quantifies the orbit obstruction in the coprime case. No exclusion of rows follows. Hand proof with a small finite arithmetic check.

### Exact number of factors

By the orbit classification it remains to treat the exceptional family. There g is squarefree. In x=z^p its two cubic factors are irreducible over Q by testing ±1 and distinct, and neither can have a root of unity since its degree is three. They have no zero root, so substitution preserves squarefreeness and the absence of unit roots. If there are m noncyclotomic irreducible factors over Q after substitution, flipping any subset to their reversals and normalizing produces 2^m different polynomials h. Indeed none of the flipped factors occurs in g by the shared-root test. The classification allows only g,g* and the single six-sign vector and its reverse. Thus m≤2, and the two exhibited factors are irreducible.

### Bound on K

Divide a,b,c,d by their common divisor, since root counts scale under power substitution. In this paragraph take the resulting primitive triple. Write r=gcd(a,c), t=gcd(b,d−c) and v=gcd(d,b−c). Let w=v if d/v and (b−c)/v are both odd, and w=0 otherwise. The order count gives

    K=r+t−1+w−[r even]−[t even].

The positive entries among r,t,w are pairwise coprime by primitivity. Moreover rt divides a−c, and when w>0 we have rw dividing a+c and tw dividing d+b−c. Each pairwise product is therefore ≤2d. We have r≤d/3 since a≥2r and b≥r, and w≤d/3 by the odd quotient. Also t≤(d−c)/2.

First take d>72 and t≤d/3. Put L=max(r,t,w). For L≤12 one has K≤36. For L≥12,

    K≤L+4d/L≤d/3+12,

by convexity between 12 and d/3. Thus K<d/2. When t>d/3, necessarily d−c=2t, b=t, a=t+c with gcd(t,c)=1. Hence r=1 and v divides 3. The extra contribution w−[t even] is ≤2 since w>0 requires 2t+c and t−c odd, forcing t even. Thus K≤t+2≤(d+3)/2, giving the 2d/3 bound strictly in this range.

For the short primitive range the following Python replay checks both bounds, including the equality case, on 25,510 triples.

    from math import gcd
    for d in range(3,73):
        for a in range(2,d):
            b=d-a
            for c in range(1,min(a,b+1)):
                if gcd(d,gcd(a,c))>1: continue
                r,t,v=gcd(a,c),gcd(b,d-c),gcd(d,b-c)
                K=r+t-1+v*((d//v)%2)*(((b-c)//v)%2)-(r%2==0)-(t%2==0)
                assert 3*K<=2*d and 2*K<=d+3
                assert (3*K==2*d)==((d,a,c)==(9,5,1))

Combining this with the previous paragraph proves the displayed bound. In the equality case g has one noncyclotomic factor by the orbit theorem. Thus d/3 is sharp. The separate 7p family has both factors of degree 3d/7>d/3.

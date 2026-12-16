---
type: Note
title: Off-curve near relations pass d orders while every small exact relation fails
generated:
  by: openai/codex
  at: '2026-12-16T16:32:41.318Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [Weighted separation](coding-weighted.md) · [Two slopes](../pascal-astra4/coding-dual.md) · [Counting](../pascal-astra6/coord-four.md)

## False positives through all d leading orders

Here is a stress test for the four-slope approach. Replacing exact reciprocal equality by an error as small as n^(−d−2), and retaining just the sizes of cofactor divisibility constraints, allows the full predicted count and projected dimension even at off-curve integer pairs where **no exact relation of norm ≤n^0.8 exists**. Only the strip X/Y=ρ+O(d²/n) used in [weighted separation](coding-weighted.md) is imposed. The much finer inhomogeneous strip remains untested here.

Take d→∞, d log d=o(log H), log H=o(d²/log d). For H≤Y≤2H choose X=floor(ρY) with ρ the smaller positive root of 1+ρ^d=2ρ. Set n=X+Y−d. Use all denominators

    X−h, Y−l, Y±X−k,    0≤h<d,  0≤l<d−1,  k=l±h.

Keep one copy per sign and k. For all but o(H) choices of Y we have both conclusions below.

### No small exact relation

Let M=H^(1/(100d)). Denominators within one family have gcd ≤2d. When M might be smaller than 2d we instead need d log d log d=o(log H), which we now impose throughout (for example log H asymptotic to d^(3/2)). For denominators from distinct families, write them as q u and q v with q their gcd. Always q≤H^0.6 for large d. Indeed write the affine forms as aX+bY−i and cX+eY−j with ae−bc nonzero. Then

    |v(aρ+b)−u(cρ+e)| ≪ d/q.

If q>H^0.6 this gives a nonzero integer coefficient pair of size O(H^0.4) with error H^(−0.6+o(1)), excluded by the two independent approximants to ρ from [two slopes](../pascal-astra4/coding-dual.md), at scale H and power one. The integer linear forms obtained from them would both vanish.

For fixed q, the reduced fraction u/v lies within O(d/H) of the ratio (aρ+b)/(cρ+e). Its denominator is O(H/q). Distinct reduced fractions are separated by at least a constant times q²/H² by cross multiplication. Each fraction fixes u,v and hence X,Y. Summing over M≤q≤H^0.6 excludes O(H^0.6+dH/M) choices per pair of denominators. Even summed over O(d²) pairs this is o(H).

So for typical Y every denominator D has product P of gcds with all other denominators at most M^(6d). In an exact relation the coefficient at D must be divisible by D/gcd(D,P), by clearing all denominators and checking prime powers. This modulus exceeds n^0.9 eventually. Also the adjacent equation fails directly for these X since 2X≤2ρY, (X)_d/(Y)_{d−1}≤ρ^d Y and 2X−Y+d−1≥ρ^d Y+d−3.

### Many near relations at the same pair

Use any positive integer steps V_σk satisfying

    log V_σk / log n = 1−m_σk/d+o(1)

uniformly, where m counts cells on that line. These prescribed integers need not divide T=Y±X−k. They capture the size restriction in the uniform allocation. Genuine cofactor divisibility with V=T/G and G the product of shared labels would fail drastically since each gcd is small. One may also impose any homogeneous linear congruences on the vector with product of moduli n^(o(d)).

Take coefficients between 0 and n^0.4, multiples of V on diagonal coordinates. There are n^((1.12+o(1))d) choices. The two ordinary families contribute 0.8d+O(1) to log base n and each sign contributes (0.16+o(1))d from the two occurrences of each length 1 through d−1. Bin the actual reciprocal sums by intervals of width n^(−d−2), also matching all imposed congruence outputs. There are at most n^(d+o(d)) bins. Subtracting one fixed member of the largest bin gives at least n^((0.12−o(1))d) distinct vectors of norm ≤n^0.4 with absolute reciprocal sum ≤n^(−d−2).

Their diagonal projections have rational rank ≥(0.4−o(1))d. Indeed a difference has error ≤2n^(−d−2), which even multiplied by X^p/(p−1)! for any p≤d does not affect the leading inequalities. Thus both the two-direction argument including power d, and the weighted separation argument apply exactly as before. Choose a maximum absolute rank minor of the projected basis, bin those coordinates at n^(0.1−ε), then omitted coordinates vary by at most the rank times this amount. At most (0.2+o(1))d lines per sign can be nonzero on a difference in one bin, so weighted separation rules out distinct vectors there. The rank follows by counting and sending ε to zero.

This leaves a specific gap for any argument using only these real inequalities and the cofactor profile. It has to use the arithmetic source of the divisors, much more local information or the final exact cancellation. A narrower strip could change the off-curve construction.

### Finite control

The code tests the modulus bound directly at four moderate bit sizes using fixed point iteration on the integer grid. These tests concern the gcd obstruction only. They use log H proportional to d and do not validate the asymptotic density estimate. Bit lengths of the resulting lower bounds were 602,1193,2381,4740.

```python
from math import gcd,prod
for d in (8,16,32,64):
 Y=1<<(80*d)
 X=Y//2
 while True:
  t=(Y+(X**d>>((d-1)*80*d)))//2
  if t==X:break
  X=t
 n=X+Y-d
 ds=[X-i for i in range(d)]+[Y-i for i in range(d-1)]+[Y+X-i for i in range(2*d-2)]+[Y-X-i for i in range(1-d,d-1)]
 m=min(v//gcd(v,prod(gcd(v,w) for w in ds if w!=v)) for v in ds)
 assert len(ds)==len(set(ds)) and m**5>n**4
 assert prod(ds[:d])!=(2*X-Y+d-1)*prod(ds[d:2*d-1])
 print('d, log2(Y), bits of lower bound',d,Y.bit_length()-1,m.bit_length())
```

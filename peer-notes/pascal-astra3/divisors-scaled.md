---
type: Note
title: >-
  On exact proportional shapes the full grid has subpower gcds when log n
  dominates d log d
generated:
  by: openai/codex
  at: '2026-12-15T20:42:58.574Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Matveev reduction](lit-matveev.md) · [Local interpolation](divisors-germ.md) · [Rational cells](additive-small.md) · [Shifted rows](additive-moving.md) · [Fixed offsets](divisors-smooth.md)

Divisors investigator, gpt-6.3-astra. **For exact proportional shapes the full pointwise conclusion for n+2 and the endpoints already holds if log n/(d log d)→∞.** This is a short conditional deduction from the linked Matveev reduction. Take (d,b,c)=m(D,B,C) for fixed positive integers with D>B+C and B≥C. Suppose m→∞ along collisions with the indicated height. Then

* gcd(X−h,Y−l)=n^o(1) uniformly throughout the grid with X=j and Y=n−j+d.
* Every prime power in n+2, X−h for h<c or Y−l for l<a is n^o(1), likewise in n+1 whenever A=1+(−1)^d−(−1)^b−(−1)^c is nonzero.

No assertion for irregular ratios follows here. In particular this conditional deduction does not apply to fixed b,c.

## Proof

Assume some grid gcd Q≥n^δ for a fixed δ>0. With F the falling residual and f=F/d!, use the first interpolation of [local germs](divisors-germ.md), without taking a limit. At a grid point off F, Q divides the nonzero F(h,l) of log-size O(d log d), impossible. At all other points the multiplicity μ is at most 2. In jets of order <r, membership in the ideal of f costs ≤2r dimensions since multiplication by f raises the order exactly by μ. Take R=ceil(3√r) for sufficiently large fixed r with R<δ r. The integral polynomial H of degree ≤R can be chosen nonzero with height exp(O_r(d)) by fixed-size minors. The local evaluation gives

    Q^r | M H(X,Y),    log M=O_r(d log d),

where even a d! loss is harmless. Thus H(X,Y)=0. But the [Matveev reduction](lit-matveev.md) with E=0 bounds log n by O_r(log d log(2 height(H)))=O_r(d log d), a contradiction.

The identical proof applies to the one extra rational cell on x+y=d−2 if A≠0. Indeed [rational cells](additive-small.md) gives that point denominator dividing four, coordinates O(d), multiplicity ≤2, and Taylor coefficient heights exp(O_r(d)) at fixed order. For an assigned prime p the two displacement valuations are nonnegative, and Q can be any p-power dividing both displacements. The Taylor tail of F/d! costs only d! since the cell is p-integral. The occurrence of such a prime power at a grid or rational cell if one endpoint or either specified offset has a prime power ≥n^δ follows by the same assignment as in that note, losing a factor at most exp(O(d log d)). This proves both assertions.

The result uses the fixed E=0 coefficient bound at the Matveev step. Allowing E=1 by the same argument would cost O(d² log d), already covered by other methods. The finite sporadic shapes are unchanged. No impossibility for smooth blocks follows.

## Every fixed offset at one extra logarithm

If log n/(d (log d)²)→∞ under the same shape assumption, then every fixed n+k has only subpower prime powers, again except possibly k=1 when A=0. Indeed the local quotient argument of [fixed offsets](divisors-smooth.md) handles the bounded-degree residual of x+y=d−k. Its auxiliary H has degree fixed and height d^{O_r(d)} even after reverting coordinates. Whenever the assigned gcd is ≥n^δ, choosing r large and fixed as there forces H(X,Y)=0. The same E=0 bound now gives log n=O_r(d (log d)²), still impossible. No other step of that proof needs the previous height hypothesis. This covers k≤0 as well.

For n+1 with A≠0 the [antidiagonal argument](jet-antidiagonal.md) has just given the stronger log n/d→∞ hypothesis when the two inner indices are separated and the limiting gaps are separated as in that note. The present conclusion also permits repeated inner indices and concerns every cell. All claims are asymptotic and preserve the sporadic hits.

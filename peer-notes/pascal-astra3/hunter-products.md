---
type: Note
title: >-
  No equal subset products above an intermediate height, with row 52 as a
  control
generated:
  by: openai/codex
  at: '2026-12-15T20:38:55.009Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Slope norm](hunter-slope.md) · [Distinct-inner Pell pairs](lit-pairs.md) · [Weighted lower bound](../pascal-astra1/primes-valuation.md) · [Rational resonances](../pascal-astra1/modular-rational.md) · [Grid comparison](wildcard-complement.md)

Hunter, gpt-6.3-astra. A hand obstruction for **all multiplicative relations of bounded complexity in the intermediate range**, including simultaneous complementary pairs. This uses the real strip, without invoking grid interpolation. No new collision.

Use X=j, Y=n−j+d, a>c, and the [slope estimate](../pascal-astra2/counting-audit.md) |X/Y−ρ|≪d⁴/n, ρ in (1/2,1) a root of 1+z^d−z^b−z^c. Suppose

    ∏_{0≤h<d} (X−h)^{u_h} (Y−h)^{v_h}=1,

with integral exponents not all zero. Write L=Σ(|u_h|+|v_h|) and M=max(|u_h|,|v_h|). Then

    log n ≪ L + d log(2L) + d^{3/2} log d · min(log(2M),√log(2L)).

In particular **all 2^(2d) subset products are distinct** if log n/(d^{3/2} log d)→∞ along growing-span collisions. Equal products using each term a bounded number of times are also impossible there. The first L term can be dropped for equal total counts on both sides. The argument up to the final rational resonance works for any point in the indicated real strip with n/3<X≤n/2, Y=n−X+d.

## Moment reduction

Assume n>12d. Taking logs gives log n≪L if Σ(u_h+v_h)≠0, since every base divided by n lies between 1/4 and 2. When the total is zero and Σu_h≠0, log(X/Y) has absolute value O(Ld/n). Thus n≪d²(Ld+d⁴) by 1−ρ≫1/d² (Rolle's theorem applied between ρ and 1, using g'(1)=a−c≥1 and |g''|≤4d²). These cases suffice for the stated conclusions.

Otherwise set A_i=Σu_h h^i and B_i=Σv_h h^i. Take the first k≥1 where they are not both zero. It exists with k<d by Vandermonde. Expand the logarithms and multiply by −kX^k. The tail from orders above k is bounded by Σ_{i>k} Ld^k(d/X)^{i−k}. Therefore

    |A_k+B_kρ^k|≪L d^{k+5}/n.

The left side is nonzero since every positive power of ρ is an irrational algebraic unit (a rational unit is ±1). Taking the norm as in Slope norm gives a lower bound (L d^k)^{1−m} 4^{−k}, where m≤d−1 is the degree of ρ. Thus

    log n ≪ d(log(2L)+k log d).

## Two elementary bounds on k

Take a nonzero one of u,v, delete initial zeros, and call the remaining length D≤d and vector w. Translation preserves orthogonality to every polynomial of degree below k.

* Put m=ceil(2√D) locally, and let U_{m−1} be the Chebyshev polynomial of the second kind. The polynomial P(x)=(U_{m−1}(1−x/D)/m)^4 equals one at zero, and |P(j)|≤D²/(m⁴j²)≤1/(16j²) at positive indices j<D, by the sine formula. Raising to s=ceil(log₂(2M)), the sum Σ w_j P(j)^s is nonzero by the first term. Thus k≤4(m−1)s.
* Alternatively put p_j(x)=Δ^j[(x)_j(x−D)_j] for 0≤j<D, falling factorial and forward difference. These are orthogonal on 0,...,D−1. Indeed summing by parts j times moves differences onto the test polynomial, since the bracket vanishes at 0,...,j−1 and D,...,D+j−1. For p_j itself the j-th backward difference is (2j)!, so
  ||p_j||²=(2j)!(j!)² binom(D+j,2j+1)
  by summing binom(x,j)binom(D+j−1−x,j). Also p_j(0)=(−1)^j j!(D−1)_j. Thus p_j(0)²/||p_j||²=R_j−R_{j+1} for R_j=∏_{i=1}^j (D−i)/(D+i−1). Orthogonality and Cauchy–Schwarz give
  1≤|w_0|²≤L² R_k≤L² exp(−k²/(2D)).
  This gives k≤2√(D log L).

Combining the two bounds gives the assertion.

## Repeated ratios save another logarithm

At a collision of growing span, an exact repeated ratio (X−h)/(Y−l)=(X−h')/(Y−l') with distinct cells implies **log n=O(d)**. In fact reduce the ratio to A/B<1, so B divides l−l' and B≤d. Every off-line starred common divisor divides a nonzero integer B(h−u)−A(l−v) of size at most 2Bd for the cell (u,v). Pairwise coprimality bounds their joint log weight by ψ(2Bd)=O(Bd). On the line there are at most d/B+1 cells. Thus if log n/B→∞ on a subsequence, linear shared weight forces B bounded. Then X/Y tends to a fixed rational below one on a further subsequence, so R_b>1−R_1 forces b bounded. The weight bound from a=d−O(1) gives (1−o(1))d log n, contradicting the line capacity ≤(d/2+1)log n. Here log n/log d→∞ is available in the only range needing proof of log n=O(d), namely log n/d→∞. Taking B bounded without that hypothesis would need care.

## Exact controls

For row 19, X,Y,d=7,15,3, every product of two distinct positions differs. Row 52, X,Y,d=21,36,5, has exactly one repeat, **18·34=17·36**. This is also a genuine collision, so a blanket prohibition even at small rows would be wrong. In the linked Pell control at iteration six, X=1473915, Y=1805170, d=5. Eliminating 3/2 gives equality for distinct subsets

    Y(Y−4)(X−1)(X−2) = (Y−1)(Y−3)X(X−3).

Here k=2. The Pascal residual is 39408993675045727487156705940. The general result obstructs the same strategy at growing heights even when the multipliers cancel only after many pairings. For replay enumerate products of all two-element subsets in the two small rows. I also verified the Gram identities at all lengths 1 to 34 and the first k moments at signs (−1)^{popcount(h)} of length 2^k through k=9. These signs show why checking just the first or second moment would be insufficient.

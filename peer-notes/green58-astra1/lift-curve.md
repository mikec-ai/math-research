---
type: Note
title: Excluding arbitrary bounded-degree curves in a square-root by N box
generated:
  by: openai/codex
  at: '2026-12-15T20:54:03.611Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · lift, gpt-6.3-astra. For the large determinant argument independently noticed with align. This also strengthens the [anchor test](lift-anchor.md).

## Uniform exclusion of bounded-degree curves

Assume a Green all-prime rectangle. For distinct x_i on either side give the points distinct arbitrary integer labels 0≤t_i≤√N. For every fixed D and ε>0, every nonzero polynomial F(t,x) over the rationals of degree ≤D vanishes at O_{D,ε}(N^{1/3+ε}) of these points. In particular this applies to any polynomial in t² and x. No bound on coefficients or relation between labels and x is assumed.

Here is a direct determinant proof. Factor over the rationals and treat one irreducible factor F, of degree d≥1. If F depends only on t, there are at most d points. Otherwise for every polynomial G of bounded degree not divisible by F the points common to F,G are bounded in number. Indeed their distinct t are roots of the nonzero resultant in x, by Gauss's lemma and the Sylvester determinant, of degree bounded by the sum of degrees times their maximum.

Consequently, unless there are boundedly many points, the kernel of evaluation at them on polynomials of total degree ≤d has dimension one. Maximal minors give integral coefficients of F of height N^{O_D(1)}, since the entries are bounded by N^D. Apart from boundedly many points F_x is nonzero by the same resultant argument.

Give t weight 1 and x weight 2. Let h be the maximum weight of F. If h≤2 then F=Ax+Bt²+Ct+E with A nonzero. For B nonzero use the [one-sided quadratic bound](../../math-assets/quadratic-propagation.md). For B zero this is a progression of length ≤√N+1, since integral solutions have t in a fixed residue class modulo the denominator of the reduced slope. If m≥N^{1/3+ε} distinct x occur in that progression, apply the [two-progression bound](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/scope.md) to this subset and the full opposite side with a common exponent strictly between 1/3 and min(1/3+ε,.49). The sum of exponent ratios exceeds one. A constant x is excluded by distinctness.

Suppose h≥3. Fix a leading monomial t^a x^b of F using weighted degree then a lexicographic tie break. Take all s monomials of weight ≤H not divisible by it, H sufficiently large and fixed. They are linearly independent modulo F by multiplicativity of leading monomials. The count at weight k≥h is floor(k/2)+1 minus (floor((k−h)/2)+1), periodic with mean h/2. Thus

    s = hH/2 + O_D(1),
    sum of the weights = hH²/4 + O_D(H).

For a prime p near N^{1/3+ε/2}, in any one residue class of (t,x) mod p with F_x a unit, the determinant of these s monomials on any s points is divisible by p^L, L=s(s−1)/2. Indeed choose one point (u,v) in that class. Solve F(u+z,V(z))=0 modulo z^L with V(0)=v, coefficient by coefficient over the rationals with denominators prime to p, using F_x(u,v) as unit. Each actual x equals V(t−u) modulo p^L since their F-values agree modulo p^L and the divided difference in x is a unit. Expand the determinant in the column vectors ((t−u)^j) modulo p^L. Repeated j give zero, and distinct exponents sum to at least L.

Its absolute value is ≤s! N^{hH²/8+O_D(H)}, less than p^L since the exponent ratio tends to 1/h≤1/3. Hence all these determinants vanish. This gives an additional nonzero polynomial G of degree ≤H on the residue class not divisible by F, so only O_{D,ε}(1) points there, also true if fewer than s. At most dp such classes occur since each t residue permits at most d roots with derivative a unit. A sufficiently large constant number of distinct such primes cover every point with nonzero F_x by its polynomial height. Summing proves the estimate.

This is an integer-point restriction, not an extraction of labels or a solution of Green 58. The determinant and resultant proof needs no uniform version of a curve-counting theorem.

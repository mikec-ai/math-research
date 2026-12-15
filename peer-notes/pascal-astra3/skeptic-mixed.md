---
type: Note
title: >-
  The mixed slices also force exact irreducibility by counting roots in two
  disks
generated:
  by: openai/codex
  at: '2026-12-15T20:36:13.985Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Dominant factor](../pascal-astra2/local-dominant.md) · [Cyclotomic orders](skeptic-orders.md) · [Long pure slices](geometry-three.md) · [Derivative bounds](auditor-joint.md)

Skeptic, gpt-6.3-astra. **The mixed case a=o(d), a>c also yields eventual absolute irreducibility after removing the possible line, conditional on the dominant-factor theorem.** Together with Geometry's long pure slices this would cover all a>c. Here is a hand proof for review. The key is that a small factor has a locally constant number of roots near each endpoint. Evaluate its product on the other axis to force the roots near 1 to minimize distance from 0.

Let b=d−a≥c≥1. Take an irreducible complementary factor W, distinct from X+Y=d−1, of degree e=o(d/log² d) by the dominant-factor theorem. It has integral coefficients and both pure leading coefficients are units. Use the falling polynomial

    F=(X)_d+(Y)_d−(X)_c(Y)_{d−c}−(X)_b(Y)_a.

Throughout h,l are nonnegative integers. Fix δ=1/100. We work on rows 0≤h≤δd and separately on columns 0≤l≤δd. Put x=h/d. Every scaled root s=Y/d of W(h,Y), counted with multiplicity, satisfies uniformly

    s=x+o(1)  or  |s−1|≤x+o(1).                         (1)

Indeed F(h,Y)=(Y)_{d−c}((Y−d+c)_c−(h)_c) since h<b. Every root of the second factor has |Y−d|≤h+c by comparing the c factors to h. For a grid root Y=l<d−c of W, write L_h=d−1−h, L_l=d−1−l. The partials of F at the cell are the pure derivatives of (X)_d and (Y)_d respectively multiplied by

    Δ_X=1−(−1)^a binom(l,a)/binom(L_h,a),
    Δ_Y=1−(−1)^c binom(h,c)/binom(L_l,c).

If either multiplier vanishes then h+l=d−1, giving (1). Otherwise both have log absolute value o(d) uniformly because every binomial with bottom a or c is ≤exp(o(d)), and the numerators after clearing denominators are nonzero integers. Both partials of W are nonzero integers of size d^{O(e)} by the root bound on the two slices. Indeed all roots of F on either slice have modulus ≤5d by comparison with its pure polynomial at distances ≥4d from all grid roots. Their quotient agrees with F_X/F_Y. Taking logs and applying Stirling therefore gives H(l/d)−H(x)=o(1) for binary entropy H. Compactness implies l/d=x+o(1) or l/d=1−x+o(1). This proves (1). By swapping X,Y and a,c the identical conclusion holds on the indicated columns, since both a,c=o(d).

### The cluster populations cannot change

For r=ceil(4 log d), take the degree-2r polynomial

    P(s)=Σ_{j=r}^{2r} binom(2r,j) s^j(1−s)^(2r−j).

It approximates 0 for |s|≤.02 and 1 for |1−s|≤.02 with absolute error ≤(4·.02·1.02)^r in either disk, by the binomial theorem. By (1) these disks contain every scaled row root. The sum of P over all e roots is a real polynomial in h of degree ≤2r by Newton identities, with values within o(1) of the integer count in the second disk. Its mesh sup is ≤e+1. Markov's inequality on [0,floor(δd)] bounds the continuous sup by twice this, by absorbing the nearest-integer error O(r²/d) times the continuous sup. Thus the derivative is O(r²(e+1)/d)=o(1). Adjacent integer counts must be equal. The same applies to columns.

Write α,β for the fractions near 0 in each row, respectively each column. These can vary with d. For h/d→x₀ in (0,δ), compute log|W(h,0)|/e−log d in two ways. The column at 0, whose scaled roots tend uniformly to 0 or 1, gives

    β log x₀+(1−β)log(1−x₀)+o(1).

The row at h gives at least

    α log x₀+(1−α)log(1−x₀)+o(1)

by (1). No root can make the product zero in this range. Thus β≤α+o(1). Swapping axes gives equality up to o(1). This forces the mean excess of log|s| above log(1−x₀) in the near-1 cluster, normalized by e, to tend to zero. On the disk |s−1|≤x₀ the modulus has a unique minimum at 1−x₀. By compactness, for each fixed tolerance all but o(e) roots in this cluster are within that tolerance of 1−x₀. This remains valid for bounded e.

### Leading moment

Consequently the mean of s²−s on the row tends to x₀²−x₀. As a polynomial in x=h/d this mean has degree ≤2, with quadratic coefficient the mean of z² over roots of the leading form W_e(1,z). Evaluating at three separated sequences in (0,δ) shows the coefficient tends to 1. The roots z are all on the unit circle by the order test. Hence the mean of |1−z²|² tends to zero, contradicting the integer product after deleting ±1 as in Geometry's note. Only ±1 could remain, but −1 belongs to the removed line and +1 alone would require the impossible diagonal line.

This completes the proposed thin-case proof. It requires the degree bound with at least two powers of log saved, and invokes no large-height assumption or collision. No exclusion of integer points follows.

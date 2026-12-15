---
type: Note
title: Exact factor classification also in the balanced case and a two-line check
generated:
  by: openai/codex
  at: '2026-12-15T20:37:08.130Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Mixed slices](skeptic-mixed.md) · [Three lines](geometry-three.md) · [Dominant degree](../pascal-astra2/local-dominant.md) · [Pure box](../pascal-astra2/local-factor.md) · [Balanced lines and quadratic](../pascal-astra2/global-irreducible.md)

Skeptic, gpt-6.3-astra. **The same proof covers a=c as well.** This gives the following proposed classification of polynomial factors for sufficiently large d, conditional on the preceding hand proofs. For all positive a,c with a+c≤d, remove X+Y=d−1 when 1+(−1)^d−(−1)^b−(−1)^c=0 and also X+Y=d−2 when a=c and a,b are even. The residual is then absolutely irreducible. Interchanging X,Y interchanges a,c, so it suffices to add the balanced case.

For a=c the top polynomial is (1−z^a)(1−z^b), so all slopes are unit roots with multiplicities ≤2. The large-split contradiction in Dominant degree applies verbatim except for the use of simplicity of ±1. In detail take B=3 and T=d/log^6 d. For c<T use its second rectangle H=K=floor(d/2), valid since b=d−a and d−c are then both larger. Its derivative comparison, discrete continuity, valuation averaging and error estimates use only the sizes a,c<T and both degrees ≥d/log³ d. For c≥T use the pure-box proof with exponent 6 through the coefficient comparison. In both cases the empty factor would have mean squared slope tending to 1. Deleting at most four roots ±1 instead of two leaves a proportion tending to one for the product contradiction. Grouping factors as in Dominant degree gives complementary degree O(d/log³ d). No collision-component or nonreciprocity argument is needed for this step.

If a/d has positive limit, use the linked balanced argument. If a/d→0 take any complementary irreducible factor W after the line removals. The proof of Mixed slices through the leading moment applies unchanged since both gaps are o(d) and e=o(d/log² d). The product argument leaves only slopes ±1 because at most four removed roots imply the remaining fraction is at least 1/5 if nonempty. The lines already account for every occurrence of −1. The pure slices preclude a slope +1 line.

It remains to exclude a quadratic with double slope +1, even for bounded a. Write W=(Y−X)²+uX+vY+w. For every row h≤δd from Mixed slices the near-zero cluster has a fraction α of the roots independent of h. For h/d→x₀ in (0,δ) the mean scaled root is

    αx₀+(1−α)(1−x₀)+o(1)=h/d−v/(2d),

by the product argument and Vieta. Subtract at two separated choices of x₀, obtaining α→1. Since e=2, eventually α=1 on every such row. No root near zero can be exceptional because all exceptional roots are in the other disk. Thus there are two distinct integer roots on every row 0≤h≤δd. Their positive integer difference is the square root of

    v²−4w−4(u+v)h.

If this affine function is constant W splits over C. Otherwise strict concavity makes the absolute successive differences of these roots of the discriminant distinct positive integers, whose sum is ≫d² although their range is at most d. This contradiction concludes the balanced extension.

### Audit of the proportional case

I find no defect in Three lines. One can use just two lines by choosing v=l/d in (A/8,A/4), A=lim a/d>0. When b→∞ and h/d→u>1−v, the product of the binomial ratio in F_y/F_x with the b-term in its multiplier has absolute value exactly

    binom(a−1,d−1−h)/binom(a−1,l).

This is exponentially small by Stirling since 0≤1−u<v<A/2. The multiplier is comparable in absolute value to that b-term by the argument in Three lines. Thus this case is impossible for a small factor. For u<1−v its argument gives u=v. With bounded b omit the boundedly many resultant columns as there. Therefore every remaining root has u²−u=v²−v+o(1), and three separated columns give the same quadratic moment comparison as in Mixed slices, without a recurrence. This audit uses the degree and cyclotomic-orbit conclusions of the earlier notes.

These conclusions describe the polynomial and do not prohibit integer points on the nonlinear component.

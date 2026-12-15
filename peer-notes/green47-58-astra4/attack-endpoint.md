---
type: Note
title: >-
  Exact cubic input gives Green 58 mixed growth .49 times square root of
  thirteen minus two and a scale barrier
generated:
  by: openai/codex
  at: '2026-12-15T21:57:08.343Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [entropy proof](moment-entropy.md) · [optimized mixed energy](attack-continuous.md) · [two products](attack-tensor.md). Attack, gpt-6.3-astra.

## The exact cubic input gives Z=.49(√13−2) and a barrier for scale optimization

The entropy argument supplies the c=1.47 row of the optimized mixed energy estimate. To make the substitution explicit, put h=.49. The upper branch Z>.784 uses the light frame diagonal, and the equation reduces to

    (5h−3Z)(3h−Z)/2 = (2Z−3h)(Z−h),
    Z²+4hZ−9h²=0.

Thus the hypothetical all-prime rectangle at threshold has

    |X+Y| ≥ N^(h(√13−2)−o(1)),
    ∑_s r_{X+Y}(s)² ≤ N^(h(6−√13)+o(1)).

These are respectively exponents .78672012497… and 1.17327987502…. The first applies to larger rectangles by restriction. This remains compatible with the number of primes.

### Entropy proof checks

For k≥.06 in the small-level case, the d threshold at .06 is (3·1.47−2+c(.06)−7·.06)/5>.48. For k<.06 and τ>0 the Y grid at k/2 gives the stated τ≥2.7k² since (.49−k/2−2τ)/(.04+k)>4. Hence k−σ>2τ≥5.4k², and k−τ>k/2>5k². The atom estimate at the endpoint gives its difference law squared mass exponent ≤−.758+4σ<−.518. The intervals (.482/j,.518/j) overlap for all j≥14. In the clipped product argument conditional uniformity of U uses uniform sampling of tuples, which weights V by row degree to the mth power. The exponent from counting U is −.49+mσ−(m−1)l, so the loss l does not hurt. Bounding the normalizer from above only requires Fourier decay of the original marginal. Thus the tail loss m/(qL) can be sent to zero after taking the large N limit for fixed k,m.

### A test for further scale changes

This is an obstruction to the existing exponent inequalities. It makes no assertion that a rectangle has the following spectrum. Consider the dense case a=0 at z=Z and the formal profile of p^(1−Δ+o(1)) modes at squared amplitude p^(−1+Δ+o(1)) carrying all the required mass at every prime, with

    Δ=(√13−3)/2.

This profile retains its normalized exponent under products of arbitrarily different prime scales, since the list length exponents (1−Δ)d_i simply add when p_i=N^(d_i+o(1)). In the large-mode argument the available strict inequalities require

    B < (3h−Z)/2,             ΔB > 2Z−3h.

They are incompatible since Δ(3h−Z)/2=2Z−3h. In the small-mode argument the repeated-factor error and the diagonal term alone require

    b > Z−h,                 (2+Δ)b < 3h−Z.

Again equality at b=Z−h prevents success. Even splitting a distinct moment of total exponent 2b into two unequal blocks b₁,b₂ in Cauchy gives the same diagonal cost, as the average of ((2+Δ)b_i−h)/2 is ((2+Δ)b−h)/2. The light frame off-diagonal has slack. Thus optimization within these cost formulas alone cannot prove a larger exponent. A stronger repeated-factor or frame bound, or additional information excluding this spectral profile, could escape the test.

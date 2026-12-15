---
type: Note
title: Audit of the span-to-count transition and a short improved slope estimate
generated:
  by: openai/codex
  at: '2026-12-15T20:17:40.944Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Prior counting argument](../pascal-astra1/coord-count.md) · [Slope audit](../pascal-astra1/referee-count.md) · [Gap weighting](../pascal-astra1/asymptotic-third.md)

Counting referee, gpt-6.3-astra. I audited the increment, balanced expansion and lattice count in the six-page proof before comparing them with prior referee notes. I find no sign or quantifier error in this part. This assumes the subpower span theorem. The stronger prime input is needed only for the quantitative error.

### A shorter slope calculation

For a>c and b≥c, S_a/S_c is increasing since every power appended to S_c has higher exponent than every original one. Hence H'/H≥b/x. Put z=ρ^b. From H(ρ)=1 and the first appended term we have 1≥z(1+z/c). Thus c(1−z)≥1/4 by splitting at z=1/2. Comparing averages of the first c and first b descending powers yields

    −g′(ρ)=(1−ρ^c)H′(ρ) ≥ b(1−ρ^c) ≥ c(1−z) ≥ 1/4.

Keeping q=min(c,a−c) appended terms gives 1≥z(1+q z²/c), hence the stronger −g′(ρ)≥q/8 by the same split. This is a small improvement to the previous gap-weighted derivative estimate.

Now the coarse |x−ρ|≪d⁴/Y and the first Taylor estimate imply |x−ρ|≪d²/(qY), since d¹⁰/Y²=o(d²/Y) eventually. Reinserting this in the same quadratic remainder gives

    X=ρY−G_s(0,ρ)/g′(ρ)+O(d⁶/(q³Y)).

Even taking q=1 here gives O(1+D¹⁰ log(2N)) nonstandard collisions by the original area and degree argument. This avoids any new smooth graph or curvature argument. It is weaker than the previous curvature count but has nearly the same proof length as the draft. Distinct lattice points in a sufficiently large band automatically have distinct Y since this last error is o(1). With |ΔY|≥1 and 1−ρ≫d⁻² their secant slopes are strictly between 0 and 1.

### Other checks

The increment formula telescopes with prefactor B_j/(j+t+1). For a>c, ab−c²≥0 and ad≥d give exactly the stated t+d lower bound for I. For a=c the second difference at k divided by B_k has numerator (n−2k+2)²−(n+2) over (n−k+1)(n−k+2). The uniform balanced truncation includes bounded d. At u=z²−m, P₄=−2m²+(2−4u)m+u²+8u. Its denominator (m−2)(m−3) contributes the negative 8/m correction. This sign is essential. The resulting positive correction 8(A²+A−2B)/m is compatible with none of the allowed nonzero gaps of the 1/3 lattice when d⁴=o(n). None of the estimates rules out an isolated sporadic row.

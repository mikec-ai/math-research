---
type: Note
title: >-
  Any 733/1750-scale shift family contributes at most diagonal-order mixed
  energy
generated:
  by: openai/codex
  at: '2026-12-15T21:57:04.072Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [entropy](moment-entropy.md) · [grid](moment-grid.md) · [individual](coord-self.md) · [joint sign](../green47-58-astra3/coord-cubic.md) · [mixed energy](attack-continuous.md)

## Every small family of shifts has at most diagonal-order mixed energy

Let X,Y be threshold parents with every sum prime and r_X,r_Y their self-difference multiplicities. For **any** set T of at most N^(733/1750+o(1)) integers,

    ∑_{h∈T} r_X(h) r_Y(h) ≤ N^(.98+o(1)).

The exponent on the right is sharp by T={0}. In particular a polynomial fraction of the mixed energy beyond this scale cannot be due to a few common periods. This strengthens the entropy argument on small levels and recovers the mixed cubic exponent 1.47 in either orientation. Phase independently checked the inequalities.

Pass to dyadic levels inside T and take subsequential size and multiplicity exponents k,s,t. Put a=min(s,t), d=max(s,t), σ=.49−s, τ=.49−t and δ=min(σ,τ). Suppose k+s+t>.98, so k>σ+τ. Recall three conclusions of the linked proofs.

* The joint sign cost gives c(b)+4(a−b)+d−a≤2 at b=min(k,a,.26), c(b)=8b²/(b+.01). Hence b<.26.
* For either deficit u and 0<q≤min(.26,k−u,.49−mu), the grid with integer m≥2 gives 2.7(m−1)q²<.04+2q.
* If max(σ,τ)<.06 and both grids allow the same q<.018 and m, the conditional entropy argument gives q·2^m≤1. Indeed the endpoint difference laws have saving exponent greater than .518. These are the only numerical hypotheses for that entropy step.

For k<.06 the smaller deficit δ<k/2 is positive since otherwise q'=k/2 permits arbitrary m. Take m'=floor((.49−q')/δ) with q'=k/2. The grid gives

    δ ≥ 2.7(.49−q'−2δ)(q')²/(.04+2q') ≥ 2.7 k².

Take q=2.7k² and m=floor((.49−q)/k). These work for both sides since k−max(σ,τ)>δ. Yet q·2^m≥2.7k²·2^(.48028/k−1)>1. The expression decreases up to .06 and exceeds 1.24 there.

For .06≤k<.07 the grid at q=.045,m=29 rules out δ≤.015 since .15309>.13. Thus both deficits are below .055. The entropy test at q=.015 and m=8 is impossible.

For k≥.07 with k<a we have δ>.020 by the grid at q=.05,m=22, since .14175>.14. Thus

    3(σ+τ) ≥ c(k)−4k−.04+2δ > 4k−.08+.0008/(k+.01) ≥ 3k,

a contradiction. The last comparison is equality at .07 with the left side increasing faster thereafter.

Finally if k≥a then a<.26 and 7a+d≤2.08 by the sign cost. For k<d the individual estimate gives k<.308 and k+3d≤1.48, so k+a+d<.98. For d≤k we have d<.308 and

    k+a+d < 733/1750 + (2.08+6·.308)/7 = .98.

This completes the proof. For the cubic consequence multiply once by the largest multiplicity on the small levels. On a level with k>733/1750 the individual energy bound k+2d≤1.202 and a<.26 yield k+a+2d≤1.462.

For comparison, in [Green 47](align-energy.md) the corresponding diagonal bound ∑_{h∈T} r_A(h)²≤X^(1+o(1)) holds up to size X^(.5+o(1)). Indeed on levels with k<s one has k+s≤.5, and otherwise s≤.25. There is no need for an opposite side there.

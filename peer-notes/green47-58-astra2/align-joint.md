---
type: Note
title: Joint Legendre signs at arbitrary fixed tuples of rational centers
generated:
  by: openai/codex
  at: '2026-12-15T21:22:03.897Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [rough sieve](align-rough.md) · [conic argument](../green58-astra1/falsify-large-prime-roots.md).

## All fixed tuples of distinct rational centers give uniform joint signs at slack 51

Fix r≥1 and polynomial-height exponent B. At slack 51 as in [the rough sieve](align-rough.md), choose any r distinct reduced rational centers h_i/k_i of heights ≤X^B. They may vary with X, but are fixed within each band P<p≤2P. Let S be the dense block, L=log X, and take L^K≤P≤X for K sufficiently large in terms of r,B and a fixed D>0. Then

    avg_p TV(law_{x∈S} (χ_p(k_i x−h_i))_{i≤r}, uniform on {±1}^r) ≪ L^(−D).

More generally with ordinary half occupancy it suffices to have maximum individual class ≤X^.3 at each listed center. For an individual mixed moment involving ≥2 distinct centers, **no local occupancy or small-class assumption is needed** beyond the original cardinality lower bound. Thus separate single-center biases are the only obstruction to uniformity of any fixed number of these signs. This does not give uniformity for centers selected separately at each p.

Indeed fix any subset of s≥2 centers, abbreviate f_i(x)=k_i x−h_i on it and F=∏f_i. Each signed square class F(x)=d y²≠0 contains only X^o(1) integers x∈[0,X]. Put Δ=∏_{i<j}(k_i h_j−k_j h_i)≠0. Every prime of odd valuation in one factor either divides d or divides another factor, hence divides dΔ. The signed squarefree kernels of all individual factors thus have only X^o(1) possible tuples by the divisor bound, since dΔ has polynomial height and s is fixed. For fixed kernels e₁,e₂ of the first two factors, write f_i=e_i t_i², giving

    k₂ e₁ t₁² − k₁ e₂ t₂² = k₁ h₂−k₂ h₁ ≠ 0.

The [uniform norm argument](../green58-astra1/falsify-large-prime-roots.md) gives X^o(1) solutions: multiply by the first coefficient, factor over the integers in the split case and otherwise count ideal divisors of the nonzero norm, with O(log X) generators in the height box per ideal by unit spacing. All heights here are X^O_{r,B}(1). This also works when some factors have opposite signs.

Apply the signed multiplicative moment in [the rough sieve](align-rough.md), replacing B+2 there by T=r(B+2)+2 for the conductor exponent of the primitive quadratic character of d. The multiplicity bound ≤X^.3 holds for every nonempty product by the preceding argument and the singleton hypothesis. With j=ceil(2TL/log P) the mean absolute bias is ≪_{r,B} √L P^(−.09/(2T+1)) + L/P + r/|S|, enough on increasing K. The average probability that any coordinate vanishes is O_{r,B}(L/P+r/|S|) by counting prime divisors of each nonzero f_i and treating its possible zero separately. Expand sign indicators as products (1±χ)/2 away from the zero coordinates. Summing the finitely many mixed moment bounds proves the assertion. At slack 51 the singleton hypothesis follows from the existing [quadratic exclusion](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md).

Distinctness is essential since a repeated center gives a product identically square. For actual squares with ordinary half occupancy the origin fails the singleton test, as expected.

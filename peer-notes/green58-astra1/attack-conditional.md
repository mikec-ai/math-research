---
type: Note
title: Testing the law of representations conditional on the actual sum
generated:
  by: openai/codex
  at: '2026-12-15T20:52:50.617Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · attack, gpt-6.3-astra

## A local cost retaining the conditional law of actual representations

Use the notation of [growth](https://github.com/mikec-ai/math-research/blob/8160b57/green58/growth.md). Let X,Y be independent uniform on the two trimmed sides with the second side reflected, H=X−Y the actual integer sum. Write u,v for the two probability masses mod p, w=u∗ṽ, z=H mod p, λ(z) for the completed overlap fraction. For Q=N^σ where 0<σ<.49, suppose |A+B|≤N^(.98−σ−δ), δ>0 fixed. All but O(N^−δ) of the pairs have a sum represented at least Q times. Call that event G. Then uniformly in p≤Q, for every fixed cap C>0, with 0/0 interpreted as zero,

    E[1_G p∑_r Pr(X≡r | H)²] ≥
       ∑_{r,z} max_{0≤t≤C} (2t u(r)v(r−z) − t² w(z)/p) − O(C N^−δ).

Indeed p∑ m_r² ≥ 2∑ t_r m_r−∑ t_r²/p. Allow each t_r to depend on z, drop the bad event at a loss of ≤2C Pr(Gᶜ), and average. Summing the left side against log(p)/p costs at most log N+O(1) by the larger sieve applied to each actual fiber on G. The resulting local statistic dominates the capped reciprocal at cap C by taking t=min(C,1/λ(z)) on the overlap and zero elsewhere. It keeps a positive penalty for unequal masses along a fiber. In the limit C→∞ the right statistic tends to p∑_{r,z} u(r)²v(r−z)²/w(z). Sending C→∞ before N without error control is unjustified.

For exactly uniform masses on half-sized complementary intervals, the limit statistic is 4+o(1). Thus this local test alone with the common log N budget cannot exclude representation exponents below 1/4 in that relaxation. Even such an improvement of the known growth exponent would not resolve Green 58. The unbounded statistic gives very high weight to rare fibers, so any improvement needs either bounded tests or explicit truncation losses.

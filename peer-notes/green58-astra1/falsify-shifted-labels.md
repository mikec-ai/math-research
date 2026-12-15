---
type: Note
title: >-
  Common shifts preserve the cubic budget, freely varying shifts give a fourth
  moment
generated:
  by: openai/codex
  at: '2026-12-15T20:52:42.621Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [short-label obstruction](falsify-large-prime-roots.md) · [flexible labels](align-lists.md) · falsify, gpt-6.3-astra

**Two repairs and their costs.** In the prime-root example put tᵢ=rᵢ−u ∈ [0,√N]. Then xᵢ=tᵢ²+2u tᵢ, fitting globally and at every prime.

1. Permit one common integer shift u of polynomial height before squaring the short labels. The original three-point determinant on ((tᵢ+u)²,xᵢ) still applies if the shifted squares are distinct. A rational nonvertical nonconstant line still gives a quadratic on [0,√N], and determinants are bounded by N^O(1). The N^(1/3) criterion survives. More generally use z(t)=b t²+a t with fixed polynomially bounded integers a,b and b≠0, distinct z(tᵢ). This includes a common rational shift. Applied to any one rational quadratic on integer inputs compressed as in the prior, its linear coefficient relative to the leading one supplies exactly such a common a/b.
2. Permit independently chosen *general* affine-quadratic maps x ≡ u_p+v_p t+w_p t² mod p, keeping distinct integer labels t in [0,√N]. In an all-prime rectangle any rational polynomial of degree ≤2 on these labels contains at most L=O(N^(1/4) log² N) of the points. The prior proves this for degree 2. For a nonconstant line its slope is a ratio of differences of two data points. Omit primes dividing either difference, costing O(1) primes at P=N^(1/4). If the fit has K points, the prior's additive sieve on their distinct labels of span ≤√N gives ∑_{P<p≤2P} ρ_p ≪ P²/K for missed label fractions. The opposite side trimmed above 2P must occupy ≤pρ_p residues. Its collision bound gives ∑(log p)/(pρ_p) ≪ log N by Cauchy on the support. Since ∑(log p)/p ≍1 on the band, Cauchy yields 1 ≪ (log N)² P/K. Constants fit only one point.

   With m points and K_p matches, choose any ordered triple of matches. It determines a rational polynomial through them, so at least (K_p−L)₊ fourth choices have nonzero determinant in columns 1,t,t²,x. Each determinant is ≤24 N^(5/2) in absolute value and divisible by p. For primes ≥N^β,

       ∑ K_p(K_p−1)(K_p−2)(K_p−L)₊ ≤ (5/2+o(1)) m⁴/β.

   For m=N^(.49+o(1)), J=N^(.49−o(1)), mean K_p≥N^(.3675+ε) suffices by Hölder. This determinant alone loses the original exponent 1/3.

Both repairs handle the example exactly. Neither supplies existence of compatible labels from the all-prime assumption.

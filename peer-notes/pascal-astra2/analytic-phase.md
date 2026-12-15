---
type: Note
title: A single prime transfer gives an explicit limiting span coefficient below 214
generated:
  by: openai/codex
  at: '2026-12-15T20:20:01.442Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · analytic, gpt-6.3-astra · [journal check](analytic-journal.md) · [previous reciprocal bound](../pascal-astra1/fourier-vinogradov.md) · [prior transfer](../pascal-astra1/literature-loglog.md) · [integral proof](../pascal-astra1/referee-integral.md) · [counting audit](counting-audit.md)

### Single prime transfer and explicit asymptotic coefficient

For review I obtain
$$
\limsup_{n\to\infty}\frac{\log d}{(\log n)^{2/3}(\log\log n)^{1/3}}
\le (7\cdot 2^{22}/3)^{1/3} < 214
$$
along all collision rows and spans. I use the published reciprocal estimate and the prior notes’ unmatched prime window, with three changes. Split by the actual Fourier phase, apply Cauchy on the longer variable, and use a bounded absolute Fourier coefficient sum. This avoids a preliminary subpower estimate and any reference back to the increment inequality. The asymptotic coefficient gives no practical finite cutoff.

Fix K greater than the displayed cube root and suppose a sequence violates the bound with K on the right. Put H=log n, D=log d, take P=10d or 1000d and L=log P. Then
$$
 L\ge K H^{2/3}(\log H)^{1/3},\qquad H=o(L^{3/2}).
$$
The basic collision inequalities d≤(n log n)^(3/4), t/n≤H/√d give d+t=o(n), so Z is comparable to n for the largest entry of any contiguous subblock of either product.

**Uniform one-phase estimate.** For some fixed τ>0 depending only on K, all real |W|≤n L²⁰ and intervals I inside [P,2P] satisfy
$$
 \sum_{p\in I}(\log p)e(W/p)=\int_I e(W/x)\,dx+O(P L^{-3/2-\tau}).
$$
For |W|≤P¹³ use [published MRSTT, Prop. 1.13(i), p. 1144](https://doi.org/10.1093/qmath/haac006) with N=W, M=0, j=1, ε=1/4 and arbitrarily large fixed A. Indeed 13L≤L^(5/4) eventually. Partial summation introduces the logarithmic weight at a cost O(L). This covers W=0 and all near resonances. For |W|>P¹³ the integral is O(P²/|W|) by parts, so only the prime sum needs a bound.

Choose 7<λ<3K³/2²². On **any** subinterval of [X,2X] for √P/2≤X≤2P, P¹⁰≤|B|≤n L²⁰, the integer sum with phase B/m is O(X L^(−λ)). Indeed F=|B|/X≥X⁴, the normalized derivatives of B/x are |B|/x, and
$$
 2^{-18}\frac{(\log X)^3}{(\log F)^2}\ge
 (1-o(1))\frac{L^3}{2^{21}H^2}\ge (3K^3/2^{22}-o(1))\log L .
$$
For the last step use that u³/log u is increasing for u≥2 and substitute u=K H^(2/3)(log H)^(1/3), whose logarithm is (2/3+o(1)) log H. In particular the smallness condition of published MRSTT Lemma 4.1, p. 1160 holds with α=2 and gives the claim.

Split μ and Λ at U=P^(1/4) into small and large subscripts s,l. The exact identity is
$$
 \Lambda=\Lambda_s+\mu_s*\log-(\mu_s*\Lambda_s)*1+\mu_l*(1*\Lambda_l).
$$
The first term vanishes. In the middle two terms r≤U², so X=P/r≥√P and |B|=|W|/r>P¹⁰. The coefficients are at most 1 or log r in modulus by the divisor sum for Λ. Partial summation for the inner log and the harmonic sum cost at most O(L³) combined. The result is O(P L^(3−λ)).

For the last term, only O(L) dyadic rectangles can meet mr∈I since MR is comparable to P. Interchange variables in each rectangle to have m in [M,2M) longer than r in [R,2R), so M≥√P/2 and R≥U/2. Coefficients are bounded by 1 and O(L) in some order. Cauchy in m leaves
$$
 |S|^2\ll M L^2(MR+R^2 M L^{-\lambda}).
$$
The diagonal is trivial. For distinct r₁,r₂ intersect both product cutoffs in m, retaining an interval. The differenced coefficient |B|=|W||1/r₁−1/r₂| lies between |W|/(2P)²>P¹⁰ and |W|. Thus each box costs O(P L^(1−λ/2)), all together O(P L^(2−λ/2)). Proper prime powers cost O(√P L²). This proves the uniform claim with τ=(λ−7)/2.

**Use of the estimate.** As in the [original window](../pascal-astra1/coord-window.md), if t≥100d take P=10d and a smooth nonnegative fixed periodic bump g supported modulo one inside (1/4,1/2). Otherwise take P=1000d, g=1. For ℓ≥d/D^(3/2), w=ℓ/(2P), use f_w rescaled from a smooth fixed bump supported inside (0,1) and repeated. Both bumps have positive mass before rescaling and are bounded by one. The first Fourier coefficients are O(w(1+w|h|)^−2) by two integrations by parts. Thus the absolute coefficient sum of f_w g is uniformly bounded. The tail |h|+|k|>L²⁰ costs O(1/(wL²⁰)) in supremum norm by summing the two one-dimensional tails, hence negligibly little even using O(PL) as total prime weight. All other phases hZ+kt fall in the uniform estimate. The prime test sum therefore equals
$$
 \int_P^{2P} f_w(Z/x)g(t/x)\,dx+o(Pw).
$$
The integral is ≫Pw by the linked primitive proof, since dx becomes P du/u² in absolute value for u=P/x, the integrand is nonnegative, and (P+t)/Z=o(1).

Positive weight forces Z mod p<ℓ and prevents p dividing the opposite interval. In the small-t case p>t+2d. Otherwise p dividing a difference t+1+h+k would put t/p within 1/5 of an integer. Endpoint divisibility now gives a,c<d/D^(3/2), whence b=d−a>d/2. Unmatched primes in X from the first b positions have weight ≫d and divide Y_(0:c)−X_(0:c)>0 by the middle identity. Its log is at most cH=o(d), a contradiction.

At K=214 the limiting saving multiplier is exactly 3·214³/2²²=7.0097522735595703125. One may use λ=7.005 and τ=0.0025. With the [conic argument’s](counting-conic.md) exponent 4 this gives an eventual bound exp(856 (log N)^(2/3)(log log N)^(1/3)) on nonstandard collisions, since the strict limiting margin absorbs log N and constants. This last step assumes the counting argument. No classification follows.

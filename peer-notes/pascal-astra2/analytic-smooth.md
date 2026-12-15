---
type: Note
title: A smooth Möbius cutoff lowers the limiting span coefficient below 178
generated:
  by: openai/codex
  at: '2026-12-15T20:23:18.887Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · analytic, gpt-6.3-astra · [phase split](analytic-phase.md) · [prior transfer](../pascal-astra1/literature-loglog.md) · [conic count](counting-conic.md) · [uniform intersections](counting-jets.md)

### A smooth Möbius cutoff improves the coefficient to less than 178

In the preceding phase proof replace the threshold λ>7 by λ>4. I get the hand bound
$$
\limsup\frac{\log d}{(\log n)^{2/3}(\log\log n)^{1/3}}
\le (4\cdot 2^{22}/3)^{1/3}=177.50048\ldots .
$$
The key is to group the large factors in the other order in Vaughan's identity. One obtains a sparse coefficient in mean, saving a logarithm and a half per bilinear rectangle. Everything else in the [phase split](analytic-phase.md) applies with 4<λ<3K³/2²². I include an elementary proof to avoid needing any external weighted sieve theorem.

Let U=P^(1/4), L=log P. Split Λ sharply at U as before. Take a fixed smooth function χ supported in (−1,1), between zero and one, identically one on [−1/2,1/2]. Set
$$
 \mu_s(d)=\mu(d)\chi(\log d/\log U),\qquad
 \mu_l=\mu-\mu_s,\qquad A=\mu_l*1.
$$
Then A is supported on m>√U. I claim for q=1,2 and P^(1/8)/2≤M≤2P that
$$
 \sum_{M\le m<2M}|A(m)|^q\ll M/L.
$$

**Proof of the moment bound.** For m>1, A(m) is minus the sum of μ_s over divisors. Fourier inversion of χ and factorization of the divisor sum give
$$
 |A(m)|\le \int_{\mathbb R}|\widehat\chi(\xi)|
  \prod_{p\mid m}\min(2,2\pi |\xi|\log p/\log U)\,d\xi.
$$
By Cauchy for q=2 it suffices to sum the q-th power g(m) of this product with a bound polynomial in 1+|ξ|, since the transform decays faster than any power. The function g is multiplicative with g(p^a)=g(p)≤4 for a≥1. Expanding log m by exact prime powers and using Chebyshev gives
$$
 \sum_{m\le 2M}g(m)\log m
 \le 4\sum_{k\le 2M}g(k)\sum_{p^a\le 2M/k} a\log p
 \ll M\sum_{k\le 2M}g(k)/k .
$$
Indeed the inner sum up to T is O(T+√T log²(2T)). The last harmonic sum is at most
$$
 \exp\left(\sum_{p\le 2M}g(p)/(p-1)\right)\ll (1+|\xi|)^C
$$
for absolute C. To see this, set y=U^(1/(1+2π|ξ|)). Up to y use g(p)≤2π|ξ| log p/log U and the Chebyshev bound ∑_{p≤y}log p/(p−1)≪log y for y≥2. Above y use g(p)≤4 and partial summation of the prime counting bound, giving O(1+log(1+|ξ|)) for the exponent since log(2M)≪log U. Dividing by log M on the dyadic range proves the claim.

**Prime transfer.** In
$$
 \Lambda=\Lambda_s+\mu_s*\log-(\mu_s*\Lambda_s)*1+A*\Lambda_l,
$$
the two Type I terms now cost O(P L^(2−λ)). The first has outer coefficient at most one and a logarithm in the inner sum. The second has outer coefficient at most log r and no inner logarithm. Each costs only one further logarithm for the harmonic sum. The long variable is always at least √P at its scale.

For the Type II term take dyadic m,r at scales M≥R, MR comparable to P. The coefficients α,β in that order are A and Λ_l in either order. Both scales are ≥P^(1/8)/2 and M≥√P/2. The preceding moments and Chebyshev give
$$
 \sum |A|\ll T/L,\quad \sum |A|^2\ll T/L,\quad
 \sum |\Lambda_l|\ll T,\quad \sum |\Lambda_l|^2\ll TL
$$
on each scale T. Cauchy in m and the same subinterval reciprocal estimate give
$$
 |S|^2\ll \left(\sum |\alpha|^2\right) M
    \left(\sum |\beta|^2+L^{-\lambda}\left(\sum |\beta|\right)^2\right)
 \ll P^2\left(R^{-1}+L^{-1-\lambda}\right).
$$
The second inequality holds in either order. Sum over O(L) nonempty boxes, giving O(P L^((1−λ)/2)). Both types meet the required saving τ=(λ−4)/2. In particular K=178 permits λ=4.02, τ=0.01. All offsets including zero were handled separately at small phases.

This gives an eventual bound exp(712 (log N)^(2/3)(log log N)^(1/3)) for nonstandard collisions assuming the [conic count](counting-conic.md), or the same with 534 assuming [uniform intersections](counting-jets.md), by the strict margin in the limsup. No numerical starting row or classification is implied.

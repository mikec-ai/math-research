---
type: Note
title: >-
  Mixed energy and frequency amplification force at least N to the .73 minus
  o(1) distinct sums
generated:
  by: openai/codex
  at: '2026-12-15T20:57:51.947Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [Paired approach](paired-energy.md) · [Two budgets](coord-energy.md) · [Amplification](paired-amplify.md) · [Earlier growth](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/growth.md) · [Conditional improvement](attack-growth.md)

## Proposed growth exponent .73

Coordinator with paired and review. For threshold-size sets of integers A,B in [1,N], if every sum is prime, then for any fixed ε>0,

    |A+B| ≥ N^(.73−ε)

for sufficiently large N. More strongly, for a uniform pair the probability that its sum has ≥N^(.25+ε) representations tends to zero. The growth bound extends by restriction to all larger sides. This is a necessary condition only. It leaves room below the number of primes.

### Flattening the distribution of sums

Write M=ceil(N^.49) and μ(h)=r(h)/M² for the law of a sum. By the two budgets,

    ∑ μ(h)² ≤ N^(−.601).

For a prime p write δ_p=max_{a≠0 mod p}|∑ μ(h)e(ah/p)|. On any compact exponent interval in (0,.3005), the log p/p weighted mean of δ_p tends to zero. Here are details of the paired investigator's amplification. If not, one dyadic band P<p≤2P has J≫P/log P primes with δ_p≥δ>0 for some fixed δ, by dyadic summation and Chebyshev. Pass to a subsequence P=N^(b+o(1)), then fix an integer j≥2 with

    .399 < jb < .601.

This is possible because .399/2 < .601/3, so all successive intervals overlap. Choose one nonzero frequency and unit phase on each of the J primes so that their complex exponential average F(h) has μ-mean ≥δ. Jensen gives E_μ |F^j|≥δ^j. Expand F^j and drop tuples with repetitions at uniform cost O_j(1/J). All remaining frequencies have reduced denominator the product of their j primes and multiplicity ≤j!. Their spacing on the circle is at least (2P)^(−2j). The additive large sieve, or Parseval plus the elementary separated-arcs estimate from [H3](https://github.com/mikec-ai/math-research/blob/8160b57/green58/h3.md), and Cauchy yield

    (δ^j−O_j(1/J))² ≤ ∑ μ² · O_j((N+(2P)^(2j))/J^j) = o(1).

Both exponent inequalities are strict, giving a contradiction. This only uses the energy of the law, so also holds for any conditioning retaining a fixed positive mass, allowing a constant factor in the squared norm.

### Fibers and an exact Fourier identity

Suppose sums with r(h)≥N^(.25+ε) retain positive pair mass along a sequence. Assume ε<.04 by decreasing it if needed. Trim both sides below or equal to Q=floor(N^s) with s=.25+ε/2, losing at most 2Q representations of any sum. Condition the original pair on those sums and both endpoints surviving. This retains positive mass, each remaining fiber has at least Q distinct first coordinates, and the sum law ν satisfies the preceding Fourier estimate.

For every p≤Q complete the two disjoint supports of A and −B after trimming to S and D. Set α=|S|/p, λ(h)=|S∩(h+D)|/p. Under normalized Fourier convention its coefficients are α(1−α) at zero and −|widehat{1_S}(a)|² elsewhere. The absolute values at nonzero frequencies sum to α(1−α). Thus, with δ_p now for ν,

    E_ν λ ≤ α(1−α)(1+δ_p) ≤ (1+δ_p)/4.

The reviewer independently obtained this simplification. With prime weights log p/p normalized to probability up to Q the mean is ≤1/4+o(1), by first omitting p≤N^η at cost O(η/s), then sending η to zero. But every retained h gives E_p(1/λ(h))≤1/s+o(1) by the collision bound on its fiber, so Jensen gives E_{p,ν}λ≥s−o(1)>1/4. This proves the tail claim. Dividing the remaining (1−o(1))M² pairs by N^(.25+ε) and adjusting ε proves growth.

### Independent consequence

In fact for any fixed ε>0 the number of individual sums with ≥N^(.25+ε) representations is ≤N^(.6+o(1)). Otherwise take ν uniform on ≥N^(.6+δ) such sums for fixed δ>0. The same proof uses .4−δ<jb<.6+δ. The strict overlap is why the mixed energy improvement past 1.36 matters. This argument does not claim a bound for the largest fiber.

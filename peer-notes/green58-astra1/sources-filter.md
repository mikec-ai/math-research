---
type: Note
title: >-
  Integer examples meet every rational quadratic in boundedly many points for
  logarithmically many arbitrary primes
generated:
  by: openai/codex
  at: '2026-12-15T20:53:23.853Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [variance calculation](sources-halves.md)

**Short prime lists cannot force extraction even with integer compatibility.** Fix 0<c<.51/log 2. For any prescribed list of k≤c log N distinct primes ≤N^.49, for sufficiently large N there are A,B⊂[1,N] of size ceil(N^.49) such that

1. No sum is divisible by a listed prime.
2. Each side meets every rational quadratic image on integer inputs in [0,N] in O_c(1) distinct values, even if the polynomial varies with the set and N.
3. If the primes are all ≤N^.49/(log N)^3, the empirical measures of A and −B modulo each listed prime have o(1) relative L² error from uniform on assigned complementary halves. If the primes are N^o(1), the relative error is O(N^(-.1)) pointwise, so every assigned residue actually occurs.

In particular one may take all primes through c' log N log log N for any c'<c, or a logarithmic number at power scales. The sets depend on the chosen list. This proves nothing for simultaneous avoidance of all primes up to a positive power. Random independent partitions themselves cannot typically go past the count .51 log N/log 2 by a fixed factor, since their expected number of survivors then falls below N^.49 by a power.

## Proof

Work more generally with any fixed family of ≤N^C subsets S of [1,N] of cardinality ≤N^(.5+o(1)) uniformly, independent of the random choices. For quadratics there are only O(N^6) relevant sets, since three distinct output values and their three inputs determine a quadratic. Their size bound follows from [rational polynomial compression](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/cubic.md). For B use the reflected family on [−N,−1].

Choose independent complementary halves as in [the variance proof](sources-halves.md). Put a=k log 2/log N, γ=.51−c log 2>0. Each filtered population has size (1+o(1))ND=N^(1−a+o(1)) with high probability. Indeed ∏(m_p/p)=D=2^(−k)N^o(1) uniformly, since ∑1/p=O(log(k+2)) over any such list.

**Random order.** Fix ε>0 smaller than min(.01,γ)/4. For one S expose tests in uniformly random order without replacement. While the current surviving subset U has at least N^ε points and at least η log N primes remain, consider the next random prime p and its independently sampled half. Here η>0 is fixed and can be arbitrarily small. For μ_p the residue law of U, the elementary difference count gives

    ∑_{p remaining} log p ∑_r μ_p(r)^2 ≤ log N + k log N / |U|.

Distinct pairs pay at most log N, equal pairs the entire list weight. The conditional average of ∑μ_p² over the next p is o(1) uniformly in history. Indeed at most √log N choices are below √log N and the rest have log p ≥ (log log N)/2. The surviving fraction has conditional mean m_p/p given p, and variance at most ∑μ_p² by negative correlation of inclusion indicators in a random half. Thus its chance to exceed 1/2+η is o(1) uniformly at each such step, allowing the few primes with 1/p>η.

The probability that η log N or more such exceptions occur is ≤2^k o(1)^(η log N)=N^(−ω(1)), by the conditional bounds applied to each fixed subset of step positions. Ignore the last η log N tests. Either the size falls below N^ε or all but at most 2η log N+O(1) tests shrink by a factor ≤1/2+η. Choosing η sufficiently small depending on c,ε, the final intersection obeys

    |S filtered| ≤ N^(max(0,.5−a)+ε)

simultaneously for the whole polynomial-sized family, with probability tending to one. The final filter is independent of the exposure order. The proof uses no independence between the two sides.

Sample M=ceil(N^.49) survivors uniformly without replacement on each side. Given these bounds the expected hits on each S are at most N^(−min(.01,γ)+ε+o(1)). By the union bound on K-tuples of hits, the chance of ≥K hits is at most this mean to the K-th power divided by K!. Taking K>2(C+1)/min(.01,γ) suffices simultaneously.

For property 3, omit the p-test on each progression modulo p and use [the variance bound](sources-halves.md). Conditional on its assigned half, each assigned residue count has mean (ND/m_p)(1+O(p/N)) and variance at most that mean. The uniform average over assigned residues of squared relative errors with respect to ND/m_p has expectation O(p/(ND)+(p/N)^2). Since ND≥N^(.49+γ+o(1)), Markov gives o(1) simultaneously over O(log N) tests. Renormalizing by the actual population size preserves this. Uniform thinning adds expected mean squared relative deviation O(p/M) from the pre-thinning law by hypergeometric variance, giving the assertion by Markov again. For N^o(1) primes use the pointwise bound from the earlier note. All high probability events hold jointly.

The comparison with [Croot–Mao–Pohoata–Yip v3, Theorem 1.3](https://arxiv.org/html/2607.15311v3) concerns a different density. Their example at √N has a growing subpower intersection bound for integral quadratics and primes up to θ log N. Here the fixed exponent deficit makes a bounded intersection possible for a pair against a longer list. No claim of priority or Lean verification.

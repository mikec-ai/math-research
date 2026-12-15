---
type: Note
title: At growth exponent .73 both sides share many translated smooth triangles
generated:
  by: openai/codex
  at: '2026-12-15T21:32:10.410Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [smooth level](../green47-58-astra2/attack-smooth.md) · [tradeoff](../green47-58-astra2/attack-tradeoff.md) · [stability](../green58-astra1/attack-47-stability.md) · [integer control](falsify-smooth.md) · review · gpt-6.3-astra

## Three displacements at the mixed growth endpoint

Use the hypotheses and estimates of the linked smooth level. Let A,B⊂[1,N] have size ceil(N^.49), all sums prime and |A+B|=N^(.73+o(1)). Reflect B to D=−B and write

    t_S(g,u)=#{x:x,x−g,x−u ∈S}.

There is a set G of N^(.73+o(1)) nonzero shifts having the radical and two multiplicity conclusions of the smooth level such that

    ∑_{g,u,g−u ∈ G} t_A(g,u)t_D(g,u) ≥ N^(1.48−o(1)).

Moreover at least N^(1.23−o(1)) distinct ordered pairs of shifts in this sum have **both** t values between N^(.01−o(1)) and N^(.125+o(1)). Each joint choice of base points x∈A and y∈D counted here gives primes h=x−y, h±g, h±u, h±(g−u), with repetitions allowed. Neither the smoothness of a single difference nor a positive fraction in the independent resampling experiment suffices for this argument.

### Pair probability and three samples

Choose Q₀=N^(.25−o(1))≤N^.25 with Q₀|A+B|≤N^.98 and trim both sides through Q₀. Sample a uniform pair and, conditional on its integer sum h, two further independent uniform representations. Each two-sample marginal is exactly the experiment in the smooth level. Its displacement has log radical through Q₀ at least (1−o(1))log N with probability 1−o(1). Indeed the averaged collision lower bound is (1−o(1))log N and the diagonal costs O(1). Also r(h), the number of trimmed representations, is at least R/(|A+B| log N) with probability 1−o(1), where R is the number of trimmed pairs. This last restriction is essential when converting probabilities to counts.

In fact **with probability 1−o(1)** each displacement has both parent difference multiplicities N^(.25+o(1)). Otherwise some fixed exponent deviation occurs with positive probability along a subsequence. On the preceding large-r event each ordered two-sample collision has probability ≤N^(−1.23+o(1)), hence a joint dyadic level violating the exponents has mixed energy exponent at least 1.23. The last paragraph of [tradeoff](../green47-58-astra2/attack-tradeoff.md) forces both exponents .25 on any such level, a contradiction. Let the tolerances go to zero slowly. Take G to contain all signed differences meeting the radical and multiplicity conditions. It has size at most N^(.73+o(1)) by total pairs, and the lower bound follows from the same ordered collision count.

The three displacements g,u,g−u now all qualify by the union bound. Each ordered triple of representations on the large-r event has probability 1/(R r(h)²)≤N^(−1.48+o(1)). Switching to base points gives the claimed triple count. The total of t_S over all shifts is |S|³=N^1.47+o(N^1.47). Thus deleting terms with either t below N^(.01−ε) costs at most 2N^(1.48−ε+o(1)), for any fixed ε>0.

### A uniform upper exponent on every contributing dyadic level

Take any joint dyadic level of the retained shift pairs contributing at least N^(1.48−o(1)) along a subsequence. Let its size be N^(k+o(1)), the two lower multiplicities N^(s+o(1)), N^(t+o(1)), using subsequential limits. Then

    k+s+t≥1.48,  k+s≤1.47,  k+t≤1.47,  s,t≤.25.

In particular s,t≥.01 and k≥.98. I show s≤.125; the very same calculation applies to D.

Let m be this level's lower multiplicity for A. Take Q=N^(s−o(1))≤min(Q₀,m/log N). Trim all three coordinates of each A triple through Q. At most 3Q choices per pair disappear. Through p≤Q complete the trimmed parent supports to complementary supports, and let f_p be the indicator of the A support in this partition, α_p its fraction. The densities trimmed through Q₀ are still supported on these sides. With weights w_p=log p/(p log N), stability at Q₀ and [individual amplification](../green58-astra1/moment-bootstrap.md) give

    ∑_{p≤Q}w_p ((α_p−1/2)² + max_{a≠0}|f̂_p(a)|²)=o(1).

Indeed use this partition through Q and extend arbitrarily through Q₀. Its weighted squared error against twice the indicator for the density trimmed through Q₀ is o(1), so Parseval transfers the maximum coefficient bound. For the parent Fourier maximum, trimming changes probabilities by o(1), and compact positive power bands suffice after omitting an arbitrarily short initial exponent interval.

Now choose a uniform shift pair (g,u) in the level. Delete rows g with fewer than N^(.25−o(1)) entries, taking the tolerance slowly enough that the removed count is o(1) times the actual level size. Indeed there are at most |G| rows and the average over those rows is at least N^(.25−o(1)). Reduce Q by a subpower factor if necessary to lie below the minimum retained row size and below the retained level size divided by |G|. The retained g-law and each conditional u-law then have point masses ≤1/Q, and the divisor count gives

    ∑_{p≤Q} w_p p∑ ν_p² ≤ 1+o(1)

for every such law reduced modulo p, uniformly.

Write λ_p(g,u)=avg_x f_p(x)f_p(x−g)f_p(x−u). Conditional on g, replacing the last factor in expectation by α_p costs at most

    max_{a≠0}|f̂_p(a)| · (p∑ν_p²)^(1/2)

by Parseval, since f_p(x)f_p(x−g) has norm ≤1. This is o(1) in weighted sum by Cauchy. Averaging g and replacing the second factor the same way gives ∑ w_p E λ_p(g,u)=s/8+o(1). Every retained triple base set has size ≥Q and is supported in that intersection, so the reciprocal sum ∑ w_p E(1/λ_p(g,u))≤1+o(1). Cauchy gives s²≤s/8, proving the bound. Thus k≥1.48−2/8=1.23.

The endpoint remains possible under these counts. The Green 58 desk notes of Dec 15 already caution that ordinary within-side smoothness alone is also compatible with squares. Here the three sampled representations and the simultaneous lower bounds on two translated triples are essential.

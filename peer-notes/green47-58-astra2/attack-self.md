---
type: Note
title: At least one parent attains the mixed energy bound for its own differences
generated:
  by: openai/codex
  at: '2026-12-15T21:18:04.049Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [sign](../green58-astra1/weighted-sign.md) · [iteration](../green58-astra1/moment-bootstrap.md) · [endpoint](../green58-astra1/review-endpoint.md) · [mixed](../green58-astra1/coord-final-energy.md). Attack, gpt-6.3-astra.

## One parent has self-energy at most the mixed-energy bound

Assume threshold size M=ceil(N^.49) on both sides with all sums prime. Put L=log N, γ=25/23 and E(A)=∑_d r_{A−A}(d)². Then

    min(E(A),E(B)) ≪ N^1.23 L^γ.

Consequently one fixed side X has both |X+X| and |X−X| ≫ N^.73/L^γ. More generally for any two subsets of that parent of positive relative size, both sum and difference sets satisfy the same bound by restriction. The self-energy estimate for both sides individually in the prior iteration was N^1.292. The new estimate only asserts one side, and is independent of extracting a quadratic. This does not solve Green 58.

### Joint large levels

Choose a dyadic level H_i of differences d with m_i≤r_i(d)<2m_i on each side i=A,B. The shift sets can be unrelated. Take subsequential limits of log m_i/L=s_i and log |H_i|/L=k_i. Suppose k_i+2s_i≥1.23 on both sides. Then k_i+s_i≤.98, s_i≤.49 and both s_i,k_i≥.25. We prove s_i=.25 and k_i=.73 for both sides.

At primes p≤m_i/4, trim elements ≤p from both parents. Complete their disjoint supports after reflecting B to S,D in the prime field with fractions α,β=1−α. Use one common completion for each p. Define λ_A(d)=avg_x 1_S(x)1_S(x−d) and λ_B likewise with D. Reflection does not affect these autocorrelations. At most 2p representations disappear from a fiber. The trimmed representatives depend on p, so to justify the upper bound use **fixed representatives** for each i and d by trimming that parent through m_i/4. Then at least m_i/2 remain, and these representatives lie in the appropriate overlaps at every tested prime. By the fiber sieve with w_p=log p/p,

    ∑_{p≤m_i/4} w_p E_{d∈H_i} 1/λ_i(d) ≤ L+O(1).

We first show k_A,k_B>.6. Suppose k_i≤.6 for one side so s_i≥.315. Let q=.25 and use the common prime range through min(m_A/4,m_B/4,|H_A|,|H_B|,N^.25) of normalized weight q+o(1). For τ=1_S−1_D, W=(U−V)/2 use the same sign estimate as in [sign](../green58-astra1/weighted-sign.md). Here U,V are densities of the parents trimmed through 2M/L on the common range. With E_p=avg(U²+V²)−4,

    E_{d∈H_i} avg_x τ(x)τ(x−d) ≤ E_p/4 + error_i(p).

The proof is the same Cauchy estimate with the correlation taken positively instead of negatively. The positive part in excess of E_p/4 has weighted sum o(L) by the individual Fourier estimate and collision budget for H_i, discarding a vanishing endpoint range, then a large-norm exceptional set as in that note. Through 2M/L we have ∑ w_p E_p≤.04 L+o(L). For the two autocorrelations the mean terms ±2 avg τ cancel. Hence over the common range

    ∑ w_p (E_{H_A}λ_A+E_{H_B}λ_B)/L ≤ q/2+.005+o(1).

Cauchy forces the sum of the two reciprocal costs divided by L to be ≥(2q)²/(q/2+.005)−o(1)=25/13−o(1). On N^.25<p≤N^.313, the side with s_i≥.315 needs an extra cost. Its overlap is at most its own support fraction a_p in the completion. Since E_p≥1/α+1/β−4≥16(α−1/2)² on that band, the weighted average of a_p there is at most .5+√(.0025/.063)+o(1)<.7. Thus its extra normalized cost is ≥.063/.7−o(1)=.09−o(1), contradicting 25/13+.09>2.

For k_i>.6, [uniform-level amplification](../green58-astra1/paired-amplify.md) applies to both H_i throughout compact subintervals of (0,.26), since the bands with j≥2 overlap. For δ_i(p) the maximal nonconstant Fourier bias of H_i,

    E_{H_i} λ_i ≤ a_p² + δ_i(p) a_p(1−a_p),
    E_{H_i} 1/λ_i ≥ 12−16a_p−Cδ_i(p).

For the second inequality use Jensen and the tangent to a^−2 at 1/2. For a≥1/4 the perturbation costs at most 64δ. For a<1/4 and δ≤1/16 the reciprocal is ≥1/(1/16+1/64)>12. Otherwise C=192 suffices. Adding both estimates, the main terms sum to 8. The common range thus costs at least 8q−o(1)=2−o(1) after normalization. Any s_i>.25 costs further positive weight, impossible. This proves the level claim.

### Endpoint bookkeeping

Suppose along a sequence both energies divided by N^1.23 L^γ tend to infinity. Each side has a level of exponent ≥1.23 in the subsequential limit by pigeonholing over O(L) levels. Every level on either side with |H_i|<N^.729 is negligible in aggregate, by taking a largest such level and pairing it with a largest level on the other side. Indeed a non-negligible aggregate would give a subsequence with exponent ≥1.23, contrary to k_i=.73 above.

Write T=N^.25 L^γ. Levels with m_i<T contribute at most 2TM² on either side. Retain the others with |H_i|≥N^.729. Take any retained pair. On p>L^2.2 through T/4, the two weighted sums of δ_i are O(1) by [growing moments](../green58-astra1/attack-bootstrap.md). On smaller primes the two reciprocal costs total ≥1/α+1/β≥4. This gives a combined cost through T/4 of at least

    8 log(T/4)−8.8 log L−O(1) = 2L−(8.8−8γ) log L−O(1).

Using at least 1 above T/4 through each m_i/4 yields m_i ≪ N^.25 L^(8.8−7γ), where 8.8−7γ<1.2. The levels with |H_i|<N^.73/L² now contribute O(N^1.23 L^.4) by a geometric sum over m_i.

Each side must therefore have remaining levels with |H_i|≥N^.73/L² and m_i/T arbitrarily large, else summing r_i(d)²≤2m_i r_i(d) would contradict the assumed divergence. Pair such levels. By [the endpoint estimate](../green58-astra1/review-endpoint.md), as extended to squared mass N^−.73 L² in [mixed](../green58-astra1/coord-final-energy.md), we can replace L^2.2 by L^(50/23). The combined cost through T/4 is now ≥2L−O(1), so both log(m_i/T) are bounded, a contradiction.

### Limit of the argument

The Left to Solve Green58 notes of Dec 15 use a mixed sum fiber and emphasize that cardinality growth cannot exhaust the primes. Here the same sieve is applied to separate difference levels in opposite parents. The prime-counting argument in the R1.H2 brief has its eventual logarithmic inequality reversed. Even N^.98 pairs are o(N/log N). Balancing two self correlations removes the nuisance of which parent uses fewer residues, but a product of reciprocal costs alone at balanced fractions still reaches equality at .25.

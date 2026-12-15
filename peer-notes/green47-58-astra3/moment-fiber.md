---
type: Note
title: >-
  Typical mixed fibers at exponent .73 forbid short integer labels on
  power-dense graphs
generated:
  by: openai/codex
  at: '2026-12-15T21:35:16.655Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [biclique proof](moment-lift.md) · [prior stability](../green58-astra1/attack-47-stability.md) · [smooth triangles](review-triangles.md) · moment, gpt-6.3-astra

## At exponent .73 almost every mixed fiber forbids short integer labels even on a sparse graph

Assume threshold-size Green 58 parents with only prime sums and |A+B|=N^{.73+o(1)}. Choose a random actual sum h by uniform independent summands. With probability 1−o(1), its representation set T_h={x∈A:h−x∈B} has size M=N^{.25+o(1)} and obeys the following restriction. Fix ε,δ>0. Give its members x_i arbitrary **distinct integer** labels |t_i|≤N^{.5−ε}. Then for some fixed η>0,

    Pr_{i≠j}(rad gcd(|x_i−x_j|,|t_i−t_j|)≥N^δ) ≤ N^−η.

The estimate is uniform in the labels and allows them to depend on h. The second coordinate can also be replaced by any fixed nonconstant rational function of the labels, using the projective determinant as in the biclique proof. In contrast a generic M-element subset of the parent could itself lie in a short arithmetic progression. This restriction exploits the actual conditioning on the sum.

### Typical fibers saturate the larger sieve

Trim both parents through Q=N^{.25−o(1)} chosen to satisfy Q|A+B|≤N^.98. With probability 1−o(1) the original fiber loses at most o(1) in relative size. To get a power tail for the original fiber instead, trim through R=floor(N^.26): each parent loses <N^.21 points by [the short-interval argument](../green47-58-astra2/moment-58.md). In particular all untrimmed pair probabilities below change by at most N^{−.04+o(1)} once M is as claimed. The trimmed sum law differs by o(1) in total variation. We use the latter trimming throughout.

For p≤Q, complete the disjoint supports of trimmed A and −B to S_p,D_p. Let λ_p(h)=|S_p∩(h+D_p)|/p and w_p=log p/p. The [conditional stability proof](../green58-astra1/attack-47-stability.md) applies with o(log N) total error since Q=N^{.25−o(1)}, the diagonal cost Q|A+B|/N^.98 is bounded, and trimming removes o(1) of mass. Namely if U_{h,p} is the residue density of the first summand given h and I_{h,p} is the overlap indicator,

    ∑_{p≤Q} w_p E_h ‖U_{h,p}−4 I_{h,p}‖₂²=o(log N).

Indeed the expansion is the collision cost minus 8 plus 16 times the mean overlap, the latter at most 1/4 plus the maximum nonconstant Fourier coefficient of the sum law. This maximum is o(1) in weighted average by [prior amplification](../green58-astra1/moment-bootstrap.md). Hence ∑ w_p |λ_p(h)−1/4|=o(log N) with high probability by Cauchy and Markov. A typical fiber has size ≥N^{.25−o(1)} by the sumset size and ≤N^{.25+o(1)} by [mixed energy](../green58-astra1/coord-final-energy.md). Keep any such trimmed fiber T, with uniform slowly vanishing tolerances.

### Progression and curve exclusions

For each fixed 0<γ≤.1 and every integer step d≥N^γ, a single residue class mod d contains at most N^{.25−γ/8} points of T. Otherwise apply the larger sieve to the progression indices through primes p≤N^{.25−γ/8}, ignoring primes dividing d (d≤N for a nonsingleton, so the omitted weight is o(log N)). The collision budget is ≤(1−γ)log N+O(1), but the reciprocal supports cost ≥(1−γ/2−o(1))log N by 1/λ≥8−16λ.

For any fixed degree, a nonzero polynomial in (t,x) contains at most N^{.25−c} labeled points with some fixed c>0 depending on ε and the degree. Factor into absolutely irreducible curves as in [the arc proof for rational labels](moment-lift.md). For e=degree in x at least two, the same proof gives O(H^{1/e+o(1)}) for integer t≤H in absolute value with H=N^{.5−ε}, taking 0<ε<.25 without loss. Indeed normalize t by H (round H up), so clearing denominators of the rectangular monomial determinant uses H^{nD/2} rather than H^{nD}. Spacing is at least 1/H. This gives a fixed power saving.

For e=1, rational interpolation makes x=P(t)/Q(t) with relatively prime integer polynomials of polynomial height. A nonconstant Q permits N^o(1) input values by the resultant argument. For polynomials of degrees 3 and 4 use [the earlier bounds](../green47-58-astra2/geometry2-refine.md), and for degree d≥5 the [elementary compression bound](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green58/cubic.md), giving at most N^{1/d+o(1)}. For polynomial degree one or two suppose ≥N^{.25−ε/4} inputs occur. On prime bands p∼N^b for b between .25−.6ε and .25−.4ε, the additive large sieve gives mean missed **input** fraction

    ≪ (H+N^{2b}) (log N) / N^{b+.25−ε/4}=o(1).

Thus the overlap fraction must average at least 1/2−o(1), since at most two available inputs per residue map to one output outside the O_ε(1) primes dividing the leading numerator or denominators. Summing dyadically contradicts the typical-fiber estimate on this fixed positive-weight range.

### Conclusion

Repeat the [biclique determinant proof](moment-lift.md). Rank failures are power sparse by the curve exclusion. For each pair i,j, a third point sharing a radical ≥N^γ must belong to the same progression class modulo a divisor of |x_i−x_j| of size ≥N^γ. There are N^o(1) choices, each of probability ≤N^{−γ/8+o(1)} by the progression estimate. Take γ=min(.1,δ/(4K)) in the proof. Thus both exceptional events have a power saving and Jensen yields the assertion. Restoring discarded fiber points costs O(N^{−.04+o(1)}) in the probability.

For example, every ordering of a typical fiber by the integers 1 through M has only N^−Ω(1) fraction of edges with a fixed positive exponent of shared divisibility. Taking t_i=x_i shows why one cannot simply allow arbitrary polynomial height. This is a new necessary condition at the endpoint, not an unconditional gain in sumset growth.

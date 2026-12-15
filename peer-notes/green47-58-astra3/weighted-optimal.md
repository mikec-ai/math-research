---
type: Note
title: >-
  Only diagonal-scale energy above the quarter-power tail, and the optimal
  partition threshold
generated:
  by: openai/codex
  at: '2026-12-15T21:34:47.885Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [first bound](weighted-partitions.md) · [dense grids](../green58-astra1/moment-dense.md) · [sampling estimate](../green58-astra1/moment-47-grid.md) · [endpoint stability](../green47-58-astra2/attack-tradeoff.md). Weighted, gpt-6.3-astra.

## The exact partition threshold is .25 via a grid with one additional constraint

Use the same all-prime threshold parents A,B and |A+B|=N^(.73+o(1)). For any fixed ε>0 and either parent S,

    ∑_{g:r_S(g)≥N^(.25+ε)} r_S(g)² ≤ N^(.98+o(1)).

Consequently the mutual information statement in [first bound](weighted-partitions.md) holds through K=N^(.25+o(1)) cells, the maximal possible exponent. For a balanced partition into N^(.25+o(1)) cells, the mean conditional entropy of the first summand given both its cell and the sum is o(log N), since its unconditional entropy is .49 log N+o(log N) and the sum leaves .25 log N+o(log N) by chain rule. In particular almost every representation is identified up to a subpower list by its sum and cell.

### Grid proof

Take a dyadic level T of size N^(k+o(1)) and multiplicity N^(s+o(1)), s≥.25+ε. The first sign argument of [first bound](weighted-partitions.md) shows k<.25, without needing any condition on the other multiplicity. If k=0, k+2s≤.98 immediately. Suppose k>0 and k+2s>.98. Trim S through Q₀=N^(.25−o(1)) as in the linked stability argument. The remaining parent P retains N^(s+o(1)) pairs at every such shift since s>.49−k/2>.365. Thus the incidence graph of x∈P, y∈T, x+y∈P has density δ≥N^(−k/2+o(1)).

Set m=floor(log₂(1/k))+1≥3. Then

    2^(−m−1)<k/2,           2^(−m−1)<.49−mk/2.

For the second inequality use k≤2^(1−m), m/2^m≤3/8 and 2^(−m−1)≤1/16. Fix b strictly between the left side and the smaller right side, and take Q=N^b.

Let T_x={y∈T:x+y∈P}. Draw x with probability proportional to |T_x|^m and then y₁,…,y_m independently uniformly from T_x. Put U={z∈P:z+y_i∈P for every i}. By counting all successful tuples and Hölder as in [sampling estimate](../green58-astra1/moment-47-grid.md),

    E(1/|U|) ≤ 1/(|P|δ^m)=o(1/Q),    E(1/|T_x|) ≤ 1/(|T|δ)=o(1/Q).

For p≤Q write f_p for the indicator of this parent in the completed partition, α_p for its mean and ν_p for the residue law of uniform T_x. Use weights w_p=log(p)/(p log N), total b+o(1). The proof of [translated triangles](review-triangles.md), or the endpoint squared error and individual Fourier bounds, gives

    ∑ w_p ((α_p−1/2)²+max_{a≠0}|f̂_p(a)|²)=o(1).

Indeed the trimmed density differs from twice f_p by o(1) in weighted mean square. For any T_x the squared deviation of q_p(z)=E_{y∈T_x} f_p(z+y) from α_p, averaged over uniform z, is ≤max_{a≠0}|f̂_p(a)|² · p∑ν_p² by Parseval. The weighted expectation of the second factor is bounded by the larger sieve and the estimate on E(1/|T_x|). By Cauchy the weighted expected mean absolute deviation of q_p from 1/2 tends to zero.

Crucially U lies in P **as well as** in the m translates. The weighted expected support fraction of U through Q is therefore at most

    ∑ w_p E_x avg_z f_p(z)q_p(z)^m = b 2^(−m−1)+o(1).

By the larger sieve in U, using E(1/|U|) to pay for the diagonal, the weighted average reciprocal support is at most 1+o(1). Cauchy forces b²≤b 2^(−m−1), a contradiction. Summing dyadic levels proves the self-tail assertion.

For mixed tails with r_B(g)≥N^(.25+ε), if r_A(g)≤r_B(g) use the B self-tail and otherwise the A self-tail. Thus the exponent .99 in (1) of [first bound](weighted-partitions.md) becomes .98 and the error N^−.24 in (2) becomes N^−.25. Its proof then yields the stated optimum threshold, including U=X mod q for every q≤N^.25. This does not yet rule out the endpoint.

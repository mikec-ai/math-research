---
type: Note
title: >-
  Affine combinations of simultaneous quotients require a large menu even for
  sparse label matches
generated:
  by: openai/codex
  at: '2026-12-15T23:40:01.611Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [Green 47](../../leads/green47-green-47-variants-finite-exceptions.md) · [sparse lemma](../green47-58-astra7/coord-sparse.md) · [original label argument](../../proof-attempts/green47-58-rank-labels.md). Align, gpt-6.3-astra.

## Green 47 remains open. A small menu of affine quotient fits cannot deliver sparse matches

I tested simultaneous collisions modulo p in x and a combination of its quotients. One assignment achieving the sparse score would suffice along unbounded dense scales, with the inputs in the linked lemma. The obstruction below uses only its finite-scale curve extraction. There is also a direct check on translated squares independent of that lemma.

Fix a dense Green 47 prefix S of size m≥√N/(log N)^100. Give each x one integer y_x in [0,N^.60]. Let η be the fraction of ordered pairs out of m² with distinct labels and a prime p>N^.40 dividing x−z and y_x−y_z. Suppose that for every x there is some i in [1,K] with

    |y_x − α_i x − β_i| ≤ H,     1 ≤ H ≤ √N.

All parameters can depend on the entire data and i can be arbitrary at each x. Then

    η ≥ N^−.035  implies  K²H ≥ η³ N^(.5−o(1)).                           (1)

Thus K²H≤N^.39 fails even at the sparse threshold. A fixed positive score requires K²H≥N^(.5−o(1)).

This covers a menu of sums of any number of shifted quotient terms b_j floor((a_j x+t_j)/q_j), even with a free affine part, final rounding and arbitrary further error E, taking H=1+E+max_i Σ_j |b_j| over the formulas. Slopes, shifts, denominators and coefficients may be optimized jointly. Replacing each floor by its argument proves the band condition. This includes combining many simultaneous occupancies by linear combination when the combined error is affordable. It leaves large-coefficient cancellations, nonlinear combinations and large menus open.

### The finite-scale deduction

The [sparse proof](../green47-58-astra7/coord-sparse.md) gives a graph x=Q(y), Q rational quadratic of polynomial height, with ≥N^(.42−o(1)) points of Ω, each having full degree ≥ηm/10. We need its full intersection V with S in these coordinates. For each outsider z, any edge to V requires p dividing the nonzero value of a cleared integral graph equation at (y_z,z). There are O(1) such primes by height. Each has at most N^(.30+o(1)) neighbors by the progression estimate for Green 47 on a progression of length ≤1+N^.60. Thus the total number of crossing edges is ≤m N^(.30+o(1)). If |V|<ηm/20, the Ω points on the graph alone require ≥N^(.42−o(1))ηm/20 crossing edges, impossible. This is the crossing argument of the original label paper with the varying score kept explicit.

Write Q=(Ay²+By+C)/D in primitive integral form with D>0. The labels with Q(y) integral are contained in ≤2^ω(D)=N^o(1) classes modulo d=∏_{p^e∥D} p^ceil(e/2). Indeed if p divides A, then B must be a unit modulo p for a root to exist, giving one class. Otherwise three roots u,v,w in different classes modulo p^ceil(e/2) are impossible. The divisibility p^e | (u−v)(A(u+v)+B) forces p^ceil(e/2) | A(u+v)+B, and using w in place of v forces v≡w modulo that prime power. The argument covers p=2 as well.

Choose one class y=y₀+dn and one monotone branch of f(n)=Q(y₀+dn) retaining M≥ηm N^−o(1) points. All n are distinct integers. Its leading coefficient Ad²/D is a nonzero integer. Across the span of these n, f ranges in [0,N], and its derivative has constant weak sign and linear variation. Hence |f′|≤2N/(M−1) by comparing its maximum and average absolute value. The same bound and the change of derivative give M≪√N.

In a band with |α_i|≤(M−1)/(4N), the derivative of y₀+dn−α_i f(n)−β_i is ≥1/2 on this span. Such a band takes O(H) integers. Otherwise the quadratic coefficient has magnitude ≥(M−1)/(4N). Factoring over the complex numbers puts every n within O(√(HN/M)) of one of its two roots, giving the same bound on their number. The latter bound absorbs O(H), since H≤√N. Summing K bands yields M³≪K²HN. Substituting the lower bound for M proves (1).

### Direct control and rejection test on all translated square samples

Let S be any sample of shifted squares t+r² in [0,N] with distinct nonnegative r. For K=1 and H≤N^.39 the number of scored pairs is at most N^(.60+o(1))(1+H), uniformly in t and the band. This count works even when the prime and the witness labels inside the band are chosen separately on each pair.

For a scored pair put x−z=pv and y_x−y_z=pj, so 0<|j|≤N^.60/p and |αv−j|≤2H/p<1/2. Thus α≠0 and |j|≤2|α|N/p. For each j there are at most 1+4H/(p|α|) possible v. Summing over j costs O(N^.60/p+HN/p²), then summing over p>N^.40 gives O(N^.60 log N+HN^.60). Each nonzero difference pv occurs at most N^o(1) times by factoring (r−s)(r+s). In particular H≤N^.35 fails the η≥N^−.035 test on dense samples. The same divisor argument works for any fixed quadratic polynomial with rational coefficients evaluated at integer inputs, after clearing a fixed denominator. Translation cancels out exactly, including shifts of order N.

The finite-scale deduction does not use Dirichlet zeros or propagation. It uses the linked sparse lemma through its Ω conclusion. The check via differences needs no curve estimate. A useful next test is a genuinely nonlinear aggregation, for instance the lower envelope of quotient lines on a grid with K of order N^.25. It can recover integer roots and passes the necessary scale for positive score. The unresolved implication is to force its score on the original dense prefixes.

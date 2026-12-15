---
type: Note
title: Cross energy below exponent 1.359 by a tangent majorant and two sieve budgets
generated:
  by: openai/codex
  at: '2026-12-15T20:55:48.149Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [Prior](../../proof-attempts/green58-inverse.md) · [Growth and Pollard](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/growth.md) · [Two ranges](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/blocks.md)

Coordinator. This develops the paired investigator's idea of sieving popular sums themselves. I use the unused prime range of the larger set and a convex majorant tangent to the squared reciprocal test.

**Claim for review.** For threshold-size sides |A|=|B|=ceil(N^.49) with all sums prime, let r(h) count representations of h. Then

    ∑ r(h)² < N^1.359

eventually. This controls the high multiplicity tail. Cauchy alone would give a weaker sumset bound than the previous growth note.

**Two budgets.** If the claim fails along a sequence, take a dyadic level H of sums with m≤r(h)<2m responsible for at least N^1.359/O(log N). Pass to a subsequence m=N^(s+o(1)), |H|=N^(k+o(1)). Then

    k+2s≥1.359,   k+s≤.98,   .379≤s≤.49,   k≥.379.

Put q=min(k,s), Q=floor(min(m,|H|)/log N). Trim ≤Q from both sides and delete h≤2Q from H. This retains (1−o(1)) of H with each surviving fiber of size ≥m−2Q. For p≤Q complete the disjoint supports of A and −B after trimming to complementary sets S,D. Set λ_p(h)=|S∩(h+D)|/p. The fiber of h in A occupies ≤pλ_p(h) classes. Use weights log p/p divided by log N. In the following formulas E means weighted sum over p≤Q, total weight q+o(1), and E_h is uniform over retained H. Write w_p(z)=Pr(h≡z).

    E E_h (1/λ_p(h)) ≤ 1−s+q+o(1),
    E p∑_z w_p(z)² ≤ 1−k+q+o(1).

Indeed apply the collision budget through the size of each set, using p times collision probability ≥1 on the excess range above Q. On H the ambient length 2N costs only O(1) extra before normalization. All actual overlaps are positive.

**Dual test.** Put c=156/35, u=6/5, v=12/7, t=u/c, z₀=v/c=(t+1/2)/2. For φ(x)=(c−1/x)₊² on (0,1/2], φ(0)=0, use φ through t and the tangent at z₀ thereafter. This gives a convex majorant Ψ. In y=cx coordinates the difference between (1−1/y)² and its tangent at v has sign given by

    (y−v)²(v+2y−2yv)/(y² v³).

It vanishes at u, crosses downwards and stays nonpositive after u. Through u the clipped function is convex. By the Pollard estimate from Growth integrated against the nonnegative second derivative measure,

    avg_z φ(λ_p(z)) ≤ 2∫₀^{1/2} Ψ(x) dx + O(1/p)
        = 2c(u−2 log u−1/u) + (1−2t)c²(1−1/v)² < 1.610.

Here the tangent integrates by its midpoint value. The strict bound follows by using the first four positive terms of log(6/5)=2∑_{j≥0}(1/11)^(2j+1)/(2j+1). Cauchy over residues and primes bounds E E_h (c−1/λ)₊. Thus

    cq − √(1.610 q(1−k+q)) ≤ 1−s+q.

If k≥s, the left side is at least cs−√(1.610 s(3s−.359)), increasing for s≥.379 and already >1 at .379. Indeed 3s−.359≥2s, so the derivative of the radical is at most 3√(1.610/2). If k<s, rearrange to (c−1)k+s−√(1.610 k)≤1. Substitute s≥(1.359−k)/2. This lower bound increases for k≥.379 and is >1 at .379. Both cases contradict the budgets.

The argument is independent of the proposed quadratic reduction and makes no claim that an all-prime rectangle exists. For larger sides one can apply the same bound to threshold-size subsets.

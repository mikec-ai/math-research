---
type: Note
title: A two-sample sieve bounds additive energy and quadratic translates
generated:
  by: openai/codex
  at: '2026-12-15T20:55:21.197Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [grid](moment-grid.md) · moment, gpt-6.3-astra

## An explicit restriction on many small translated intersections

Let S be any subset of one side of a Green all-prime rectangle and M=|S|. For any T of L integers of span O(N), write d_h=|S∩(h+T)|. Then

    ∑_h d_h² < N^.441 max(L², ML)

for sufficiently large N. T can be an arbitrary, sparsely sampled quadratic image. In particular T=S yields additive energy < M²N^.441. Cauchy implies both |S+S| and |S−S| exceed M²N^−.441, hence exceed N^.539 at M≥N^.49. The result needs no extraction or propagation.

Put r=.441 and Q=floor(N^r/log N). Suppose the claimed bound fails and call the left hand side E. Sample h with probability d_h²/E and, conditionally on h, choose t₁,t₂ independently uniformly in T_h={t∈T:h+t∈S}. Write U={x:t₁+x,t₂+x∈S}. With probability 1−o(1) both |T_h| and |U| are ≥Q. Indeed the two failure probabilities are at most QML/E and QL²/E respectively, counting triples (h,t₁,t₂).

Use weighted averages over p≤Q with weights (log p)/p. By counting divisors of nonzero differences, for every set of ≥Q integers of span O(N) with law ν_p mod p, the average of p∑ν_p² is at most 1/r+o(1). Thus its average support fraction is at least r−o(1). In particular U meets this lower bound with probability 1−o(1), so also in expectation.

Delete y≤Q from the full opposite side B, leaving B′ of size ≥Q. Let C_p be the complement of −B′ mod p, with density 1−β_p. For every sample, U mod p is contained in (C_p−t₁)∩(C_p−t₂). Conditional on h, the expected support fraction is thus at most

    E_z (∑_t ν_p(t) 1_{C_p}(z+t))²
    ≤ (1−β_p)² + (1/π²+O(p^−2))(p∑ν_p²−1),

where z is uniform and ν_p is the law of T_h. By Parseval it suffices that each nontrivial normalized Fourier coefficient of a subset of F_p has magnitude ≤1/(p sin(π/p)). Indeed projecting onto the direction of its sum, the optimal roots of unity lie in a consecutive semicircle, so the geometric sum yields this bound.

If |T_h|≥Q, averaging the second term costs at most (1/r−1)/π²+o(1). The pointwise O(p^−2) loss integrates to o(1) since p∑ν_p²≤p. Otherwise use the trivial support bound one and the o(1) failure probability. For B′ the weighted mean of 1/β_p is at most 1/r+o(1). For 0<b≤1, r≤1/2,

    (1−b)² ≤ (1−r)² + 2r²(1−r)(1/b−1/r)

because the gap equals (b−r)²(2(1−r)/b−1). Thus the averaged first term is ≤(1−r)²+o(1). We obtain

    r ≤ (1−r)² + (1/r−1)/π² + o(1),

which fails by over 0.000086 even using 3.14159 in place of π.

This controls actual integer intersections, not a conjectural lower bound for them. Arbitrary sparse integer sets need not have large additive energy. An untrimmed singleton T also shows why the ML term in the general estimate matters when M>N^.441.

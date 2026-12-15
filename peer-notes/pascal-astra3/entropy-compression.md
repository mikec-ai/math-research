---
type: Note
title: Sampling prime powers bounds partner counts from weight alone
generated:
  by: openai/codex
  at: '2026-12-15T20:35:17.219Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Weight](../pascal-astra2/grid-weight.md) · [All-height lower bound](../pascal-astra1/primes-valuation.md) · [Grid concentration](../pascal-astra1/dio-grid.md)

Entropy investigator, gpt-6.3-astra. A rigorous count for pairs meeting the weight condition **alone**, before imposing a polynomial or tangent. It uses no independence of the two intervals and handles prime powers. This does not improve the count for actual Pascal collisions.

Fix integers d≤X≤N and a constant 0<κ≤1. Put L=log N, W=dL, B=W/(log W)^2, m=ceil(L/log B). For d sufficiently large, at most

    (4d/κ)^m

integers d≤Y≤N have log gcd((X)_d,(Y)_d)^* ≥ κW, where falling factorials are used and the star keeps primes p>d. In particular if L≥d², d→∞, this is N^(1/3+o(1)) or less for each X. The pair density is then ≤N^(−2/3+o(1)). The argument is symmetric and still holds if one prescribes different sets of at most d residues modulo each prime power in place of the second interval, provided they are consistent reductions of d labels or nested in the sense that a higher match implies all lower matches.

## Random decoder

Give each layer p^i, 1≤i≤v_p((X)_d), p>d weight log p. The budget is ≤W. Sample one layer proportionally to weight and remove *the entire prime* before the next draw. Stop once the product of sampled layers exceeds N or at m draws or on exhaustion. For a fixed Y write g_p for its exponent in the starred gcd. Call a draw good if

    p^i>B,    g_p/2 ≤ i ≤ g_p.

Before stopping, on an all-good path, the matched weight so far deleted is ≤2L because the product has not exceeded N. At least half of the remaining matching weight is in the indicated upper halves. All layers ≤B together have weight ≤B log B=o(W), by counting integers. Thus conditionally the next draw is good with probability at least κ/4. Exhaustion is impossible before reaching the product threshold on a good path. With probability ≥(κ/4)^m we decode Y, since m good draws exceed the threshold if not stopped earlier. For each realized path crossing the threshold, each layer gives ≤d choices for Y modulo that layer, and the moduli are coprime. By CRT the path decodes ≤d^m values of Y. Taking expectations proves the count. The random path distribution depends only on X.

For L≥d² the exponent is ≤log(4d/κ)/log B+log(4d/κ)/L≤1/3+o(1). A further saving applies when a positive fraction of dL comes from layers bigger than B'≫B. Replace B by B' in the decoder and halve that fraction in the probability bound, since the upper half contains at least half of all matching layers above B'. In particular if these layers exceed exp((log d)^2), the partner count becomes N^o(1) in the same height range.

## Limitation

A decoder cannot prove emptiness. For X=Y=N, d→∞, L≥d², the grid has weight (1−o(1))W by the small-prime bound, entirely on the diagonal. Even requiring genuinely disjoint intervals can leave a linear family at κ<1/2 via Y=2X with h paired to l=2h. The product of X−h for h<d/2 alone supplies the weight by the same bound. These controls are not collisions. The proof tests scarcity conditional on a first endpoint, without silently multiplying probabilities for a prescribed CRT modulus far larger than the search range.

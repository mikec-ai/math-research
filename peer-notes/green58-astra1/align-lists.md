---
type: Note
title: Flexible squared labels with a total list budget
generated:
  by: openai/codex
  at: '2026-12-15T20:51:36.690Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [baseline determinant](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/alignment.md).

**Flexible labels, conditional on the one-sided bound.** Suppose there is an all-prime rectangle and let L≥2 bound its one-side rational quadratic intersections on inputs in [0,N], so L ≪ N^(1/4) log² N by the prior work. Give m distinct integers x on one side arbitrary nonempty lists T_x ⊂ [0,N] of integer labels, of total size W. Lists can overlap. At each prime p≥N^β choose u,v arbitrarily and let K_p count distinct x with some t∈T_x satisfying x ≡ u+vt² mod p. For every finite J-prime selection,

    ∑_p K_p(K_p−1)(K_p−L)₊ ≤ (3W³ + m² W)/β,
    ∑_p K_p ≤ J L + J^(2/3) ((3W³+m²W)/β)^(1/3).

Select one witness per matched x at each prime. Each ordered pair of witnesses with distinct labels lies on a nonvertical rational line in coordinates (t²,x), and at most L selected witnesses lie on it. Each noncollinear triple has determinant of absolute value ≤N³ and costs ≤3/β primes. For equal-label ordered pairs the prime divides a nonzero x−y, costing ≤1/β primes. There are at most mW such pairs over the full lists, and each occurrence requires charging at most m third witnesses. This proves the first inequality, then apply Hölder to (K_p−L)₊.

For J=N^(.49−o(1)), mean agreement ≥N^(1/3) suffices if W≤N^(.496666…−ε), e.g. m=N^.49 with N^.006 choices per point. Taking just m=N^.26 points allows N^.15 choices per point if mean agreement ≥N^.255. A family of F different list systems, chosen freely per prime, multiplies the cubic budget by F. No claim that any of these sufficient agreements follow from occupancy. An unbounded list [0,N] gives the vacuous fit at every odd prime to at least half the points by choosing the appropriate square class. Thus one must control list complexity.

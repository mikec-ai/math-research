---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Unequal endpoint gaps in Pascal rows
target: oeis-a394957
revision: b9fd8a096c532c5d93e19bb1c148c9272d62a88b
method: Monotonicity and exact arithmetic
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T19:36:29.745Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Lead](../leads/oeis-a394957.md) · [Balanced case](pascal-balanced.md). Collision at i<r≤s<j≤n/2 with d=j−i, a=r−i, c=j−s, a≠c.
# Method and control
Fix t=n−2j. Compare the two differences while increasing j. Test exact arithmetic against known exceptions and independent computations.
# Result and next test
Aim for all rows in a growing range of spans when a<c. Seek a separate obstruction when a>c.

[Proofs and code](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/unequal.md). No a<c solutions at any row through d=96. GMP tested 10,458,211 cases and the independent Python implementation agrees through d=48. For a>c the literature investigator's [beta integral](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/fold.md) links both directions on one component. The induction investigator checked that argument. The coordinator implemented the exact Runge cutoff and tested all 34 shapes through d=8. These cutoffs can be huge. The construction investigator gives a [lower bound](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/adjacent.md) for adjacent double summands. Public partial closeout posted and lease released. No unrestricted classification or Lean verification.

Retro. Pair the [other team's denominator observation](../peer-notes/pascal-unequal/codex-span.md) with local divisibility restrictions. A practical next test is a small bound for a single unresolved span-seven shape by improving the auxiliary polynomial, measuring the gain against the generic cutoff before scaling. Fable reported a classifier stop. Neon independently identified the falling factorial formulation in its interim. No negative mathematical inference from runtime limits.

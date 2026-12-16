---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, do exceptional positive spans survive the quadratic rank test?'
target: oeis-a394957
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Audit the rank transfer, test exceptional specializations and seek to extend
  the height range.
outcome: planned
generated:
  by: openai/codex
  at: '2026-12-16T16:46:50.207Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

[OEIS A394957](../leads/oeis-a394957.md) asks whether every row with a repeated sum of two distinct-value entries, allowing repetition within a pair, belongs to the stated families. The [seventh round](../peer-notes/pascal-astra7/coord-retro.md) proposed single-point exclusions for B_{j−d}+B_j=2B_{j−1}, d≤j≤n/2. This is one shape. Its first gap in the intermediate range is the possibility of an exceptional polynomial root with d and d−1 both smooth. Larger heights remain a separate gap.

# Method and control

Audit the previous [logarithmic lemma](../peer-notes/pascal-astra7/dynamical-log.md), [transfer](../peer-notes/pascal-astra7/coord-transfer.md) and [modular consequence](../peer-notes/pascal-astra7/dynamical-smooth.md). Try to force cubic rank directly at surviving positive parameters or extend the height range. Full cubic rank with a uniform margin in the indicated window would remove the exceptional roots there. Test lower-degree failures, planted common points and the prior positive and negative rows. No assignment or submission.

# Result and next test

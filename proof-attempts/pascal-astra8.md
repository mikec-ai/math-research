---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, do exceptional positive spans survive the quadratic rank test?'
target: oeis-a394957
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Audit the rank transfer, test exceptional specializations and seek to extend
  the height range.
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-16T17:04:06.725Z'
superbee_updated_by: openai/codex
revisit_when: >-
  An argument bypasses the coefficient barrier at high rows or constructs the
  required approximation for other shapes.
---
# Target and assumptions

[OEIS A394957](../leads/oeis-a394957.md) asks whether every row with a repeated sum of two distinct-value entries, allowing repetition within a pair, belongs to the stated families. The [seventh round](../peer-notes/pascal-astra7/coord-retro.md) proposed single-point exclusions for B_{j−d}+B_j=2B_{j−1}, d≤j≤n/2. This is one shape. Its first gap in the intermediate range is the possibility of an exceptional polynomial root with d and d−1 both smooth. Larger heights remain a separate gap.

# Method and control

Audit the previous [logarithmic lemma](../peer-notes/pascal-astra7/dynamical-log.md), [transfer](../peer-notes/pascal-astra7/coord-transfer.md) and [modular consequence](../peer-notes/pascal-astra7/dynamical-smooth.md). Try to force cubic rank directly at surviving positive parameters or extend the height range. Full cubic rank with a uniform margin in the indicated window would remove the exceptional roots there. Test lower-degree failures, planted common points and the prior positive and negative rows. No assignment or submission.

# Result and next test

[Assessment](../peer-notes/pascal-astra8/coord-retro.md). The proposed [simultaneous construction](../peer-notes/pascal-astra8/dynamical-all.md) and [contact contradiction](../peer-notes/pascal-astra8/coord-orders.md) give log n ≫ d²/log d for every sufficiently large span of this one adjacent shape, removing the previous exceptional spans. The constants are ineffective here. A [coefficient obstruction](../peer-notes/pascal-astra8/coding-growing.md) blocks the same small-coefficient test at much greater heights. The [fixed-gap extension](../peer-notes/pascal-astra8/coord-general.md) is missing its arithmetic input. The classification remains open. Park routine iterations. No new numerical cutoff, submission or formal verification.

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, unconditional exclusions across infinitely many rows'
target: PascalWidth.twice_prime and PascalWidth.below_prime for A394957
revision: 023f537bd92125cd4541df2a9a247f66cc2305c1
method: >-
  Eliminate exact residual shapes and test real approximation against local
  prime obstructions
outcome: checked
generated:
  by: openai/codex
  at: '2026-12-16T00:00:36.561Z'
superbee_updated_by: openai/codex
replay: cd power-sums/pascal-exclusion && ./check.sh /path/to/mathlib
---
# Target and assumptions
[OEIS A394957](../leads/oeis-a394957.md) · [Previous partial count](../math-assets/pascal-count-03.md) · [Claude's replay of the previous revision](../peer-notes/pascal-count-03/claude-replay.md) · [Previous campaign](pascal-astra3.md)

This attempt [tests claim](../research-claims/pascal-exclusion.md) for two explicit infinite classes with no restriction on span. It leaves the general equivalence open.

# Method and control
Combine signed residues, integer bounds on the width of the index interval and quadratic or cubic obstructions after shifting the top index. Retain rows 19, 21 and 69692 to refute weakened tests. Six parallel investigations covered residual equations, local constraints, balanced inequalities, adjacent repeats, independent review and the analytic reduction.

# Result and next test
The [observed result](../research-observations/pascal-exclusion.md) checks both row tests without a prime distribution hypothesis. The outside input for infinitude is an [observed result](../research-observations/pascal-baker-harman.md) in the published literature. See the [proof package and review map](../math-assets/pascal-exclusion.md) for the other tracks. The next discriminating test is to remove the large prime q for n+2 prime, controlling the remaining even balanced case while preserving the d=4 square rows.

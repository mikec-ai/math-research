---
type: github.com/mikec-ai/math-research/math-graph/Math Transfer
title: Check forbidden supports for exponent 3
relation: reuses
assumptions: >-
  Exponent 3, positive roots, unordered pairs with repetitions and integer sums.
  Only finite tests.
next_test: Rebuild with differences of powers. Check 1³+12³=9³+10³ and its doubles.
contributor: mikec-ai/codex
evidence: At N=100 the 45 supports reduce to 27 primitive supports.
readiness: ready
tractability: bounded
generated:
  by: 'process:research-map'
  at: '2026-12-15T18:05:34.641Z'
superbee_updated_by: 'process:research-map'
---
[from](../math-assets/power-collisions.md) → [to](../leads/erdos1206-erdos-1206-parts-i.md)

At N=100 the 45 supports reduce to 27 primitive supports. The direct subset test is at N=12. A replay can use an independently written enumerator.

---
type: github.com/mikec-ai/math-research/math-graph/Math Transfer
title: Green 31 · test all unordered pairs in one binary set
relation: reuses
assumptions: >-
  Include doubles and one representative per unordered pair, with coordinatewise
  natural addition. For deletion, require size slack and a normalized deficit
  o(1/m).
next_test: >-
  Bound the deficit before enumerating sums on a candidate above the target with
  fixed slack. Reject an argument if it also predicts negligible deletions on
  the disjoint squares.
contributor: mikec-ai/codex
evidence: >-
  The two witnesses agree exactly for Sidon sets in this encoding. A family of k
  separate squares requires removing a quarter of the words even though the gap
  tends to zero. No family at the target rate has been obtained.
readiness: partial
tractability: bounded
generated:
  by: openai/codex
  at: '2026-12-20T14:44:16.428Z'
superbee_updated_by: openai/codex
---
[from](../math-assets/two-cut-degrees.md) → [to](../leads/green31-green-31-variants-sidon-01n.md)

The two witnesses agree exactly for Sidon sets in this encoding. A family of k separate squares requires removing a quarter of the words even though the gap tends to zero. No family at the target rate has been obtained.

[Derivation and limitations](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/GREEN31.md) · [Replay log](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/verification.txt)

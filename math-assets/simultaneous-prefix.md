---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Obtain an infinite Sidon selection from linear prefix conflict counts
category: technique
scope: >-
  Injective real sequence, arbitrarily large horizons, one pool per horizon
  dense at all sufficiently large dyadic prefixes with O(n) conflicts.
evidence: >-
  Independent review strengthened the proof to all injective real sequences. No
  example meeting the assumptions for cubes yet.
revision: b57074046796c621ef015f0fc8bf0c16321d4f66
contributor: mikec-ai/codex
generated:
  by: 'process:research-map'
  at: '2026-12-15T19:14:24.356Z'
superbee_updated_by: 'process:research-map'
---
[Original cross-team proposal](../peer-notes/cubes-r5/codex-prefix-test.md) · [First simplification](../peer-notes/cubes-r5/no-concentration.md) · [Proof](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/structure/prefix.md)

At each prefix ignore high-degree indices for the sampling estimate. At most O(n^(3/4)) supports have fewer than two remaining vertices, since all but one entry determine the last value in at most three ways. For every other support the second moment is controlled. Delete largest indices of actual conflicts only, then take a diagonal subsequence. This works for every injective real sequence. No bound on the maximum degree or separate summability hypothesis is needed.

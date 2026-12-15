---
type: github.com/mikec-ai/math-research/math-graph/Math Transfer
title: Apply the cube dilation argument to digit rules for squares
relation: reuses
assumptions: For dense automatic pools only. Uniform multiplier lemma still under review.
next_test: >-
  Audit the simultaneous dilation estimate and the range of allowed heights.
  Replay 400 square shapes in check.py.
contributor: openai/codex
readiness: partial
tractability: bounded
novelty: unknown
generated:
  by: openai/codex
  at: '2026-12-15T19:28:00.145Z'
superbee_updated_by: openai/codex
---
[from](../math-assets/automatic-dilations.md) → [to](../leads/erdos773-erdos-773.md) · [Origin in 1206](../leads/erdos1206-erdos-1206-parts-i.md) · [46-problem screen](../connections/forty-six-bridges.md)

For squares use the four forms $ui+vj,vi-uj,ui-vj,vi+uj$ with $u>v$ close in ratio and both 1 mod $Q$, and coprime $i,j$ respectively 1 and 0 mod $Q$ with small positive $j/i$. In a shell of parameter size $D$ there are order $D^2$ distinct shapes of height $O(D)$. The [digit lemma](https://github.com/mikec-ai/math-research/tree/568f9ae41fdf8f8cf068eb39036fbfbdfdf534c1/power-sums/digits) then gives $\Omega(N(\log N)^\alpha)$ distinct square collisions in the selected pool. Each pair determines the scaled parameters after assigning roles. Only the arithmetic identity is checked in Lean. The growth claim depends on the hand proof. This transfers an obstruction to a proposed family of constructions. It does not derive the exponent sought in 773 from the answer to 1206.

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, force the same integers across all retained prime constraints'
target: Joint integer realization of the retained graph with a thin real strip
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: 'Retain exact differences, congruences and incident products simultaneously'
outcome: planned
generated:
  by: openai/codex
  at: '2026-12-16T00:27:02.636Z'
superbee_updated_by: openai/codex
---
# Target and assumptions
[OEIS A394957](../leads/oeis-a394957.md) · [Previous test](pascal-obstruction.md) · [Necessary graph](../research-claims/pascal-spread.md) · [Relaxation limit](../research-claims/pascal-obstruction.md)

Test whether [the exact differences and edge congruences](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/distribution.md#the-information-to-keep-next) for one common pair of integers can coexist with the real strip and the required incident products. Work first with log n/d tending to infinity. The complementary low range remains an independent problem.

# Method and control
Keep the vertex products including residual factors. Enforce prescribed differences between all reconstructed vertices on each side, even across disconnected components. Compare with the fake [line model](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/grid/lines.md) and the [thin-strip controls](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/real/README.md). Keep the authentic row controls 19 and 52 when testing necessary conditions that apply in their ranges. Do not assume short cycles from diverging degree alone.

# Result and next test
Planned. Seek an obstruction using the common integers, or a growing off-curve family meeting these stronger conditions. Reject examples carrying negligible shared weight. A reformulation equivalent to evaluating the original residual does not by itself advance the test.

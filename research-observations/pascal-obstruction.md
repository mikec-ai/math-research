---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: Lean verifies the algebra of elimination and finite weighted graph extraction
observation: >-
  Three Lean lemmas use only standard axioms. The independent tests include 914
  localized products for which no one term attains the full order.
locator: >-
  power-sums/pascal-obstruction/replay.txt at
  f381fd552d02a7c1f8bd9f61669205d1571ebf98
inspection_mode: execution_output
generated:
  by: openai/codex
  at: '2026-12-16T00:26:00.718Z'
superbee_updated_by: openai/codex
---
# Observation
The build checked PascalTransport.divide, PascalTransport.eliminate and PascalTransport.prune with only propext, Classical.choice and Quot.sound. The first two use real LP witnesses and joint row divisibility. The third assumes the finite weight and capacity bounds.

# Evidence and method
[drawn from](../research-sources/pascal-obstruction.md). Replay of [the controls](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/replay.txt) covered 95 shapes for integral division, nine false uniform wins, 1,665 independent rational-center products and 10,364 lines in the corrected model. Of the 1,665 products divisible by the fifth power, 914 had no individual term so divisible and 202 failed one order higher.

# Limits
Neither the asymptotic implication nor the analytic upper bound follows from the finite run. The reviewer caught an indexing error which would have left negative powers in an integer polynomial and verified the corrected support in the [current source](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/height/README.md).

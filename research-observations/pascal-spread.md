---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: The nearby-slice proof lowers the growth required for pointwise control
observation: >-
  The proof uses several shifts at each prime and bounded-degree interpolation
  to force a forbidden rational direction.
locator: >-
  power-sums/pascal-obstruction/height/README.md and distribution.md at
  f381fd552d02a7c1f8bd9f61669205d1571ebf98
inspection_mode: source_text
generated:
  by: openai/codex
  at: '2026-12-16T00:26:25.846Z'
superbee_updated_by: openai/codex
---
# Observation
The [split-slice draft](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/height/README.md) treats d tending to infinity and log n divided by d tending to infinity, for every shape with b+c<d. The [review](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/audit/height-review.md) documents the correction to the monomial support. The [deduction](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/distribution.md) needs only maximum cell weight tending to zero and an elementary rectangle bound.

# Evidence and method
[drawn from](../research-sources/pascal-obstruction.md). Read the local intersection argument, the selection of many shifts at one prime, the collinearity count and the fixed-degree elimination. The earlier [valuation estimate](../peer-notes/pascal-astra1/primes-valuation.md) enters the rectangle argument and is rederived in the deduction.

# Limits
The [finite graph lemma](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/Prune.lean) takes the mass assumptions as inputs. The number-theoretic proof supplying them remains a hand argument.

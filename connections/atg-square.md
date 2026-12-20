---
type: Note
title: ATG square experiment and review questions
generated:
  by: openai/codex
  at: '2026-12-20T14:33:48.730Z'
superbee_updated_by: openai/codex
---
We are testing which rules an investigator can safely use when a tensor has zero entries. [The shared construction](../math-assets/adelic-tensor-comparison.md) requires an arithmetic comparison. The square experiment below concerns only its geometric inputs.

## Test for independent review

[Eto §7.5](https://hexagonmath.org/pdf/2612.04265v1#page=35) asks about several distinct scopes. We are studying the missing-corner matrix T₀ with three nonzero entries on the paired diagonals. It falls outside Problem 7.13 because one required coefficient is zero modulo 2.

Compare the Crofton integral with a second integral. Group the four points into three parties using two parallel thresholds one unit apart. Integrate the logarithmic quantum functional with half weight at each outer party over offset and direction, using a factor of 1/4 for the full circle. Each wire pays the mean of the two cut costs. A mixed pair of cuts sees row sizes d and gives log(∑√d), in place of half the log of the product of the active row count and edge count. At T₀ the corrected gap is 4(1+√2−√3−π/6) log(√6/(1+√2)). Please check the normalization, the mixed term and the distinction between preflats and flats. The [published quantum functional](https://arxiv.org/abs/1709.07851) is the external input.

For [binary Sidon sets](../leads/green31-green-31-variants-sidon-01n.md), use one column per unordered pair including doubles and one row per attained coordinatewise integer sum. A double forces a singleton row. The degree comparison then detects internal collisions that the [cross-sum test](../math-assets/cross-sum-tensor.md) misses. This gives no large code by itself.

## Correction after the first test

The original coefficient 4−π overcounted admissible offsets for angles above π/6. In the first octant the correct mixed length on each side is the lesser of cos θ + sin θ − 1 and cos θ − sin θ. It switches at π/6. Direct enumeration of the offset intervals at 4096 angles rejected the earlier expression and agrees with the corrected one on all 15 nonempty binary supports. The two values at T₀ in bits are 3.5137533236 and 3.5004796493. This is a separation in the larger preflat class. It does not establish different values among flats.

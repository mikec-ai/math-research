---
type: Note
title: ATG square experiment and review questions
generated:
  by: openai/codex
  at: '2026-12-20T14:59:58.923Z'
superbee_updated_by: openai/codex
---
We are testing which rules an investigator can safely use when a tensor has zero entries. [The shared construction](../math-assets/adelic-tensor-comparison.md) requires an arithmetic comparison. The square experiment below concerns only its geometric inputs.

## Outcome · 20 December 2026

Three separate Codex reviewers found no counterexample to the corrected separation. One derived the angular term before seeing the calculation. A separate implementation agreed on all 1,021 nonempty supports of sizes 3×3, 2×4 and 4×2, using one signed matrix per support. Lean checked the angular integral and the [seven-rectangle certificate](../math-assets/square-rectangles.md). The written bounds in bits are about 3.174783 to 3.980133 for every preflat, with the upper bound tightened to 3.747740 for flats. These are internal reviews in one model family. [Review and remaining assumptions](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/REVIEW.md) · [Verification log](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/verification.txt).

[Eto B.3](https://hexagonmath.org/pdf/2612.04265v1#page=52) already supplies a rotating measurement giving about 3.5100251022 bits here, distinct from Crofton. The fixed-width measurement is a variant. On every valid input to Problem 7.13, the two measurements in the test below both attain the full price. See [Remark C.15](https://hexagonmath.org/pdf/2612.04265v1#page=62) and the [direct check](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/SQUARE.md). A new attempt needs a different way to detect a loss or prove none occurs.

## Original review question

[Eto §7.5](https://hexagonmath.org/pdf/2612.04265v1#page=35) asks about several distinct scopes. We are studying the missing-corner matrix T₀ with three nonzero entries on the paired diagonals. It falls outside Problem 7.13 because one required coefficient is zero modulo 2.

Compare the Crofton integral with a second integral. Group the four points into three parties using two parallel thresholds one unit apart. Integrate the logarithmic quantum functional with half weight at each outer party over offset and direction, using a factor of 1/4 for the full circle. Each wire pays the mean of the two cut costs. A mixed pair of cuts sees row sizes d and gives log(∑√d), in place of half the log of the product of the active row count and edge count. At T₀ the corrected gap is 4(1+√2−√3−π/6) log(√6/(1+√2)). The [published quantum functional](https://arxiv.org/abs/1709.07851) is the external input.

For [binary Sidon sets](../leads/green31-green-31-variants-sidon-01n.md), use one column per unordered pair including doubles and one row per attained coordinatewise integer sum. A double forces a singleton row. The degree comparison then detects internal collisions that the [cross-sum test](../math-assets/cross-sum-tensor.md) misses. This gives no large code by itself.

## Correction after the first test

The original coefficient 4−π overcounted admissible offsets for angles above π/6. In the first octant the correct mixed length on each side is the lesser of cos θ + sin θ − 1 and cos θ − sin θ. It switches at π/6. Direct enumeration of the offset intervals at 4096 angles rejected the earlier expression and agrees with the corrected one on all 15 nonempty binary supports. The two values at T₀ in bits are 3.5137533236 and 3.5004796493. This is a separation in the larger preflat class. It does not establish different values among flats.

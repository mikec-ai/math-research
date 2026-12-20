---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Bound a missing-corner tensor with seven rectangles and a packing
category: construction
scope: >-
  Paired square on two binary diagonals of length two. One of four joint
  coefficients vanishes and three are nonzero rationals. Powers give disjoint
  subsets.
evidence: >-
  Written bounds for all preflats, plus a tighter flat upper bound. Lean
  verifies the finite cover and strict cost. Three separate Codex reviewers
  examined the square argument. The tensor and limiting arguments remain
  informal.
revision: bb14bbceaa586fe47b314e47d8fdd2d504c68d2a
replay: >-
  Run python3 -B constructions/atg/rectangles.py and bash
  constructions/atg/replay.sh /path/to/built/mathlib4. Use trace.py seven
  --without sum to inspect dependencies.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:59:58.497Z'
superbee_updated_by: openai/codex
---
## Construction

Use [copying at the crossing](copy-crossing.md) to normalize the three nonzero entries. After relabeling, only (1,1) is forbidden. Taking n copies gives pairs of disjoint subsets. Cover the three-copy support with seven small rectangles and remove the one extra entry by support monotonicity. In the other direction, pack many equally sized rectangles with distinct row and column labels by sampling a half-set and its complement.

## Output

For every preflat the price in bits lies between 3.1747827451 and 3.9801329368, rounded. The exact upper bound (2√2 log₂ 7 + 4)/3 is strictly below the four bits of full support. With the sum law the upper bound improves to about 3.7477398755. The [two-cut test](two-cut-degrees.md) measures individual preflats. The extremal values are unknown here.

## Failure test

Deleting surplus cells uses a price comparison after amplification. No exact four-site restriction is asserted for this step. Masking cannot restore a missing coefficient. The absent corner violates the parity requirement in [Eto 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35).

## Example

Use three-bit masks. Take (1, 3)×(0, 4), (2, 6)×(0, 1), (4, 5)×(0, 2), their transposes and (0, 7)×(0, 7). The 27 disjoint pairs appear once each and (7,7) is the sole extra pair.

## Sources

[Proof](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/SQUARE.md#bounds-for-the-missing-corner) · [Lean certificate](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/Seven.lean) · [Review scope](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/REVIEW.md) · [Square experiment](../connections/atg-square.md) · [Eto, Theorem 3.4](https://hexagonmath.org/pdf/2612.04265v1#page=9)

## Keywords

ATG, arithmetic tensor geometry, square, EPR, disjointness, packing, rectangle cover, sparse support, preflat, sum law, tensor powers, missing corner.

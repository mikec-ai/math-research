---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Move a repeated label to undo a family of invertible matrices
category: construction
scope: >-
  One repeated index at opposite square sites, arbitrary invertible rational
  matrices on the remaining diagonal. Also works after filtering acyclic
  off-diagonal blocks.
evidence: >-
  Written price proof and separate scalar Lean check. A three-letter example
  escapes paired degeneration. ATG-02 records internal review.
revision: 224cb357b0847945adbcff5a9127daba569006b4
replay: >-
  Run bash constructions/atg/replay.sh /path/to/built/mathlib4 at the pinned
  revision.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T15:24:06.341Z'
superbee_updated_by: openai/codex
---
## Construction

Move the two endpoints of a repeated label far enough outward on a line through a third site. [Copy the label](copy-crossing.md) to that site. The map sending the tagged vector to its inverse-block image is local there.

## Output

For every preflat the price equals 2 log r + 2 log s for r labels and s by s invertible blocks. The excess movement cost tends to zero.

## Failure test

The label must already repeat or be recoverable. The power and swap obstruction for the binary witness prevents the same-format controlled reduction even with an invertible crossing returned intact.

## Example

Three scaled rotations reducing to the identity modulo two are admissible even though they do not commute. The opposite two-copy invariant is 142659/625, strictly below the paired value 243.

## Sources

[Scoped result](../research-claims/atg-controlled.md) · [Proof](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/CONTROL.md) · [Scalar limit](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/Reach.lean) · [Swap replay](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/crossing.py)

## Keywords

ATG, preflat, square, controlled tensor, arithmetic tensor geometry, invertible block, translation, movement, upper triangular, Eto 7.13.

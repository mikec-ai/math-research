---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Use a three-by-three minor to rule out an integral lift
category: construction
scope: >-
  Four leg maps on the sum of two edge pairings. Any rational input alphabet
  size and any integral output with at least three letters.
evidence: >-
  Lean checks the full coordinate claim, including the two-letter exception. See
  ATG-01 for the scope of the priority search.
revision: 224cb357b0847945adbcff5a9127daba569006b4
replay: >-
  Run bash constructions/atg/replay.sh /path/to/built/mathlib4 at the pinned
  revision.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T15:24:05.911Z'
superbee_updated_by: openai/codex
---
## Construction

Fix equal letters on the two horizontal outputs. Each pairing leaves a single outer product on the vertical outputs. Test a principal three-by-three minor on those last two sites.

## Output

The minor vanishes in characteristic zero. If the integer output reduces to the two diagonal wires, its principal minor is odd. This excludes every output size at least three even under singular maps.

## Failure test

The obstruction uses a single copy. Grouped covectors in tensor powers need not factor. Reducing rational input maps modulo two is unjustified. Reduce the integer output alone.

## Example

For two letters, exchange the letters at the second and fourth sites. Exactly two extra entries with coefficient two survive over the integers. Both disappear modulo two.

## Sources

[Statement and check](../research-claims/atg-orbit.md) · [Eto C.16](https://hexagonmath.org/pdf/2612.04265v1#page=62) · [Proof](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/ORBIT.md) · [Lean](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/Orbit.lean)

## Keywords

ATG, tensor, rank, product slice, orbit, minor, parity, arithmetic tensor geometry, obstruction, Wq.

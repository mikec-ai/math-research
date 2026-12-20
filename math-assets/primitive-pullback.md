---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Pull a primitive covector back to one letter
category: construction
scope: >-
  An integral modular lift after coupled rational maps, even with an arbitrary
  auxiliary tensor.
evidence: >-
  Reviewed method. See the linked claim and proof for the scope of machine
  verification.
revision: c8f5f0a6c2b7da1315c96c28cdb8166b82e54799
replay: >-
  Run bash constructions/atg/replay.sh /path/to/built/mathlib4 at the pinned
  revision.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T16:32:23.631Z'
superbee_updated_by: openai/codex
---
## Inputs

An integral modular lift after coupled rational maps, even with an arbitrary auxiliary tensor.

## Construction

Select the first row after undoing the first map. Scale to primitive integers, select a second coordinate at a prime divisor, and compare the support bound before postprocessing.

## Output

The common zero block forces rank at most 2r for one prescribed letter.

## Failure test

A primitive vector need not have a unit coordinate modulo a composite. Work one prime at a time.

## Sources

[Related mathematical claim](../research-claims/atg-lifts.md) · [Method and limits](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/LIFTS.md) · [Geometry and arithmetic](../connections/tensor-geometry.md)

## Keywords

shrunk subspace, rank, W3, rectangular, auxiliary, contraction, grouped.

---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Replace arbitrary maps by disjoint supports at rank equality
category: construction
scope: >-
  An invertible coefficient matrix and two output labels whose sizes saturate
  the rank bound.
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
  at: '2026-12-20T16:32:24.489Z'
superbee_updated_by: openai/codex
---
## Inputs

An invertible coefficient matrix and two output labels whose sizes saturate the rank bound.

## Construction

Select paired rank-one columns spanning the identity. At equality conjugate that basis to diagonal units.

## Output

A necessary weighted partition with disjoint supports on each side.

## Failure test

Below equality the reduction is not justified.

## Sources

[Related mathematical claim](../research-claims/atg-cz.md) · [Method and limits](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/CZ.md) · [Geometry and arithmetic](../connections/tensor-geometry.md)

## Keywords

Hadamard, Walsh, CZ, saturation, extraction, rank.

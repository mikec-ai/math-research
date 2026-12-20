---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Detect singularities by permuting replicas
category: construction
scope: Four-leg orbit closure with a modular identity target.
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
  at: '2026-12-20T16:32:24.059Z'
superbee_updated_by: openai/codex
---
## Inputs

Four-leg orbit closure with a modular identity target.

## Construction

Cycle just one factor in a tensor power. Sum conjugates and look for a short dependence among columns.

## Output

A singular matrix forces the modulus to divide the number of summands.

## Failure test

Orbit closure can contain extra rational points. A failed search is inconclusive.

## Sources

[Related mathematical claim](../research-claims/atg-activation.md) · [Method and limits](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/CERTIFICATES.md) · [Geometry and arithmetic](../connections/tensor-geometry.md)

## Keywords

determinant, cyclic, rank, Lean, certificates, tensor geometry.

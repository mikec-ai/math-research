---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Audit the assumptions behind a geometric price implication
category: construction
scope: 'Tensor geometry, arithmetic, modularity, preflats and homogeneous flats.'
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
  at: '2026-12-20T16:32:25.347Z'
superbee_updated_by: openai/codex
---
## Inputs

Tensor geometry, arithmetic, modularity, preflats and homogeneous flats.

## Construction

Query the live [domain model](../connections/tensor-geometry.md) with domain.py. Preserve the quantifiers, distinguish implications from countermodels, and check the required hypotheses.

## Output

Two independent sufficient routes to ExactSquare and the missing link from geometry.

## Failure test

A countermodel for preflats may fail the sum law. ExactSquare alone does not imply either arithmetic condition by the recorded results.

## Sources

[Related mathematical claim](../research-claims/atg-projection.md) · [Method and limits](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/DOMAIN.md) · [Geometry and arithmetic](../connections/tensor-geometry.md)

## Keywords

domain, arithmetic, tensor geometry, Liouville, modularity, ATG, assumptions.

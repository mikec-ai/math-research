---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Copy a shared index to the intersection of two segments
category: construction
scope: >-
  A rational tensor repeats one basis label at opposite endpoints. Other indices
  can be present. For reweighting, both pairs meet at one site.
evidence: >-
  Reconstructed Eto Theorem 7.8 from a two-endpoint copy operation. Lean checks
  the exponent, amplification and weight identities. The tensor argument is
  written out for review.
revision: c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b
replay: >-
  Run constructions/atg/audit.py. Try a missing support entry as a negative
  control.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:44:14.747Z'
superbee_updated_by: openai/codex
---
## Construction

Use interpolation to enforce g−h+u−v=0 at two endpoints and a point between them. A second weight is then (g−h)². Its zero terms put h at the interior point and leave a separate wire u=v. Tensor powers remove the bounded overhead. Repeat for the other pair and act jointly where the segments meet.

## Output

On a square of diagonal length two, support inclusion gives monotonicity for every preflat on the paired support. Equal supports give equal values. Full r by c support costs 2 log r + 2 log c. No sum law is required. The [sparse test](../connections/atg-square.md) shows why a missing edge matters.

## Failure test

A multiplier cannot revive a missing coefficient. When the ends do not agree on the original tensor there is no shared index to copy. Off-support errors in Eto Problem 7.13 require a separate argument.

## Example

A full 2 by 2 matrix with rows (1,1) and (1,−1) gives four bits. The interpolation check covers alphabet sizes one through seven, with a separate test of 1296 support changes.

## Sources

[Reconstruction and citations](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/SQUARE.md) · [Scalar Lean proof](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/Copy.lean) · [Dependency map](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/README.md)

## Keywords

ATG, arithmetic tensor geometry, copying, shared basis label, restriction, degeneration, crossing wires, coefficient extraction, square, EPR, preflat, Vandermonde.

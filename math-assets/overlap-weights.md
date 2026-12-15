---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Weighted deletion bounds for equal sums or differences
category: technique
scope: >-
  Disjoint pairs within each constraint, arbitrary overlaps between constraints.
  Smooth transfer requires preservation by dilation.
evidence: >-
  Integer replay for 165287 groups. Finite limsup ≤0.869356718564. Infinite
  upper logarithmic density ≤0.845582475887.
revision: 60f2728c0916f6ef4591e17b3373bdff9c566f89
replay: >-
  cd power-sums/overlap && python3 verify.py && python3 independent.py &&
  python3 harmonic.py
contributor: mikec-ai/codex
generated:
  by: 'process:research-map'
  at: '2026-12-15T18:59:13.194Z'
superbee_updated_by: 'process:research-map'
---
[Origin](../proof-attempts/cubes-r4.md) · [Collision supports](power-collisions.md) · [Proof and certificate](https://github.com/mikec-ai/math-research/tree/60f2728c0916f6ef4591e17b3373bdff9c566f89/power-sums/overlap) · [Limit argument](https://github.com/mikec-ai/math-research/blob/60f2728c0916f6ef4591e17b3373bdff9c566f89/power-sums/overlap/limit.md)

For k disjoint pairs with one common sum or positive difference, at least k−1 roots must be removed. Weight constraints and charge each vertex up to a common budget for unweighted counts. For harmonic counts charge up to the reciprocal of each root. The constraints can overlap.

Under dilation, a verified deletion bound on smooth roots gives a global upper bound by summing over rough parts. A dyadic, finite or unweighted estimate cannot be substituted for a harmonic one without a separate argument.

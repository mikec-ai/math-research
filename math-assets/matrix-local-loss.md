---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Optimize the two-site arithmetic comparison via maximal minors
category: construction
scope: >-
  One fixed nonzero integer matrix, positive wire length, local scalar and
  direct sum rules at finite primes.
evidence: >-
  AM–GM and a zero-scale limit give an exact ceiling. Exact tests include 15624
  small matrices and 627 Vandermonde examples.
revision: c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b
replay: >-
  Run constructions/atg/matrix.py. Check the unnormalized difference and the
  adjustment for common content separately.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:44:15.583Z'
superbee_updated_by: openai/codex
---
## Construction

Pass to a Smith diagonal using integral unimodular maps. Normalize the difference between geometric and local values by the arithmetic scale. The result is the negative log of the average of exponentials of the local valuations times log p, divided by the scale-to-distance ratio.

## Output

The supremum of the total normalized difference over all positive ratios is log of the gcd of the maximal nonzero minors divided by rank. If using the normalized gap that includes the local coefficient norm, subtract log content. For square Vandermonde this returns the full pair-difference product divided on the log scale by the set size.

## Failure test

Changing only the scale or wire length for this fixed encoding cannot beat the determinant. Individual local profiles at fixed scale can still differ. The conclusion does not apply to general multi-site [adelic comparisons](adelic-tensor-comparison.md).

## Example

Smith factors (1,1,4) and (1,2,2) have equal products but different responses at scale one. For (1,30) the exponentiated total difference at unit normalization is 10/3.

## Sources

[Calculation, optimization and sieve transfer](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/MATRIX.md) · [Exact arithmetic](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/matrix.py)

## Keywords

ATG, arithmetic tensor geometry, Smith normal form, prime powers, local losses, minors, determinant, Vandermonde, inverse sieve, Gallagher.

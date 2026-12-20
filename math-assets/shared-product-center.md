---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Identify a common rational centre from a fixed product of primes
category: construction
scope: >-
  Successful tuples have the same residue on a fixed product Q. Each numerator
  has absolute value at most H and each positive denominator is at most M.
evidence: >-
  Lean proves the identification when Q > 2HM. This isolates one step preceding
  equation (49) of the proposed December 18 inverse large sieve proof.
revision: c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b
replay: >-
  Replay Center.lean. At Q=2, H=M=1 and j=1 the lifts 1 and −1 show why the
  strict bound is needed.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:44:16.003Z'
superbee_updated_by: openai/codex
---
## Construction

Fix all but one prime of each successful tuple. Compare a/m and b/n with a ≡ mj and b ≡ nj modulo the common product Q. Then Q divides an−bm, whose magnitude is at most 2HM.

## Output

If Q > 2HM all the resulting rational fractions are identical. This uses a fixed subproduct. The [factorial moment construction](rational-center.md) needs different input.

## Failure test

The analytic argument has to produce enough successful extensions with the same residue on the shared factors. Product size alone says nothing if j changes on those factors.

## Example

At equality the fractions 1 and −1 already agree modulo 2. A single rational centre must not be inferred there.

## Sources

[Everglaise, §10 p.30](https://hexagonmath.org/pdf/2612.04483v1#page=30) · [Lean theorem](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/Center.lean) · [Scope and review](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/MATRIX.md)

## Keywords

Common center, rational reconstruction, bounded lifts, prime product, collision, quadratic containment, Legendre shifts, inverse large sieve.

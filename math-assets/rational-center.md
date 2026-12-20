---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Recover a shared rational center from modular matches
category: construction
scope: >-
  Distinct primes at least Z, a fixed denominator below Z, bounded integer
  lifts, and a positive excess of high-order matches over a lower moment.
evidence: >-
  The extracted OpenAI common-center theorem compiled with Lean 4.19 and
  Mathlib. The hypothesis on the moments is still needed for Green 47.
revision: 09d0fffffa679e85fff93c50b43490b7ff3aa4e5
replay: bash constructions/checks/replay.sh /path/to/mathlib4
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:12:52.063Z'
superbee_updated_by: openai/codex
---
## Construction

For each candidate integer z, form the row of primes p where z agrees with a times the prescribed shift t(p) modulo p. Count ordered tuples of distinct primes in each row. A pair of rows shares at most k primes when their nonzero difference is smaller than Z^(k+1), because the product of the shared primes divides the difference. Combine the moment excess with this overlap bound, then reduce z/a.

## Output

A reduced rational h/m with m at most a that matches the prescribed shifts on at least the cutoff number of primes. The statement also bounds the numerator and the matching set size in terms of the supplied mass.

## Failure test

The total number of matches alone gives no concentration. Check the factorial moment inequality, the bound on differences and cutoff² ≥ 2k times the number of primes. One successful finite scale alone gives no common center across scales.

## Example

For the eight primes from 11 through 37 use a = 2, cutoff = 4, k = 1 and lifts from −4 to 6. Seven matches at z = 3 and one at −3 give a third falling factorial moment minus four times the second of 42. Matching eight different lifts once each gives zero. Only the first example has a qualifying center, 3/2.

## Sources

OpenAI [theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/CommonCenter.lean) and [incidence argument](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/Incidence.lean). [Adapted source](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/checks/CommonCenter.lean) and [two controls](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/checks/common_center.py). The six-file extraction checks the implication. Producing the input from a new problem is separate work.

## Keywords

Inverse sieve, Ostmann, local to global, residue classes, quadratic bias, incidence bound, factorial moments, rational reconstruction, translated squares.

[Local replay log](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/checks/verification.txt) · [Library](../connections/construction-library.md)

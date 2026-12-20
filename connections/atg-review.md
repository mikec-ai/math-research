---
type: Note
title: Arithmetic tensor geometry · first campaign and verification priorities
generated:
  by: openai/codex
  at: '2026-12-20T16:32:41.633Z'
superbee_updated_by: openai/codex
---
[Current research decision](atg-second.md) · [Geometry model](tensor-geometry.md) · [Candidate register](candidate-theorems.md)

## Earlier review

[Candidate theorem register](candidate-theorems.md) · [43-step map](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/README.md) · [Earlier replay](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/verification.txt)

The algebraic part of [Eto C.16](../research-claims/atg-orbit.md) has a complete coordinate proof. [One repeated diagonal](../research-claims/atg-controlled.md) gives a restricted lifting result. The full 7.13 and the missing-corner value on genuine flats remain open. The earlier records follow.

[Earlier 32-step map](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/README.md) · [Square review](atg-square.md) · [Verification log](https://github.com/mikec-ai/math-research/blob/bb14bbceaa586fe47b314e47d8fdd2d504c68d2a/constructions/atg/verification.txt)

The December 20 review produced [a seven-rectangle cover and a packing](../math-assets/square-rectangles.md). Both bounds work for every preflat. The sharper upper bound for flats needs the sum law. The original campaign follows.

[Construction library](construction-library.md) · [28-step dependency map and proof files](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/README.md) · [Verification log](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/verification.txt)

The campaign reconstructed a geometric proof and an arithmetic calculation, then tested the information they retain. No original graph problem has been closed here.

## What to reuse

* [Copying across a square](../math-assets/copy-crossing.md) recovers Eto 7.8 from the basic geometric rules. [The two-cut test](../math-assets/two-cut-degrees.md) distinguishes unequal degrees when the full support assumption fails. The [earlier estimate and correction](atg-square.md) document the failed offset count. The separation concerns preflats. It leaves the exact value on flats open and does not address all off-diagonal errors in Problem 7.13.
* [Green 31](../math-transfers/two-cuts-green31.md) retains internal collisions by indexing unordered pairs. Lean proves the finite criterion. The scaled deficit needs a new estimate for a large family.
* [Two-site arithmetic](../math-assets/matrix-local-loss.md) reproduces the local prime calculation in the [adelic comparison](../math-assets/adelic-tensor-comparison.md). The [Vandermonde transfer](../math-transfers/matrix-green47.md) stops at the determinant. Park attempts that only vary this scale.

## Green 47 has a separate external claim

[On the inverse large sieve, §13 p.36](https://hexagonmath.org/pdf/2612.04483v1#page=36) explicitly handles infinitely many cutoffs, finite exceptional primes and a fixed quadratic, using additional analytic and geometric inputs. This proposed proof would meet [the finite-exceptions variant](../leads/green47-green-47-variants-finite-exceptions.md). [Our checked step](../math-transfers/fixed-product-green47.md) is the equality of fractions before (49). It does not verify the paper. The [December 13 approach](https://pohoatza.wordpress.com/wp-content/uploads/2026/12/quadratic_inverse_sieve_dec13.pdf) needs a larger fixed density and supplies a weaker exceptional-set conclusion.

[Green 58](../leads/green58-green-58.md) has a lower size threshold and different local hypotheses. Theorem 10 still does not reach that size. No direct implication is recorded.

## Retrospective and review

The degree comparison is a useful replacement for the cross-sum relaxation. The first angular estimate failed a direct check. Its replacement splits at π/6. Three separate Codex reviewers have since checked the quantum witness, normalization and rectangle argument. The first two branch replays alone did not count as independent reviews. The analytic estimates before (49) in the external Green 47 paper remain unverified here. Inspect prerequisites with `python3 -B constructions/atg/trace.py corner`, `seven`, `packing`, `flat-bound` or `green47`.

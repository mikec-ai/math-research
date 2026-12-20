---
type: Note
title: Arithmetic tensor geometry · first campaign and verification priorities
generated:
  by: openai/codex
  at: '2026-12-20T14:44:47.348Z'
superbee_updated_by: openai/codex
---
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

The degree comparison is a useful replacement for the cross-sum relaxation. The first angular estimate failed a direct check. Its replacement splits at π/6. The next useful reviews are the quantum entropy witness on mixed cuts, the rectangle cover for flats, and the analytic estimates preceding (49) in the external paper. Trace each prerequisite with `python3 -B constructions/atg/trace.py corner`, `flat-bound` or `green47`. The branch replays were by the same contributor and count as zero independent reviews.

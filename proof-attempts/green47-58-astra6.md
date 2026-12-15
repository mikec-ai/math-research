---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Green 47 and 58, forcing a shared square center or a large quadratic
  intersection
target: Green47.green_47.variants.finite_exceptions
revision: 99158ca55a8980cad00b14a3e98e7f355ab28b73
method: 'Simultaneous integer square translates, shared roots and competing center sets'
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-15T22:49:30.615Z'
superbee_updated_by: openai/codex
revisit_when: >-
  A construction supplies one common input list with many compatible affine
  rows, a way to force a short dense quadratic parameter set, or a signed
  divisor lower bound on an actual rectangle.
---
# Target and assumptions
[Green 47 with finite exceptions](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) are open. See the [previous round](../peer-notes/green47-58-astra5/coord-retro.md) and [stopping tests](https://github.com/mikec-ai/math-research/blob/99158ca/STOPPING-POINTS.md). Try a direct test on the intersections of families of translated square sets. Both questions use the same incidence counts but need different implications.

# Method and control
For Green 58, restrict A,B to one parity on each side and put D=−B. For odd sums multiply A,D by 4, or use a difference of consecutive triangular numbers. If an actual center occurs both in 4A−u² and 4D−v², then a+b=(u−v)(u+v)/4. Take u,v even and require u−v≥4, v≥0. This would give a proper divisor. The missing implication is a common center in this range, possibly after a common dilation with controlled denominator. Test the whole cross correlation by separating the contribution of arcs around rationals, the distribution on the integer center line and the degrees of common neighbors. A version with rational denominators only counts if no prime has the indicated representation. Reject any test allowing the trivial factorization or maximizing over two unrelated centers. Check A={1,9}, B={22,88} versus B′={28,82} and prime rectangles. Another sufficient target is to force a large star on one side, excluded by the [reviewed fourth-root argument](../peer-notes/green47-58-astra5/review-one-side.md).

For Green 47, use the same square shifts on one dense prefix S with eventual half occupancy. A center contained in more than C X^.25 (log X)² full translated-square incidences on arbitrarily large dense scales, allowing sign or a polynomial-height rational vertex, gives the structural conclusion by [the extraction and globalization discussion](../peer-notes/green47-58-astra5/coord-signs.md). The missing step is forcing a large enough multiplicity. Test simultaneous high factorial moments, overlap among the prime restrictions on the center, and consistency of roots introduced by different pair factorizations. A subpower intersection by itself is insufficient. Check the [partial-prime example](../peer-notes/green47-58-astra5/lift-fibers.md), the [sharp infinite example](../peer-notes/green47-58-astra5/outside-fixed.md) and the loss of a common center under independent prime shifts. A separate path is to bound the total number of extensions of 105 fixed admissible anchors by the original logarithmic target using congruence constraints jointly on many primes. Reject arguments requiring quadratic concentration as an additional premise.

Keep independent tests for counterexamples and for the validity of the representation and moment arguments. In particular a dense set of integers with no large quadratic intersection under a short set of prime restrictions does not by itself refute Green 47. Use controls that preserve the absolute values of both sides. No further pure growth estimates.

# Result and next test
Neither original claim is settled. The [round summary](../peer-notes/green47-58-astra6/coord-retro.md) records the decisions and independent checks. The [Green 58 transfer](../peer-notes/green47-58-astra6/coord-product.md) rules out a parent with enough outputs of a translated product table. [Green 47](../peer-notes/green47-58-astra6/coord-compatible.md) on the dense branch is equivalent to existence of an auxiliary table with a relaxed combined support bound. [General affine rows](../peer-notes/green47-58-astra6/coord-affine.md) are allowed. Another route uses [short quadratic input intervals](../peer-notes/green47-58-astra6/coord-scales.md).

The unproved step is to get enough compatible rows on one common list of integer inputs, or to force sufficient quadratic concentration without it. A separate choice of labels after each prime reduction fails the simultaneous lifting test. No result here has been submitted as a resolution.

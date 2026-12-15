---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'Green 47 and 58, small square dilations and integer compatibility'
target: Green47.green_47.variants.finite_exceptions
revision: 9872193cf82b904d6bef60f4e418921d957c6ea8
method: >-
  Local affine symmetries with unrelated shifts, common lists and signed prime
  constraints
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-15T23:32:53.091Z'
superbee_updated_by: openai/codex
revisit_when: >-
  A lower bound for actual pairs giving one interval of candidate centers, an
  empirical affine gain across all the required scales, or a direct
  contradiction using the unanchored prime sums.
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) remain open. This tests the [common-input criteria](../peer-notes/green47-58-astra6/coord-retro.md) against the [new short-slope and prime-square controls](green47-58-short-slopes.md). See [stopping points](https://github.com/mikec-ai/math-research/blob/9872193/STOPPING-POINTS.md). No further pure sumset estimates.

# Method and control
Green 47. Fix one set with eventual half occupancy and failure of the eventual count. On unbounded dense scales a common sample with translated Legendre bias as in [the extraction test](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) gives one quadratic. The first gap is forcing the bias. Replace the huge product table by a test on the full prefix. Let P be a typical dyadic band with log P comparable to (log N)^(5/8). For p in this band, let R be the actual support of the prefix. For primes d at a short logarithmic scale in p, measure the least fraction of the field added by d² R+h over shifts h. If this is sufficiently small on average, multiplicative mixing of squares applied to the magnitudes of the additive Fourier coefficients, then commutators of affine maps, should force a common center at that p and a large quadratic bias. The shifts can initially vary with d and p. Test near equality, a single approximate symmetry, a single center without mixing, and genuinely unstructured half masks. Try to force the test from many compatible integer restrictions at once, including quotient sets and dilations of the actual integers. Alternatively force an auxiliary [table](../peer-notes/green47-58-astra6/coord-affine.md) with one common input list and slopes on the allowed scale. The prime squares rule out insisting on actual entries. A high incidence count after independent relabeling across primes is insufficient.

Green 58. A collision between a parent and the reflected trimmed opposite parent modulo a small prime gives a proper divisor. Alternatively a common rational vertex giving large quadratic bias on a positive fraction of a power band gives a contradiction by [the single-vertex argument](https://github.com/mikec-ai/math-research/blob/9872193/green58/kernel.md). Try to force an auxiliary balanced table or common small-dilation symmetry at this same center across primes. A position test must exclude the translated prime-rectangle control and preserve the distinction between divisibility and a proper divisor. Test the alternative of a signed prime count on the actual rectangle, preserving both large parents. Reject upper estimates that do not cross N^.49 for the common integer neighbors of some tuple.

Independent alternatives include defeating the short-slope barrier by using the natural large quadratic multipliers, a construction of dense finite blocks at every fixed deficit, and direct exploitation of the prime values on a complete rectangle. Check sharp prime-square and wrong-center examples, malicious shifts and logarithmic lists. Midpoint decisions prioritize removal of a missing implication or a control that changes the argument.

# Result and next test
Both original claims remain open. See the [synthesis and factor-interval test](../peer-notes/green47-58-astra7/coord-retro.md). The [sparse pair argument](../peer-notes/green47-58-astra7/coord-sparse.md) strengthens the [new shared-prime criterion](green47-58-rank-labels.md) to allow a shrinking proportion of pairs and a growing error. The first gap is to force enough of the same integer pairs to admit compatible factors in one interval. A [fixed origin](../peer-notes/green47-58-astra7/coord-origin.md) can fail on a whole family of dense shifted squares at a single scale.
For Green 47 the [short affine list](../peer-notes/green47-58-astra7/coord-short.md) uses actual frequencies, correcting the initial support proposal. A [fixed gain across scales](../peer-notes/green47-58-astra7/coord-gain.md) also suffices subject to the linked transfers. Neither estimate has been deduced from the hypotheses. For Green 58 [partial prime rectangles](../peer-notes/green47-58-astra7/phase-anchors.md) require use of the remaining cells or other constraints. The [rational table proof](../peer-notes/green47-58-astra7/falsify-rational.md) remains a proposal for separate audit. No resolution or external submission.

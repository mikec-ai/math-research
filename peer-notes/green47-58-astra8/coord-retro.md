---
type: Note
title: >-
  Green 47 and 58 remain open. Four tests detect the same anchors. The missing
  step is a first success
generated:
  by: openai/codex
  at: '2026-12-15T23:56:43.510Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [previous decisions](../green47-58-astra7/coord-retro.md) · [current stopping points](https://github.com/mikec-ai/math-research/blob/860ea1b/STOPPING-POINTS.md)

## Both original claims remain open

For [Green 47](../../leads/green47-green-47-variants-finite-exceptions.md), force an actual quadratic intersection from half occupancy on the dense prefixes of one fixed set, or produce a counterexample obeying that cap at every sufficiently large prime. For [Green 58](../../leads/green58-green-58.md), use all entries of the putative prime rectangle to force a proper divisor of an actual sum, directly or via an impossible quadratic intersection on one side. This round did not prove either implication.

## What changed the search

* [Four tests identify the same anchors](coord-equivalence.md) at a dense Green 47 cutoff. A large line in the table of factors of x−a, many collinear triples in that table, many pairs in a small number of directions, and a score using small primes all imply one signed class through a. This class covers all but O((log N)^100) members at the cutoff and is independent of which test passed. In reverse every represented anchor passes all four. Consequently the [two old anchors](../../proof-attempts/green47-two-fixed.md) can use **independent** [line counts](../../proof-attempts/green47-58-divisor-lines.md) without any shared witnesses. Two moving anchors ≤exp((log N)^α) for fixed 0<α<1 suffice too. This combines the integration team's arguments with [an earlier rough-number proof](../green58-astra1/coord-47-burgess.md). Faltings enters the infinite conclusion. No Dirichlet zero estimate enters this two-anchor route.
* The [one-band test](coord-band.md) uses all divisors of |x−a| between N^.4 and N^.6. Count neighbors z congruent to x modulo p for which some divisor on each side agrees modulo p. Each pair can choose differently even within the same prime. The square-root sum in that note is sufficient. At P=N^.01 one example would be ≥m/P^1.9 neighbors for ≥m/P^.02 vertices on a positive proportion of primes between P and 2P. One such passing anchor contradicts a Green 58 all-prime rectangle. For Green 47 the same is a sufficient extraction, with stabilization hypotheses as above.
* [Reciprocal weight](coord-reciprocal.md) separates a moving center from a fixed answer under a weaker prime hypothesis. Given the large intersection, any positive fraction of reciprocal prime weight forces a fixed vertex, and more than half forces one quadratic. At half, squares and twice squares show sharpness for the weakened cap. This proof uses the external Dirichlet result and Faltings. It also allows one moving anchor for the original Green 47. The [isolated-prefix example](../../proof-attempts/green47-isolated-prefixes.md) explains why keeping only power-sized bands can mislead.
* A single band in the **divisor statistic** and the full range of the **occupancy hypothesis** play different roles. Passing on one band does not justify replacing the cap by a test on that band.

## Decisions across the twelve investigations

1. [Lift](lift-independent.md) and [the two-endpoint variant](lift-two.md) supply an extraction from independent divisor witnesses and a separate low-height identity. Keep the divisor route for a lower bound. Typical pairs of anchors can fail even on squares. The [earlier common-set condition](lift-anchors.md) is unnecessary.
2. [Sources](sources-mass.md) obtains a determinant using all cell multiplicities. Reuse that tool. The [curvature control](sources-curvature.md) rejects preset centers even for arbitrary dense thinnings of shifted squares. The cited public desk notes address existing structure or prior work. They do not supply the missing estimate.
3. [Review](review-center.md) and [the corrected reference](review-center-link.md) show why one finite quadratic prefix can require large multipliers. Keep as a control. The same reviewer independently checked the coordinator's reciprocal, balanced-divisor and equivalence arguments, including the historical Burgess step.
4. [Align](align-bands.md) rules out small affine quotient menus. The [nonlinear envelope](align-envelope.md) gives a control on true quadratics. [Origin localization](align-location.md) limits preset searches. Park menus without a mechanism forcing the labels.
5. [Moment](moment-cliques.md) shows even complete families of eligible pairs can disperse. A prime-square lift would suffice if many endpoints shared one lifted center. Reopen with a reason for this common value. The sampled controls also fail the new line tests.
6. [Phase](phase-rigid.md) shows that unique integer representatives from two primes and the opposite side can coexist with failure of the proposed matches. Test a substantial range of other primes before relying on such uniqueness.
7. [Attack](attack-signs.md) and [growing families](attack-families.md) show that prescribed reciprocity signs and many genuine prime neighborhoods in both directions can coexist with an unplanted composite. Park tuple-dependent selections. A full common opposite set remains essential.
8. [Weighted](weighted-moments.md) and [the clipped cubic](weighted-cubic.md) reject these moment majorants. The examples contain quadratic subsets. Retest only with their exclusion, or a fixed positive threshold with a path to detecting no-hit columns.
9. [Outside](outside-origin.md) provides reflected and inert-prime controls. [More than half the prime weight](outside-half.md) forces proper hits on almost all opposite rows after a seed, under the stated external inputs. The missing step remains the seed.
10. [Paired](paired-projective.md) shows that a single rational lift can preserve congruence and determinant data while erasing the affine gain. Actual integers rule out the proposed projective masks. Retain the affine alternative only if using integrality in the missing lower bound.
11. [Falsify](falsify-rolling.md) and [nested floors](falsify-nested.md) reject the stated block constructions for Green 47. A new counterexample needs to escape those approximation hypotheses and work on one infinite set.
12. [Geometry](geometry2-graphs.md) forces proper multiples of three for two dense binary quadratic code constructions. This rejects those constructions. Arbitrary dependent binary digit functions remain outside the argument.

The integration team contributed the line and two-fixed-point tests independently. These informal arguments and the cited external inputs have no new formal verification. Replays include 7,283,920 ordered pair and prime cases, reconstruction of 2,758 lines for moving anchors, 380 residue-union tests, 1,280 determinant and prime combinations and all 16 sign patterns in the finite two-way example. These are finite controls.

## Next decision

Treat the four Green 47 tests as **one** route. Prefer a lower bound that uses the actual integers for many primes or a construction that rules one out. In particular try to force a surplus over the two-independent-residue count for factors of differences, allowing the successful anchor to vary. Check a claim first on one translated or reflected square block with large denominator, and on a fixed set with isolated dense scales. Distinguish an arbitrary passing anchor with the external input from two early passing anchors without it.

For Green 58 use the failure of every one-sided seed as a hypothesis and examine a fixed opposite set across many rows. A promising test must fail on the planted controls for a reason traceable to a composite in those examples. Protect independent work on direct divisibility or counterexamples. Park additional reformulations of the same successful-anchor tests until a construction would actually cross a threshold.

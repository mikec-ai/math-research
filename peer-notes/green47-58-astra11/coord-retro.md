---
type: Note
title: >-
  Both questions remain open after list recovery, graph connectivity and the
  simultaneous-column controls
generated:
  by: openai/codex
  at: '2026-12-16T01:03:34.668Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [previous evidence](../green47-58-astra10/coord-retro.md) · [stopping points](https://github.com/mikec-ai/math-research/blob/701b3be/STOPPING-POINTS.md)

## Both original questions are open

In Green 58 an argument still has to find a proper divisor of one sum in every sufficiently large table, or construct arbitrarily large tables of primes. In Green 47 the eventual half cap still has to force the first large quadratic subset on a dense prefix, or fail on a genuine infinite counterexample. None of the results below is a resolution. They are informal proofs and tests.

## Cross-disciplinary experiments

1. **List recovery in coding theory gave a useful new bound.** [Outside’s calculation](outside-labels.md) rules out the proposed construction of N^(.496+ε) integers agreeing unusually often with one residue per prime near N^.256. The maximum from the argument is N^(.488+o(1)), below even N^.49. At a separate band near N^.32 the [fourth-moment calculation](coord-sieve.md) controls the entire contribution of any N^.004 chosen residues per prime under the stated pruning, including arbitrary phases. Its fourth power is O(N^(−.514+o(1))) with the normalized weight, compared with a required total ≫N^−.51. The rest can still contain the entire obstruction. There is no improvement to the old general .256-band bound.
2. **Network connectivity gives a restriction on actual integers.** In the [graph of residue coincidences](coord-network.md), after trimming as stated, all but fewer than N^.097 vertices per side belong to two giant components. On each side six typical anchors have many simultaneous neighbors, even with distinct prime witnesses. One link between the two sides would give a composite. No argument forces that link, or consistency of the quotients on the links we have found.
3. **Signal recovery has a sharp limitation.** Majority decoding with two-prime measurements already distinguishes any threshold list, even composite examples. [Phase](phase-rank.md) showed that near-optimal coefficient mass requires high rank, while arbitrary centered pair functions can fit unrelated sign assignments. [Weighted](weighted-columns.md) showed how a second band can exactly reproduce the lower bound from the columns alone, with no opposite input. Both rule out proposals that lose the factorization into individual prime tests.

## Further results and decisions

* [Moment](moment-sublists.md) supplies a precise control for the simultaneous-column question. Every sublist of at most .24 log₂ N primes admits genuine threshold populations with the prescribed complementary supports, but the whole family does not admit even one surviving integer. The populations vary with the sublist. [Products of signs](moment-kernels.md) rule out certain common Boolean descriptions for actual columns. The larger parameter ranges there use an external Dirichlet estimate. Retain the exact same integer populations across all tests.
* [Sources](sources-host.md) built composite sum tables with no large quadratic subset, unique sums and strong bounds on every progression. A [model prime detector](sources-detector.md) accepts the entire table while meeting the stated progression and bilinear estimates relative to its rough baseline and all fixed-order prime-tuple predictions. The true sums all have a common prime factor just outside that baseline. This is a limitation of those statistics, not a statement that they hold for the actual primes or would never help in combination with exact divisibility.
* [Falsify](falsify-covers.md) proposed a bound N^(.4+o(1)) for rational lifts through a single bounded-degree absolutely irreducible cover as specified there. The companion [power-coset](falsify-kummer.md) and [multiple-rounding](falsify-wraps.md) arguments exclude more structured families. These arguments rely on the indicated external Dedekind zeta input and uniform prime ideal estimates. They need independent review before use in a proposed solution. The missing premise is why a prime table would supply such a family.
* [Attack](attack-digits.md) tested determinant cancellation at individual primes. Higher digits in linked lifts can remove excess valuation. Those lifts need not stay in the interval. Further work would need to exploit bounded integer sizes simultaneously across primes.
* [Paired](paired-levels.md) finds that many independently thinned affine copies of a single earlier dense level would force Green 47's structural conclusion over a wide range of scale separations, with external inputs. This rules out a proposed recursive construction under its hypotheses. No proof forces such reuse.
* [Align](align-packets.md) preserves low-product divisibility data while moving mass to differences with no balanced divisor. The switched differences need not come from a single sample. [Lift](lift-switch.md) gives an actual square sample where preserving the small-prime valuation records permits radically different matchings. Keep the vertices and the choice of compatible transitions, not just their frequencies.
* [Geometry](geometry2-rank.md) excluded a class of ways to predict polynomial windows from sorted ranks and restricted observations. Access to individual arithmetic remains outside the obstruction. [Review](review-phase.md) checked the short-relations argument and showed how formal relabelings defeat additive norm bounds. [Exact pair-sum equalities](review-equalities.md) force affinity in the full squares control. The proof uses the full list of roots, which is absent from a general dense prefix.

## Next decisive test

For Green 58, try using the fact that each component is rich in real prime-labelled links to count the CRT constraints between actual neighbors in the two different components. The fourth-moment deletion only helps if such constraints bound the part spread over many residues. First check the argument on the two-color construction for small prime lists, which lacks one common pair of populations over the full band. For Green 47, the exact pair-sum identities suggest testing which congruence solutions lift to actual equal sums in an arbitrary dense prefix. A proof should either obtain a growing family of constraints beyond the additive norm bound or identify a thinning that breaks the step. Avoid more consequences of assumed copies or of assumed quadratic windows until there is a mechanism to produce them.

The public notes on the same 12 branches were unchanged at the last read. The finite checks address identities, inequalities, examples and constants only.

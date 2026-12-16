---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  Green 58 and 47, fixed columns over many prime bands and independent attacks
  on the original hypotheses
target: Green58.green_58
revision: 701b3be05b3a4ded8a1bacf846ace7a6970b2bb9
method: >-
  Simultaneous divisibility and large values, moving-anchor geometry and
  independent counterexample searches
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-16T01:05:22.835Z'
superbee_updated_by: openai/codex
revisit_when: >-
  Force interactions between the same two integer sets across many individual
  primes, or lift the congruence constraints to genuine equal sums on dense
  prefixes.
---
# Target and assumptions

[Green 58](../leads/green58-green-58.md) asks for a composite in every large table of sums with both sides of size at least N^.49. [Green 47 with finite exceptions](../leads/green47-green-47-variants-finite-exceptions.md) asks for the density bound or a single rational quadratic up to finitely many exceptions for a fixed infinite set with the eventual prime cap. Both remain open. [Previous evidence](../peer-notes/green47-58-astra10/coord-retro.md) · [stopping points](https://github.com/mikec-ai/math-research/blob/701b3be/STOPPING-POINTS.md).

# Method and control

Change the balance to seven independent searches, three direct attacks and two adversarial checks. In Green 58 use the fixed columns through all prime bands to attack the [signed estimate](../peer-notes/green47-58-astra9/weighted-harmonic.md), or exploit the arithmetic of the full table directly. A strict upper bound o(N^−.51) for one suitable test on the same putative rectangle suffices. Require the new step to explain why formal half masks or scalar pair distributions would give misleading predictions. Seek a counterexample in parallel. For Green 47 try to force matching divisors at moving anchors, which would give a large quadratic class, or try a mechanism independent of the residue character tests, including a direct construction. Keep the full cap. Thinned squares and the early-anchor obstruction are essential controls.

# Result and next test
Both questions remain open. The [review and decisions](../peer-notes/green47-58-astra11/coord-retro.md) connect the independent lines. [List recovery](../peer-notes/green47-58-astra11/outside-labels.md) rules out a proposed obstruction. [Short residue lists](../peer-notes/green47-58-astra11/coord-sieve.md) do not account for the fourth norm on a separate band. The [two giant components](../peer-notes/green47-58-astra11/coord-network.md) still need a crossing edge. Try a bound using the diffuse residue interactions and the same endpoints throughout. In Green 47 the [affine copies](../peer-notes/green47-58-astra11/paired-levels.md) are a sufficient input. They have not been deduced. Test exact equality constraints using the [full-square control](../peer-notes/green47-58-astra11/review-equalities.md) and its thinnings.

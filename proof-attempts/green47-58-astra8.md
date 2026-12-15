---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'Green 47 and 58, forcing repeated centers from actual pairs and prime sums'
target: Green47.green_47.variants.finite_exceptions
revision: 23a6910fcb224b442b5b1f9d81498e57d7c2aee0
method: 'Adaptive integer labels, compatible factor pairs and full prime positions'
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-15T23:57:56.994Z'
superbee_updated_by: openai/codex
revisit_when: >-
  An argument forces a first successful anchor, uses all prime sums with a
  common opposite parent, or supplies an admissible counterexample construction.
---
# Target and assumptions
[Green 47 with finite exceptions](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) are open. The [new shared-prime argument](green47-58-rank-labels.md) and [sparse version](../peer-notes/green47-58-astra7/coord-sparse.md) give a route to both. Seek the missing lower bound or an independent resolution. Apply the [stopping points](https://github.com/mikec-ai/math-research/blob/23a6910/STOPPING-POINTS.md).

# Method and control
For Green 47 fix an eventually half-occupied set failing the eventual counting bound. On unbounded dense prefixes the [factor-interval test](../peer-notes/green47-58-astra7/coord-retro.md) suffices to force the cofinite quadratic conclusion with the stated inputs. For Green 58 take a threshold parent assuming all sums prime. The same test on either parent gives a contradiction. The missing step is a concentration of candidate centers from the original arithmetic hypotheses. For one 1≤c≤log N factor c(x−z)=ab with p>N^.4 dividing a and both |a±b| in [N^.49,N^.51]. Can one force ≥N^−.01 of the original pairs to supply some D=(a+b)²−4cx within one interval of length N^.505? Alternatively construct any short labels matching sufficiently many of the actual collisions.

Look for constraints on a family of compatible pairs, including the quotient of x−z by p, or predict approximate labels from a small number of other elements. Try both one-parent information and the placements of all opposite prime sums. A gap between one pair per center and enough pairs at the same center is substantive. Reject a fixed-location inference on [translated squares](../peer-notes/green47-58-astra7/coord-origin.md), and a partial prime-sum argument on [the anchored examples](../peer-notes/green47-58-astra7/phase-anchors.md). The D interval is sufficient and can move. Exact candidate centers from every pair, or one canonical divisor per pair, are not necessary.

Independently try forcing an [affine gain](../peer-notes/green47-58-astra7/coord-gain.md) using simultaneous arithmetic restrictions, a genuine all-prime counterexample construction or a direct proper divisor of an actual sum. Pure growth estimates and single-prime entropy without a path to either conclusion remain parked. A useful rejection must identify what disappears when passing to the simpler model.

# Result and next test
Both questions remain open. See the [results, controls and decisions](../peer-notes/green47-58-astra8/coord-retro.md). At a dense Green 47 cutoff [four tests identify the same anchors](../peer-notes/green47-58-astra8/coord-equivalence.md). Two early anchors can pass independently. The proof uses Burgess to recover the original class after propagation. [A single band of balanced-divisor matches](../peer-notes/green47-58-astra8/coord-band.md) would suffice for extraction in either problem. [Reciprocal prime weight](../peer-notes/green47-58-astra8/coord-reciprocal.md) gives a separate stabilization theorem with the cited external input. The first successful anchor has not been forced. For Green 58 the [growing neighborhoods](../peer-notes/green47-58-astra8/attack-families.md) can depend on the selected tuple and still allow a composite. Look for an argument using the whole opposite parent, conditional on the absence of quadratic seeds. For Green 47 seek a lower bound for actual divisor coincidences or another direct extraction. Preserve the isolated-prefix and large-multiplier controls.

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can one third of the span detect every failure?
target: >-
  LocalTest iff UniqueTriples for n ≥ 4, and the corresponding reformulation of
  H2
revision: 0fcff8afd99c41d1e9db0a8dd15296645fe5997d
method: Match equal triples by rank and force isolated letters in a pair collision.
outcome: checked
replay: python3 -B unique-sums/verify.py --mathlib PATH
revisit_when: A new inequality forces a violation from the size threshold alone.
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T16:52:05.822Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Target and assumptions

Determine a sufficient collision detection window under the original H2 geometry. Keep the size conclusion separate.

# Method and control

Rank matching, forced cancellation and the four-point packing argument. Preserve the three-letter failure and test the closest-pair shortcut against the p=7 witness.

# Result and next test

The detection equivalence passed. The residue refinement is written with finite checks only. A proof must still force positive excess. A live alternative is to exploit signed-sum coverage or to build a stronger control satisfying both off-difference caps.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-diagonal.md)

[observed result](../research-observations/us-third.md)

[observed result](../research-observations/us-first-gap.md)

[observed result](../research-observations/us-residue-window.md)

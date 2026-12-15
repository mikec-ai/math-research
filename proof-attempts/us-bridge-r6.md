---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Look for an applicable external theorem
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Check de Branges or related results against the actual eigenspace. Retain
  hypotheses and source locators.
outcome: checked
replay: >-
  Read unique-sums/bridge-r6.md and run python3 -B
  unique-sums/tests/bridge_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:43:54.184Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Check de Branges or related results against the actual eigenspace. Retain hypotheses and source locators.

# Result and next test

Removing one amplitude in the phase commutator gives unmatched zero intensity u>D/4+0.00839 by a Hardy space argument. Both half-planes contain surplus zeros. Conditional. The external theorems supply the factorization. The stationary application and exact estimate are new project arguments awaiting review.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-test.md)

[observed result](../research-observations/us-bridge-r6.md)

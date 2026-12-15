---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Control the current of the phase
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Compare the weighted phase speed with zero density. Test normalization for
  conjugate quotients.
outcome: checked
replay: >-
  Read unique-sums/current-r6.md and run python3 -B
  unique-sums/tests/current_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:44:00.114Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Compare the weighted phase speed with zero density. Test normalization for conjugate quotients.

# Result and next test

A derivative calculation forces loss in the old phase bound, giving u>D/4+0.00244/16>0.101077. Conditional and weaker than the independent Hardy estimate. Do not add the two gains without controlling overlap.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-test.md)

[observed result](../research-observations/us-current-r6.md)

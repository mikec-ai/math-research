---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Test bounded joint moments for inconsistency
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Try a new finite-site or differential inequality under the full sixth moment
  correction.
outcome: checked
replay: >-
  Read unique-sums/moment-r6.md and run python3 -B
  unique-sums/tests/moment_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:44:08.541Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Try a new finite-site or differential inequality under the full sixth moment correction.

# Result and next test

Two nearby sites exclude an intensity cap of 2.26, while all degree-six sums of squares with products of site caps survive even at 8/3. The limitation is for the specified cone of tests. No existence theorem for a process follows.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-test.md)

[observed result](../research-observations/us-moment-r6.md)

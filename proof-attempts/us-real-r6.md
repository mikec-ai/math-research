---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Locate real and nonreal poles
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Test local derivative balances, multiplicities and positivity of analytic
  projections at poles.
outcome: checked
replay: Read unique-sums/real-r6.md and run python3 -B unique-sums/tests/real_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:44:05.294Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Test local derivative balances, multiplicities and positivity of analytic projections at poles.

# Result and next test

A reciprocal constraint gives expected real zero intensity r<0.894 and r<0.85 if all poles are real. Distinct real zeros have distance >1/√5. Conditional. Joint scalar control survives with r=0.8. See separate peer attempts on stronger local spacing.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-test.md)

[observed result](../research-observations/us-real-r6.md)

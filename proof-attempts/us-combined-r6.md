---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Combine independent bounds under a single normalization
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Check that the profile, frequency test, Hardy estimate, inertia and reciprocal
  inequality all use the same equality law and compatible parameters. Retain the
  failed aggregate control.
outcome: checked
replay: python3 -B unique-sums/verify.py --mathlib /path/to/mathlib4
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:44:19.343Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Check that the profile, frequency test, Hardy estimate, inertia and reciprocal inequality all use the same equality law and compatible parameters. Retain the failed aggregate control.

# Result and next test

Under the December process reduction pole intensity lies in (0.69018, 0.89069), with real zero intensity in (0.48967, 0.88629). Unrefereed, unformalized. The intervals still overlap the aggregate control. Neither constant one nor a strict leading gain has been established.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-inertia-r6.md)

[observed result](../research-observations/us-combined-r6.md)

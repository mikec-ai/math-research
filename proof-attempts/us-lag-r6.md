---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can short lags reject the periodic mixture?
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Search for a trigonometric polynomial separating every bounded-period
  intensity mixture, allowing an atom at frequency zero. Demand an exact margin
  and a finite list of lags.
outcome: checked
replay: Read unique-sums/lag-r6.md and run python3 -B unique-sums/tests/lag_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:44:14.336Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Search for a trigonometric polynomial separating every bounded-period intensity mixture, allowing an atom at frequency zero. Demand an exact margin and a finite list of lags.

# Result and next test

For a variance-one intensity with band limit one and spectrum avoiding 0<|ξ|<1/8 at least one covariance at a lag from 1/2 through 13 must miss the saturation profile by over 0.01. Does not exclude models carrying low nonzero frequencies. Retain the seven-signal mixture as a regression control.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-periodic-r6.md)

[observed result](../research-observations/us-lag-r6.md)

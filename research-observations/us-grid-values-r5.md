---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: >-
  Fable formulated the linear relaxation and corrected the shared slack after
  the four-letter control
observation: >-
  Fable formulated the linear relaxation and corrected the shared slack after
  the four-letter control. The cyclic LP maxima at p=3,5,7 are 6,10,13.
locator: 'unique-sums/tests/spectrum.py, linked derivations and verification.txt'
inspection_mode: execution_output
method_note: >-
  agent-review/v1 {"model": "anthropic/claude-fable-5-2", "role": "formulation
  and experiment", "contribution": "Fable formulated the linear relaxation and
  corrected the shared slack after the four-letter control. The cyclic LP maxima
  at p=3,5,7 are 6,10,13.", "lesson": "Test the actual row vector. Feasibility
  at the same size can hide a broken encoding.", "reviewer": "Independent
  rational certificates by Astra, without HiGHS"}
limitations: Paper proof and exact finite checks only. H2 remains open.
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:15:10.754Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Observation

Fable formulated the linear relaxation and corrected the shared slack after the four-letter control. The cyclic LP maxima at p=3,5,7 are 6,10,13.

# Evidence and method

[drawn from](../research-sources/us-spectrum-replay-r5.md)

[reviews](../peer-notes/us-spectrum-r5/fable-963a345e10cd.md)

[compares](../peer-notes/us-spectrum-r5/astra-lp-control.md)

# Limits

Test the actual row vector. Feasibility at the same size can hide a broken encoding. No improvement in the H2 leading constant.

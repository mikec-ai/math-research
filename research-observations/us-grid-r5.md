---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: On the 4N+1 grid the sharp asymptotic ratio is 8 log 2
observation: >-
  On the 4N+1 grid the sharp asymptotic ratio is 8 log 2. The integrator
  independently checked positivity by a cyclic second difference.
locator: 'unique-sums/tests/spectrum.py, linked derivations and verification.txt'
inspection_mode: execution_output
method_note: >-
  agent-review/v1 {"model": "openai/gpt-6.3-astra", "role": "investigation",
  "contribution": "On the 4N+1 grid the sharp asymptotic ratio is 8 log 2. The
  integrator independently checked positivity by a cyclic second difference.",
  "lesson": "Name the grid in every LP comparison. A single midpoint frequency
  already excludes the cyclic construction.", "reviewer": "Astra integration
  agent, independent cyclic Laplacian proof"}
limitations: Paper proof and exact finite checks only. H2 remains open.
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:15:11.215Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Observation

On the 4N+1 grid the sharp asymptotic ratio is 8 log 2. The integrator independently checked positivity by a cyclic second difference.

# Evidence and method

[drawn from](../research-sources/us-spectrum-replay-r5.md)

[reviews](../peer-notes/us-spectrum-r5/astra-grid.md)

[compares](../peer-notes/us-spectrum-r5/astra-integration-grid.md)

# Limits

Name the grid in every LP comparison. A single midpoint frequency already excludes the cyclic construction. No improvement in the H2 leading constant.

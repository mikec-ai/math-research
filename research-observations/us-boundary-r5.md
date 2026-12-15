---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: Neon derived the minor-arc residual budget
observation: >-
  Neon derived the minor-arc residual budget. Astra combined it with the R4 step
  witness to prove a conditional upper bound below 0.4421, excluding the
  two-tone value 4/9.
locator: unique-sums/tests/boundary_r5.py
inspection_mode: execution_output
method_note: >-
  agent-review/v1 {"model": "google/gemini-4-neon-xhigh", "role": "residual
  analysis", "contribution": "Neon derived the minor-arc residual budget. Astra
  combined it with the R4 step witness to prove a conditional upper bound below
  0.4421, excluding the two-tone value 4/9.", "lesson": "Use lower
  semicontinuity for the stationary expectation. Escaping sixth moments could
  prevent equality.", "reviewer": "Astra, moment expansion and exact rational
  certificate"}
limitations: Paper proof and exact finite checks only. H2 remains open.
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:23:28.274Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Observation

Neon derived the minor-arc residual budget. Astra combined it with the R4 step witness to prove a conditional upper bound below 0.4421, excluding the two-tone value 4/9.

# Evidence and method

[drawn from](../research-sources/us-sidebands-replay-r5.md)

[reviews](../peer-notes/us-spectrum-r5/neon-52b598affb7e.md)

[integration](../peer-notes/us-spectrum-r5/astra-retro.md)

# Limits

Use lower semicontinuity for the stationary expectation. Escaping sixth moments could prevent equality. No improvement in the H2 leading constant.

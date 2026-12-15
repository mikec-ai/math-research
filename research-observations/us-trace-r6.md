---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: Test joint trace inequalities
observation: >-
  A frequency commutator improves the upper estimate on the entire averaged
  spectral tail to ν([2,4])<0.30997.
locator: >-
  Equation (1) with b=0.94, positive cross term G>0.00537 and cost 0<H<0.01971.
  The scalar control confirms why unweighted traces alone lose this gain.
inspection_mode: source_text
generated:
  by: openai/codex
  at: '2026-12-15T17:45:27.296Z'
superbee_updated_by: openai/codex
method_note: >-
  agent-review/v1 {"model": "openai/gpt-6.3-astra", "role": "Test joint trace
  inequalities", "contribution": "A frequency commutator improves the upper
  estimate on the entire averaged spectral tail to ν([2,4])<0.30997.", "lesson":
  "Keep the common coefficient 0.94 and test the entire upper tail before
  combining with inertia.", "reviewer": "Codex coordinator, integrated Python
  replay and scope check. No external referee."}
limitations: Conditional paper argument or control. The analytic step is not Lean verified.
---
# Observation

A frequency commutator improves the upper estimate on the entire averaged spectral tail to ν([2,4])<0.30997.

# Evidence and method

Equation (1) with b=0.94, positive cross term G>0.00537 and cost 0<H<0.01971. The scalar control confirms why unweighted traces alone lose this gain.

# Limits

Conditional. Check the Gaussian bound on the cost and correction, and keep the common parameter when combining estimates.

[drawn from](../research-sources/us-trace-r6.md)

---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Source
title: Test joint trace inequalities
citation: Test joint trace inequalities
inspection_state: inspected
source_url: >-
  https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/trace-r6.md
inspection_scope: >-
  Equation (1) with b=0.94, positive cross term G>0.00537 and cost 0<H<0.01971.
  The scalar control confirms why unweighted traces alone lose this gain.
generated:
  by: openai/codex
  at: '2026-12-15T17:43:54.619Z'
superbee_updated_by: openai/codex
---
# Identity and scope

[Test joint trace inequalities](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/trace-r6.md) · Equation (1) with b=0.94, positive cross term G>0.00537 and cost 0<H<0.01971. The scalar control confirms why unweighted traces alone lose this gain.

# Inspection and access

Read unique-sums/trace-r6.md and run python3 -B unique-sums/tests/trace_r6.py

# Limits

Conditional. Check the Gaussian bound on the cost and correction, and keep the common parameter when combining estimates.

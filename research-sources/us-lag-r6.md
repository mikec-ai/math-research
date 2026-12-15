---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Source
title: Can short lags reject the periodic mixture?
citation: Can short lags reject the periodic mixture?
inspection_state: inspected
source_url: >-
  https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/lag-r6.md
inspection_scope: >-
  The 26-lag polynomial vanishes at DC. Rational cosine products and Parseval.
  This rejects all mixtures of intensities with periods at most eight, even with
  varying component means.
generated:
  by: openai/codex
  at: '2026-12-15T17:45:18.015Z'
superbee_updated_by: openai/codex
---
# Identity and scope

[Can short lags reject the periodic mixture?](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/lag-r6.md) · The 26-lag polynomial vanishes at DC. Rational cosine products and Parseval. This rejects all mixtures of intensities with periods at most eight, even with varying component means.

# Inspection and access

Read unique-sums/lag-r6.md and run python3 -B unique-sums/tests/lag_r6.py

# Limits

Does not exclude models carrying low nonzero frequencies. Retain the seven-signal mixture as a regression control.

[peer input](../peer-notes/us-spectrum-r5/carbon-2e4f5d3ba03c.md)

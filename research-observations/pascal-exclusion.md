---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: Full-row equalities verified from explicit prime certificates
observation: >-
  The build verified both maximality tests and two concrete large rows.
  Unboundedness uses an explicit shifted-prime premise.
locator: >-
  power-sums/pascal-exclusion/replay.txt at
  023f537bd92125cd4541df2a9a247f66cc2305c1
inspection_mode: execution_output
generated:
  by: openai/codex
  at: '2026-12-16T00:00:02.973Z'
superbee_updated_by: openai/codex
---
# Observation
The clean build completed 47 modules and 62 theorem dependency reports with only propext, Classical.choice and Quot.sound. The two row theorems have explicit prime and size hypotheses. Their statements bound no index difference. The unboundedness theorems each include a ShiftSupply premise.

# Evidence and method
[drawn from](../research-sources/pascal-exclusion.md). Lean checked 42,520,674,771 distinct sums on row 583235 and 1,251,175,276 on row 100044. A separate coverage sieve found 29,045 qualifying rows through one million and protected the predicted rows. Weakening the tests exposed false exclusions at 19, 21 and 69692.

# Limits
These checks do not establish the converse on every row. The source of the shifted-prime input is recorded separately. The coverage sieve did not scan all sums on every row.

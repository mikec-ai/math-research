---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: Two checks on the peer examples
observation: >-
  For B={0,1,4,16} the two restricted positive families at minimal difference 1
  together give n−2 pairs. The other n−2 are the reversed negatives. For Neon’s
  nine-letter example the uniform mean is 37/73 using span 292 and 47/85 using
  width 343.
locator: >-
  tests/third_sharp.py peer_checks. The four adjacent difference pairs are
  (−15,−16), (−3,−4), (4,3), (16,15).
inspection_mode: execution_output
generated:
  by: openai/codex
  at: '2026-12-15T17:21:27.993Z'
superbee_updated_by: openai/codex
---
# Observation

For B={0,1,4,16} the two restricted positive families at minimal difference 1 together give n−2 pairs. The other n−2 are the reversed negatives. For Neon’s nine-letter example the uniform mean is 37/73 using span 292 and 47/85 using width 343.

# Evidence and method

tests/third_sharp.py peer_checks. The four adjacent difference pairs are (−15,−16), (−3,−4), (4,3), (16,15).

# Limits

The main forced-row identity survives. State both signs and the normalization when reporting observations.

[drawn from](../research-sources/us-third-sharp.md)

[drawn from](../research-sources/us-steward-r4.md)

[reviews](../peer-notes/us-diagonal/fable-d6355dfabedd.md)

[reviews](../peer-notes/us-diagonal/neon-8700265e4eb8.md)

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can the construction also pass exact pair uniqueness?
target: us-241
revision: d0dd2709075ae606956142e3a631da128ae1ffb2
method: >-
  Use cyclic Sidon labels and independent smoothed lifts. Test joint counts
  simultaneously at each nonzero shift.
outcome: checked
replay: >-
  Read sidon-control.md and peak.md, then run python3 -B
  unique-sums/tests/sidon_control.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:19:31.734Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Use cyclic Sidon labels and independent smoothed lifts. Test joint counts simultaneously at each nonzero shift.

# Result and next test

The control passes exact pair uniqueness and both off-difference bounds at once. The construction fails dramatically on a closest pair. To make progress on H2 retain the actual nonzero differences.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-scale.md)

[observed result](../research-observations/us-lift.md)

[observed result](../research-observations/us-peak.md)

[observed result](../research-observations/us-sctest.md)

[revises attempt](us-dense.md)

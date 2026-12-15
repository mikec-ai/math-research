---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can near equality force a contradiction?
target: us-241
revision: b6fc3cf7fbf355e51e3249559ad0557d1333c92f
method: >-
  Subtract the uniform component. Test integer constraints at moduli of order
  n².
outcome: checked
replay: >-
  Read the proof and the control at this revision. python3 -B
  unique-sums/tests/stability.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:13:58.155Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Subtract the uniform component. Test integer constraints at moduli of order n².

# Result and next test

A control reaches the leading constant across all moduli while permitting pair collisions. Keep Q(0) in the next test.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-residues.md)

[observed result](../research-observations/us-stability.md)

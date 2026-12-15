---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Keep the actual shifts
target: us-241
revision: b6fc3cf7fbf355e51e3249559ad0557d1333c92f
method: Test nearby shifts of B−B against Q.
outcome: checked
replay: python3 -B unique-sums/tests/joint.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:13:45.582Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Test nearby shifts of B−B against Q.

# Result and next test

The top two counts force a multiple in the difference set. A cubic span permits only O(n^1.5) such positive shifts. This does not bound the typical deficit.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-drift.md)

[revises attempt](us-average.md)

[observed result](../research-observations/us-joint.md)

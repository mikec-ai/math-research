---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: What if there is no bound on the actual differences?
target: us-241
revision: 1f5d98937951607b814d35445e5c5be8610305f2
method: >-
  Coordinator. Use the exceptional shift estimate to get the best possible
  leading constant assuming only pair uniqueness and the off-difference cap.
  Then test whether any leading gain for H2 follows.
outcome: checked
replay: Read outside.md and tail-r4.md and run python3 -B unique-sums/tests/outside.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:11:37.364Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Coordinator. Use the exceptional shift estimate to get the best possible leading constant assuming only pair uniqueness and the off-difference cap. Then test whether any leading gain for H2 follows.

# Result and next test

Removing all caps on B−B and even pair uniqueness still gives n³/N≤2/κ+O(n^(−1/8)√log n) from Q≤2n−2 elsewhere. The previous cyclic lift witnesses optimality at leading order. Unrefereed proof. The estimate explains a limitation of this relaxation. The genuine leading gap remains.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-sidon-control.md)

[observed result](../research-observations/us-unrestricted-r4.md)

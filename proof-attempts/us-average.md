---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can fixed shifts alone force the constant?
target: us-241
revision: 984fcecfbbbb6c548dc0c9cf555ecaa9244a974e
method: Average the inequalities over normalized sets.
outcome: rejected
replay: python3 -B unique-sums/tests/averages.py
budget: 'One route, exact control, independent review.'
revisit_when: >-
  A new estimate counts Q at the actual differences of the same B, or retains
  another joint statistic that rejects the 276 samples.
generated:
  by: openai/codex
  at: '2026-12-15T16:03:23.229Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Average the inequalities over normalized sets.

# Result and next test

The averaged tests admit sizes asymptotic to cp for 1<c<2^(1/3). Drop the relaxation. Keep H2 open.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-drift.md)

[observed result](../research-observations/us-average.md)

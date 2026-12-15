---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: A finite constraint from the missing slots
target: us-drift
revision: 984fcecfbbbb6c548dc0c9cf555ecaa9244a974e
method: Complete each slot to two copies of B.
outcome: checked
replay: python3 -B unique-sums/verify.py --mathlib /path/to/mathlib4
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T15:50:28.189Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Complete each slot to two copies of B.

# Result and next test

The inequality holds. The ratio tends to four for fixed size on a growing interval.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-drift.md)

[observed result](../research-observations/us-drift.md)

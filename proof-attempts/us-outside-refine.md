---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: A weighted cut for all multiplicities
target: us-241
revision: c2e79ab22df1396659f2a7fd09316e49fcfb091c
method: >-
  Independently review the weighted graph reduction. Replace threshold cuts by
  the nonzero difference histogram and keep a squared norm when summing over
  classes.
outcome: checked
replay: Read outside.md and tail-r4.md and run python3 -B unique-sums/tests/outside.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:21:26.406Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Independently review the weighted graph reduction. Replace threshold cuts by the nonzero difference histogram and keep a squared norm when summing over classes.

# Result and next test

The sum of squared nonzero difference counts is at most n²√(8h) for h=2n−2 bounding Q outside B−B. The mass on all actual differences is O(n^(15/4)√log n). Paper proof only. Changes the error in the unrestricted relaxation, not the leading constant.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-unrestricted-r4.md)

[observed result](../research-observations/us-outside-refine.md)

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can a single count detect every collision?
target: us-241
revision: d8d6564c963f05cf3c2b6ada1d56272d2ac18a66
method: >-
  Remove the Sidon premise from the test on nonzero differences and use lower
  bounds for cancellable rows.
outcome: checked
replay: python3 -B unique-sums/verify.py --mathlib /path/to/mathlib4
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:03:22.371Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Remove the Sidon premise from the test on nonzero differences and use lower bounds for cancellable rows.

# Result and next test

The single test works even for sets that fail pair uniqueness. To finish H2 prove strict excess for every oversized set. Use this to check any future relaxation.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-energy.md)

[observed result](../research-observations/us-single.md)

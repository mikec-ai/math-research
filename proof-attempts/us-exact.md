---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Connect the single test to the exact H2 text
target: us-reduction
revision: b6fc3cf7fbf355e51e3249559ad0557d1333c92f
method: Preserve the H1 premise and every quantifier in the reduction.
outcome: checked
replay: python3 -B unique-sums/verify.py --mathlib /path/to/mathlib4
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:13:43.716Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Preserve the H1 premise and every quantifier in the reduction.

# Result and next test

The collision criterion suffices in place of both uniqueness hypotheses. It remains to prove compulsory excess.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-reduction.md)

[tries using](../research-claims/us-single.md)

[observed result](../research-observations/us-excess.md)

[revises attempt](us-single.md)

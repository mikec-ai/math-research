---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Formalize the energy identity
target: us-241
revision: d8d6564c963f05cf3c2b6ada1d56272d2ac18a66
method: Group six indices by the final ordered difference.
outcome: checked
replay: python3 -B unique-sums/verify.py --mathlib /path/to/mathlib4
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:03:20.668Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Group six indices by the final ordered difference.

# Result and next test

The identity holds. Test whether the Sidon premise can be dropped from the criterion.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-average.md)

[observed result](../research-observations/us-energy.md)

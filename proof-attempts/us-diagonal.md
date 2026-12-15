---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Does a dense set have to leave an extra row at a short difference?
target: us-241
revision: c2e79ab22df1396659f2a7fd09316e49fcfb091c
method: >-
  For Sidon sets with n>(1+ε)p compare noncancelling quadruples at short actual
  differences to neighboring shifts. Bound the negative correlation needed to
  erase all those rows.
outcome: inconclusive
replay: >-
  Read lift-r4.md, third-sharp.md and residue.md, then replay
  unique-sums/verify.py with pinned Mathlib.
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:22:21.901Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

For Sidon sets with n>(1+ε)p compare noncancelling quadruples at short actual differences to neighboring shifts. Bound the negative correlation needed to erase all those rows.

# Result and next test

The full one-third range detects every failure. A p²/16 window can miss collisions even above p and with both outside caps. The one-third sharp example at cubic scale is below p. The intermediate regime and positive excess for every oversized set remain open.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-single.md)

[tries using](../research-claims/us-relax.md)

[revises attempt](us-sidon-control.md)

[observed result](../research-observations/us-lift-r4.md)

[observed result](../research-observations/us-third-sharp.md)

[observed result](../research-observations/us-bin-r4.md)

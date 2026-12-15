---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Does a dense set have to leave an extra row at a short difference?
target: us-241
revision: d0dd2709075ae606956142e3a631da128ae1ffb2
method: >-
  For Sidon sets with n>(1+ε)p compare noncancelling quadruples at short actual
  differences to neighboring shifts. Bound the negative correlation needed to
  erase all those rows.
outcome: planned
replay: >-
  Separate the closest pair and all differences up to a fixed small fraction of
  N. Test the short-difference estimate against perfect modular B₃ examples at
  n/p near one and the cyclic Sidon lift above it.
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:19:02.608Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

For Sidon sets with n>(1+ε)p compare noncancelling quadruples at short actual differences to neighboring shifts. Bound the negative correlation needed to erase all those rows.

# Result and next test

A positive lower bound must depend on the excess density ε. Look first for a finite B₃ example with zero short-shift excess that disproves a proposed inequality. A bound on arbitrary shifts alone does not advance H2.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-single.md)

[tries using](../research-claims/us-relax.md)

[revises attempt](us-sidon-control.md)

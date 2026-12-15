---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Separate real poles from pairs by operator inertia
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Coordinator. Evaluate the quadratic form on divided vectors at the zeros.
  Relate signs and conjugate pairs to spectral projection masses.
outcome: checked
replay: >-
  Read unique-sums/inertia-r6.md and run python3 -B
  unique-sums/tests/inertia_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:43:50.606Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Coordinator. Evaluate the quadratic form on divided vectors at the zeros. Relate signs and conjugate pairs to spectral projection masses.

# Result and next test

Under saturation each real zero is simple and gives a negative direction. Every conjugate pair of poles gives both signs. The expected real count is 1+p−2ν([2,4]), giving >0.4792 with the old enclosures. Conditional written proof. A count of independent vectors without the bounded synthesis and mass transport would not suffice.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-test.md)

[observed result](../research-observations/us-inertia-r6.md)

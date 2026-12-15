---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Test joint trace inequalities
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Explore the joint moments of the compressed intensity and its commutator.
  Compare required rank with the atom upper certificate.
outcome: checked
replay: Read unique-sums/trace-r6.md and run python3 -B unique-sums/tests/trace_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:43:57.136Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Explore the joint moments of the compressed intensity and its commutator. Compare required rank with the atom upper certificate.

# Result and next test

A frequency commutator improves the upper estimate on the entire averaged spectral tail to ν([2,4])<0.30997. Conditional. Check the Gaussian bound on the cost and correction, and keep the common parameter when combining estimates.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-test.md)

[observed result](../research-observations/us-trace-r6.md)

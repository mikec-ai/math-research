---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Test analytic saturation at the leading constant
target: us-241
revision: 1f5d98937951607b814d35445e5c5be8610305f2
method: >-
  Astra, limit process. Check stationarity and moments at the equality case
  against the December preprint.
outcome: inconclusive
replay: Read process-r4.md and run python3 -B unique-sums/tests/process_r4.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:22:18.138Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Astra, limit process. Check stationarity and moments at the equality case against the December preprint.

# Result and next test

Under the cited saturation process law, the spectral mass of V−ΛU in [−d,d] is O(d⁵ log³(2/d)). In the finite L¹ test subtracting n(2+b|t|/N) on actual differences, only b=1 can attain the small error scale. This corresponds to the displacement cap off the differences. Conditional paper argument. Seek an arithmetic lower bound for the displacement slack that exceeds d^(5/2) log^(3/2)(2/d). No strict gain yet.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-diagonal.md)

[observed result](../research-observations/us-process-r4.md)

[observed result](../research-observations/us-moments-audit.md)

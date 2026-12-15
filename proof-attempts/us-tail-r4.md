---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Test a power saving for exceptional shifts
target: us-241
revision: 1f5d98937951607b814d35445e5c5be8610305f2
method: >-
  Astra, independent referee. In the integer distance graph with few common
  neighbors across nonedges bound its triangle count. Compare with a small
  doubling argument.
outcome: checked
replay: Read tail-r4.md and run python3 -B unique-sums/tests/tail_r4.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:11:34.150Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Astra, independent referee. In the integer distance graph with few common neighbors across nonedges bound its triangle count. Compare with a small doubling argument.

# Result and next test

For symmetric X containing zero of size m in the integers, r_X≤h off X implies the sum of r_X over X is O(√h m^(3/2)). The clique and asymmetric estimates extend the method to weights. Paper proof. A cyclic subgroup defeats the period-free argument. Sharpness of the exponents is unsettled.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-sidon-control.md)

[observed result](../research-observations/us-tail-r4.md)

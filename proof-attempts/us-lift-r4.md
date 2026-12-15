---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Protect actual short differences in oversized sets
target: us-241
revision: 1f5d98937951607b814d35445e5c5be8610305f2
method: >-
  Astra, construction. Test the cyclic lift after thinning and protecting short
  pairs. Retain both off-difference bounds.
outcome: checked
replay: Read lift-r4.md and run python3 -B unique-sums/tests/lift_r4.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:11:40.277Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Astra, construction. Test the cyclic lift after thinning and protecting short pairs. Retain both off-difference bounds.

# Result and next test

At n=floor(1.01p) an oversized Sidon control can protect any prescribed floor(√p/1000) distinct odd gaps through floor(p²/16), with no other gaps that short. The proposed construction still has more than 0.37p³ excess outside that window. Paper construction. Parity biased. The construction fails triple uniqueness and does not settle longer windows.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-sidon-control.md)

[observed result](../research-observations/us-lift-r4.md)

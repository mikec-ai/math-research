---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Unequal endpoint gaps in Pascal rows
target: oeis-a394957
revision: 8d39688dbb5583914a32e76f02480f856abd89dc
method: Monotonicity and exact arithmetic
outcome: planned
generated:
  by: 'process:research-map'
  at: '2026-12-15T19:30:06.749Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Lead](../leads/oeis-a394957.md) · [Balanced case](pascal-balanced.md). Collision at i<r≤s<j≤n/2 with d=j−i, a=r−i, c=j−s, a≠c.
# Method and control
Fix t=n−2j. Compare the two differences while increasing j. Test exact arithmetic against known exceptions and independent computations.
# Result and next test
Aim for all rows in a growing range of spans when a<c. Seek a separate obstruction when a>c.

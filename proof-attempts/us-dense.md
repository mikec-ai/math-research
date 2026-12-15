---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can the extremal rows coexist at the required density?
target: us-241
revision: b6fc3cf7fbf355e51e3249559ad0557d1333c92f
method: Attempt a cubic-span construction or attack simultaneous saturation.
outcome: inconclusive
replay: python3 -B unique-sums/tests/dense.py
budget: 'One route, exact control, independent review.'
revisit_when: >-
  A new encoding supplies a density-preserving lift without pinning an endpoint
  or requiring all short representatives. Keep the failed p=23 control.
generated:
  by: openai/codex
  at: '2026-12-15T16:19:31.281Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Attempt a cubic-span construction or attack simultaneous saturation.

# Result and next test

The anchored family loses density. A proposed shorter encoding collided at 23. The unrestricted cubic question stays open.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-design.md)

[observed result](../research-observations/us-dense.md)

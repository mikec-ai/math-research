---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Test the labelled difference graph
target: us-241
revision: b6fc3cf7fbf355e51e3249559ad0557d1333c92f
method: Keep the induced triangle restrictions and test an incidence bound.
outcome: checked
replay: python3 -B unique-sums/tests/design.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:13:47.615Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Keep the induced triangle restrictions and test an incidence bound.

# Result and next test

Single-shift saturation is attainable for every size above three. Test the cubic scale and simultaneous coverage.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-average.md)

[observed result](../research-observations/us-design.md)

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Fractional difference membership misses the triangular example
target: us-241
revision: c2e79ab22df1396659f2a7fd09316e49fcfb091c
method: >-
  Test the extra lower count suggested by Fable using a mask proportional to the
  positive triangular profile on nonzero shifts through N.
outcome: checked
replay: Read positivity-r5.md and run python3 -B unique-sums/tests/fractional.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:21:22.561Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Test the extra lower count suggested by Fable using a mask proportional to the positive triangular profile on nonzero shifts through N.

# Result and next test

Fractional membership with the proposed lower bound permits n³/N approaching 4. No integral mask can pass on that same example. An obstruction to a relaxation. This does not establish that integrality alone suffices.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-spectrum-r5.md)

[observed result](../research-observations/us-fractional.md)

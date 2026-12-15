---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can the full moment law exclude the required pole interval?
target: us-241
revision: c2e79ab22df1396659f2a7fd09316e49fcfb091c
method: >-
  Estimate expected pole or unmatched-zero intensity independently of the
  projection argument. Try conditioning on the band-edge spectral primitive or
  using the exact residual density 2r(1−r/κ).
outcome: planned
replay: >-
  Read poles.md, test both examples with python3 -B unique-sums/tests/poles.py
  and compare the moment hypotheses in the December preprint.
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:22:22.665Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Estimate expected pole or unmatched-zero intensity independently of the projection argument. Try conditioning on the band-edge spectral primitive or using the exact residual density 2r(1−r/κ).

# Result and next test

Primary target is an independent upper bound ≤0.6892 or lower bound ≥0.8992 on pole intensity under the full hypotheses. A contradiction only excludes the current leading constant. The two-tone example fails the endpoints and the three-tone mixed example lacks the required moments.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-identity.md)

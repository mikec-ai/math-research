---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can the full moment law exclude the required pole interval?
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Estimate expected pole or unmatched-zero intensity independently of the
  projection argument. Try conditioning on the band-edge spectral primitive or
  using the exact residual density 2r(1−r/κ).
outcome: inconclusive
replay: python3 -B unique-sums/verify.py --mathlib /path/to/mathlib4
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:45:41.515Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Estimate expected pole or unmatched-zero intensity independently of the projection argument. Try conditioning on the band-edge spectral primitive or using the exact residual density 2r(1−r/κ).

# Result and next test

Inconclusive on saturation. The joint conditional interval is now (0.69018, 0.89069) for poles with (0.48967, 0.88629) real zeros. The seven-signal control survives aggregate tests but fails short lags. Avoid further tests confined to the degree-six cone. The parallel insertion criterion motivates a discrete count of genuinely missing rows. The H2 target and leading bound are unchanged.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[tries using](../research-claims/us-pole-identity.md)

[revises attempt](us-pole-identity.md)

[observed result](../research-observations/us-current-r6.md)

[observed result](../research-observations/us-trace-r6.md)

[observed result](../research-observations/us-real-r6.md)

[observed result](../research-observations/us-periodic-r6.md)

[observed result](../research-observations/us-bridge-r6.md)

[observed result](../research-observations/us-moment-r6.md)

[observed result](../research-observations/us-inertia-r6.md)

[observed result](../research-observations/us-lag-r6.md)

[observed result](../research-observations/us-combined-r6.md)

[observed result](../research-observations/us-insertion-replay.md)

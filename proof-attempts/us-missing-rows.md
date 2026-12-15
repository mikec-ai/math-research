---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Can one force many legal Sidon insertions?
target: us-241
revision: ec5961d4836c639263ab14d3cebc5acefd458176
method: >-
  Count missing signed rows for individual triple-unique sets. Aim for a uniform
  positive fraction of legal Sidon insertions, with an intermediate target of
  order n² log N near the secondary ceiling. Test the midpoint exception and
  distinguish per-set counts from averages. For the analytic approach require an
  estimate that rejects the seven-signal mixture and uses nonzero low
  frequencies.
outcome: planned
replay: >-
  python3 -B unique-sums/tests/extensions_r6.py and python3 -B
  unique-sums/tests/lag_r6.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:45:43.150Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Count missing signed rows for individual triple-unique sets. Aim for a uniform positive fraction of legal Sidon insertions, with an intermediate target of order n² log N near the secondary ceiling. Test the midpoint exception and distinguish per-set counts from averages. For the analytic approach require an estimate that rejects the seven-signal mixture and uses nonzero low frequencies.

# Result and next test

Open. Compare interior and edge contributions to the positive kernel. Reject circular lower bounds that assume a leading deficit. The intermediate target is contingent on the finite profile estimate in the arithmetic checkpoint.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[observed result](../research-observations/us-insertion-replay.md)

[observed result](../research-observations/us-lag-r6.md)

[observed result](../research-observations/us-combined-r6.md)

[revises attempt](us-pole-test.md)

[parallel work](us-arithmetic-r6.md)

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Bound concentrations in residue classes
target: us-241
revision: b6fc3cf7fbf355e51e3249559ad0557d1333c92f
method: Count pairs of short differences and test the smoothing error.
outcome: checked
replay: >-
  Read the proof and the control at this revision. python3 -B
  unique-sums/tests/smoothing.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:13:54.126Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Count pairs of short differences and test the smoothing error.

# Result and next test

The estimate retains a square at residue zero. Arbitrary smoothing widths require a separate treatment of the zero shift. Estimate the coefficient using the profile in the new source.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-average.md)

[observed result](../research-observations/us-residues.md)

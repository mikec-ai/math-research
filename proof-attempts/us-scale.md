---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Test a common constraint across scales
target: us-241
revision: b6fc3cf7fbf355e51e3249559ad0557d1333c92f
method: >-
  Average the excess at small multiples across several scales, retaining the
  diagonal correction.
outcome: rejected
replay: >-
  Read the proof and the control at this revision. python3 -B
  unique-sums/tests/stability.py
budget: 'One route, exact control, independent review.'
revisit_when: >-
  Keep individual shifts and impose exact pair uniqueness before smoothing. The
  cyclic Sidon lift tests this change.
generated:
  by: openai/codex
  at: '2026-12-15T16:19:04.374Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Average the excess at small multiples across several scales, retaining the diagonal correction.

# Result and next test

Even across all moduli the smoothed tests miss pair collisions. Recover exact pair uniqueness before testing again.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-residues.md)

[observed result](../research-observations/us-stability.md)

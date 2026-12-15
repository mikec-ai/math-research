---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Kernel-check the peer residue obstruction
target: us-241
revision: d0dd2709075ae606956142e3a631da128ae1ffb2
method: >-
  Astra, formal verification. Follow the signed window refinement in
  peer-notes/us-diagonal/astra-round-2 and prove the counting step in Lean.
outcome: planned
replay: >-
  Read the linked predecessor and reproduce its control before testing the new
  step.
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T16:57:59.047Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Astra, formal verification. Follow the signed window refinement in peer-notes/us-diagonal/astra-round-2 and prove the counting step in Lean.

# Result and next test

In progress. Primary test is a strict leading improvement for H2. Keep any relaxation or method limitation separate.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-diagonal.md)

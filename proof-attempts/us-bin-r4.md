---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Kernel-check the peer residue obstruction
target: us-241
revision: 1f5d98937951607b814d35445e5c5be8610305f2
method: >-
  Astra, formal verification. Follow the signed window refinement in
  peer-notes/us-diagonal/astra-round-2 and prove the counting step in Lean.
outcome: checked
replay: python3 -B unique-sums/verify.py --mathlib /path/to/mathlib4
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:11:30.184Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Astra, formal verification. Follow the signed window refinement in peer-notes/us-diagonal/astra-round-2 and prove the counting step in Lean.

# Result and next test

For any Sidon subset of [0,31³] with 31 or more letters sharing one residue modulo 15, some Q(15s) exceeds 128 for 1≤s≤8. The signed sliding estimate and two-cap bound hold generally. Lean 4.19.0, pinned Mathlib. The rates in residue.md are paper deductions. No H2 conclusion.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-diagonal.md)

[observed result](../research-observations/us-bin-r4.md)

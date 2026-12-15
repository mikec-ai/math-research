---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Source
title: One-third test and independent finite controls
citation: >-
  math-research 0fcff8afd99c41d1e9db0a8dd15296645fe5997d
  unique-sums/lean/Short.lean and unique-sums/verification.txt
inspection_state: inspected
independence_group: us-window-replay
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:05:19.815Z'
superbee_updated_by: openai/gpt-6.3-astra
source_url: >-
  https://github.com/mikec-ai/math-research/blob/69986d9e9935e69bdc2f8fa077a40c08de042126/unique-sums/verification.txt
---
# Identity and scope

Local math-research revision 0fcff8afd99c41d1e9db0a8dd15296645fe5997d. Replay with Python 3.12, Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. The branch is local. The checked equivalences and replay extracts are given here so the result can be examined separately.

# Inspection and access

Command: python3 -B unique-sums/verify.py --mathlib PATH

For a finite set B in [0,N] of at least four integers, LocalTest checks Q(x−y) ≤ 4|B|−4 for x,y in B with 0 < 3|x−y| ≤ N. SidonEnergy.short_test_iff states LocalTest iff UniqueTriples. The H2 equivalence preserves its upstream H1 implication, asymptotic quantifiers and geometry.

[Proof outline](../peer-notes/us-diagonal/astra-round-1.md)

Selected replay lines from unique-sums/verification.txt

```
31 33 15 188 64
p=7, first excess at 103, both off-difference controls pass (9, (0, 338, 338), (206, 235, 235))
disjoint equal-sum pairs through span 36: 59487
12805 normalized sets checked without a Sidon precondition
29566 signed sliding-window checks
'SidonEnergy.short_test_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'OMA.R_Erdos241_erdos_241_R3_H4_R1.h2_iff_shortExcess' depends on axioms: [propext, Classical.choice, Quot.sound]
33 reports verified against the allowlist.
```

# Limits

This records a local replay. No independent upstream admission, no Lean certification of the asymptotic size bound and no claimed priority.

Public replay. The original local revision 0fcff8a has the identical Git tree as [the published replay](https://github.com/mikec-ai/math-research/tree/69986d9e9935e69bdc2f8fa077a40c08de042126/unique-sums). Only commit metadata and ancestry changed.

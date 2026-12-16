---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, can the real and prime restrictions coexist?'
target: Unrestricted growing spans in the asymmetric Pascal collision
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Test simultaneous local and real constraints and audit the power of auxiliary
  functions
outcome: checked
generated:
  by: openai/codex
  at: '2026-12-16T00:27:03.870Z'
superbee_updated_by: openai/codex
replay: cd power-sums/pascal-obstruction && ./check.sh /path/to/mathlib
---
# Target and assumptions
[OEIS A394957](../leads/oeis-a394957.md) · [Prior exclusions](pascal-exclusion.md) · [Earlier geometry](pascal-astra3.md) · [Prime weights](../peer-notes/pascal-astra2/grid-weight.md)

Can the real approximation and prime sharing required by the same growing asymmetric collision contradict each other? This attempt [tests claim](../research-claims/pascal-obstruction.md) about the power of totals alone and [tests claim](../research-claims/pascal-spread.md) about the distribution required of any surviving high pair.

# Method and control
Six parallel investigations. The [proof and review map](../math-assets/pascal-obstruction.md) records the conversion by transportation duality, the line model, rational-center estimates, sharp-strip controls, trace bounds and elimination cost. An independent reviewer caught an indexing error in the high-row argument and verified the correction. Keep false wins from exact uniform weights and integer examples failing full endpoint divisibility.

# Result and next test
The [observed result](../research-observations/pascal-obstruction.md) checks the algebraic conversion and finite graph lemma. A second [observed result](../research-observations/pascal-spread.md) describes the reviewed hand proof. A394957 remains open. Neither a realizable integer pair nor its impossibility follows. Pursue [one common pair on the retained graph](pascal-common-pair.md) and preserve log n=O(d) as an uncovered range.

---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, can other fields force consistency of a single pair of integers?'
target: oeis-a394957
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Test a common pair of integer lifts using ideas from coding theory, geometry
  and dynamical systems.
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-16T03:00:30.556Z'
superbee_updated_by: openai/codex
revisit_when: >-
  Review the strip, or prove a uniform constraint on common factors and lifts at
  points inside the quadratic intervals.
---
# Target and assumptions

[OEIS A394957](../leads/oeis-a394957.md) asks for the full list of rows with a repeated pair sum. The [latest obstruction](pascal-obstruction.md) and [common integer test](pascal-common-pair.md) require the same two integers throughout the grid. Use X=j and Y=n−j+d, both falling. No proof submission. The [earlier review](../peer-notes/pascal-astra3/coord-retro.md) records finite checks and draft results.

# Method and control

Test one idea each from error correction, geometry and dynamics against the common pair restriction. Prioritize the repeated adjacent case. A useful transfer should exclude a genuine outstanding family or impose an obstruction using information lost by the allocation and thin-strip controls. Reject a method if its strongest output would follow from those controls alone. Preserve rows 19 and 52. The complementary height range log n=O(d) is separate for general shapes.

# Result and next test

[Evaluation and scope](../peer-notes/pascal-astra4/coord-retro.md). For B_i=binom(n,i) the two [finite searches](../peer-notes/pascal-astra4/coord-finite.md) exclude B_{j−d}+B_j=2B_{j−1} for d≥15, d≤j≤n/2 and n≤2^512, as a computer-assisted argument for review. A separate [fixed-span cover](../peer-notes/pascal-astra4/coord-cover.md) for 15≤d≤31 would cover every row at those spans assuming the draft Runge bound. The other two transfers impose restrictions without a contradiction. No conclusion about all shapes. The target remains open.

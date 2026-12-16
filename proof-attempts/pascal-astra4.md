---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, can other fields force consistency of a single pair of integers?'
target: oeis-a394957
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Test a common pair of integer lifts using ideas from coding theory, geometry
  and dynamical systems.
outcome: planned
generated:
  by: openai/codex
  at: '2026-12-16T02:37:44.511Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

[OEIS A394957](../leads/oeis-a394957.md) asks for the full list of rows with a repeated pair sum. The [latest obstruction](pascal-obstruction.md) and [common integer test](pascal-common-pair.md) require the same two integers throughout the grid. Use X=j and Y=n−j+d, both falling. No proof submission. The [earlier review](../peer-notes/pascal-astra3/coord-retro.md) records finite checks and draft results.

# Method and control

Test one idea each from error correction, geometry and dynamics against the common pair restriction. Prioritize the repeated adjacent case. A useful transfer should exclude a genuine outstanding family or impose an obstruction using information lost by the allocation and thin-strip controls. Reject a method if its strongest output would follow from those controls alone. Preserve rows 19 and 52. The complementary height range log n=O(d) is separate for general shapes.

# Result and next test

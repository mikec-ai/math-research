---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: >-
  A394957, can a single adjacent repeat meet the reciprocal and divisibility
  tests?
target: oeis-a394957
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Seek a contradiction at one point via simultaneous approximation, divisibility
  and direct arithmetic.
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-16T16:40:28.307Z'
superbee_updated_by: openai/codex
revisit_when: >-
  A fixed-parameter rank bound can cover the exceptional roots, or a new
  one-point method can reach beyond the quadratic approximation range.
---
# Target and assumptions

[OEIS A394957](../leads/oeis-a394957.md) asks for exactly the rows with repeated sums of two entries among the distinct binomial coefficients. Any extra row is enough to refute it. We aim to exclude even one collision of the form B_{X−d}+B_X=2B_{X−1} for B_i=binom(n,i) with d≤X≤n/2 and d≥32. That is one family. Write Y=n−X+d, m=2X−Y+d−1, giving (X)_d=m(Y)_{d−1} with falling factorials.

# Method and control

The [previous bound](../peer-notes/pascal-astra6/coord-curve.md) still allows isolated solutions. Test the [four families](../peer-notes/pascal-astra6/coord-four.md) against simultaneous approximation and the divisibility of the two diagonal cofactors. A lower bound above n^(2/5) for the shortest relation in the stated regime, or projection dimension below d/60 there, would contradict necessity. Try also a one-point argument from another domain. Reject any relaxation that allows the same structures without enforcing the arithmetic. Use the known rows 19 and 52 in the proper shapes and the [false positives](../peer-notes/pascal-astra6/dynamical-list.md). No assignment or submission.

# Result and next test

[Assessment and consequences](../peer-notes/pascal-astra7/coord-retro.md). A single adjacent repeat in the specified intermediate range forces a high-multiplicity root in a polynomial of the span parameter. Combining the [logarithmic rank proof](../peer-notes/pascal-astra7/dynamical-log.md), [transfer](../peer-notes/pascal-astra7/coord-transfer.md) and [prime specializations](../peer-notes/pascal-astra7/dynamical-smooth.md) gives a proposed exclusion below exp(c d²/log d) for all but O(D/log D) spans in [D,2D). This leaves exceptional spans, higher rows and other shapes. Test direct rank at the remaining parameters next.

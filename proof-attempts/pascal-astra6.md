---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, can highly mixed shared primes reconstruct the same integers?'
target: oeis-a394957
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Test arithmetic compatibility in highly mixed arrays, retaining exact
  translates, lifts and the strip.
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-16T14:32:38.968Z'
superbee_updated_by: openai/codex
revisit_when: >-
  A bound can exclude an isolated solution while retaining the common integers,
  including the extra reciprocal terms.
---
# Target and assumptions

[OEIS A394957](../leads/oeis-a394957.md) is open. The [prior assessment](../peer-notes/pascal-astra5/coord-retro.md) leaves the highly mixed case of B_{X−d}+B_X=2B_{X−1} for B_j=binom(n,j), d≤X≤n/2. Write a=d−1, Y=n−X+d, m=2X−Y+a. Use falling factorials. The exact equation (X)_d=m(Y)_a has a single X,Y throughout. Treat prior hand arguments as provisional.

# Method and control

Test arithmetic omitted by nearly uniform arrays, including the simultaneous lifts and the analytic strip. Seek a uniform exclusion or a construction showing the limitation of a proposed test. Retain the genuine rows 19 and 52 in their proper shapes and test false positives including 63,627 and the span-15 point in [the previous analysis](../peer-notes/pascal-astra5/dynamical-gaps.md). No assignment or submission.

# Result and next test

[Assessment](../peer-notes/pascal-astra6/coord-retro.md) and [six-point bound](../peer-notes/pascal-astra6/coord-curve.md). In the adjacent shape at each d≥32, any six solutions would force max n > 256 (min n)². Two exact calculations support the analytic determinant argument. The full problem and even one further isolated adjacent repeat remain open. The [four-family condition](../peer-notes/pascal-astra6/coord-four.md) is a necessary single-solution test. Next try bounding its projection dimension on the real branch with the required divisibility.

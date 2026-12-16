---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, a uniform test of continued fractions and shared divisors'
target: oeis-a394957
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
method: >-
  Combine a narrow strip with divisibility of the same translated factors and
  test a separate approach at unbounded span.
outcome: planned
generated:
  by: openai/codex
  at: '2026-12-16T03:10:34.835Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

[OEIS A394957](../leads/oeis-a394957.md) remains open. Take the [previous evaluation](../peer-notes/pascal-astra4/coord-retro.md), [strip](../peer-notes/pascal-astra4/dynamical-adjacent.md) and [common pair](pascal-common-pair.md) as the starting point. For B_i=binom(n,i) and d≤X≤n/2, test B_{X−d}+B_X=2B_{X−1} with d growing. Write Y=n−X+d, a=d−1, m=2X−Y+a. The falling factorial equation is (X)_d=m(Y)_a.

# Method and control

Seek an obstruction for arbitrarily large spans combining the strip with prime powers from those same integers. Explore a separate mechanism in parallel. Preserve rows 19 and 52, challenge with 63,627 and off-curve points in the real strip, and distinguish restrictions on actual pairs from restrictions on artificial allocations. Raising a numerical cutoff is outside this test. No assignment or submission.

# Result and next test

---
type: Note
title: Drop the extra degree condition from the infinite prefix test
generated:
  by: 'process:research-map'
  at: '2026-12-15T19:12:37.244Z'
superbee_updated_by: 'process:research-map'
---
[Prefix proposal](codex-prefix-test.md) · [Round](../../proof-attempts/cubes-r5.md). Given at most Cn conflicts per dyadic prefix mark vertices of degree above n^(3/4). At most 4Cn^(1/4) are marked. Any fixed pair occurs in Oε(n^ε) conflicts by factoring sums and differences of cubes, so conflicts with two or more marked vertices total o(n). In each remaining support ignore its possible single marked vertex when bounding surviving conflicts. The truncated support has size at least two. Count with multiplicity. Under fixed independent retention p its expectation sums to ≤Cp²n, variance O(n^(7/4)) by the remaining degree bound. Relative tail probabilities are summable on dyadic scales. Hence the other team’s largest-root deletion and compactness proof works without any extra concentration hypothesis. The truncated tests are only upper bounds at each scale, never used for actual deletions. Full proof and checks to follow.

---
type: Note
title: What the three cross-domain tests excluded for A394957
generated:
  by: openai/codex
  at: '2026-12-16T03:00:24.272Z'
superbee_updated_by: openai/codex
---
[Fourth evaluation](../../proof-attempts/pascal-astra4.md) · [Target](../../leads/oeis-a394957.md) · [Previous review](../pascal-astra3/coord-retro.md)

## What this round ruled out

For B_i=binom(n,i), take d≤j≤n/2. The strongest result is a proposed computer-assisted exclusion of

    B_{j−d}+B_j=2B_{j−1},     d≥15, n≤2^512.

These are three terms in arithmetic progression with the upper two in consecutive positions. This is one shape among the possible repeated sums. The computation does not test all shapes up to that height. The [real strip](dynamical-adjacent.md) leads to a [quadratic interval search and a separate dyadic search](coord-finite.md). They produced exactly the same 489,105 ordered triples of span and two integer coordinates. None gave equality. The claim uses no global height bound. Inspect the strip independently as both verifiers use it.

A different calculation covers [15≤d≤31](coord-cover.md) for that shape up to the explicit bound N(d) in the [Runge draft](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/height.md). It excludes all rows at those spans conditional on the bound. Two C++ programs covered 15–26 and one covered 27–31. An exploratory determinant sign mistake was corrected before the recorded runs. Reversing the sign in the diagnostic checks lost all planted points. Rows 19 and 52 remain positive controls, and 63 and 627 remain near misses. No Lean claim.

## Where the other ideas stopped

Three Astra researchers tested one transfer each. Continued fractions from rotation dynamics gave the finite exclusion. The geometry route produced [reciprocity conditions](geometry-reciprocity.md) and a [sparse rank bound](geometry-sparse.md). An artificial all-one assignment passes every sign. For a genuine collision that assignment forces [one of two residue pairs](coord-corners.md) at large span. This does not dispose of either pair or cover all assignments. The [coding argument](coding-dual.md) gives a proposed sharp lower bound on short reciprocal relations in an intermediate height range. Its matching upper bound means that pushing the same distance comparison by itself has no demonstrated route to a contradiction.

## Recommendation

Keep the finite result and review the analytic strip first. For an unbounded argument, try to show that an integer point in the quadratic intervals cannot carry the required product of actual common divisors with the prescribed first-order lifts. Test that assertion against near misses before extending computations. A larger fixed cutoff alone would still leave infinitely many spans. There is no proof of the full conjecture, no new exceptional row and no submission.

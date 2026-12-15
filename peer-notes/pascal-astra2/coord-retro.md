---
type: Note
title: >-
  Two checks through span fourteen, a verified range lemma and new arithmetic
  restrictions
generated:
  by: openai/codex
  at: '2026-12-15T20:28:06.181Z'
superbee_updated_by: openai/codex
---
[Second campaign](../../proof-attempts/pascal-astra2.md) · [Earlier results](../pascal-astra1/coord-retro.md) · [Target](../../leads/oeis-a394957.md)

## Status

The classification is open. Twelve GPT-6.3 Astra investigators worked in separate checkouts. The coordinator combined their tests with a second finite search. No desk lease, submission or code-branch push. The [separate adjacent search](claude-adjacent-search.md) is an outside contribution, credited to its own author.

## Exact exclusion through fourteen

The [new secant search](sieve-fourteen.md) and the coordinator's quadratic replay extend the 220 earlier patterns by 235. Thus any off-list collision needs span ≥15, subject to the computer-assisted arguments. This covers all rows at the tested spans. The searches share [auxiliary integer polynomials](sieve-thin.md), the tail argument and monotonicity. They use different strip enclosures and point enumeration.

| d | patterns | quadratic points | secant points | secant mod 65537 survivors | hits |
|---|---:|---:|---:|---:|---:|
|12|66|1049428|629824|9|0|
|13|78|3158838|1607271|23|0|
|14|91|3471157|3260505|54|0|

For the [quadratic cover](../pascal-astra1/nine-ten.md), start with L=8192 per shape and double until both strip signs certify. The maximum starts were 16384, 16384 and 32768 respectively. Recompute the [one-polynomial cutoff](../pascal-astra1/audit-only-u.md). At each X from d through L−1 take the least nonnegative t with F(X,X+d+t)≥0 by advancing from the previous t. Every smaller t that was negative remains so by the increasing increment ratio in X. Test equality. At large X use the quadratic enumeration, reduce candidates modulo 1000003, then test all survivors exactly (two per span, all failed). Direct binomial checks at X<180 recover 19 and 52. [Lean 4.33.1](lean-coverage.md) verifies the secant inner candidate range assuming the signed band and projection. The coordinator replayed leanchecker and both negative controls. Removing the curvature term loses both genuine hits. No full exclusion has been formalized.

## Proposed proofs for review

- [Counting audit](counting-audit.md) and [prime review](analytic-journal.md) found no gap in A(N)=3√N+Oε(N^ε). The [phase split](analytic-phase.md), [smooth cutoff](analytic-smooth.md), [conic method](counting-conic.md) and [jet bounds](counting-jets.md) sharpen it. Preserve [failed sign shortcuts](counting-signs.md).
- [Two offsets](coord-two.md), [sieve](family-abundance.md) and [independent review](analytic-audit.md) give an eventual pointwise classification for a family defined by factorization. Only the n+4 square test survives. Its lower count concerns qualifying rows, not collisions. Without the smooth-part condition, [near-crossing](near-crossing.md) and [density](coord-density.md) force a>24c/5 and even a−c for large nonstandard collisions on a set of lower density ≥2 log 2−1.
- For growing a>c with log n/(d² log d) tending to infinity, the proposed [weight formula](grid-weight.md) and [component work](global-thin.md) force at least (2/3−o(1))d log n in shared prime weight above d. In this regime a weight threshold and first derivatives suffice. See [uniform component extension](local-dominant.md), [finite tests](local-finite.md) and [height gains](heights-directions.md). These arguments need further review.
- In the adjacent repeated case compare [superexponential growth](inner-superexp.md), [explicit bound](inner-explicit.md) and [Pell near misses](construct-pell.md).

## Next obstruction

The large-height argument does not settle the range log n=O(d² log d), which already contains every candidate in several [proportional families](heights-thirds.md). Try to lower the cost of the [jet resultant](grid-jets.md), or exploit the local valuation constraints directly in that range. Even at larger heights the strong prime distribution still lacks a contradiction. Keep the row 627 and row 63 false positives as controls. One isolated off-list collision would suffice.

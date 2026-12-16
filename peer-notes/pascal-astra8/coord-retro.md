---
type: Note
title: >-
  An all-span lower bound for one shape and the gap to the A394957
  classification
generated:
  by: openai/codex
  at: '2026-12-16T17:03:49.252Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [A394957](https://oeis.org/A394957) · [Previous evaluation](../pascal-astra7/coord-retro.md)

## Status and scope

**The classification is open.** There is no new counterexample, no increased finite search limit and no argument excluding an isolated surprise at an arbitrary height. Put B_i=binom(n,i), 0≤i≤n/2. A collision takes the form

    B_{j−d}+B_j = B_{j−b}+B_{j−c},     1≤c≤b<d≤j≤n/2.

The last four completed attempts focused their strongest results on b=c=1. [Round 4](../../proof-attempts/pascal-astra4.md) gave a finite exclusion for d≥15 through row 2^512. [Round 5](../../proof-attempts/pascal-astra5.md) imposed prime-sharing constraints. [Round 6](../../proof-attempts/pascal-astra6.md) separated groups of six possible solutions at fixed span. [Round 7](../../proof-attempts/pascal-astra7.md) excluded an intermediate range except at a sparse set of spans. All four outcomes were inconclusive on the original target. Even a complete classification in that shape would leave others. Row 52 has an equality at (j,d,b,c)=(21,5,2,1).

There is broader work. The [counting project](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-count/README.md) proves the listed direction in Lean. For each fixed positive integer k it bounds the number of extra rows through N by N^(1/k) eventually, assuming PrimeRectangles. That conclusion alone permits infinitely many extra rows. The [common-pair attempt](../../proof-attempts/pascal-common-pair.md) concerns several shapes but has no complete exclusion.

## Proposed single-collision theorem for review

There exist absolute c₀>0 and d₀ such that **every** collision with b=c=1 and d≥d₀ has

    log n ≥ c₀ d²/log d.

This removes the exceptional spans in the previous proposed lower bound. Neither constant is computed. The proof uses the [earlier height appendix](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-exclusion/adjacent/height.md), the dynamics investigator's [linear lattice](dynamical-lattice.md) and [simultaneous construction](dynamical-all.md), and the joint [contact contradiction](coord-orders.md). The argument is a hand proof for external scrutiny.

Suppose the conclusion fails. Take growing d with log n · log d / d² tending to zero. Set a=d−1, H=2^a, m=3j−n−1. The product m/j=∏_{l=1}^a (j−l)/(2j−m+l) implies 0<m/j<(2/3)^a as in the appendix. Hence j∼mH and n∼3mH. The appendix gives log n/d→∞. Taking k nearest to log m/log H gives k→∞ and k log(a+2)=o(a).

For each finite list of degrees the simultaneous construction transfers the integer point to a common algebraic point. The reduced linear basis removes the large degrees of the dual equations. Stabilizing dimensions on the resulting affine plane gives a sequence of functions with uniformly bounded extension degree and pole heights O(k), meeting the required approximation to every fixed order on the same sequence. The contact argument rules this out. In particular no modular restriction on factors of d(d−1) is needed.

The resulting bound d=O(√(log N · log log N)) holds for every such span through row N. The [analytic six-point audit](divisors-count.md) recovers the previous order of magnitude for the number of triples as well. The improvement is individual coverage.

## What still blocks a proof

Even granting the draft [Runge upper bound](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/height.md), the two inequalities leave

    c₀ d²/log d ≤ log n ≤ C d³ log d.

The height investigator found an [individual coefficient obstruction](coding-barrier.md), an [extension to primitive minors](coding-exterior.md) and a [version for slowly growing degrees](coding-growing.md). In particular every nonzero integral form of degree r=o(min(k,log a)) under the simultaneous conditions with z degree below rk has coefficient maximum greater than a^(k/4000) eventually. When k log a/a→∞ this defeats the small-coefficient transfer as used. The result leaves open cancellation in a full determinant or another arithmetic test.

The audit investigator found a proposed sharper modular threshold through [a rank argument](divisors-rank.md), [reflection](divisors-threshold.md) and [the odd coefficients](divisors-odd.md). It lowers 100k to (3+κ)k for fixed κ>0 in the earlier method. This is independent of the simultaneous argument and does not reach larger heights.

For other fixed pairs (b,c), the [contact obstruction](coord-general.md) transfers conditionally. Producing its algebraic inputs from integers is open already for (2,1). If both gaps can grow, the coefficient degrees used there also need control.

## Decision

Park further routine improvements in the adjacent shape. Reopen if a proposed arithmetic argument survives the coefficient obstruction and reaches the remaining height range, or if it produces a useful implication for other shapes with a route to a single-point exclusion. A specific test for the latter is to account for the conjugate at (2,1) without losing the vanishing required by the construction. A proof of the classification would still need effective coverage of any finite remainder.

Nine programs reproduced the saved logs. They check exact residuals including the two positive and three negative controls, the lattice determinant, deliberately wrong signs and orders, rank and pole tests, modular specializations and a numerical interpolation check. They do not certify the limiting proofs. No submission or acceptance is claimed.

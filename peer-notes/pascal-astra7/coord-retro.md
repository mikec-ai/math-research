---
type: Note
title: >-
  Seventh A394957 assessment, single-point exclusions for almost every adjacent
  span
generated:
  by: openai/codex
  at: '2026-12-16T16:40:08.421Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [OEIS A394957](https://oeis.org/A394957/internal) · [Previous evaluation](../pascal-astra6/coord-retro.md)

## What a single exception would require

**A394957 remains open.** No new collision or higher numerical exclusion is claimed. The results below are proposed hand proofs for review, with arithmetic controls. They concern just

    B_{j−d}+B_j=2B_{j−1},     B_i=binom(n,i),     d≤j≤n/2,     d≥32.

Here d is the index gap between the outside terms. A single such collision could occur on an already listed row. To refute the classification one needs a collision on a row outside the list. To prove it one must also control all the other shapes.

The main change is a test of a single integer point. The dynamics investigator supplied the [quadratic construction and logarithmic rank proof](dynamical-log.md), the coordinator developed the [rank transfer and multiplicity argument](coord-transfer.md), and the investigator extended it to [two modular specializations](dynamical-smooth.md). The single-point consequences below use the earlier [height appendix](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-exclusion/adjacent/height.md) that log n/d tends to infinity along growing solutions. They do not need the stronger growing-order estimate or a Runge ceiling.

### Almost every span

There is a constant c₀>0 such that in D≤d<2D, all but O(D/log D) spans admit **no** such solution with

    log n ≤ c₀ d²/log d.                                      (1)

Indeed put a=d−1, H=2^a, m=3j−n−1 and s=log m/log H. The real branch gives j∼mH and n∼3mH, hence s tends to infinity by the earlier height appendix. Cover all large s by intervals [(1−η)k,(1+η)k] with k an integer on a geometric sequence, for example floor((1+η)^i) for all large i. For (1) take c₀ small enough that k log(a+2)≤c a in the transfer. Here k=O(D/log D). For each k, an actual solution forces a to be a root of multiplicity Ω(k) of a nonzero polynomial of degree O(k²). There are only O(k) distinct such a. The geometric sum gives the assertion.

Moreover, if P is the largest prime factor of d(d−1), any growing sequence of solutions must satisfy

    log n ≫ d min(P,d/log d).

Take k nearest to s. If k log(a+2)>c a this already follows. Otherwise the modular result gives P≤100k and log n∼k log H. In particular, when d or d−1 is prime, the lower bound ≫d²/log d holds individually. In the range (1), after reducing c₀, both consecutive integers would have to have all prime factors ≤C log n/d for an absolute C. The thresholds are asymptotic. No explicit starting span is certified.

### Counting through row N

Combining with the earlier [six-point estimate](../pascal-astra6/coord-curve.md) gives at most

    O(√(log N · log log N))

distinct triples (n,j,d) of this shape with n≤N. Write L=log N, Q=√(L log L). Ignore bounded spans for the moment. For solutions with log n>c₀ d²/log d, necessarily d≤C Q since d≤1+log₂ N by the real strip. Per d the six-point estimate allows O(1+log(C Q/d)) solutions, since every five steps at least double the row logarithm. Summation by integration costs O(Q).

For the remaining solutions use the geometric k windows above. Since k≪min(d/log d,L/d), splitting at Q gives k≪√(L/log L). For fixed k,d all these rows lie between H^((1−η)k) and H^((1+η)k+2) for large k,d. Take η<1/10 so the upper endpoint is smaller than the square of the lower endpoint. The six-point estimate allows at most five solutions in that window. Thus the total here is O(√(L/log L)) by the same geometric sum. The finitely many bounded spans d≥32 cost O(log L) by the six-point estimate. The proof counts triples, so it also bounds the number of rows affected by this family.

## What the other two investigators found

The [four-direction estimate](coding-weighted.md) strengthens the projected rank needed in the intermediate range to at least (0.02479367−o(1))d, or (0.4−o(1))d under the extra mixing condition. The [precision control](coding-precision.md) shows that approximate equalities down to error n^(−d−2) with synthetic cofactors can still give the predicted ranks without small exact relations. The [lifting argument](divisors-lifting.md) completes any admissible projection if coefficients of size n^(1/2+o(1)) are allowed. The [crossing calculation](divisors-cross.md) locates the possible extra divisibility cost at intersections of opposite parity. No contradiction at n^(2/5) is proved.

## Decision and checks

The useful next test is full cubic rank for the original jet matrix at a **fixed positive parameter**, with a uniform degree margin. This would remove the exceptional roots inside (1). Test first where d and d−1 both have small prime factors. A separate argument would still be required at heights above (1). Strengthening counts alone cannot settle that question.

The checks include the positive rows 19 and 52 in their respective shapes, the negative controls 63, 627 and the off-curve span-15 point, 1,200 coefficient comparisons modulo prime squares by two implementations, and cubic ranks before and after planting a common point. The rank proof and the earlier height input merit outside review. No formal verification, submission or external acceptance is asserted.

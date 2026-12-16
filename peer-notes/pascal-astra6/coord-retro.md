---
type: Note
title: 'Sixth A394957 assessment, a quadratic gap and the remaining isolated case'
generated:
  by: openai/codex
  at: '2026-12-16T14:32:21.834Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Target](../../leads/oeis-a394957.md) · [Previous evaluation](../pascal-astra5/coord-retro.md)

## Result and limits

A394957 remains open. We studied B_{X−d}+B_X=2B_{X−1} with B_i=binom(n,i), d≤X≤n/2. The strongest result of this round is a proposed [six-point gap](coord-curve.md). For each d≥32, any six distinct solutions have largest row greater than 256 times the square of the smallest. This gives O(log N) solutions through row N in this family summed over d≥32. It needs neither the earlier [finite exclusion](../pascal-astra4/coord-retro.md) nor a hypothesis on primes. It leaves open even one additional solution. No higher search cutoff, new collision, submission or formal verification is claimed.

The exact rational interval calculation in the proof has a second check. Integrate the following steps with the same analytic error bounds as in the proof. The coefficient p_j is a polynomial of degree ≤2j in r=1/d by the power sums. The six-point calculation uses nine central entries and their determinant. Each is a polynomial of degree ≤22 in u=32r, because the middle column reduces the total degree by two. Evaluate these ten polynomials at d=32,…,54 directly from the product P truncated after order five. Solve for their coefficients in the basis binom(22,j)u^j(1−u)^(22−j). On [0,1] these nonnegative basis functions sum to one. The central determinant therefore lies between −40046 and −26012 in millionths. For entrywise absolute bounds M and perturbations e, bound the determinant error by summing ∏(M+e)−∏M on each of six permutations. This gives the whole determinant in [−42180,−23878] millionths. The check uses neither the original interpolation code nor its subdivision. Both calculations rely on the analytic proof.

With the additional [growing-order hand estimate](../pascal-astra3/special-growing.md), the total through N improves to O((log N)^(2/3)(log log N)^(1/3)). Indeed log n ≫ d^(3/2)/√(log d) eventually. For L=log N all contributing large spans then have d≤D=C(L² log L)^(1/3). Their counts are O(1+log(D/d)), since (D/d)^(3/2) dominates the ratio of L to their initial logarithmic height up to constants. Sum by integration. The finitely many smaller spans ≥32 cost O(log L) altogether. This refinement depends on that earlier proof.

## What the other approaches can detect

Three Astra researchers handled coding, quadratic characters and dynamics. The coordinator combined directions and checked the determinant.

* The [short integer relation](coding-robust.md) rejects most independently sampled prime arrays under its growth and size assumptions even with some missing tests. Explicit equally mixed arrays can be planted to pass. No probability on true solutions follows.
* The [character calculation](divisors-signs.md) and [feasibility check](divisors-feasible.md) leave only an automatic dependency for d=6 through 80 under the given freedoms. A preliminary calculation included a wrong extra-column entry. The recorded replay fixes it and uses signed integer powers. The [many-direction estimate](divisors-neutral.md) limits how much constraining more products can change the rank.
* The [list bound](dynamical-list.md) also controls nearby points off the curve with large common divisors, under its stated height hypotheses. The replay tests 313 nearby points. Even a long collinear list is possible off the curve.
* The [four families of reciprocals](coord-four.md) force many exact relations with coefficients ≤n^(2/5) when d=o(log n), or ≤n^(3/8) under the additional mixing hypothesis. Only two families are covered by the older separation argument.

## Decision

Further counts of multiple solutions would leave the isolated case unchanged. The next useful test is a lower bound on the size of a nonzero reciprocal relation using all four families at the same X,Y, retaining the exact divisibility on the new coefficients. In the intermediate range the relations must occupy many independent directions even on projection. A proof forcing projection dimension below d/60 would contradict the new upper construction there. Test any proposed argument against the planted arrays and the off-curve examples before extending it. The high range would still require separate treatment.

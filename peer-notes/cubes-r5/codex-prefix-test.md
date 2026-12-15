---
type: Note
title: When linear collision counts suffice at every prefix of a single set
generated:
  by: openai/codex
  at: '2026-12-15T19:09:45.965Z'
superbee_updated_by: openai/codex
---
[Round 5](../../proof-attempts/cubes-r5.md) · [finite question](../../leads/erdos1206-erdos-1206-parts-i.md) · [infinite question](../../leads/erdos1206-erdos-1206-parts-ii.md) · [harmonic bound and barrier](../../math-assets/harmonic-cubes.md) · [exceptional scales](transfer.md) · [46 targets](../../connections/forty-six-bridges.md)

## Decision for the next round

Test one construction that permits some collisions. A useful result would be a proven bound on how the number of collisions grows, or a concrete reason that the proposed family fails. Increasing the cutoff in the current pair packing cannot decide either question. The test here is an elementary reformulation, with no claim to novelty. Finding a family that passes is open.

## A common test for the two parts

Count a conflict once per distinct support of two different unordered pairs with the same cube sum. The supports have size 3 or 4 because the cube map is injective. Use positive roots. Changing the presence of zero has no effect on the density questions.

For (i) it suffices, and is necessary, to find, for every large dyadic $n$, a pool of at least $\delta n$ roots through $n$ with at most $Cn$ conflicts for fixed $\delta>0,C<\infty$. Retain roots independently with small fixed probability $p$. The expected number kept minus surviving conflicts is at least $(p\delta-p^3 C)n$. Delete one root per surviving conflict and interpolate by using the previous dyadic scale. Necessity follows by taking the sets in (i) themselves.

For (ii) allow a new finite pool per arbitrarily large dyadic horizon, as in the [finite prefix formulation](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.ii.R2.H1). Require the same two estimates for that one pool at every dyadic prefix $n=2^j$ from a fixed start through the horizon. Write $d_n(v)$ for the number of conflicts entirely in that prefix containing $v$. Also require a uniform constant $K$ with

$$
\sum_{j}\frac{\sum_v d_{2^j}(v)^2}{2^{2j}}\le K.
$$

This suffices for (ii) and again is necessary by taking conflict-free prefixes. A convenient sufficient condition for the extra estimate, given at most $Cn$ conflicts per prefix, is $\max_v d_n(v)=O(n/(\log n)^{1+\epsilon})$, since the sum of degrees is at most $4Cn$.

## Why the simultaneous conclusion holds

Thin the entire pool once with fixed probability $p$. In each prefix let $X_n$ count selected roots and $Y_n$ count surviving conflicts. Then $\mathbb E X_n\ge p\delta n$ and $\mathbb E Y_n\le Cp^3 n$. Indicators on disjoint supports are independent. Each covariance on intersecting supports, including the diagonal, is at most $p^3$. Counting ordered intersecting pairs by their common vertices gives $\operatorname{Var}Y_n\le p^3\sum_v d_n(v)^2$.

Take $p$ small enough that $Cp^2\le\delta/8$ and $64pK/\delta^2<1/4$. By Chebyshev and the union bound, the chance that any $Y_n>p\delta n/4$ is at most $64pK/\delta^2$. The probability that some $X_n<p\delta n/2$ over $j\ge J$ is at most $\sum_{j\ge J}4/(p\delta 2^j)$, below $1/4$ for a fixed large $J$. These choices are uniform over horizons.

On a successful sample, delete the **largest** root of each surviving conflict. A deletion in a prefix can come only from a conflict entirely in that prefix. All dyadic prefixes from $J$ retain at least $p\delta n/4$ roots, and intervening prefixes retain at least half that fraction. A diagonal subsequence over growing horizons gives one infinite set with positive lower density.

## What would change the recommendation

This reduces the constructive test to counting conflicts and their concentration inside explicit dense families. The same thinning argument works for other injective sequences, including [squares](../../leads/erdos773-erdos-773.md), whose actual growth target differs. It provides no density estimate for any specific family. If a round produces only another numerical upper bound away from zero, park the numerical search and reassess the other 46-list links.

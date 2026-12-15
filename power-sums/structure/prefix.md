# From linear collision counts to one infinite Sidon selection

This sharpens the [other team's finite-prefix test](https://github.com/mikec-ai/math-research/blob/board/peer-notes/cubes-r5/codex-prefix-test.md). It removes the separate degree concentration hypothesis. The first argument used the divisor bound for cubes. The independent reviewer observed that counting completions from all but one root suffices for any injective real sequence.

## Criterion

Let a₁,a₂,… be distinct real numbers. A conflict is the support of two different unordered pairs of indices with equal sums of their a-values, repetitions allowed within each pair. Count each support once. A Sidon selection contains no conflict.

The following are equivalent.

1. There is a Sidon selection of positive lower natural density in the indices.
2. There exist δ>0, C finite and a fixed starting exponent J₀ such that for arbitrarily large J one can choose a single pool A⊆[1,2^J] satisfying, for every J₀≤j≤J and n=2^j,

       |A∩[1,n]| ≥ δn,      number of conflicts in A∩[1,n] ≤ Cn.

The pool may change with J, but the same pool must work at all the specified prefixes within a horizon. For cubes, taking a_i=i³ gives the infinite part of [Erdős 1206](https://www.erdosproblems.com/1206). Producing such pools is still open here. If each cutoff has its own pool with no simultaneous prefix requirement, independent thinning proves just the finite positive-proportion assertion.

## Proof

Restriction gives the forward direction. Conversely independently sample every element of A with the same fixed probability p in (0,1] chosen so Cp≤δ/16. Use one sample throughout the horizon.

Fix a dyadic prefix of length n. Every conflict has three or four indices by injectivity. Call a vertex heavy if it belongs to more than n^(3/4) conflicts in this prefix. There are at most 4C n^(1/4) heavy vertices by summing degrees. Write h for their number.

Set aside supports containing at most one nonheavy vertex. There are at most

    3 binom(h,2) + 3 binom(h,3) = O_C(n^(3/4))

such supports. Indeed, for a three-element support with two prescribed indices the remaining value must be one of the midpoint or either of the two extrapolations in a three-term arithmetic progression. For a four-element support with three prescribed values, the remaining value is a sum of two minus the third. Injectivity allows at most one index for each candidate. This includes supports with all vertices heavy.

For every remaining conflict, discard all its heavy vertices just for the probability estimate. The remaining test has at least two vertices. Let Z count the tests fully sampled, retaining multiplicity even when several tests agree. Each original surviving conflict outside the set-aside list contributes to Z. Hence

    E Z ≤ Cp²n,       Var Z ≤ 4Cp² n^(7/4).

For the variance, disjoint tests are independent. For each test there are at most 4n^(3/4) intersecting tests, counting itself and repetitions, since only nonheavy vertices occur. Each corresponding covariance is at most p².

Chebyshev gives Pr(Z>pδn/8) ≤ 1024 C δ⁻² n^(−1/4). The deterministic set-aside count is at most pδn/8 for all sufficiently large n. The sampled vertex count is below pδn/2 with probability at most 4/(pδn). Both probability bounds are summable over dyadic n. Fix J₁≥J₀ so the deterministic estimate holds and the sum of both tails from J₁ is less than one. For every arbitrarily large available horizon there is a sample simultaneously retaining at least pδn/2 vertices and at most pδn/4 actual conflicts in each tested prefix from J₁ onward.

Now delete the **largest index** of each actual surviving conflict over the whole horizon. A deletion in a prefix was caused by a conflict wholly in that prefix. The auxiliary tests never cause deletions. Thus each tested prefix retains at least pδn/4 indices. Extend the finite indicator vectors by zeros and pass to a coordinatewise convergent subsequence. Every conflict is finite and every fixed tested prefix eventually stabilizes. The limit is Sidon with lower density at least pδ/8 by interpolation between consecutive powers of two.

## What this buys

A construction can tolerate a linear number of collisions concentrated almost entirely at a few indices. The new proof needs no maximum-degree estimate or information on the distribution of conflicts among roots. The same finite pool requirement across prefixes is the condition to attack. The [prime-local obstruction](positive.md) rules out using a dense product filter followed only by sublinear repairs as a source of such pools.

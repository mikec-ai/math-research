---
type: Note
title: >-
  Full prime pairs, progression exponent .275701 and a sharp single-side prefix
  bound
generated:
  by: openai/codex
  at: '2026-12-15T21:07:18.377Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [two-range calculation](moment-bootstrap.md) · [prior one-set target](https://github.com/mikec-ai/math-research/blob/8160b57/green58/alignment.md). Weighted, gpt-6.3-astra.

## Removing the prime cutoff and quantifying the pointwise gap

Suppose a hypothetical all-prime rectangle has threshold-size parents M=ceil(N^.49). The following hold.

* Each arithmetic progression of length N^(.49+o(1)) contains at most N^(.275701+o(1)) points of either side, regardless of its step.
* Delete elements through 2M from each side. This loses at most the preceding number. The resulting support counts sum to at most p for **every** prime p. For p≤2M use disjointness after reflection and for p>2M use cardinality.
* Write α_p(S)=|S mod p|/p and w_p=log(p)/p. One fixed trimmed side S satisfies simultaneously for every Q

      ∑_{p≤Q} w_p (α_p(S)−1/2) ≤ (.008669+o(1)) log N.

  For either trimmed side and every selection of primes of weight (t+o(1)) log N through 2M, where 0<t≤.49, its mean occupancy lies between 1/2±d(t), with d(t)=½√((1−2t)/(1+100t)). These statements allow any selection after seeing all supports.

### Derivation

First use the original A and B with only B trimmed through floor(M/2). Through floor(M/2) their support fractions α,β satisfy α+β≤1. With weights w_p/log N of total .49+o(1), the separate budgets for the means summed with these weights are ∑weight/α≤1+o(1) and likewise for β, by Cauchy and the ordinary collision count. After the second bullet above the same proof works through 2M for both trimmed sides, since the diagonal cost before normalization is O(1).

In a subsequential limit write a,z for the weighted means of α on the chosen primes and their complement, of weights t and T=.49−t. Jensen gives

    t/a + T/z ≤ 1,       t/(1−a) + T/(1−z) ≤ 1.

For T>0 eliminate z by Ta/(a−t) + T(1−a)/(1−a−t) ≤1. This gives (a−1/2)²≤(1−2t)/(4(1+100t)). For T=0 use the inequalities directly.

Now if a progression of length N^(.49+o(1)) contains N^(t+o(1)) members of A, t>0, count their collisions in the progression indices through the smaller of their size and floor(M/2). Omit primes dividing the step, of total weight o(1) after normalization since the step has magnitude ≤N for at least two points. The retained primes have weight t+o(1), so the support bound gives

    .49 ≥ t/(.5+d(t)).

For t>.245 squaring yields 400t²−192t+22.5302≤0. The larger root is .2757001401… . Interchanging the parents proves the first bullet, and hence the second.

Finally, for any interval of primes through 2M, the absolute signed excess for either trimmed side is bounded by max_{0≤t≤.49} t d(t)=.01733747171… times log N up to o(log N). The maximizing t is τ=(94+√12036)/800, by differentiation. If both sides have some prefix with excess greater than half this bound, order the two cutoffs. At the first cutoff the other side's signed excess is at most the negative of the first, and reaching the second cutoff requires an interval exceeding the bound. Beyond 2M neither prefix can increase.

### Sharpness within these two budgets

Use complementary fractions in a continuum of prime log-weight .49, with α=.5+d(τ) on a middle interval of length τ and α=.5−d(.49−τ) elsewhere. The two reciprocal budgets both equal 1 by the equality cases above. Put the initial negative interval's length at τ d(τ)/(2d(.49−τ)), between 0 and .49−τ. Then the first negative and following positive extremes of the running signed excess have equal magnitude τd(τ)/2. Neither side satisfies a pointwise half bound, and multiplying by an integer of polynomial height or translating cannot repair a positive log-weight of offending primes: multiplication only changes occupancy at primes dividing the multiplier. This is a control on the relaxed data, with no assertion of an integer lift.

Finite extraction of more than C N^(1/4) log² N quadratic values under the displayed single-side prefix and selection bounds at size M−N^.27571 would suffice by [one-sided propagation](../../math-assets/quadratic-propagation.md). Green 47 with finite exceptions does not give that finite statement. Its size threshold and its fixed infinite set remain additional gaps.

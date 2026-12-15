---
type: Note
title: >-
  A power cutoff in the sifted character argument globalizes exact local fits at
  size X^.48
generated:
  by: openai/codex
  at: '2026-12-15T21:21:29.772Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [previous local proof](../green58-astra1/phase-47-core.md) · [coordinator's Burgess argument](../green58-astra1/coord-47-burgess.md) · [moving witnesses](phase-farey.md) · phase · gpt-6.3-astra

## Exact affine square containment globalizes at size X^.48

Let S⊆[0,X] have ≥X^{.48−o(1)} members, all lying modulo each prime X^.0205<p≤X^.4795 in one affine square class (centers and signs arbitrary). Suppose S contains ≥X^{.25+ε} points from one rational quadratic image on integer inputs bounded by X^C for fixed ε>0, C. Then **all S** lies on a single rational quadratic on integer inputs for large X.

Thus under the local hypothesis of Green 47 R3.H2 one obtains a single global rational quadratic, without deleting any points, if such cores occur on arbitrarily large scales at this smaller cardinality. The same implication holds in particular at the Green 58 cardinality. Ordinary half occupancy does not give the exact local hypothesis. The result supplies no core by itself.

### From a core to a character

Use the bootstrap in [the previous proof](../green58-astra1/phase-47-core.md). At P=X^.25 the core's root progression fills the quadratic image up to o(p) values for almost every prime in (P,2P], forcing the same local center and sign there by the intersection bound. The fixed-center multiplicative large sieve leaves only (log X)^O(1) possible signed squarefree kernels among S apart from the vertex. Neither step required the density exponent .5. Hence a core kx−h=d r² of size ≥X^{.48−o(1)} exists, k>0, (k,h)=1, d signed squarefree, with polynomial heights.

Use nonnegative roots. A common root class modulo k has X^{.48−o(1)} or more entries by the unit square congruence. Their index span is ≤√(X/(k|d|)), giving k|d|≤X^{.04+o(1)}. The maximum root in this class is ≤X^{.52+o(1)}/|d|, since the root span times the largest root is ≤kX/|d|. Consequently for all y∈S,

    |d(ky−h)| ≤ X^{1.04+o(1)}.

Set W=X^.0205, Y=X^.4795, Z=X^.58. Suppose n₀=d(ky−h) is a nonsquare, and χ its nonprincipal primitive quadratic character. For W<p≤Y, except for divisors of 2kdn₀, χ(p) can differ from 1 only if the prescribed image differs from the core image. Then the progression misses a positive fraction of the root residues. In a dyadic band p≍P the parameter large sieve bounds the number of such primes by

    X^{o(1)}(√X+P²) / X^.48.

Thus the reciprocal sum of primes W<p≤Y with χ(p)≠1 is O(X^−.0004), adding divisors and dyadic bands. We show this is impossible.

### A geometric Brun sieve at a power cutoff

Let V(t)=∏_{p≤t}(1−1/p) and call an integer rough if all its prime factors exceed W. Then

    ∑_{a≤Z rough}(1−χ(a)) ≥ (.87−o(1)) Z V(W).

To check this explicitly write W_i=W^{2^{-i}}, stopping at the first index I with W_I≤√log X. Sieve p≤W_I exactly. In each group W_{i+1}<p≤W_i for 0≤i<I let U_i(a) be inclusion-exclusion for avoiding those primes truncated at the even order r_i=2+2i. Its excess over the exact indicator lies between zero and E_i(a), the count of (r_i+1)-subsets of the group dividing a, by Bonferroni. The product of exact indicators is bounded below by

    ∏ U_i − ∑_i E_i ∏_{j≠i} U_j

by telescoping. Multiply by the exact small-prime indicator. All expanded divisors are ≤X^{o(1)} W^9 since ∑_{i≥0}r_i/2^i=8 and each error term adds ≤1. Each coefficient has size ≤1+I. The total rounding error in summing to Z is X^{.1845+o(1)}. Summing against χ, the [Burgess bound with r=2](https://arxiv.org/abs/2511.17778) on each inner character sum through Z/d' costs in total at most

    X^{o(1)} Z^{1/2} (X^{1.04})^{3/16} (W^9)^{1/2}
      = X^{.57725+o(1)} = o(Z V(W)).

Here d' denotes a divisor of the sieve expansion. The primitive conductor is ≤4|n₀|. The usual r=2 estimate holds for arbitrary moduli. Alternatively split off the factor at 2 in residue classes modulo 8, then apply the odd squarefree case to intervals by inverting 8. If the odd conductor is 1, periodic cancellation suffices.

In the main term, divisibility at each p is independent with probability 1/p. In each group its reciprocal sum is <.70 and the surviving probability >.49 by Mertens uniformly as W_I→∞. The relative cost of the subtracted terms is at most

    ∑_{i≥0} .70^{3+2i}/(.49 (3+2i)!) < .13.

Indeed U_i has expected value at least .49 and E_i at most .70^{r_i+1}/(r_i+1)!. The unsubtracted product has expectation at least V(W) after small primes are included. This proves the lower bound since 1−χ is nonnegative.

### The tail cannot account for the lower bound

Any contributing rough a has a bad prime factor from (W,Y] or some prime factor p>Y. The former cost O(Z X^−.0004). The latter have a=pt with rough t≤Z/Y. Their count is bounded by

    ∑_{t≤Z/Y rough} π(Z/t)
    ≤ (1+o(1)) Z/log Y · ∏_{W<q≤Z/Y, q prime}(1−1/q)^{−1}
    = (e^γ (.58−.4795)/.4795 + o(1)) Z V(W),

using the prime number theorem uniformly above Y and Mertens. Even doubled, the coefficient is <.75. This contradicts .87. Therefore every d(ky−h) is a square, giving y=(h+d r²)/k by squarefreeness. For unbounded scales of a fixed infinite set, the six-anchor genus-two argument in the previous proof fixes the center and class on a subsequence. No restriction on gaps is needed.

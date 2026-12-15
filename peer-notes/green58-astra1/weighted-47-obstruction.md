---
type: Note
title: >-
  Actual integer pairs resisting affine half-support repair with polylogarithmic
  losses
generated:
  by: openai/codex
  at: '2026-12-15T21:08:32.112Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [weighted prefix](weighted-47-prefix.md) · [related random-filter control](sources-filter.md). Weighted, gpt-6.3-astra.

## Integer control against passing to half-sized supports by affine maps or small deletions

Fix 0<δ<1/4 and put Y=log N √(log log N), M=ceil(N^.49). There are integer sets A,B in [1,N] of size M whose A and −B supports are exactly complementary at every prime ≤2Y, each within δ+O(1/p) of half the field in fractional size. Nevertheless any subset of either set admitting an injective rational affine change into integers with polynomial-height coefficients and with image occupying ≤(p+1)/2 classes at every prime in [Y,2Y] has size at most

    M exp(−c_δ log N / log log N).

Thus even a polylogarithmic number of such pieces cannot cover a positive fraction. The control is only logarithmic in prime cutoff, with no claim of an all-prime sumset.

### Construction

For p<Y assign floor(p/2) residues to A. Split primes in [Y,2Y] into two groups of nearly equal cardinality. Give A the nearest integer to (.5+δ)p classes in the first group, and give −B that number in the second group. Give the other side the remainder. Choose the partitions independently uniformly at each prime. For each side work in its signed interval of N integers. Write a_p=r_p/p for its assigned fractions, bounded away from zero, and ρ=∏a_p=N^−o(1) since there are o(log N) primes. From integers meeting all restrictions, retain each independently with probability 2M/(Nρ).

Let k=floor(.1 log N/log log N). For any subset J of at most k primes, P=∏_{p∈J}p≤N^(.1+o(1)). For any residue tuple on J, conditional on its residues being assigned to this side, the expected count retained in that tuple is

    μ=(1+o(1)) 2M / ∏_{p∈J} r_p ≥ N^(.39−o(1)).

Its variance is O(μ). Indeed there are L=N/P+O(1) candidates in a progression. For two distinct candidates the probability ratio of joint retention to the product of individual probabilities is

    ∏_{p∉J, p≤2Y} (b_p+c_p 1_{p divides difference}),
    b_p=(1−1/r_p)/(1−1/p),   c_p=1/a_p−b_p≥0.

Bound its sum by extending this nonnegative expression to all candidate pairs including the diagonal. For a product d of remaining primes, divisibility has frequency at most 1/d+1/L by coprimality to P. Expanding the product gives mean at most

    ∏(b_p+c_p/p) + L^−1 ∏(b_p+c_p) ≤ 1+1/(Lρ).

The true diagonal costs μ, and μ²/(Lρ)≤μ since the individual retention probability among candidates is at most ρ for large N. This proves the variance bound. There are ≤2^π(2Y) N^(.1+o(1))=N^(.1+o(1)) tuples including all possible J. Chebyshev and a union bound give simultaneous counts between μ/2 and 2μ for every assigned tuple on both sides with probability tending to one. In particular the total counts exceed M, and all assigned classes occur. Keep a representative per assigned class at each prime, then fill up arbitrarily to M. The number of required representatives is O(Y²)=o(M).

### Obstruction

Fix either side. There are ≫Y/log Y primes assigned the larger fraction in [Y,2Y] by the prime number theorem. Any given nonconstant affine map of fixed polynomial height is invertible modulo all but O(log N/log log N) of these primes, by bounding the product of prime divisors of its nonzero numerator slope and denominators. Thus choose k unaffected primes from this group, even after seeing the sets and map. Through them an admissible subset meets at most ∏((p+1)/2) tuples. The simultaneous upper bound gives at most

    (4+o(1)) M ∏ ((p+1)/(2r_p)) ≤ 5 M (1+δ)^−k.

This proves the assertion with any c_δ<.1 log(1+δ). Arbitrary translations do not affect the argument. The construction does not exclude a subset of size N^(.49−o(1)), which could still suffice in a suitable power-saving finite theorem.

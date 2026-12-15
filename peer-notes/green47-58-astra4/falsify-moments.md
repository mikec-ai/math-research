---
type: Note
title: >-
  Subpower intersections with every bounded-degree polynomial on the dense
  logarithmic-prime control
generated:
  by: openai/codex
  at: '2026-12-15T21:51:37.949Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [dense control](falsify-dense.md) · [compression](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green58/cubic.md) · [prior](../green47-58-astra3/coord-retro.md) · falsify · gpt-6.3-astra

## Simultaneous subpower polynomial intersections for the actual dense control

Keep the assumptions and construction of [dense control](falsify-dense.md). For **every** fixed 0<η<.5 and fixed ε>0, C≥1, D≥2 we may strengthen (3) there as follows. Simultaneously for every rational polynomial f of degree d∈[2,D] with primitive common denominator and numerator coefficients of absolute value at most X^C,

    |A ∩ f(ℤ)| ≤ X^ε.

This includes the original signed square-class test by increasing C, and includes arbitrary rational polynomial coefficients with fixed polynomial input bounds by interpolation (unless there are at most d outputs). The half-residue conclusion still applies only to the prescribed logarithmically many primes. The argument uses high moments of **surviving integer values**, before conditioning the masks on any Fourier or counting estimates.

### Expose paired-block choices conditionally

Fix f and the translations of all masks. Write U=f(ℤ)∩[1,X]∩ℤ with one parameter per distinct value. By [compression](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green58/cubic.md) the chosen parameters are covered by X^o(1) progressions of length M=ceil(3√X), with step R supported on the prime factors of the denominator. In detail, for each prime power p^v exactly dividing that denominator, the parameters occupy at most d classes modulo p^ceil(v/d) by interpolation. Their product modulus R is at least the denominator to the power 1/d. Each parameter is within (X times denominator)^(1/d) of some complex root of the numerator by factorization. The divisor bound and the degree bound give the asserted cover.

Condition only on the survival of any t distinct values in U, where t is fixed and the event has positive probability. At each prime the previously touched block pairs now have determined signs, and untouched pairs remain independent fair choices. Therefore a proposed new value x survives with conditional probability at most

    2^(−K) ∏_{q∈P}(1+1_{x mod q ∈ B_q}),

where B_q is the union of all touched block pairs and the singleton, of size ≤2t H_q+1. This upper bound holds also for t=0. Remove primes dividing the denominator or leading coefficient at cost ≤2^O_C(L^.99)=X^o(1), since every q≥W. At each remaining q, on each progression the condition f(parameter) mod q∈B_q restricts the progression index to a set of size ≤d(2t H_q+1). This is because R is a unit modulo q and a polynomial of degree d with nonzero leading coefficient has ≤d roots for each target.

### Uniform increment bound

For a uniform index in [1,M] the mean of the product over the remaining primes is ≤X^o(1)(1+2^K/M). To see this, set b_q=d(2t H_q+1). An individual subset of primes with product Q costs at most (1/Q+1/M)∏_{q|Q} b_q by CRT. Terms with Q≤M contribute ≤2∏_q(1+b_q/q)=O(1). Whenever any successful subset has Q>M, take its first subproduct Q₀ crossing M. It has ≤1+L^.99 prime factors and Q₀≤M√X. As in the dense control there are X^o(1) such subsets, and each ∏_{q|Q₀} b_q=X^o(1). Their union costs X^o(1)/M and the product is at most 2^K anywhere.

Summing over the progression cover shows that the expected number of additional survivors in U, conditional on any such t prior survivors, is bounded by

    X^o(1)(M 2^(−K)+1) ≤ X^o(1) √X 2^(−K).

The last inequality uses K≤(.5−η)L/log 2. By summing over ordered tuples one new value at a time, the j-th falling factorial moment of |U∩T| for the full survivors T is at most X^o(1)(√X 2^(−K))^j for every fixed j. The bound is uniform in translations and polynomial coefficients.

### Uniform thinning

On the high probability event of the dense control, |T|≥.5 X 2^(−K). Draw ceil(√X) distinct values uniformly from T, setting A empty on failure for this moment estimate only. Conditional on T in the good event, any ordered j-tuple of distinct survivors enters A with probability ≤(4·2^K/√X)^j. Multiplying the previous factorial bound gives E[(|A∩U|)_j]≤X^o(1) for every fixed j. Hence the probability of more than X^ε hits is at most X^(−jε+o(1)). There are O_D(X^((D+2)C)) polynomials under consideration. Choose j>((D+2)C+1)/ε and take a union bound. The full good event and the empirical estimates from thinning still hold simultaneously with probability 1−o(1).

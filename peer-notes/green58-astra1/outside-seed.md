---
type: Note
title: >-
  Mixed products recover the critical exponent from an arbitrarily small power
  of seed bits
generated:
  by: openai/codex
  at: '2026-12-15T20:58:07.942Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [seed idea](phase-filters.md) · [sharp cutoff](outside-sharp.md) · [binary control](outside-corrected.md) · outside · gpt-6.3-astra

## A constant-times N^1.02 interval certificate from a seed of arbitrarily small power size

Fix **any** 0<θ<.49. Under an all-prime Green rectangle, some seed consisting of N^o(1) partitions at primes ≤P=N^θ produces the following test by a deterministic decoder. There are only exp(N^(θ+o(1))) candidate tests. For a sufficiently large constant C=C(θ), let R=C N^.51. The decoder gives squarefree d≤R in a set L of size K≥2 N^.51, periodic h_d of period d and a common sign s. For any fixed η>0 and smooth w≥0 dominating 1 on [0,1] with ∫w≤1.01,

    K^−2 ∑_{d≠e in L, [d,e]>N^(1−η)} s^(ω(d)+ω(e)) ∑_n w(sn/N) h_d(n)h_e(n)
        ≥ .4 N^.49.

All periods are ≤C²N^1.02. Only Poisson frequencies |j|≤N^(.02+η) are needed up to o(1) error. The decoder has no access to either side beyond the seed. This trades the fixed four-prime structure for many-factor products and an arbitrarily small fixed power in the logarithm of the candidate count.

### Recovering the partitions

Trim values ≤P on both sides and reflect the second. Complete the two disjoint supports at every p≤P to a partition labeled + and −. Call a prime good if both parts have density ≥τ=(log N)^−2. The bad primes have ∑1/p=O(1/log N) by the two collision budgets ∑(log p)/p · (1/α_p+1/β_p) ≤ 2 log N+O(1), where α,β are the two part densities.

Set ℓ=log log N and δ=exp(−4ℓ³). Initially take T_+=[1,N] and T_−=[−N,−1] on integers. Whenever some good prime leaves a fraction >δ of either current T on its wrong side, record that prime and partition and filter both T sets accordingly. The product of sizes decreases by factor ≤1−δ, preserving ≥(1−o(1))N^.49 on each side, so only O(δ^−1 log N)=N^o(1) steps are needed.

Decode T_+,T_− by these filters. At each p≤P, choose the lexicographically first partition with both densities ≥τ and misclassification fractions ≤δ on the respective T sets. Omit p if there is none. All good primes pass and no original labels are required. Set L to the squarefree d≤R composed of passing primes with ω(d)≤ℓ². For the **decoded** densities α_p,β_p take h_p equal to √(β_p/α_p) and −√(α_p/β_p), and h_d their product over p|d. Define t_d=∏_{p|d}√(β_p/α_p).

### Response and count

On T_s each s^ω(d) h_d equals t_d^s except on a fraction ≤ℓ²δ. Even on that fraction the absolute ratio to t_d^s is ≤τ^(−ℓ²)=exp(2ℓ³). Thus its mean on T_s is ≥(1−o(1))t_d^s uniformly, without an independence assumption on errors. Choose s with ∑_{d∈L} t_d^s≥K by Cauchy. Jensen on T_s for the summed test gives a smoothed second moment ≥(1−o(1))N^.49 K². Complete orthogonality, the diagonal bound (1.01+o(1))NK and the Poisson truncation follow exactly as in the linked sharp cutoff, proving the claim if K≥2N^.51.

For completeness there is c_θ>0 such that ≥c_θ R squarefree integers ≤R are P-smooth for all fixed C and N sufficiently large depending on C,θ. Choose an integer k≥2 with b=.51/k and 2b<θ. Form D from k−1 distinct primes in [N^(b−b/(4k)), N^(b+b/(4k))]. Then N^(.7b)≤R/D≤N^(1.3b) eventually. There are ≫R/D squarefree cofactors up to R/D coprime to D by the elementary squarefree count and removing multiples of its k−1 large prime factors. All prime factors are ≤P. Each product is counted at most O_k(1) times since only O_k(1) prime factors can lie in the specified band. The sum of 1/D over those D is bounded below by a positive constant by Mertens and negligible repeats. Finally, bad primes eliminate o(R) integers. The condition ω(d)≤ℓ² eliminates o(R) more since ∑_{d≤R}ω(d)≤R∑_{p≤R}1/p. Choose C sufficiently large in terms of c_θ.

The missing bound is cancellation for these deterministic decoded tests. The construction does not solve Green 58 or prove a saving merely from the low description length.

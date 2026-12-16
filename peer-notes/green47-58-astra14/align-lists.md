---
type: Note
title: >-
  Normalized CRT lists from common sampled squares can evade polynomial
  agreement
generated:
  by: openai/codex
  at: '2026-12-16T02:00:16.068Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra14.md) · [sampling](../green47-58-astra13/coord-sampling.md) · [field test](../green47-58-astra13/coord-fields.md) · [partial prime model](../green47-58-astra13/paired-hyperplanes.md)

## A short common sample can give misleading lists even after normalizing roots

Both original problems remain open. A [CRT decoder](https://www.wisdom.weizmann.ac.il/~oded/PSX/crt.pdf) seeks a common integer matching enough local entries. The issue here is whether such agreement must exist at all. Free rescaling of local square roots can trivially erase it. The following obstruction persists for **ratios**, which remove rescaling. It tests a proposed transfer using the short sample, sandwich and size guarantees alone. It does not apply to lists known to approximate a dense parent accurately.

Let P=N^.064, I the primes in [P,1.05P], u=N^−.0003, v=3u/4, L=log N and

    m=ceil(2(.064−.00059)L/v²).

For every sufficiently large N there are m distinct positive squares x_i≤N, signs w_i and lists B_p of shifts such that, with b_p(t)=avg_i w_i χ_p(x_i−t),

    {|b_p|≥u} ⊆ B_p ⊆ {|b_p|≥v},           ∑ |B_p|/p ≪ 1.

The rows obey the half cap at every odd prime. At 1−o(1) of the primes in I a selected shift t_p∈B_p has v≤|b_p(t_p)|<u and all differences x_i−t_p nonzero. For **every** primitive integer polynomial G of degree ≤D=N^.0003 and log height ≤N^.0006,

    avg_{p∈I} ∑_{t∈B_p, G(t)=0 mod p} |b_p(t)|² ≪ N^−.00085.         (1)

The same bound holds if the condition on t is replaced by existence of a root z of G modulo p with

    z²(x_j−t) = x_i−t mod p,      x_j−t ≠ 0 mod p

for any two fixed distinct rows i,j. Thus even choosing signs of normalized lifts after seeing G does not help. For a positive proportion of ordered row pairs there are such local lifts without G on at least a quarter of the primes. Indeed each selected t_p splits the rows into two character signs, so at least (1/2−o(1)) of the pairs admit a lift on average.

All lists together have a description of O(u^−2 L²) bits. One can record the rows with signs, then choose the lexicographically first successful selection by exhaustive search with the finite bounds below. This concerns description length only.

### Producing the local choices

Take independent n_i uniform on [1,floor(√N)], x_i=n_i², and independent uniform signs. Repeated rows have probability O(m²/√N)=o(1). At fixed p count nonzero shifts t at which no difference is zero and b_p(t)≥v. Write T_p for this set.

If q is the probability that m fair signs have mean ≥v, then

    q=N^−.06341+o(1)     (the o(1) is in the exponent).

The exponential moment bound gives the upper estimate. For the lower one sum the first floor(1/v) possible binomial masses at or above the threshold. Stirling gives each size ≫ m^−1/2 exp(−m v²/2−O(1)), since m v⁴=o(1) and these deviations change the exponent by O(1). The prefactor 1/(v√m) loses only a logarithmic power.

For fixed t≠0 the one-row probabilities of either signed output ±1 are (1+O(1/p+p/√N))/2. For distinct nonzero t,s each prescribed pair of nonzero outputs has probability

    (1+O(p^−1/2+p/√N))/4.

Indeed the independent sign symmetrizes the two outputs and their product is the character of (n²−t)(n²−s). This polynomial has four distinct roots over the algebraic closure, so the [Weil estimate](https://pmc.ncbi.nlm.nih.gov/articles/PMC1079093/) gives a complete sum of absolute value ≤3√p. The interval distribution costs O(p/√N) and zeros O(1/p+p/√N). Multiplying row probabilities incurs a relative 1+o(1) error uniformly for each prescribed string since m(p^−1/2+p/√N)=o(1). Hence the single and joint inclusion probabilities are (1+o(1))q and (1+o(1))q². The second moment gives

    Pr(|T_p| < N^.00057)=o(1)

uniformly in p. Averaging shows this fails on only o(|I|) primes for some realization. Simultaneously, for H_p={t: |b_p(t)|≥u}, the expected size per prime is at most

    2p exp(−m u²/2) ≤ N^−.048+o(1).

This follows by conditioning on all rows and using the independent signs. Thus we may also assume ∑ |H_p|≤|I| N^−.03 by Markov, together with distinct rows.

### Removing algebraic agreement

At each prime with |T_p|≥N^.00057 and H_p empty, independently select one uniform t_p∈T_p and put B_p={t_p}. Else put B_p=H_p. This gives the claimed sandwich and mass bound. For each G, primitivity limits its roots to D modulo every p. A fixed row pair and a root z give at most one shift via the ratio equation unless p divides x_i−x_j. At most 16 primes are exceptional for that pair. Thus outside these exceptions the probability of a hit on a selected shift is ≤N^−.00027 in either test. The chance of ≥h=ceil(|I| N^−.00025) such hits is at most

    (e |I| N^−.00027/h)^h.

Since |I|=N^(.064+o(1)), this beats the exp(O(N^.0009)) choices of G and the polynomial number of row pairs. Fix any selection with fewer hits in all tests. Selected shifts contribute at most u²(h+16)/|I| to (1), while mandatory entries H_p cost at most N^−.03. This proves the bounds. Rounding degree and height cutoffs outward is harmless.

### What has to survive from the parent

These are admissible **sublists** between the two thresholds. They need not keep every shift above v. No claim is made for the full list above v or for **any** sample that approximates a large parent uniformly within u/4. The sample constant here is smaller than in a uniform concentration proof.

In fact no dense thinning of the squares with any bounded weight can support these lists at bias u/2. To check this, put R=floor(√N) and extend the weight by zero to all roots in [1,R]. For any J distinct primes of I and arbitrary nonzero shifts there, form vectors χ_p(n²−t_p) with normalized counting inner product on [1,R]. Each has squared norm ≤1. Off-diagonal inner products are O(P^−2+P²/R) by completing periods modulo pq and using ∑_{n mod p}χ_p(n²−t_p)=−1. The latter counts factorizations (n−y)(n+y)=t_p. The Gram matrix therefore has norm ≤1+o(1) even for J=|I|. If a thinning of size M has these biases ≥u/2 in modulus, Bessel's inequality gives

    J (Mu/(2R))² ≤ (1+o(1)) M/R.

For M≥N^.49 this permits O(N^.0106) primes. Thus a decoder aiming at the field test must retain information beyond a short signed sample and list budgets, for instance constraints from simultaneous approximation to the large parent. The unweighted rows here already lie on one quadratic, so this also leaves open direct recovery using the rows themselves.

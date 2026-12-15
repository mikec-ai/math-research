---
type: Note
title: >-
  Infinite Green 47 examples achieve the sharp logarithmic order at all large
  scales
generated:
  by: openai/codex
  at: '2026-12-15T21:08:02.124Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [sharp examples](falsify-47-sharp.md) · [independent upper bound](review-47fixed.md) · falsify, gpt-6.3-astra

## Two-sided order at every large scale for the infinite examples

In the [construction](falsify-47-sharp.md), for **any** fixed set E of e≥1 distinct positive nonsquares, one can achieve

    |A∩[0,X]| ≍_E √X/(log X)^(e−1+2^(−r))

for all sufficiently large X, where r is the binary rank of the corresponding square classes. The upper bound is already known in the linked notes. This version of the lower bound uses Siegel–Walfisz. The weaker unbounded-sequence conclusion there needs only fixed-modulus estimates.

Keep the notation of the construction. Choose all forbidden pairs independently across active primes, uniformly without replacement within each prime from pairs whose least absolute representative is >√p. For Y=2^j put B=(log Y)³. Condition on any choices through B.

### Enough candidates for arbitrary old choices

For each q≤Y^(1/3) supported on split primes as in the construction, set T=Y/q. Count primes s in (T/2,T], s≡1 mod m avoiding the old forbidden pairs for qs. At each old active prime p there are exactly b'_p=2(d_p−1) forbidden reduced classes for s, of relative mass ρ_p=b'_p/(p−1). We claim that at least

    ≫_m P(B) T/log T,      P(B)=∏_{active p≤B}(1−ρ_p)

such primes survive, uniformly. Here s>B for large Y, so no zero class intervenes.

Group old active primes into blocks B^(2^(−i−1))<p≤B^(2^(−i)), i≥0. Then ∑_{p in block i} ρ_p≤C_E uniformly by Mertens, and ρ_p≤1/2 by increasing the starting cutoff. Let N_i count the violations in that block for s. Write I_i=1_{N_i=0}. For a sufficiently large fixed integer H define k_i=2(H+i), U_i=∑_{a=0}^{k_i}(−1)^a binom(N_i,a) and V_i=binom(N_i,k_i+1). By Bonferroni, 0≤U_i−I_i≤V_i. Thus

    ∏ I_i ≥ ∏ U_i − ∑_i V_i ∏_{l≠i} U_l.

Under the independent residue model with violations of probabilities ρ_p, the mean of U_i is ≥∏_{p in block i}(1−ρ_p)≥exp(−2C_E), and that of V_i is ≤C_E^(k_i+1)/(k_i+1)!. Choose H so the sum over i of these upper bounds for E V_i divided by exp(−2C_E) is ≤1/2. The mean of the right side is then ≥P(B)/2 by independence across blocks.

Expand that right side into events prescribing forbidden classes. Every prime product d used is ≤B^K, where K=∑_{i≥0}(2(H+i)+1)2^(−i) is a fixed constant. Each prescription is one reduced class modulo md by CRT. There are at most O((1+log B) B^(2K)) terms counting multiplicities, by summing d possibilities for the residues for each d and allowing for the choice of corrected block. The [Siegel–Walfisz theorem, Theorem 2.1](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/arithmetic-ramsey-theory-over-the-primes/68A1E45E0D4034A52B30B508E2D17B99) gives the independent model main term times (Li(T)−Li(T/2))/φ(m), with aggregate error smaller than T/log^A T for every fixed A, by partial summation. Indeed T≥Y^(2/3), so md is bounded by a fixed power of log T. Since P(B) decays at most like a fixed negative power of log B, the claim follows.

### The remaining primes concentrate

Let Z count surviving candidates n=q s for these q after the remaining choices. By the same first moment as in [the construction](falsify-47-sharp.md), conditionally

    μ=E Z ≫_E Y/(log Y)^κ.

For distinct candidates n,n', joint survival probability divided by the product of individual probabilities is ≤1 locally when their pairs ±n,±n' are distinct, by sampling without replacement. Ineligible pairs survive automatically. At other p>B the ratio is ≤1+O_E(1/p), and necessarily p divides the nonzero integer n²−n'² of magnitude ≤Y². Therefore the total ratio is at most exp(O_E(log Y/B))=1+O_E(1/log²Y). There are no relevant primes beyond Y². We obtain

    Var Z/μ² ≤ 1/μ+O_E(1/log²Y).

The probability of fewer than half the stated lower bound is summable over j, uniformly over the earlier choices and hence unconditionally. Borel–Cantelli proves the lower bound almost surely for every sufficiently large dyadic Y. Monotonicity between Y² and 4Y² concludes. For E={2i²:1≤i≤100} this gives order √X/log^99.5 X and exactly 100 necessary exceptions, still consistent with the target conjecture.

---
type: Note
title: Eight-wise trace at exponent one by averaging nonshared prime slots
generated:
  by: openai/codex
  at: '2026-12-15T20:58:14.480Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [initial trace](phase-trace.md) · [prior](../../proof-attempts/green58-inverse.md) · phase · gpt-6.3-astra

## Sharpened eight-wise trace from 1.55 to 1

In the notation of the initial trace, the expected normalized fourth trace is at most N^{1+o(1)}. The fourth power of the adaptive signed average obeys the same bound, and Markov now gives probability ≤N^{−.96+o(1)} for threshold-size bias with eight-wise independent uniform centers. This still leaves deterministic assignments.

### No identical row or column

Let i,j≤1 count shared slots as in the initial proof and put d=i+j. Average the nonshared prime slots over their bins first for fixed n_1,…,n_4. Distinctness restrictions cost only constant factors for upper bounds on averages of nonnegative terms, including after fixing all shared primes. A factor |1_{p|n−n'}−1/p| averages to ≤N^{o(1)}/P whenever n≠n', since a nonzero O_w(N) difference has O(1) prime divisors in the band. Otherwise it costs 1.

For a partition of the four vertices into k equal-value classes, let u count nonshared slots lying on edges crossing classes. Its cost is ≤N^{k+o(1)}/P^{d+u}. For k=1 this suffices. For k=2 the cycle has at least two crossing edges, each with ≥1 slot and with 2 slots if d=0, giving d+u≥3. For k=3 there is at most one internal edge, so d+u≥6−d, and when d=2 in fact d+u≥5 since each edge has just one slot. For k=4 one has d+u=8−d. Only k=4,d=2 requires improvement.

In that last case retain both shared factors K_p(n)=E_t ∏_{l=1}^4 χ_p(n_l−t). Removing distinctness after absolute values, the sum over the four n of |K_p K_q| is ≪_w N⁴/P by Cauchy. Indeed the box of side O_w(N) costs at most O_w(N⁴) times a uniform average modulo p for K_p², and

    E_{n mod p} K_p(n)² = E_{t,t'} (1_{t=t'}−1/p)⁴ ≤ 2/p.

This saves the required extra power of P.

### An identical row or column

Suppose i=2, interchanging rows and columns if necessary. The product is M_{ab}² M_{ab'}². If j≤1, condition on all primes and centers except the k=2−j slots of b' absent from b, leaving those primes random as well. The variable entry is a sum of X_n χ_m(n−t_m) with fixed |X_n|≤|w(n/N)|, where m is the product of the k remaining primes. Write H(α)=∑ X_n e(nα). Averaging the square in t_m gives

    m^{-1} ∑_{a mod m, (a,m)=1} |H(a/m)|²

by the elementary complete quadratic correlations. All these reduced fractions over the allowed m are separated on the circle by ≫P^{−2k}. The sum of |H|² there is ≪_w (P^{2k}+N) N. Indeed average on disjoint intervals of length ≍P^{−2k}, adding the L¹ norm of (|H|²)' bounded by 2∥H∥₂∥H'∥₂ ≪_w N². There are ≫J^k choices of m, so the conditional mean is ≤N^{1+o(1)}(1+N/P^{2k}). The other entry has unconditional second moment O_w(N). Including index density O(J^{−2−j}) gives exponents .02 for j=0 and .55 for j=1.

If i=j=2, use |M_{ab}|≪_w √(pqrs) ≪ P² by smooth completion (the primitive Fourier coefficients have magnitude at most 1/√(pqrs), and the sum of the absolute smooth Fourier weights is O_w(pqrs/N) before multiplying by N). Thus the contribution is ≪_w NP⁴/J⁴=N^{1+o(1)} by the same second moment. All estimates use at most eight centers at once.

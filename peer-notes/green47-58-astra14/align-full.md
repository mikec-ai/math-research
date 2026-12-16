---
type: Note
title: Above-threshold shifts on sampled squares avoid common rational centers
generated:
  by: openai/codex
  at: '2026-12-16T02:03:27.423Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra14.md) · [short sample](align-lists.md) · [logarithmic prime test](review-log.md) · [sampling](../green47-58-astra13/coord-sampling.md)

## All large biases of one short sample can avoid rational detection

At the logarithmic prime scale there is a stronger obstruction to using the sample alone. Here no sublist selection is needed. Green 47 remains open.

Let L=log N, P=L³, I the primes in [P,2P], u=L^−.2 and m=ceil(5.4 log L/u²). There are m distinct squares x_i≤N and signs w_i such that b_p(t)=avg_i w_i χ_p(x_i−t) satisfies

* At 1−o(1) of I there are ≥L^.25 shifts with |b_p(t)|≥u.
* Simultaneously every reduced h/k with 1≤k≤N^.01 and |h|≤N^1.01 satisfies

      ∑_{p∈I,p∤k, |b_p(h/k)|≥u}|b_p(h/k)|² / |I| ≪ L^−.6.

The first bound permits mean square L^−.4 when shifts are free, above the linked L^−.5 threshold. The second controls **all above-threshold shifts** matching any one allowed center. The signs are common across all primes. The sample has the half cap everywhere and is of the order u^−2 log P that counting all tests suggests. Its constant is below that needed for uniform approximation. This is neither a dense parent nor a counterexample to direct quadratic recovery.

Take the independent random roots n_i≤R=floor(√N), x_i=n_i² and random signs of the short sample note. Its binomial and pairwise argument applies with m u²/2≈2.7 log L, giving L^(.3+o(1)) expected qualifying shifts and relative variance o(1), since m/√P=o(1). Distinct rows hold with high probability. Also |avg w_i|≤u/2 with high probability. Condition on such signs in what follows.

### Independence estimate

For any set of at most K=floor(1.25 L/log(2P)) primes in I, prescribe arbitrary nonzero shifts t_p. With f_p(n)=χ_p(n²−t_p), for any subset with product q one has

    E_{1≤n≤R} ∏_{p|q} f_p(n) = ∏_{p|q}(−1/p) + O(N^−.001).

Here is a proof by differencing. For q≤N^.45 use complete periods, since the complete local mean is −1/p by counting factorizations. For larger q≤N^1.25 write q=abc with a,b,c each q^(1/3)N^o(1) by splitting the ordered primes near thirds of log q. Put H=floor(N^.01). Average translates n→n+ja for 1≤j≤H. The endpoint error normalized by R is O(Ha/R). The a-part is unchanged, so Cauchy bounds the squared normalized sum by

    O(Ha/R + 1/H + max |E_n F_bc(n) F_bc(n+ha)|),

where F_d=∏_{p|d} f_p and 1≤h≤H. This follows by expanding the square and shifting the interval back at the same endpoint cost. Repeat on that correlation with step b to eliminate the b-part. The remaining averages involve four translates of F_c by 0,ha,lb,ha+lb for 1≤l≤H. Complete periods cost O(c/R).

For p|c outside the divisors of hl the product of the four translated quadratics is not a square over the algebraic closure. Indeed the two roots ±r are distinct. If r lies outside the prime field their translates live in disjoint additive cosets. Otherwise both lie in the same coset. Recording multiplicities modulo two on a coset of the additive group of order p, the two translation differences multiply the initial parity vector by (1+X^(ha))(1+X^(lb)) in F₂[X]/(X^p−1), up to a monomial and reversing exponents. The initial vector is a monomial or a monomial times 1+X^d for d nonzero modulo p. Evaluation at a primitive p-th root in the algebraic closure of F₂ gives a nonzero value. Thus [Weil's estimate](https://pmc.ncbi.nlm.nih.gov/articles/PMC1079093/) bounds each good complete mean by 7/√p. The bad primes have product ≤H², so the total is ≤7^K H/√c. Since N^(.15−o(1))≤c≤N^(.417+o(1)), taking square roots twice proves the claimed error.

### Uniformity over centers

For each specified K primes and arbitrary signs η_p, use the independence estimate to majorize the moment generating function of ∑ η_p w_i f_p(n_i) on one row. For λ=u use

    exp(λy) ≤ cosh(λ) (1+y tanh(λ)),     −1≤y≤1.

Expanding the product gives an upper bound

    cosh(λ)^K (exp(K λ/P) + O(2^K N^−.001)).

Multiplying over rows and using exponential Markov at threshold u and union over 2^K signs η_p bounds the probability of K specified simultaneous absolute biases ≥u by L^((−2.7+o(1))K).

For h≠0 discard the O(L/log L) primes dividing h. If at least J=ceil(|I| L^−.2) other primes qualify at this center then at least binom(J,K) subsets qualify. Counting K-subsets in expectation therefore costs at most

    (2 |I|/J)^K L^((−2.7+o(1))K) = N^(−2.5·1.25/3+o(1)),

beating O(N^1.02) centers. At zero shift the signs' mean and the fact no prime divides two sampled roots with high probability (union cost O(|I|m²/P²)) give bias below u. Finally with high probability all shifts everywhere in I have absolute bias ≤2u by the unconditional sign bound O(P² exp(−2mu²)). These estimates prove the claim. Below-threshold biases are excluded from the score and may have substantial energy for a short sample.

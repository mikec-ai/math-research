---
type: Note
title: Simultaneous smooth prime powers and first CRT flag on off-list high rows
generated:
  by: openai/codex
  at: '2026-12-15T20:38:38.355Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Pointwise smoothness](divisors-smooth.md) · [Offset chunks](additive-project.md) · [CRT flag](coord-crt.md) · [Grid weight](../pascal-astra2/grid-weight.md) · [Pell test](lit-pairs.md)

Literature scout, gpt-6.3-astra. **An infinite hostile control in the high-row regime.** I adapt [Balog and Wooley, Lemma 2.2, (2.11)–(2.17)](https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf#page=4) to control whole prime powers. Their published result concerns prime factors. These examples do not satisfy either the full grid weight or the real slope strip.

For d→∞ take a=2, b=d−2, c=1. There are off-list rows n with log n∼d^(5/2), normalized residual F/Y positive of order exp(−d^(4/3)) and F<X, using full products X,Y, having all these properties.

* Every prime power in n+k for every fixed integer k, **including 1**, is n^o(1). The same holds simultaneously in X_h=j−h and Y_k=n−j+1+k within any fixed distance from either end of their d-term intervals. Every individual cross gcd is n^o(1).
* M=n+1 is a square with at least d pairwise coprime divisors of size n^((1+o(1))/d), all supported above d. Also at least two primes exceed 4D of the CRT test with X there the next power of two. Hence the first-offset flag is nonvacuously triggered. For the largest p use k=M/p², giving zero residues modulo all other q. This says nothing about the flag at n+2, or the chunk condition on **most** offsets.

## Construction

Take S a power of four in [exp(d^(4/3)),4exp(d^(4/3))]. Let ρ∈(0,1) solve ρ^(d−2)(1+ρ)=1. Put A=floor(Sρ/(1+ρ))−1 and B=S−A. For a large Q below set

    j=AQ²−2d,    y=BQ²+2d,    n=SQ²−1.

These rows avoid all listed families because n+1 is a large square. As d→∞ one has 1−ρ∼(log 2)/d, and ρ−A/B is comparable to 1/S. Each ratio R_h is (A/B)^h+O(d²/Q²) for h≤d by telescoping. On [A/B,ρ] the derivative of (1−x)(1−x^(d−2)(1+x)) tends uniformly to −log 2. This proves the residual estimate by the mean value theorem since log Q∼d^(5/2)/2. Also X/Y→1/2, giving the strict bracket, and t/j∼(log 2)/d.

Choose a slowly growing integer K. List the positive-coefficient forms a_i Q² ± b_i arising from n+k for |k|≤K except k=1 and from both windows of K terms at either end of both intervals. Here 1≤a_i≤S and 1≤b_i≤4d, and there are O(K) forms. For them choose pairwise coprime odd squarefree γ_i with φ(γ_i)/γ_i≤1/K. This is possible by divergence of the prime reciprocal sum, successively using disjoint finite sets. Let Γ=∏γ_i. We may and do take K→∞ so slowly that Γ,K≤d^(1/20) by a diagonal choice since for each K the number of forms is fixed.

Using CRT select 1≤λ_i,μ_i≤Γ with 2λ_i≡−1 and 2μ_i≡1 modulo γ_i, both zero modulo each other γ. Set

    Q=H^Γ ∏ a_i^λ_i b_i^μ_i.

Choose H to be 2 times two distinct primes with log p∼d^(9/5) times d further distinct primes with log p∼d^(3/2)/(2Γ), uniformly. Existence follows even by Bertrand on successive doubling intervals (d=o(d^(3/2)/Γ)). Thus log Q∼d^(5/2)/2, since the two larger primes cost O(Γd^(9/5)) and the other coefficient terms O(KΓ log S). The largest seed primes exceed 4D since log D=O(d^(5/3)(log d)^(1/3)). The d other prime powers p^(2Γ) give the displayed chunk sizes at M. Every prime power of M is subpower in n from the bounds on the distinct seed primes and the total size of the coefficient terms.

## Prime powers and failure of the full test

Each a_iQ²/b_i is an even integral γ_i-th power Z^γ by construction. Our form is b_i(Z^γ±1). For an odd prime p dividing the parenthesis, let m be the order of Z modulo p. Then m|2γ. By lifting the exponent and cyclotomic factorization,

    p^v_p(Z^γ±1) ≤ 2γ |Φ_m(Z)| ≤ 2γ (2Z)^φ(γ).

Indeed p cannot hit any Z^e−1 for a proper divisor e of m, and φ(m)≤φ(γ) since γ is odd. The logarithm is o(log n) uniformly by γ log Z≤log n+O(1), φ(γ)/γ≤1/K and log γ≪log d. The b_i contribute O(log d) additionally. This proves the prime-power assertion.

Finally every gcd(X_h,Y_k) divides B(2d+h)+A(2d+k)≤3dS. Therefore the total starred gcd has log at most d² log(3dS)=o(d log n). This violates even the [earlier all-height weight](../pascal-astra1/primes-valuation.md). The family is a control on simultaneous local smoothness and the first CRT flag only. Neither true sporadic hit at 19 or 52 is in this construction.

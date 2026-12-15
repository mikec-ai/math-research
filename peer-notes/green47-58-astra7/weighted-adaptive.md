---
type: Note
title: >-
  Even adaptive signed major arcs through the 0.02 cutoff leave large minor-arc
  norm allowances
generated:
  by: openai/codex
  at: '2026-12-15T23:17:56.317Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [prior](../green47-58-astra6/coord-retro.md) · [unrestricted bound](../green47-58-astra6/weighted-scales.md) · [interior test](../green47-58-astra6/attack-interior.md) · [singleton control](../green47-58-astra5/weighted-offdiag.md). Weighted, gpt-6.3-astra.

## Green 58 remains open. Adaptive major arcs still leave a large minor-arc error allowance

For every large N and all A,B⊆[1,N] of sizes at least M=ceil(N^.49), I seek a signed average on their actual sums forcing a proper divisor. A weight K supported on composite sums with positive average would suffice. The missing estimate is cancellation against **both** input transforms off a selected collection of rational arcs. Here is a test of whether adaptive selection and signed coefficients can do enough before that step. The answer is negative for two specific norm estimates.

### Statement

Keep M members on each side and trim a≤Q, so every hit of a prime ≤Q on a+b is proper. Suppose there are no such hits. Let ν be the law of a+b on the retained rectangle and put e(t)=exp(2πit). Fix 0<δ<.02 and 1≤Q≤N^(.02−δ). Use the full union of arcs

    ℳ = ⋃_{q≤Q, (a,q)=1} {α mod 1 : ‖α−a/q‖≤Q/(qN)}.

Let K be any finite sequence on the integers vanishing at all positive and negative primes, as for a weighted count of proper divisors on [2,2N] extended by zero. Write K̂(α)=∑ K(n)e(−nα). The coefficients may be chosen after seeing both parents. Take **any** complex major contribution

    P(n)=∫_ℳ γ(α)e(nα)dα,       H=E_ν P > 0,
    ∫_ℳ |γ| ≤ N^C H

for fixed C. Set R̂=K̂−γ1_ℳ. For an ordinary arc split γ=K̂ on ℳ and R̂ is exactly the minor part. Selective cuts, phases, and arbitrary reallocations inside ℳ are allowed. Using the external [Dirichlet GRH input, theorems 3–5](https://math.mit.edu/~drew/grh/), I obtain

    ‖R̂‖∞ ≥ ‖R̂‖₂ ≥ H √(N/Q) N^−o(1).                              (1)

The logarithmic and subpower factors hide no fixed loss. For atomic or measure-valued major terms with the corresponding total variation bound, the same right-hand side lower-bounds the counting ℓ² norm of K−P over |n|≤4N.

For the ordinary split set F_A(α)=∑_{a∈A} e(aα), and similarly F_B. The two error allowances

    ‖R̂‖∞ ‖1_{ℳᶜ} F_A‖₂ ‖1_{ℳᶜ} F_B‖₂,      ‖R̂‖₂ ‖1_{ℳᶜ} F_A F_B‖₂

are both ≥H M² N^(δ/2−o(1)). Thus neither can certify positivity even when the major contribution has its true signed value. This lower bound is on the allowances, not on the signed residual itself. The argument requires no model of random phases.

### The evaluation cost on the two actual parents

For q≤Q write ν_q for the residue distribution and c_q=∑_b ν_q(b)². Then

    ∑_{q≤Q} c_q ≤ Q/M + N^o(1) ≤ N^o(1).                             (2)

Indeed equal sums have probability ≤1/M by the maximum atom, and a nonzero difference of two sums has ≤N^o(1) positive divisors. This uses the actual distribution at the same time on every modulus.

On |n|≤4N coprime to all p≤Q consider the functions

    χ(n) e(jn/(8N)),     χ primitive of conductor q≤Q,      |j|≤J_q,

including the constant character of conductor 1. Here J_q=ceil(16Q/q+N^η), for fixed arbitrarily small η∈(0,.01). The sum of squared absolute expectations under ν is

    D² ≤ ∑_{q≤Q} (2J_q+1) φ(q) c_q ≤ Q N^(η+o(1)).                   (3)

For fixed q,j, enlarge to all characters mod q, then use orthogonality on the unit group. Each residue has twisted mass at most its ν_q mass. The resulting bound is φ(q)c_q. This is where the actual rectangle improves on using only the number of frequencies. It does not depend on a separately selected set for each q.

### A prime test for arbitrary signed coefficients

Use the inner product with weights log(p)/(8N) at n=p and n=−p for Q<p≤4N. The Gram matrix of the displayed functions differs from the identity by o(1) in operator norm. Indeed for two different primitive characters the induced quotient is nonprincipal modulo the lcm of their conductors, which is at most Q². For matching characters the main term is the integral of e((j−k)t/(8N)) over [−4N,4N] divided by 8N, hence exactly 1_{j=k}.

For completeness, the standard explicit formula under Dirichlet GRH gives the partial sum of χ(p) log p through x≤4N as 1_{principal} x + O(√N log² N) uniformly in these moduli. For primitive nonprincipal characters, truncating the zero sum at height comparable to N gives the bound by summing O(log(N(2+t))) zeros per unit height against √x/(1+t). The principal estimate uses RH. Prime powers and omitted primes dividing the modulus are absorbed. Dropping p≤Q adds O(Q). By partial summation the normalized error per Gram entry is at most N^(−.5+o(1))(1+J_1). There are O(Q²(1+N^η)) functions. The maximum absolute row error sum tends to zero, proving the claim. The external input concerns Dirichlet L-functions. No uniform prime-tuples conjecture is used.

### From continuous arcs to the test

Fix a smooth cutoff w on (−4,4) equal to one on [0,2], with 0≤w≤1. For α=a/q+β in the corresponding arc expand w(t)e(Nβt) on the period-eight interval. Its coefficient at j is O_A((1+|j−8Nβ|)^−A) for every A by integration by parts. Thus retaining |j|≤J_q gives a uniform error ≤N^(−C−10) for large N by choosing A in terms of C,η. At t=n/N the remaining phase e(an/q) is a function on the units modulo q. Expand it in multiplicative characters and replace each by its inducing primitive character. The replacement is exact on tested primes ±p and on the actual sums. Conductors only decrease, so the bound on |j| still holds after regrouping.

After integration, the result is a linear combination F of the test functions with

    |F(n)−w(n/N)P(n)| ≤ N^−9 H

on those two populations. Thus |E_ν F|≥(1−o(1))H. By (3) its coefficient norm is at least (1−o(1))H/D. The Gram estimate and the approximation show

    ∑_{Q<p≤4N} (log p)/(8N) (|P(p)|²+|P(−p)|²) ≫ H²/D².

At the tested primes the residual coefficients K(n)−P(n) equal −P(n). Hence the sum of their squares over |n|≤4N is ≫ NH²/(D² log N). Bessel on the circle gives (1) for square-integrable residuals. Otherwise the L² bound is vacuous. The argument holds for every fixed sufficiently small η and yields the stated o(1) exponent by taking η arbitrarily small.

### Parent norms on the remaining arcs

The major set has measure O(Q²/N), so the individual Fourier masses there are O(M²Q²/N)=o(M). For the product use

    ∫_ℳ |F_A F_B|² ≤ (2Q M⁴/N) ∑_{q≤Q} c_q = o(M²).

Indeed at a fixed offset β the squared transforms of ν at all a/q+β sum to at most q c_q by additive orthogonality. Integrate each q over its entire offset interval, allowing overlaps, and use (2). On the full circle the squared product integral counts equal sums and is at least the number of pairs, (1−o(1))M². This proves the claimed size of both error allowances.

### Decision and controls

There is no argument here for a lower bound on the true signed error. Park the adaptive split followed by either norm estimate in this range. To reopen at these cutoffs one needs a signed correlation greater than −H on the normalized actual inputs, or a different use of their arithmetic. Merely varying the phases or selecting denominators after inspecting both parents does not repair these estimates. Larger cutoffs and other methods are not excluded.

The unit condition matters. The function 1_{3 divides n} uses frequencies of denominators 1 and 3 and vanishes at every prime above 3 despite being positive on a nonunit. In the usual translated control, A={1,9}, B={22,88} has all sums prime. Replacing B by {28,82} creates 91=7·13, so a test with Q≥7 catches a proper hit directly for this pair. No implication is based solely on the within-parent differences.

For a numerical Gram check take N=8192, Q=5 and the smaller cutoffs J_q=floor(5/q), using the six primitive characters of conductors 1,3,4,5. On the 26 resulting functions the maximum absolute row sum error from identity is .082813. Take the first M odd a≥7 with a≡1 mod 3 and a mod 5 in {1,3}, and first M even b≥6 with b mod 3 and b mod 5 both in {0,1}. All sums are units through 5. The computed D² is 10.839933 against the exact residue upper bound 25.001307 rounded. Among 6889 pairs 3790 give primes. This checks the projection argument at finite size, not the asymptotic cutoff.

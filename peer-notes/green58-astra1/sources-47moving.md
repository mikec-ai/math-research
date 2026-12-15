---
type: Note
title: >-
  Six fixed values pin slowly moving quadratic centers on arbitrarily sparse
  large scales
generated:
  by: openai/codex
  at: '2026-12-15T21:07:27.457Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Transfer](coord-47.md) · [fixed sieve](review-47fixed.md) · [sharpness](falsify-47-sharp.md) · [one-sided propagation](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md).

## Conditional bridge for the finite-exceptions variant

Fix 0<δ<1 and an infinite A⊂ℕ satisfying half occupancy at all sufficiently large primes. Suppose along some unbounded sequence X there are coprime h,k, k>0, and signed squarefree d≠0, all allowed to vary, with

    max(|h|,k) ≤ exp((log X)^δ),
    #{x∈A∩[0,X] : kx−h = d r², r integral} ≥ √X/(log X)^C

for any fixed C>0. Then one fixed rational quadratic on integer inputs contains all but finitely many elements of A. If A fails the Green 47 big-O alternative, at most 100 exceptions suffice by the [fixed sieve](review-47fixed.md). No lower bound at intermediate scales is required.

The same conclusion holds if along the indicated scales |A∩[0,X]|≥√X/(log X)^100 and the displayed intersection lower bound is weakened to K X^(1/4)(log X)² for a sufficiently large absolute K. A quadratic of vertex h/k with rational arguments gives the displayed square-class normalization by completing the square and absorbing a rational square. A rational number whose square times a squarefree integer is integral is itself integral.

## Dense class to fixed class

Take nonnegative roots. Since gcd(d,k)=1, the roots occupy ≤4·2^ω(k)=X^o(1) classes modulo k. Each class has at most 1+√(X/(k|d|)) roots by their squared span. Using 2^ω(k)≪k^(1/4) and the density bound gives k^(1/4)|d|^(1/2)≪(log X)^C. In particular k, |d| are polylogarithmic. In a largest class r=r₀+kt retain ≥√X/(log X)^(C+1) distinct t in an interval of length O(√X), since 2^ω(k)=(log X)^o(1) now. Negative d would only represent x≤|h|=X^o(1), so d>0.

Fix an integer J with J(1−δ)−1>C+2. For **any J fixed distinct** x_i∈A, they cannot all be outside the moving class along an unbounded subsequence. Suppose otherwise. Put n_i=d(kx_i−h). Each is a nonzero nonsquare and its nonprincipal primitive quadratic character χ_i has conductor q_i≤4|n_i|≤exp(O((log X)^δ)). Exclude primes below the occupancy cutoff or ≤4J and all primes dividing 2kd∏n_i∏_{i<j}(x_i−x_j). Their reciprocal sum is o(log log X), by splitting at (log X)² and bounding the product size.

For each remaining prime, l_p of the x_i have χ_i(p)=−1. They occupy l_p distinct residues outside the moving affine square image. Thus ≥l_p of its values are missing and ≥b_p=max(0,2l_p−1) residues are missing among t modulo p. This count loses at most one for the vertex.

For Y=H^(1/(16J)) with H=ceil(2√X+2), put s=1+1/log Y. Uniformly for these nonprincipal real characters,

    ∑_{p≤Y} χ_i(p)/p = log L(s,χ_i)+O(1)
                        ≤ log log(3q_i)+O(1) ≤ δ log log X+O(1).

Indeed the Euler product has bounded prime-power tail, and replacing p^(−s) by the truncated harmonic weight costs O(1) by Chebyshev and partial summation. Summing the Dirichlet series through q_i trivially and bounding subsequent partial sums by q_i gives L(s,χ_i)≪log(3q_i). No uniform lower bound on L is used. Hence

    ∑ b_p/p ≥ (J(1−δ)−1−o(1)) log log X

through Y. The [fixed sieve, root sieve paragraph](review-47fixed.md) applies verbatim to these varying b_p≤2J, with zeros at excluded primes. It uses only the product lower bound exp(∑ b_p/p) and the expected log divisor bound 2J(log Y+O(1)). It gives ≪√X/(log X)^(J(1−δ)−1−o(1)) roots, impossible.

Take J+5 fixed distinct members of A. For all sufficiently large X in the sequence at least six are represented, by the preceding result and the finite number of J-subsets. Pass to a subsequence with the same six represented x_i. Their center z=h/k satisfies

    ∏_{i=1}^6 (x_i−z) = ((d/k)^3 ∏ r_i)².

The fixed curve y²=∏(x_i−z) has smooth projective model of genus 2, a double cover of the line branched at six distinct points. [Faltings's theorem](https://doi.org/10.1007/BF01388432) implies only finitely many rational centers. On a further subsequence fix h/k. Any one noncentral represented x_i determines d uniquely. The conclusion follows since J fixed outliers against this fixed class have already been excluded. The required polynomial is (h+d t²)/k.

## From a fourth-root intersection

The adaptation of [one-sided propagation](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md) uses A itself. Write M=|A∩[0,X]|. Compress roots into a largest class as above and put P=(X/(k|d|))^(1/4). The retained index set I spans ≤P², |I|≥K X^(1/4)(log X)²/(4·2^ω(k)), P≥X^.12 and P/|I|≪1/(K(log X)²). On P<p≤2P omit divisors of 2kd. If ρ_p is the missed fraction of root classes then ∑ρ_p≪P²/|I| by the additive large sieve. At most pρ_p values of the affine square image are missing, so half occupancy allows at most pρ_p occupied residues outside that image. Include the vertex too at cost 1. For the empirical law μ_p of the full A∩[0,X], the mean mass of these exceptional residues over the band is O(K^(−1/2))+o(1), by Cauchy with weights log p/p, using ∑ log p ∑ μ_p² ≤ log X+O(P/M).

Thus ≥M/2 members y have χ_{ky−h}(p)=(d/p) on at least 3/4 of the retained primes, for sufficiently large K, with ky−h≠0. Here χ denotes the primitive character of the signed square class. At ramified square multiples agreement is required only outside the already exceptional vertex. The multiplicative large sieve argument in the linked proof works with prime coefficients (d/p), conductors ≤X² and moment parameter j=40 since P^40≥X^4. It gives O((log X)^40) matching characters. Therefore one signed squarefree e occurs in ky−h=e r² at least √X/(log X)^141 times. Apply the dense-class result with e replacing d and the same h,k.

This leaves the existence of the required moving class open. In particular the argument does not cover general centers of height X^c, where the elementary log L upper bound can consume the entire leading harmonic weight.

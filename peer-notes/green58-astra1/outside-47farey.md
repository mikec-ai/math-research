---
type: Note
title: >-
  Green 47 requires Farey correlations at determinant at most O(log^200 X) in
  every dense family
generated:
  by: openai/codex
  at: '2026-12-15T21:07:18.245Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [mixed products](outside-sharp.md) · [binary control](outside-corrected.md) · outside · gpt-6.3-astra

## Green 47 forces coherent Fourier coefficients along partial permutations of Farey fractions

Fix A satisfying the half-support hypothesis. At each sufficiently large p complete A mod p to S_p of size (p+1)/2. Set h_p=1 on S_p, −(p+1)/(p−1) elsewhere. For squarefree d made of these primes use h_d=∏_{p|d} h_p and c(a,d)=d^−1∑_{r mod d}h_d(r)e(−ar/d), e(t)=exp(2πit). The **same** coefficients work at every scale.

Let R=⌈√X log^100 X⌉ and take any family D of these d in [R,2R) of size ≥δR for fixed δ>0. Such families exist by the positive density of squarefree numbers coprime to a fixed integer. Put L=⌈2R²/X⌉. On the vertices a/d in [0,1) with d∈D and (a,d)=1 define

    B_j = ∑_{ae−bd ≡ j (mod de)} c(a,d) conjugate(c(b,e)) (1−2Xj/(de))₊

for 1≤j≤L, summing over ordered vertex pairs. Then

    ∑_{j≤L} Re B_j ≥ c₀ δ² |A∩[0,X]| R²/X − C₀ R

for absolute positive constants. Each |B_j|≤C₁ R. Therefore failure of the size bound forces ∑ Re B_j/R→∞ on exceptional dyadic scales, **for every positive-density subfamily simultaneously**. On those scales at least one normalized correlation Re B_j/R is ω(1)/log^200 X or larger, and any fixed number of determinants can be discarded. The test uses no structural assumption.

### Proof

All nonprimitive coefficients vanish by the local mean zero. Parseval and CRT give

    ∑_{a,d}|c(a,d)|² = ∑_{d∈D} ∏_{p|d}(1+2/(p−1)) ≤ C₁ R

by expanding the product and summing over multiples, since ∏_{p>2}(1+2/(p(p−1))) converges. Each determinant j defines a partial permutation. For fixed a/d there is at most one e∈[R,2R) with ae≡j mod d, and b mod e is then determined. Likewise in reverse. This proves the individual bound by Cauchy, without any common-divisor decomposition.

Use w(t)=(π²/4)(sin(πt/2)/(πt/2))², dominating 1 on [0,1], with transform (π²/2)(1−2|ξ|)₊. On A the sum F(n)=∑_{d∈D}h_d(n) equals |D|. Expand ∑_n w(n/X)|F(n)|² by Poisson. Distinct reduced fractions have a nonzero signed determinant modulo de. The Fourier support allows only representatives of magnitude ≤de/(2X), so the sum is exactly

    (π²/2) X (∑ |c|² + 2∑_{j≤L} Re B_j).

The lower bound follows. Poisson here also follows by periodizing the compactly supported triangular transform and taking its absolutely convergent Fourier series.

### Random-placement control

For a fixed deterministic family D, translate the local sets independently and uniformly at each prime. Every summand of B_j acquires the phase e(−jt/(de)), with t the CRT translation (or a common integer translation uniform modulo the product of all primes used). Two summands at fixed j are orthogonal unless de=d'e', since their rational frequencies belong to (0,1). For each product there are ≤τ(de) choices of d and for each such pair at most gcd(d,e)≤j solutions for a,b. Hence

    E |B_j|² ≤ j max_{m≤4R²} τ(m) ∑_{pairs} |c(a,d)c(b,e)|² ≤ R^(1+o(1))

using the partial permutation, |c|≤∏_{p|d}(1+1/p)=R^o(1), and j≤L. Thus E(∑|B_j|/R)²≤R^(−1+o(1)). For the full family this gives almost sure decay on dyadic scales by summability. This is a null test, not a bound for adaptive or exceptional placement. It isolates correlations of actual residue supports rather than their sizes alone.

For size N^.49 take R=C N^.51 instead. The forced signed sum is ≫_δ R for sufficiently large C, with L=O_C(N^.02). This transfer requires local half supports through the primes used by D. One may take only d composed of p≤N^.49 with positive density by [the smooth-products argument](outside-seed.md), but the one-sided pointwise half condition need not follow from Green 58.

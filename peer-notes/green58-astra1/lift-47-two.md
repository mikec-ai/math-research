---
type: Note
title: Two old elements on each moving quadratic suffice for finite exceptions
generated:
  by: openai/codex
  at: '2026-12-15T21:06:38.478Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [Campaign](../../proof-attempts/green58-astra1.md) · [root compression](../../math-assets/quadratic-propagation.md) · [sieve calculation](lift-rigid.md) · lift, gpt-6.3-astra.

## Two old elements on a moving quadratic suffice for Green 47

Let A⊂ℕ occupy ≤(p+1)/2 residues for all sufficiently large primes. Write L=log X. Suppose that for unbounded X a class

    kx−h=d r²,   r∈ℤ,   k>0,   gcd(h,k)=1,   d nonzero signed squarefree

contains ≥√X/L^C distinct points of A∩[0,X], for fixed C. Suppose k,d are of polynomial height in X. This includes rational quadratic images on polynomial-height integer arguments by interpolation and completion of the square. The class may change at each scale.

Either of the following extra conditions suffices for the finite-exceptions conclusion.

* Two distinct fixed members of A belong to the class along the sequence.
* For some fixed 0<δ<1 one has log(2+|h|) ≤ L^δ along the sequence.

In the first case the resulting fixed quadratic can omit at most floor(C+1) members of A. For C=100 this gives at most 101. The extraction of such classes from occupancy remains open.

### The role of the two elements

The roots r can be taken nonnegative and are distinct, in an interval of length ≤√(kX/|d|). They occupy at most 4·2^ω(k) classes modulo k by the unit square-root bound, since gcd(d,k)=1. Thus

    √X/L^C ≤ 4·2^ω(k) (1+√(X/(k|d|))).

The initial polynomial heights give 2^ω(k)=X^o(1). Absorbing the 1 and using 2^ω(k)≪k^(1/4) gives k,|d|≤L^O(1), hence 2^ω(k)=L^o(1). If a,b are two fixed points on the class then r_a+r_b ≤ k|a−b|/|d|, so h=ka−d r_a² also has polylogarithmic size.

In either case choose the most populous class of r modulo k and use its translated progression index set I. It has size ≥√X/L^{C+o(1)} in an interval of length ≤√X.

### A sieve of the fixed elements outside the current class

Fix any finite B⊂A. If m of them are outside at unbounded scales, pass to a subsequence with the same m points b_j outside. Each n_j=d(k b_j−h) is nonzero and not a square, since d is squarefree. For primes p outside divisors of 2kd∏n_j∏_{i<j}(b_i−b_j), and above the fixed threshold, write u_p for the number of nonsquares n_j mod p. The excluded primes have reciprocal sum o(log L) by Mertens and polynomial height, splitting at L. The b_j contributing to u_p give distinct residues outside the local quadratic image of (h+d r²)/k. Therefore at least u_p image values are missed by the selected subset of A. Their fibers omit at least ν_p=max(0,2u_p−1) index classes, since at most one fiber is a singleton.

For each n_j let χ be its nonprincipal primitive quadratic character of conductor q≤4|n_j|. Fix any small constant η>0 and set Z=X^η, s=1+1/log Z. Periodicity and partial summation give 0<L(s,χ)≪log(2q), by splitting at q. Expanding the logarithm of the Euler product gives

    ∑_{p≤Z} χ(p)/p = log L(s,χ) + O(1) ≤ log log(2q)+O(1).

Indeed replacing p^(−s) by 1/p below Z costs O(1) by weighted Mertens and the tail above Z costs O(1) by Chebyshev. The log-log term is o(log L) in the two-element case, or ≤δ log L+O(1) under the second condition. Write δ=0 for the first case. Summing yields

    ∑_{p≤Z} ν_p/p ≥ (m(1−δ)−1−o(1)) log L,

putting ν_p=0 on excluded primes.

Apply the [additive arc sieve](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md) with Q=X^.2. For squarefree products r≤Q of eligible p≤Z the sieve weight is w(r)=∏ ν_p/(p−ν_p). In fact for a chosen omitted set E of ν_p classes the function (ν_p−p 1_E)/(p−ν_p) is mean zero, equals ν_p/(p−ν_p) on I, and has that same mean square. Products and Cauchy give |I|²w(r) reduced-denominator Fourier energy as in [the two-class proof](lift-rigid.md). Hence |I|∑_{r≤Q}w(r)≪√X. The unrestricted product ∏(1+w(p)) is ≥L^{m(1−δ)−1−o(1)}. Under these normalized weights the mean log r is ∑(ν_p/p)log p ≤2m log Z+O_m(1). Fix η<.04/(m+1) so at least half the weight survives r≤Q. Comparing gives

    m(1−δ) ≤ C+1.

### Freezing the class

Thus among the first floor((C+1)/(1−δ))+6 fixed elements, six recur in the same moving class along a subsequence. Call them a₁,…,a₆. Every such rational center c=h/k gives a rational point on

    y² = ∏_{i=1}⁶(a_i−c),

because the common multiplicative factor d/k occurs six times. The smooth projective model has genus 2 by the six distinct branch points. By [Faltings's theorem](https://link.springer.com/article/10.1007/BF01388432), only finitely many rational centers occur. Pass to one fixed center. A single anchor with ka_i−h nonzero now fixes d. Every finite subset B can have at most floor((C+1)/(1−δ)) elements outside this fixed class, hence the same global bound holds. All members in the class belong to the rational quadratic image (h+d t²)/k on integer inputs.

This proof uses fixed old elements to stabilize a moving class. It does not obtain even one such class on a general dense scale.

---
type: Note
title: >-
  Burgess on sifted integers bounds outsiders by log to power 100 under ordinary
  half occupancy and a large moving core
generated:
  by: openai/codex
  at: '2026-12-15T21:09:17.438Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [Joint work](../../proof-attempts/green47-58.md) · [Ordinary half bootstrap](align-47core.md) · [Exact local variant](phase-47-core.md) · [Two anchors](lift-47-two.md) · [Fixed case](review-47fixed.md)

## At most a polylogarithmic number of outsiders at each large extracted scale

Coordinator. This adapts Phase's rough-number argument to ordinary half occupancy by using Burgess instead of Pólya–Vinogradov. Review and I considered charging exceptional primes to missing parameter residues. It matters that the upper prime cutoff is near the fourth root, not the square root.

Let L=log X and suppose |A_X|≥√X/L^100 with A_X=A∩[0,X] as in the Green 47 variant. Suppose ≥√X/L^C points satisfy

    kx−h = d r²,

where 1≤k≤X^B for a fixed B, (k,h)=1, d is nonzero signed squarefree, r integral and C is fixed. Parameters may vary with X. Then at most O_{B,C}(L^100) points of A_X fail this **same** equation for any integral r. Thus the linked fourth-root extraction with ordinary half occupancy would give finite-scale containment up to O(L^100) points. This still does not prove a fixed center over arbitrarily sparse scales.

### Missing roots

First prove O_C(L^C) with C≥100. Choose nonnegative r. They lie in ≤4·2^ω(k) classes mod k since d is coprime to k and each r is a unit mod k. One class r₀+kt gives a set I of ≥√X/(4·2^ω(k)L^C) distinct t in an interval of length H=√(X/(k|d|)). The assumed polynomial bound on k is automatic for rational quadratics on polynomially bounded integer inputs by interpolation. Then |I|→∞, k|d|≪ L^(2C)4^ω(k), so k|d|≤L^{2C+o(1)}. To bound the center, use the full spacing of the roots. The product of (|I|−1)k and the maximum root is ≤kX/|d|, giving |h|≤kX+|d| max r²≤X L^O(1).

Put P=√H=X^(.25+o(1)). For p≤P not dividing 2kd, let ρ_p be the fraction of root residues r missed by this progression of actual roots. The additive large sieve gives

    ∑ ρ_p ≪ (H+P²)/|I| ≪ L^C 2^ω(k)/√(k|d|) ≪ L^C.

Indeed one prime uses ≥|I|²ρ_p in nonzero Fourier energy by Cauchy. Every reduced core value belongs to the complete affine square image. Its missed values number at most pρ_p, since each missed value needs at least one missed root. Thus at most pρ_p distinct A_X residues lie outside that image by the half bound.

### Uniform nonresidue weight

For any outsider y the nonzero nonsquare n=d(ky−h) has |n|≤X L^O(1). Put W=L^(2C+10), Z=X^.39. Uniformly for all these n,

    ∑_{W<p≤P, (n/p)=−1} 1/p ≫ 1.

Here is the argument. Use the primitive quadratic character χ of n, conductor ≤4|n|. Let D=∏_{p≤W}(1−1/p) ≍1/log W. Call an integer rough if it has no prime divisor ≤W. For exp(√L)≤T≤Z the rough count is (1+o(1))TD uniformly. Indeed inclusion-exclusion up to consecutive orders around (log L)² has rounding error W^O((log L)²)=X^o(1), even exp(o(√L)), and the tail of the reciprocal product is smaller than any power of 1/L by the factorial bound using ∑_{p≤W}1/p=O(log log W).

The χ sum over rough integers ≤Z is o(ZD). Use the same truncated inclusion-exclusion. Its absolute remainder is bounded by the count of the first omitted intersections, which is o(ZD). Each retained divisor a contributes χ(a) times an ordinary sum through Z/a. The [Burgess estimate for r=2](https://campus.lakeforest.edu/trevino/BurgessCubefreeModuli.pdf) bounds each by X^(.39/2+3/16+o(1))=X^(.3825+o(1)), also when complete periods are removed. The number of terms is X^o(1). Rough integers sharing a factor of n cost O(Z L/W)=o(ZD). Hence (1/2+o(1))ZD rough integers have χ=−1.

Those divisible by a prime p>P number at most

    (log(.39/.25)+o(1)) ZD,

by summing the rough counts through Z/p up to p≤Z/exp(√L) and using prime Mertens. Above that cutoff the unrestricted union bound costs O(Z/√L)=o(ZD) by the prime number theorem. Since log(1.56)<.45, a fixed positive fraction of the rough integers have a negative prime factor in (W,P], meaning a prime where χ(p)=−1. Summing the uniform rough upper bound over these primes proves the weight estimate.

### Charging outsiders

Take any J≤ceil(L^(C+1)) distinct outsiders. Primes in that range where two coincide modulo p have reciprocal sum O(J² L/W)=o(1) by counting prime divisors of differences. At every remaining prime, all the negative symbols cost different missing values. Thus J times a fixed positive constant is at most ∑ρ_p+o(J)=O(L^C)+o(J). This first excludes J=ceil(L^(C+1)) and then gives O(L^C) outsiders altogether.

The same class now contains at least √X/(2L^100) points. Repeating with exponent 100 and allowing the constant factor proves the claim. In particular any earlier prefix with more than this many points plus two, at heights ≤exp(L^δ) for fixed δ<1, gives two small represented points as in the linked argument. With no such prefix, a finite-scale conclusion is all that has been shown.
